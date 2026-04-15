document.addEventListener('DOMContentLoaded', function() {
    const ingredientsContainer = document.getElementById('ingredients-container');
    const selectedList = document.getElementById('selected-list');
    const selectedCount = document.getElementById('selected-count');
    const searchBtn = document.getElementById('search-btn');
    const clearBtn = document.getElementById('clear-btn');
    const recipesContainer = document.getElementById('recipes-container');
    const ingredientSearch = document.getElementById('ingredient-search');
    
    let selectedIngredients = new Set();
    let allIngredients = [];
    
    initializeIngredients();
    
    searchBtn.addEventListener('click', searchRecipes);
    clearBtn.addEventListener('click', clearSelection);
    ingredientSearch.addEventListener('input', filterIngredients);
    
    function initializeIngredients() {
        const ingredientItems = document.querySelectorAll('.ingredient-item');
        allIngredients = Array.from(ingredientItems);
        
        allIngredients.forEach(item => {
            item.addEventListener('click', toggleIngredient);
        });
    }
    
    function toggleIngredient(event) {
        const ingredient = event.currentTarget;
        const ingredientId = ingredient.dataset.id;
        const ingredientName = ingredient.textContent;
        
        if (selectedIngredients.has(ingredientId)) {
            selectedIngredients.delete(ingredientId);
            ingredient.classList.remove('selected');
            removeSelectedTag(ingredientId);
        } else {
            selectedIngredients.add(ingredientId);
            ingredient.classList.add('selected');
            addSelectedTag(ingredientId, ingredientName);
        }
        
        updateSelectedCount();
    }
    
    function addSelectedTag(id, name) {
        const tag = document.createElement('div');
        tag.className = 'selected-tag';
        tag.dataset.id = id;
        tag.innerHTML = `
            ${name}
            <span class="remove" onclick="removeIngredient(${id})">×</span>
        `;
        selectedList.appendChild(tag);
    }
    
    function removeSelectedTag(id) {
        const tag = document.querySelector(`.selected-tag[data-id="${id}"]`);
        if (tag) {
            tag.remove();
        }
    }
    
    window.removeIngredient = function(id) {
        selectedIngredients.delete(id.toString());
        
        const ingredientItem = document.querySelector(`.ingredient-item[data-id="${id}"]`);
        if (ingredientItem) {
            ingredientItem.classList.remove('selected');
        }
        
        removeSelectedTag(id);
        updateSelectedCount();
    };
    
    function updateSelectedCount() {
        selectedCount.textContent = selectedIngredients.size;
        
        searchBtn.disabled = selectedIngredients.size === 0;
        searchBtn.style.opacity = selectedIngredients.size === 0 ? '0.6' : '1';
    }
    
    function clearSelection() {
        selectedIngredients.clear();
        
        document.querySelectorAll('.ingredient-item.selected').forEach(item => {
            item.classList.remove('selected');
        });
        
        selectedList.innerHTML = '';
        
        recipesContainer.innerHTML = `
            <div class="no-selection">
                <div class="placeholder-icon">🍳</div>
                <h3>Select ingredients to find recipes</h3>
                <p>Choose ingredients from the left panel and click "Find Recipes"</p>
            </div>
        `;
        
        updateSelectedCount();
        ingredientSearch.value = '';
        filterIngredients();
    }
    
    function filterIngredients() {
        const searchTerm = ingredientSearch.value.toLowerCase();
        
        allIngredients.forEach(item => {
            const name = item.textContent.toLowerCase();
            if (name.includes(searchTerm)) {
                item.style.display = 'block';
            } else {
                item.style.display = 'none';
            }
        });
    }
    
    async function searchRecipes() {
        if (selectedIngredients.size === 0) return;
        
        recipesContainer.innerHTML = `
            <div class="loading">
                <div class="placeholder-icon">⏳</div>
                <h3>Searching for recipes...</h3>
                <p>Finding recipes with your selected ingredients</p>
            </div>
        `;
        
        try {
            const response = await fetch('search.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: `ingredients=${Array.from(selectedIngredients).join(',')}`
            });
            
            if (!response.ok) {
                throw new Error('Network response was not ok');
            }
            
            const recipes = await response.json();
            displayRecipes(recipes);
            
        } catch (error) {
            console.error('Error:', error);
            recipesContainer.innerHTML = `
                <div class="no-results">
                    <div class="placeholder-icon">❌</div>
                    <h3>Error loading recipes</h3>
                    <p>Please try again later</p>
                </div>
            `;
        }
    }
    
    function displayRecipes(recipes) {
        if (recipes.length === 0) {
            recipesContainer.innerHTML = `
                <div class="no-results">
                    <div class="placeholder-icon">🔍</div>
                    <h3>No recipes found</h3>
                    <p>Try selecting different ingredients</p>
                </div>
            `;
            return;
        }
        
        const recipesHTML = recipes.map(recipe => `
            <div class="recipe-card" onclick="window.location.href='recipe.php?id=${recipe.id}'">
                <div class="recipe-card-content">
                    <h3>${recipe.name}</h3>
                    <p>${recipe.instructions.substring(0, 100)}...</p>
                    <div class="matched-ingredients">
                        ${recipe.matched_ingredients.map(ing => 
                            `<span>${ing}</span>`
                        ).join('')}
                    </div>
                    <div class="recipe-info">
                        <span>Serves: ${recipe.servings}</span>
                        <span>${recipe.ingredient_count} ingredients</span>
                    </div>
                </div>
            </div>
        `).join('');
        
        recipesContainer.innerHTML = `
            <div class="recipes-header">
                <h3>Found ${recipes.length} recipe${recipes.length !== 1 ? 's' : ''}</h3>
            </div>
            <div class="recipes-grid">
                ${recipesHTML}
            </div>
        `;
    }
    
    updateSelectedCount();
});