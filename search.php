<?php
require_once 'config.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['ingredients'])) {
    $ingredient_ids = explode(',', $_POST['ingredients']);
    $placeholders = implode(',', array_fill(0, count($ingredient_ids), '?'));
    $sql = "SELECT r.id, r.name, r.instructions, r.servings,
                   COUNT(DISTINCT ri.ingredient_id) as ingredient_count,
                   GROUP_CONCAT(DISTINCT i.name SEPARATOR '|') as matched_ingredients
            FROM recipes r
            INNER JOIN recipe_ingredients ri ON r.id = ri.recipe_id
            INNER JOIN ingredients i ON ri.ingredient_id = i.id
            WHERE ri.ingredient_id IN ($placeholders)
            GROUP BY r.id, r.name, r.instructions, r.servings
            HAVING COUNT(DISTINCT ri.ingredient_id) = ?
            ORDER BY ingredient_count DESC, r.name";
    $stmt = $pdo->prepare($sql);
    $params = array_merge($ingredient_ids, [count($ingredient_ids)]);
    $stmt->execute($params);
    $recipes = $stmt->fetchAll();
    foreach ($recipes as &$recipe) {
        $recipe['matched_ingredients'] = explode('|', $recipe['matched_ingredients']);
    }
    
    header('Content-Type: application/json');
    echo json_encode($recipes);
    exit;
}
header('Content-Type: application/json');
echo json_encode([]);
?>