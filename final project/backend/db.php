<?php
header("Content-Type: application/json; charset=utf-8");

function apiError($code, $message) {
    http_response_code($code);
    echo json_encode(array("error" => $message));
    exit;
}

function checkRequest($method) {
    if ($_SERVER["REQUEST_METHOD"] !== $method) {
        header("Allow: " . $method);
        apiError(405, "Use " . $method);
    }

    $data = $method === "POST" ? $_POST : $_GET;
    foreach ($data as $value) {
        if (!is_string($value)) apiError(400, "Invalid parameter");
    }
}

function positiveInt($value) {
    if (!filter_var($value, FILTER_VALIDATE_INT) || $value < 1 || $value > 2147483647) {
        apiError(400, "Expected a positive integer");
    }
    return (int) $value;
}

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
set_exception_handler(function ($e) {
    if ($e->getCode() == 1062) apiError(409, "This DOI already exists");
    if ($e->getCode() == 1406) apiError(400, "Text is too long");
    if ($e->getCode() == 1452) apiError(400, "Invalid category or source");
    apiError(500, "Database error");
});


$hostname = "127.0.0.1";
$username = "root";
$password = getenv("LEXICON_DB_PASSWORD");
$dbName = "lexicon";
$port = 8889;

$link = mysqli_connect($hostname, $username, $password, $dbName, $port);

mysqli_set_charset($link, "utf8mb4");
