<?php

require "db.php";

checkRequest("POST");

$title = trim($_POST["title"] ?? "");
$authors = trim($_POST["authors"] ?? "");
$year = $_POST["year"] ?? "";
$doi = trim($_POST["doi"] ?? "");

if ($title === "" || $authors === "") {
    http_response_code(400);
    echo json_encode(array("error" => "Title and authors are required"));
    exit;
}

if ($year === "") {
    $year = null;
} else {
    $year = positiveInt($year);
    if ($year > 9999) apiError(400, "Invalid year");
}

if ($doi === "") {
    $doi = null;
}

$query = "INSERT INTO papers (title, authors, year, doi)
          VALUES (?, ?, ?, ?)";

$pquery = mysqli_prepare($link, $query);
mysqli_stmt_bind_param($pquery, "ssis",
    $title, $authors, $year, $doi);
mysqli_stmt_execute($pquery);

$id = mysqli_insert_id($link);
http_response_code(201);
echo json_encode(array(
    "success" => true,
    "id" => $id
));

mysqli_stmt_close($pquery);
mysqli_close($link);
