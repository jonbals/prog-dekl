-- sposób rekurencyjny
lista_wiekszy_o1 :: [Int] -> [Int]
lista_wiekszy_o1 [] = []
lista_wiekszy_o1 (x : xs) = (x + 1) : lista_wiekszy_o1 xs

-- sposób rekurencyjny
suma_listy :: [Int] -> Int
suma_listy [x] = x
suma_listy (x : xs) = x + suma_listy xs

-- sposób rekurencyjny
iloczyn_listy :: [Int] -> Int
iloczyn_listy [x] = x
iloczyn_listy (x : xs) = x * iloczyn_listy xs

-- sposób rekruencyjny
szescian_lista :: [Int] -> [Int]
szescian_lista [] = []
szescian_lista (x : xs) = (x^3) : szescian_lista xs

-- sposób przy pomocy funkcji map
szescian_lista_map :: [Int] -> [Int]
szescian_lista_map xs = map f xs where f x = x^3

-- sposób przy pomocy funkcji map
lista_wieksza_o2 :: [Int] -> [Int]
lista_wieksza_o2 xs = map f xs where f x = x+2


-- tworzenie listy za pomocą wyrażeń z kwalifikatorami (list comprehensions)

-- [2*x | x <- [1..5]]
-- [2, 4, 6, 8, 10]

-- [y `mod` 3 | y <- [5..10]]
-- [2, 0, 1, 2, 0, 1]

-- [a*b | (a,b) <- [(1,2), (2,3), (3,4)]]
-- [2, 6, 12]

-- [(x,y) | x <- [1,2], y <- [3,4]]
-- [(1,3), (1,4), (2,3), (2,4)]
 
-- [x | x <- [1..12], y <- [1..12], x*y == 12]
-- [1, 2, 3, 4, 6, 12]

-- [x | x <- [-5, 2, 3, -2], x > 0]
-- [2, 3]

-- [x + y | x <- [3..5], y <- [1..x]]
-- [4, 5, 6, 5, 6, 7, 8, 6, 7, 8, 9, 10]

-- [x * y | x <- [1..3], y <- [1..x]]
-- [1, 2, 4, 3, 6, 9]

-- [(x,y) | x <- [3..5], y <- [1..x]]
-- [(3,1), (3,2), (3,3), (4,1), (4,2), (4,3), (4,4), (5,1), (5,2), (5,3), (5,4), (5,5)]


-- sposób przy pomocy definicji z kwalifikatorem
kwadrat_lista :: [Int] -> [Int]
kwadrat_lista xs = [x*x | x <- xs]

-- sposób przy pomocy definicji z kwalifikatorem
lista_wieksza_o1_kwal :: [Int] -> [Int]
lista_wieksza_o1_kwal xs = [x+1 | x <- xs]

-- sposób przy pomocy definicji z kwalifikatorem
lista_razy4 :: [Int] -> [Int]
lista_razy4 xs = [x*4 | x <- xs]

-- przy pomocy innych funkcji
usun_ostatni :: [Int] -> [Int]
usun_ostatni xs = take (length xs - 1) xs