<?php

require "db.php";

checkRequest("GET");

$search = $_GET["search"] ?? "";
$category = empty($_GET["category"]) ? 0 : positiveInt($_GET["category"]);
$paper = empty($_GET["paper"]) ? 0 : positiveInt($_GET["paper"]);

$search = "%" . $search . "%";

$query = "SELECT t.id, t.term, t.translation, t.definition,
                 c.name AS category,
                 p.id AS paper_id, p.title,
                 o.context, o.page
          FROM terms t
          JOIN categories c ON t.category_id = c.id
          LEFT JOIN occurrences o ON o.term_id = t.id
          LEFT JOIN papers p ON o.paper_id = p.id
          WHERE (t.term LIKE ? OR t.translation LIKE ?)
            AND (? = 0 OR c.id = ?)
            AND (? = 0 OR p.id = ?)
          ORDER BY t.term, p.title, o.id";

$pquery = mysqli_prepare($link, $query);

mysqli_stmt_bind_param($pquery, "ssiiii",
    $search, $search,
    $category, $category,
    $paper, $paper);

mysqli_stmt_execute($pquery);

$result = mysqli_stmt_get_result($pquery);

$terms = array();

while ($row = mysqli_fetch_assoc($result)) {

    $id = $row["id"];

    if (!isset($terms[$id])) {

        $terms[$id] = array(
            "id" => $id,
            "term" => $row["term"],
            "translation" => $row["translation"],
            "definition" => $row["definition"],
            "category" => $row["category"],
            "occurrences" => array()
        );
    }

    if ($row["paper_id"] !== null) {

        $terms[$id]["occurrences"][] = array(
            "paper_id" => $row["paper_id"],
            "title" => $row["title"],
            "context" => $row["context"],
            "page" => $row["page"]
        );
    }
}

echo json_encode(array_values($terms));

mysqli_stmt_close($pquery);

mysqli_close($link);
