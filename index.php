<?php
require_once 'config.php';
$stmt = $pdo->query("SELECT id, name FROM ingredients ORDER BY name");
$ingredients = $stmt->fetchAll();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Whats For Breakfast?</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>What's For Breakfast?</h1>
            <p class="subtitle">Select ingredients you have to find matching recipes</p>
        </header>

        <div class="content">
            <div class="ingredients-section">
                <h2 class="section-title">Select Ingredients</h2>
                
                <div class="search-box">
                    <input type="text" id="ingredient-search" placeholder="Search ingredients...">
                </div>
                
                <div class="ingredients-grid" id="ingredients-container">
                    <?php foreach($ingredients as $ingredient): ?>
                        <div class="ingredient-item" data-id="<?= $ingredient['id'] ?>">
                            <?= htmlspecialchars($ingredient['name']) ?>
                        </div>
                    <?php endforeach; ?>
                </div>
                
                <div class="selected-ingredients">
                    <h3>Selected Ingredients (<span id="selected-count">0</span>)</h3>
                    <div id="selected-list"></div>
                </div>
                
                <div class="actions">
                    <button id="search-btn" class="btn-primary">Find Recipes</button>
                    <button id="clear-btn" class="btn-secondary">Clear All</button>
                </div>
            </div>

            <div class="recipes-section">
                <h2 class="section-title">Matching Recipes</h2>
                <div id="recipes-container">
                    <div class="no-selection">
                        <div class="placeholder-icon">🍳</div>
                        <h3>Select ingredients to find recipes</h3>
                        <p>Choose ingredients from the left panel and click "Find Recipes"</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="script.js"></script>
</body>
</html>