<?php

/**
 * Creates a persistent PDO MySQL/TiDB connection, enabling TLS when a CA bundle is configured for remote hosts.
 */
function create_db_connection(array $dbConfig): PDO
{
  $dsn = "mysql:host=" . $dbConfig["host"]
    . (!empty($dbConfig["port"]) ? ";port=" . $dbConfig["port"] : "")
    . ";dbname=" . $dbConfig["name"]
    . ";charset=" . $dbConfig["charset"] . ";";

  $options = [
    PDO::ATTR_PERSISTENT => true,
  ];
  $isLocalHost = in_array($dbConfig["host"], ['127.0.0.1', 'localhost', '::1'], true);
  if (!$isLocalHost && !empty($dbConfig["ssl_ca"]) && file_exists($dbConfig["ssl_ca"])) {
    $options[PDO::MYSQL_ATTR_SSL_CA] = $dbConfig["ssl_ca"];
    $options[PDO::MYSQL_ATTR_SSL_VERIFY_SERVER_CERT] = true;
  }

  return new PDO($dsn, $dbConfig["user"], $dbConfig["pass"], $options);
}

function deepsmm_cache_dir(): string
{
  static $dir = null;
  if ($dir === null) {
    $dir = rtrim(sys_get_temp_dir(), '/\\') . DIRECTORY_SEPARATOR . 'deepsmm_cache_' . substr(md5(__DIR__), 0, 8);
    if (!is_dir($dir)) {
      @mkdir($dir, 0777, true);
    }
  }
  return $dir;
}

function deepsmm_cache_remember(string $key, int $ttl, callable $loader)
{
  static $mem = [];
  if (array_key_exists($key, $mem)) {
    return $mem[$key];
  }
  if (!empty($GLOBALS['__deepsmm_bypass_cache'])) {
    $val = $loader();
    $mem[$key] = $val;
    return $val;
  }

  $file = deepsmm_cache_dir() . DIRECTORY_SEPARATOR . preg_replace('/[^a-zA-Z0-9_\-]/', '_', $key) . '.json';
  if ($ttl > 0 && is_file($file)) {
    $mtime = @filemtime($file);
    if ($mtime !== false && (time() - $mtime) < $ttl) {
      $raw = @file_get_contents($file);
      if ($raw !== false) {
        $decoded = json_decode($raw, true);
        if (is_array($decoded) && array_key_exists('v', $decoded)) {
          $mem[$key] = $decoded['v'];
          return $decoded['v'];
        }
      }
    }
  }

  $val = $loader();
  $mem[$key] = $val;
  if ($ttl > 0) {
    @file_put_contents($file, json_encode(['v' => $val]), LOCK_EX);
  }
  return $val;
}

function deepsmm_cache_clear(): void
{
  $dir = deepsmm_cache_dir();
  if (!is_dir($dir)) {
    return;
  }
  $files = @glob($dir . DIRECTORY_SEPARATOR . '*.json');
  if (is_array($files)) {
    foreach ($files as $file) {
      @unlink($file);
    }
  }
}
