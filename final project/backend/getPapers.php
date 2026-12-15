<?php

require "db.php";
checkRequest("GET");
$query = "SELECT id, title, authors, year, doi FROM papers ORDER BY title";
$result = mysqli_query($link, $query);
$papers = array();

while ($row = mysqli_fetch_assoc($result)) {
    $papers[] = $row;
}

echo json_encode($papers);

mysqli_close($link);
