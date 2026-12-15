<?php

require "db.php";

checkRequest("POST");

$id = filter_input(INPUT_POST, "id", FILTER_VALIDATE_INT);
$term = trim($_POST["term"] ?? "");
$translation = trim($_POST["translation"] ?? "");
$definition = trim($_POST["definition"] ?? "");
$category_id = filter_input(INPUT_POST, "category_id", FILTER_VALIDATE_INT);

if ($id <= 0 || $term === "" || $translation === "" || $category_id <= 0) {
    http_response_code(400);
    echo json_encode(array("error" => "Invalid ID or missing fields"));
    exit;
}

if ($definition === "") {
    $definition = null;
}

try {
    $query = "UPDATE terms
              SET term = ?, translation = ?, definition = ?, category_id = ?
              WHERE id = ?";

    $pquery = mysqli_prepare($link, $query);
    mysqli_stmt_bind_param($pquery, "sssii",
        $term, $translation, $definition, $category_id, $id);
    mysqli_stmt_execute($pquery);

    // MySQL also reports zero changes when the values stayed the same.
    if (mysqli_stmt_affected_rows($pquery) === 0) {
        $check = mysqli_prepare($link, "SELECT id FROM terms WHERE id = ?");
        mysqli_stmt_bind_param($check, "i", $id);
        mysqli_stmt_execute($check);
        $result = mysqli_stmt_get_result($check);

        if (mysqli_num_rows($result) === 0) {
            http_response_code(404);
            echo json_encode(array("error" => "Term not found"));
            exit;
        }
        mysqli_stmt_close($check);
    }

    mysqli_stmt_close($pquery);
    echo json_encode(array("success" => true, "id" => $id));

} catch (mysqli_sql_exception $e) {
    if ($e->getCode() === 1452) {
        http_response_code(400);
        echo json_encode(array("error" => "Invalid category"));
    } else {
        http_response_code(500);
        echo json_encode(array("error" => "Failed to update term"));
    }
}

mysqli_close($link);
