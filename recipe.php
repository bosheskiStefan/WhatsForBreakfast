<?php
require_once 'config.php';

$recipe_id = isset($_GET['id']) ? intval($_GET['id']) : 0;

$stmt = $pdo->prepare("
    SELECT r.*, 
           GROUP_CONCAT(DISTINCT i.name ORDER BY i.name SEPARATOR ', ') as ingredients_list
    FROM recipes r
    LEFT JOIN recipe_ingredients ri ON r.id = ri.recipe_id
    LEFT JOIN ingredients i ON ri.ingredient_id = i.id
    WHERE r.id = ?
    GROUP BY r.id, r.name, r.instructions, r.servings
");
$stmt->execute([$recipe_id]);
$recipe = $stmt->fetch();

if (!$recipe) {
    header('Location: index.php');
    exit;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($recipe['name']) ?> - Breakfast Recipe Finder</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .recipe-detail {
            max-width: 800px;
            margin: 0 auto;
            padding: 30px;
        }
        
        .recipe-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #f59e0b;
        }
        
        .recipe-header h1 {
            color: #92400e;
            margin-bottom: 10px;
        }
        
        .recipe-meta {
            display: flex;
            justify-content: center;
            gap: 20px;
            color: #78350f;
            margin-top: 15px;
        }
        
        .recipe-section {
            margin-bottom: 30px;
            background: #fefce8;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(245, 158, 11, 0.1);
            border: 1px solid #fef3c7;
        }
        
        .recipe-section h2 {
            color: #92400e;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 1px solid #fde68a;
        }
        
        .ingredients-list {
            list-style: none;
            padding: 0;
        }
        
        .ingredients-list li {
            padding: 8px 0;
            border-bottom: 1px solid #fef3c7;
            display: flex;
            align-items: center;
            color: #78350f;
        }
        
        .ingredients-list li:before {
            content: '🥄';
            margin-right: 10px;
        }
        
        .instructions {
            white-space: pre-line;
            line-height: 1.6;
            font-size: 1.1rem;
            color: #451a03;
        }
        
        .back-btn {
            display: inline-block;
            padding: 12px 25px;
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 16px;
        }
        
        .back-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(245, 158, 11, 0.3);
            background: linear-gradient(135deg, #d97706 0%, #b45309 100%);
        }
        
        .actions-bar {
            text-align: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #fde68a;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>Breakfast Recipe Finder</h1>
            <p class="subtitle">Delicious breakfast recipes at your fingertips</p>
        </header>

        <div class="recipe-detail">
            <div class="recipe-header">
                <h1><?= htmlspecialchars($recipe['name']) ?></h1>
                <div class="recipe-meta">
                    <span>Serves: <?= $recipe['servings'] ?> people</span>
                    <span>Ingredients: <?= substr_count($recipe['ingredients_list'], ',') + 1 ?></span>
                </div>
            </div>

            <div class="recipe-section">
                <h2>🥑 Ingredients</h2>
                <ul class="ingredients-list">
                    <?php 
                    $ingredients = explode(', ', $recipe['ingredients_list']);
                    foreach ($ingredients as $ingredient): 
                    ?>
                        <li><?= htmlspecialchars(trim($ingredient)) ?></li>
                    <?php endforeach; ?>
                </ul>
            </div>

            <div class="recipe-section">
                <h2>👨‍🍳 Instructions</h2>
                <div class="instructions"><?= htmlspecialchars($recipe['instructions']) ?></div>
            </div>

            <div class="actions-bar">
                <a href="index.php" class="back-btn">← Back to Recipe Finder</a>
            </div>
        </div>
    </div>
</body>
</html>