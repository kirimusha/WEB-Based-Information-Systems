<?php

require "db.php";

checkRequest("POST");

$id = positiveInt($_POST["id"] ?? "");

$query = "DELETE FROM terms WHERE id = ?";

$pquery = mysqli_prepare($link, $query);

mysqli_stmt_bind_param($pquery, "i", $id);

mysqli_stmt_execute($pquery);

if (mysqli_stmt_affected_rows($pquery) > 0) {
    echo json_encode(array("success" => true));
} else {
    http_response_code(404);
    echo json_encode(array("error" => "Term not found"));
}

mysqli_stmt_close($pquery);
mysqli_close($link);
