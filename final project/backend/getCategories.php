<?php

require "db.php";
checkRequest("GET");
$query = "SELECT id, name FROM categories ORDER BY name";
$result = mysqli_query($link, $query);
$categories = array();

while ($row = mysqli_fetch_assoc($result)) {
    $categories[] = $row;
}

echo json_encode($categories);

mysqli_close($link);
