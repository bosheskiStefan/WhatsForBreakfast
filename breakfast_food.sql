-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 30, 2025 at 06:33 PM
-- Server version: 5.7.24
-- PHP Version: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `breakfast_food`
--

-- --------------------------------------------------------

--
-- Table structure for table `ingredients`
--

CREATE TABLE `ingredients` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `ingredients`
--

INSERT INTO `ingredients` (`id`, `name`) VALUES
(48, 'Almonds'),
(29, 'Avocado'),
(31, 'Bacon'),
(3, 'Baking powder'),
(11, 'Baking soda'),
(9, 'Bananas'),
(19, 'Bell peppers'),
(8, 'Berries'),
(34, 'Black beans'),
(17, 'Black pepper'),
(13, 'Bread'),
(7, 'Butter'),
(12, 'Buttermilk'),
(18, 'Cheddar cheese'),
(47, 'Chia seeds'),
(10, 'Chocolate chips'),
(35, 'Cilantro'),
(14, 'Cinnamon'),
(16, 'Cream cheese'),
(38, 'Cumin'),
(5, 'Eggs'),
(25, 'Feta cheese'),
(1, 'Flour'),
(37, 'Garlic'),
(23, 'Green peppers'),
(22, 'Ham'),
(43, 'Heavy cream'),
(46, 'Honey'),
(49, 'Lemon juice'),
(6, 'Milk'),
(32, 'Muffins'),
(21, 'Mushrooms'),
(33, 'Nutmeg'),
(44, 'Oats'),
(41, 'Oil'),
(20, 'Onion'),
(39, 'Paprika'),
(42, 'Pie crust'),
(40, 'Potatoes'),
(4, 'Salt'),
(28, 'Sausage'),
(30, 'Sour cream'),
(24, 'Spinach'),
(2, 'Sugar'),
(26, 'Swiss cheese'),
(36, 'Tomatoes'),
(27, 'Tortillas'),
(15, 'Vanilla extract'),
(45, 'Yogurt');

-- --------------------------------------------------------

--
-- Table structure for table `recipes`
--

CREATE TABLE `recipes` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `instructions` text,
  `servings` int(11) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `recipes`
--

INSERT INTO `recipes` (`id`, `name`, `instructions`, `servings`) VALUES
(1, 'Classic Pancakes', '1. Mix 2 cups flour, 2 tbsp sugar, 2 tsp baking powder, 1 tsp salt.\n2. In another bowl, whisk 2 eggs, 1¾ cups milk, ¼ cup melted butter.\n3. Combine wet and dry ingredients.\n4. Cook on medium heat until bubbles form, then flip.', 4),
(2, 'Berry Pancakes', '1. Mix 2 cups flour, 2 tbsp sugar, 2 tsp baking powder, 1 tsp salt.\n2. In another bowl, whisk 2 eggs, 1¾ cups milk, ¼ cup melted butter.\n3. Combine wet and dry ingredients.\n4. Cook on medium heat until bubbles form, then flip.\n5. Gently fold in 1 cup fresh berries.\n6. Cook on griddle until golden brown.', 4),
(3, 'Banana Pancakes', '1. Mix 2 cups flour, 2 tbsp sugar, 2 tsp baking powder, 1 tsp salt.\n2. In another bowl, whisk 2 eggs, 1¾ cups milk, ¼ cup melted butter.\n3. Combine wet and dry ingredients.\n4. Cook on medium heat until bubbles form, then flip.\n5. Mash 2 ripe bananas.\n6. Add to pancake batter.\n7. Cook until golden brown on both sides.', 4),
(4, 'Chocolate Chip Pancakes', '1. Mix 2 cups flour, 2 tbsp sugar, 2 tsp baking powder, 1 tsp salt.\n2. In another bowl, whisk 2 eggs, 1¾ cups milk, ¼ cup melted butter.\n3. Combine wet and dry ingredients.\n4. Cook on medium heat until bubbles form, then flip.\n5. Stir in ½ cup chocolate chips.\n6. Cook on buttered griddle.', 4),
(5, 'Buttermilk Pancakes', '1. Mix 2 cups flour, 2 tbsp sugar, 2 tsp baking powder, 1 tsp salt.\n2. In another bowl, whisk 2 eggs, 1¾ cups buttermilk, ¼ cup melted butter.\n3. Combine wet and dry ingredients.\n4. Cook on medium heat until bubbles form, then flip.\n5. Add ½ tsp baking soda.\n6. Cook until fluffy and golden.', 4),
(6, 'French Toast', '1. Whisk 4 eggs, 1 cup milk, 1 tsp cinnamon, 1 tsp vanilla.\n2. Dip 8 slices of bread in mixture.\n3. Cook on buttered griddle until golden.', 4),
(7, 'Stuffed French Toast', '1. Make cream cheese filling: 8 oz cream cheese, ¼ cup sugar, 1 tsp lemon zest.\n2. Spread between two slices of bread.\n3. Whisk 4 eggs, 1 cup milk, 1 tsp cinnamon, 1 tsp vanilla.\n4. Dip in egg mixture and cook.', 4),
(8, 'Cinnamon French Toast', '1. Whisk 4 eggs, 1 cup milk, 2 tsp cinnamon, 1 tsp vanilla.\n2. Dip 8 slices of bread in mixture.\n3. Cook on buttered griddle until golden.\n4. Sprinkle with cinnamon sugar after cooking.', 4),
(9, 'Scrambled Eggs', '1. Whisk 6 eggs with 2 tbsp milk, salt and pepper.\n2. Melt 2 tbsp butter in pan.\n3. Cook eggs over medium heat, stirring constantly.', 3),
(10, 'Cheesy Scrambled Eggs', '1. Whisk 6 eggs with 2 tbsp milk, salt and pepper.\n2. Melt 2 tbsp butter in pan.\n3. Cook eggs over medium heat, stirring constantly.\n4. When almost done, stir in ½ cup shredded cheddar cheese.', 3),
(11, 'Vegetable Scrambled Eggs', '1. Sauté ½ cup diced vegetables (peppers, onions, mushrooms).\n2. Add beaten eggs and scramble together.\n3. Melt 2 tbsp butter in pan.\n4. Cook eggs over medium heat, stirring constantly.', 3),
(12, 'Western Omelette', '1. Sauté ham, onions, bell peppers.\n2. Pour beaten eggs over.\n3. When set, add cheese and fold.', 2),
(13, 'Denver Omelette', '1. Sauté diced ham, onions, green peppers.\n2. Pour beaten eggs over.\n3. Top with cheese before folding.', 2),
(14, 'Spinach and Feta Omelette', '1. Sauté spinach until wilted.\n2. Add to beaten eggs with crumbled feta.\n3. Cook until set and fold.', 2),
(15, 'Mushroom Swiss Omelette', '1. Sauté sliced mushrooms.\n2. Add to eggs with Swiss cheese.\n3. Cook and fold.', 2),
(16, 'Breakfast Burritos', '1. Scramble eggs with sausage or bacon.\n2. Warm tortillas.\n3. Fill with eggs, cheese, avocado.', 4),
(17, 'Breakfast Quesadillas', '1. Scramble eggs with sausage.\n2. Place between tortillas with cheese.\n3. Cook until crispy and cheese melts.', 2),
(18, 'Eggs Benedict', '1. Poach 4 eggs.\n2. Toast 4 muffins.\n3. Top with bacon, poached egg.', 4),
(19, 'Eggs Florentine', '1. Sauté spinach with garlic.\n2. Place on muffins.\n3. Top with poached eggs.', 4),
(20, 'Huevos Rancheros', '1. Warm tortillas.\n2. Fry eggs sunny-side up.\n3. Serve on tortillas with beans, avocado.', 2),
(21, 'Shakshuka', '1. Sauté onions, peppers, garlic.\n2. Add canned tomatoes and spices.\n3. Make wells, crack eggs into them.\n4. Cover and cook until eggs are set.', 4),
(22, 'Frittata', '1. Sauté vegetables of choice.\n2. Pour beaten eggs over.\n3. Cook on stove-top, then finish under broiler.', 4),
(23, 'Quiche Lorraine', '1. Prepare pie crust in pan.\n2. Layer cooked bacon and cheese.\n3. Pour egg and cream mixture over.\n4. Bake at 375°F for 35-40 minutes.', 6),
(24, 'Breakfast Casserole', '1. Layer bread cubes, cooked sausage, cheese in baking dish.\n2. Pour egg mixture over.\n3. Refrigerate overnight.\n4. Bake at 350°F for 45 minutes.', 8),
(25, 'Overnight Oats', '1. Mix ½ cup oats, ½ cup milk, 2 tbsp yogurt, sweetener.\n2. Add fruits/nuts.\n3. Refrigerate overnight.', 1),
(26, 'Granola', '1. Mix 3 cups oats, 1 cup nuts, ½ cup honey, ⅓ cup oil.\n2. Spread on baking sheet.\n3. Bake at 300°F for 30 minutes, stirring occasionally.', 8),
(27, 'Yogurt Parfait', '1. Layer yogurt, oats, fruit in glass.\n2. Repeat layers.\n3. Drizzle with honey.', 1),
(28, 'Smoothie Bowl', '1. Blend berries with yogurt until thick.\n2. Pour into bowl.\n3. Top with nuts, seeds, fruit.', 1),
(29, 'Avocado Toast', '1. Toast bread slices.\n2. Mash avocado with lemon juice, salt, pepper.\n3. Spread on toast.\n4. Add optional toppings: eggs, tomato.', 2);

-- --------------------------------------------------------

--
-- Table structure for table `recipe_ingredients`
--

CREATE TABLE `recipe_ingredients` (
  `recipe_id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `recipe_ingredients`
--

INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(5, 2),
(7, 2),
(8, 2),
(1, 3),
(2, 3),
(3, 3),
(4, 3),
(5, 3),
(1, 4),
(2, 4),
(3, 4),
(4, 4),
(5, 4),
(9, 4),
(10, 4),
(11, 4),
(12, 4),
(13, 4),
(14, 4),
(15, 4),
(16, 4),
(18, 4),
(19, 4),
(20, 4),
(21, 4),
(22, 4),
(23, 4),
(24, 4),
(29, 4),
(1, 5),
(2, 5),
(3, 5),
(4, 5),
(5, 5),
(6, 5),
(7, 5),
(8, 5),
(9, 5),
(10, 5),
(11, 5),
(12, 5),
(13, 5),
(14, 5),
(15, 5),
(16, 5),
(17, 5),
(18, 5),
(19, 5),
(20, 5),
(21, 5),
(22, 5),
(23, 5),
(24, 5),
(1, 6),
(2, 6),
(3, 6),
(4, 6),
(6, 6),
(7, 6),
(8, 6),
(9, 6),
(10, 6),
(11, 6),
(22, 6),
(24, 6),
(25, 6),
(1, 7),
(2, 7),
(3, 7),
(4, 7),
(5, 7),
(6, 7),
(7, 7),
(8, 7),
(9, 7),
(10, 7),
(11, 7),
(12, 7),
(13, 7),
(14, 7),
(15, 7),
(18, 7),
(19, 7),
(2, 8),
(25, 8),
(26, 8),
(27, 8),
(28, 8),
(3, 9),
(26, 9),
(28, 9),
(4, 10),
(5, 11),
(5, 12),
(6, 13),
(7, 13),
(8, 13),
(24, 13),
(29, 13),
(6, 14),
(8, 14),
(26, 14),
(6, 15),
(7, 16),
(9, 17),
(10, 17),
(11, 17),
(12, 17),
(14, 17),
(15, 17),
(16, 17),
(22, 17),
(24, 17),
(29, 17),
(10, 18),
(12, 18),
(13, 18),
(16, 18),
(17, 18),
(20, 18),
(22, 18),
(24, 18),
(11, 19),
(12, 19),
(21, 19),
(22, 19),
(11, 20),
(12, 20),
(13, 20),
(14, 20),
(15, 20),
(21, 20),
(22, 20),
(23, 20),
(11, 21),
(15, 21),
(12, 22),
(13, 22),
(13, 23),
(14, 24),
(19, 24),
(14, 25),
(15, 26),
(23, 26),
(16, 27),
(17, 27),
(20, 27),
(16, 28),
(17, 28),
(24, 28),
(16, 29),
(20, 29),
(29, 29),
(17, 30),
(18, 31),
(23, 31),
(18, 32),
(19, 32),
(19, 33),
(23, 33),
(20, 34),
(20, 35),
(21, 35),
(21, 36),
(21, 37),
(21, 38),
(18, 39),
(21, 39),
(22, 40),
(22, 41),
(26, 41),
(23, 42),
(23, 43),
(25, 44),
(26, 44),
(27, 44),
(28, 44),
(25, 45),
(27, 45),
(28, 45),
(25, 46),
(26, 46),
(27, 46),
(28, 46),
(25, 47),
(28, 47),
(26, 48),
(18, 49),
(19, 49),
(29, 49);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `recipes`
--
ALTER TABLE `recipes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recipe_ingredients`
--
ALTER TABLE `recipe_ingredients`
  ADD PRIMARY KEY (`recipe_id`,`ingredient_id`),
  ADD KEY `ingredient_id` (`ingredient_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ingredients`
--
ALTER TABLE `ingredients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `recipes`
--
ALTER TABLE `recipes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `recipe_ingredients`
--
ALTER TABLE `recipe_ingredients`
  ADD CONSTRAINT `recipe_ingredients_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `recipe_ingredients_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
