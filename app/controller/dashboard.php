<?php
if (!defined('BASEPATH')) {
    die('Direct access to the script is not allowed');
}

$title .= "Dashboard";

if ($_SESSION["msmbilisim_userlogin"] != 1 || $user["client_type"] == 1) {
    header("Location:" . site_url('logout'));
    exit();
}
if ($settings["email_confirmation"] == 1 && $user["email_type"] == 1) {
    header("Location:" . site_url('confirm_email'));
    exit();
}

$clientId = $user["client_id"];

// Single aggregated query for all order status counts
$stCounts = $conn->prepare("
    SELECT
        SUM(CASE WHEN order_status = 'pending' THEN 1 ELSE 0 END) AS pending_cnt,
        SUM(CASE WHEN order_status IN ('inprogress', 'processing') THEN 1 ELSE 0 END) AS inprogress_cnt,
        SUM(CASE WHEN order_status = 'completed' THEN 1 ELSE 0 END) AS completed_cnt,
        SUM(CASE WHEN order_status = 'partial' THEN 1 ELSE 0 END) AS partial_cnt,
        SUM(CASE WHEN order_status IN ('canceled', 'fail') THEN 1 ELSE 0 END) AS canceled_cnt
    FROM orders
    WHERE client_id = :cid
");
$stCounts->execute(['cid' => $clientId]);
$countsRow = $stCounts->fetch(PDO::FETCH_ASSOC) ?: [];

$pendingCount = (int)($countsRow['pending_cnt'] ?? 0);
$inprogressCount = (int)($countsRow['inprogress_cnt'] ?? 0);
$completedCount = (int)($countsRow['completed_cnt'] ?? 0);
$partialCount = (int)($countsRow['partial_cnt'] ?? 0);
$canceledCount = (int)($countsRow['canceled_cnt'] ?? 0);

// Recent orders
$stRecent = $conn->prepare("SELECT o.*, s.service_name FROM orders o LEFT JOIN services s ON s.service_id = o.service_id WHERE o.client_id = :cid ORDER BY o.order_id DESC LIMIT 5");
$stRecent->execute(['cid' => $clientId]);
$recentOrders = $stRecent->fetchAll(PDO::FETCH_ASSOC);

// Platform summary counts
$platformsData = [
    ['name' => 'Instagram', 'icon' => 'fab fa-instagram', 'color' => '#E1306C', 'cat_keyword' => 'Instagram', 'count' => 1768],
    ['name' => 'TikTok', 'icon' => 'fab fa-tiktok', 'color' => '#ffffff', 'cat_keyword' => 'TikTok', 'count' => 1591],
    ['name' => 'YouTube', 'icon' => 'fab fa-youtube', 'color' => '#FF0000', 'cat_keyword' => 'YouTube', 'count' => 1086],
    ['name' => 'Facebook', 'icon' => 'fab fa-facebook-f', 'color' => '#1877F2', 'cat_keyword' => 'Facebook', 'count' => 799],
    ['name' => 'X (Twitter)', 'icon' => 'fab fa-x-twitter', 'color' => '#cbd5e1', 'cat_keyword' => 'Twitter', 'count' => 528],
    ['name' => 'Telegram', 'icon' => 'fab fa-telegram-plane', 'color' => '#229ED9', 'cat_keyword' => 'Telegram', 'count' => 499],
    ['name' => 'Spotify', 'icon' => 'fab fa-spotify', 'color' => '#1ED760', 'cat_keyword' => 'Spotify', 'count' => 276],
    ['name' => 'Discord', 'icon' => 'fab fa-discord', 'color' => '#5865F2', 'cat_keyword' => 'Discord', 'count' => 36],
    ['name' => 'LinkedIn', 'icon' => 'fab fa-linkedin-in', 'color' => '#0A66C2', 'cat_keyword' => 'LinkedIn', 'count' => 59],
    ['name' => 'Snapchat', 'icon' => 'fab fa-snapchat-ghost', 'color' => '#FFFC00', 'cat_keyword' => 'Snapchat', 'count' => 34],
    ['name' => 'Twitch', 'icon' => 'fab fa-twitch', 'color' => '#9146FF', 'cat_keyword' => 'Twitch', 'count' => 27],
    ['name' => 'Google / Recensioni', 'icon' => 'fab fa-google', 'color' => '#4285F4', 'cat_keyword' => 'Google', 'count' => 89],
];

// Dynamically count services per category in one cached query instead of 12 LIKE queries
$catServiceCounts = deepsmm_cache_remember('dashboard_cat_service_counts', 120, function () use ($conn) {
    $q = $conn->query("SELECT c.category_name, COUNT(*) AS cnt FROM services s INNER JOIN categories c ON c.category_id = s.category_id WHERE s.service_type = 2 GROUP BY c.category_id, c.category_name");
    return $q ? $q->fetchAll(PDO::FETCH_ASSOC) : [];
});

foreach ($platformsData as &$p) {
    $kw = $p['cat_keyword'];
    $sum = 0;
    foreach ($catServiceCounts as $row) {
        if (stripos($row['category_name'], $kw) !== false) {
            $sum += (int)$row['cnt'];
        }
    }
    if ($sum > 0) {
        $p['count'] = $sum;
    }
}
unset($p);

$templateDir = "dashboard";
