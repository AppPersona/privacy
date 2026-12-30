<?php
// Excerpt from production, last synced 2026-12-30.
// $userIP holds keyed hashes, never the address (see security/ip-hashing.php).
// A "seen" key stops repeat counting and expires after 2 days.
// The daily counter stores only an ID and a number.

function processCollectionLog(array $data): void
{
    require_once MODELS_PATH . '/security.php';
    $userIP = hashUserIp();

    require_once MODELS_PATH . '/logging.php';
    logInstalls($userIP, 'collections', $data['collectionId']);

    foreach ($data['appIds'] as $app) {
        logInstalls($userIP, 'packages', $app);
    }
}

function processPackageLog(array $data): void
{
    require_once MODELS_PATH . '/security.php';
    $userIP = hashUserIp();

    require_once MODELS_PATH . '/logging.php';
    logInstalls($userIP, 'packages', $data['id']);
}

function logInstalls(array $userIP, string $type, string $id): bool
{
    $allowedTypes = ['packages', 'collections'];
    if (!in_array($type, $allowedTypes, true)) {
        error_log("logInstalls: invalid type '{$type}'");
        return false;
    }

    if (!$userIP || empty($userIP['oldHash']) || empty($userIP['newHash'])) {
        error_log("logInstalls: no IP available for {$type} {$id}");
        return false;
    }

    require_once MODELS_PATH . '/valkey.php';

    $redis = valkey();
    if ($redis === null) {
        error_log("logInstalls: could not connect to Valkey for {$type} {$id}");
        return false;
    }

    $oldKey = "seen:installs:{$type}:{$id}:{$userIP['oldHash']}";
    $newKey = "seen:installs:{$type}:{$id}:{$userIP['newHash']}";
    $seenTtl = 2 * 24 * 60 * 60;

    if ($redis->exists($oldKey, $newKey) > 0) {
        return false;
    }

    $isNew = $redis->set($newKey, 1, ['nx', 'ex' => $seenTtl]);
    if (!$isNew) {
        return false;
    }

    $today = gmdate('Y-m-d');
    $dailyKey = "installs:{$type}:{$today}";

    $redis->hIncrBy($dailyKey, $id, 1);
    $redis->expire($dailyKey, 31 * 24 * 60 * 60, 'nx');

    return true;
}
