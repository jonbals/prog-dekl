-- przy pomocy if ... then ... else ...
implikacja_1 :: Bool -> Bool -> Bool
implikacja_1 x y = if x == True && y == False then False else True


-- przy pomocy strażników
implikacja_2 :: Bool -> Bool -> Bool
implikacja_2 x y
    | x == True && y == False   = False
    | otherwise                 = True


-- przy pomocy case ... of ...
implikacja_3 :: Bool -> Bool -> Bool
implikacja_3 x y = case (x, y) of
    (True, True)    -> True
    (True, False)   -> False
    (False, True)   -> True
    (False, False)  -> True


-- compare - funkcja porównująca 2 argumenty
compare :: Ord a => a -> a -> Ordering
compare a b
    | a > b     = GT
    | a == b    = EQ
    | otherwise = LT


pierwiastki :: Float -> Float -> Float -> String
pierwiastki a b c
    | delta > 0     = "2 pierwiastki"
    | delta == 0    = "1 pierwiastek"
    | otherwise     = "0 pierwiastkow"
    where delta = b*b - 4*a*c


first :: Num a => (a, a, a) -> a
first (x, y, z) = x

second :: Num a => (a, a, a) -> a
second (x, y, z) = y

third :: Num a => (a, a, a) -> a
third (x, y, z) = z


-- listy w haskell'u
--
--        (head [2, 3, 5] : [5, 6, [7, 8]]) !! 3 =
--      = (2 : [5, 6, [7, 8]]) !! 3 =
--      = ([2, 5, 6, [7, 8]]) !! 3 =
--      = [7, 8]
--
--        1 : (tail [2, 3, 7] ++ reverse [3, 4, 6]) =
--      = 1 : ([3, 7] ++ [6, 4, 3]) =
--      = 1 : [3, 7, 6, 4, 3] =
--      = [1, 3, 7, 6, 4, 3]

-- kwadrat_lista (definicja rekurencyjna)
kwadrat_lista :: Num a => [a] -> [a]
kwadrat_lista [] = []
kwadrat_lista (h : t) = (h * h) : (kwadrat_lista t)

-- lista_wieksza_o_1 (definicja rekurencyjna)
lista_wieksza_o_1 :: Num a => [a] -> [a]
lista_wieksza_o_1 [] = []
lista_wieksza_o_1 (h : t) = (h + 1) : (lista_wieksza_o_1 t)

-- lista_razy_5 (definicja rekurencyjna)
lista_razy_5 :: Num a => [a] -> [a]
lista_razy_5 [] = []
lista_razy_5 (h : t) = (h * 5) : (lista_razy_5 t)

-- lista_mniejsza_o_3 (definicja rekurencyjna)
lista_mniejsza_o_3 :: Num a => [a] -> [a]
lista_mniejsza_o_3 [] = []
lista_mniejsza_o_3 (h : t) = (h - 3) : (lista_mniejsza_o_3 t)