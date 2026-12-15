<?php

require "db.php";

checkRequest("POST");

$term = trim($_POST["term"] ?? "");
$translation = trim($_POST["translation"] ?? "");
$definition = trim($_POST["definition"] ?? "");
$category_id = positiveInt($_POST["category_id"] ?? "");

$paper_id = empty($_POST["paper_id"]) ? 0 : positiveInt($_POST["paper_id"]);
$context = trim($_POST["context"] ?? "");
$page = $_POST["page"] ?? "";

if ($term === "" || $translation === "" || $category_id <= 0) {
    http_response_code(400);
    echo json_encode(array("error" => "Required fields are missing"));
    exit;
}

if ($paper_id > 0 && $context === "") {
    http_response_code(400);
    echo json_encode(array("error" => "Context is required"));
    exit;
}

if ($paper_id <= 0 && ($context !== "" || $page !== "")) {
    http_response_code(400);
    echo json_encode(array("error" => "Select a paper"));
    exit;
}

if ($definition === "") {
    $definition = null;
}

if ($page === "") {
    $page = null;
} else {
    $page = positiveInt($page);
}

mysqli_begin_transaction($link);

try {

    $query = "INSERT INTO terms
              (term, translation, definition, category_id)
              VALUES (?, ?, ?, ?)";

    $pquery = mysqli_prepare($link, $query);

    mysqli_stmt_bind_param($pquery, "sssi",
        $term, $translation, $definition, $category_id);

    mysqli_stmt_execute($pquery);

    $term_id = mysqli_insert_id($link);

    mysqli_stmt_close($pquery);

    if ($paper_id > 0) {

        $query = "INSERT INTO occurrences
                  (term_id, paper_id, context, page)
                  VALUES (?, ?, ?, ?)";

        $pquery = mysqli_prepare($link, $query);

        mysqli_stmt_bind_param($pquery, "iisi",
            $term_id, $paper_id, $context, $page);

        mysqli_stmt_execute($pquery);

        mysqli_stmt_close($pquery);
    }

    mysqli_commit($link);

    http_response_code(201);

    echo json_encode(array(
        "success" => true,
        "id" => $term_id
    ));

} catch (mysqli_sql_exception $e) {

    mysqli_rollback($link);

    throw $e;
}

mysqli_close($link);
