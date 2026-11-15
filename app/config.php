<?php
$protocol = (isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on') ? "https" : "http";
$host = isset($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '127.0.0.1:8000';
$url = $protocol . "://" . $host;

define('PATH', realpath(__DIR__ . '/..'));
define('SUBFOLDER', false);
define('URL', $url);
define('STYLESHEETS_URL', $url);
date_default_timezone_set('Europe/Rome');
error_reporting(E_ALL & ~E_NOTICE & ~E_WARNING & ~E_DEPRECATED);

return [
  'db' => [
    'name'    =>  getenv('DB_NAME') ? getenv('DB_NAME') : 'deepsmm',
    'host'    =>  getenv('DB_HOST') ? getenv('DB_HOST') : 'gateway01.us-west-2.prod.aws.tidbcloud.com',
    'user'    =>  getenv('DB_USER') ? getenv('DB_USER') : '2ez5163rGDgMtSz.root',
    'pass'    =>  getenv('DB_PASS') !== false ? getenv('DB_PASS') : 'WVgxbbyE5N4TUXPN',
    'port'    =>  '4000',
    'charset' =>  'utf8mb4' 
  ]
];