main :: IO()
main = do
    x <- readFile "input.txt"
    let y = part2 $ lines x
    print $ y
    print $ length y

type Point = (Int, Int)
type Grid = [String]

part1 g = filter (==True) (testSizes g (sizes $ trees $ g))
part2 g = filter (==True) (testRotations g (allPoints $ g))

testRotations :: Grid -> [Point] -> [Bool]
testRotations _ [] = []
testRotations g (x:xs) = 
    [
        testRotation g x s r 
        | s <- [1..length g]
        , r <- [1..s]
    ] ++ (testRotations g xs)

allPoints :: Grid -> [Point]
allPoints g = [(x,y) | x <- [0..length g-1], y <- [0..length g-1]]

testRotation :: Grid -> Point -> Int -> Int -> Bool
testRotation g p s r
    |      x     + r >= length g
        || y     + r >= length g
        || x + s     >= length g
        || y + s - r < 0
        || y + s - r >= length g
        || y + s     >= length g
        || x + s - r < 0
        || x + s - r >= length g = False
    |      (g !! (y        )) !! (x     + r) == '#' -- top left 
        && (g !! (y     + r)) !! (x + s    ) == '#' -- top right
        && (g !! (y + s - r)) !! (x        ) == '#' -- bottom left
        && (g !! (y + s    )) !! (x + s - r) == '#' = True -- bottom right
    | otherwise = False
    where 
        x = fst p 
        y = snd p

-- testsizes for part 1
-- test all points and their sizes
testSizes :: Grid -> [(Point,Int)] -> [Bool]
testSizes _ [] = []
testSizes g (x:xs) = testSize g x : (testSizes g xs)

-- test a point and size
testSize :: Grid -> (Point,Int) -> Bool
testSize g (p,s) 
    | x + s >= length g = False
    | y + s >= length g = False
    | (g !! (y    )) !! (x    ) /= '#' = False
    | (g !! (y    )) !! (x + s) /= '#' = False
    | (g !! (y + s)) !! (x    ) /= '#' = False
    | (g !! (y + s)) !! (x + s) /= '#' = False
    | otherwise = True
    where 
        x = fst p 
        y = snd p


-- calculate sizes between all pairs of trees.
sizes :: [Point] -> [(Point,Int)]
sizes [] = []
sizes (x:xs) = [ (x, fst y - fst x) 
                | y <- xs, 
                  snd y == snd x, 
                  fst y - fst x > 0] ++ sizes xs

-- just trees, drop the '#' to just get coordinate
trees :: Grid -> [Point]
trees g = [snd x | x <- columns $ grid g, fst x=='#']
            -- drop snd to get [(Char,Point)]. Char is always '#' so we can drop

-- reorganise whole grid, flatten to a list of points on grid
columns :: [([(Char,Int)],Int)] -> [(Char,Point)]
columns g = concat $ map pairup g

-- reorganise a row to proper coordinate
pairup :: ([(Char,Int)],Int) -> [(Char,Point)]
pairup (xs,y) = [(c,(x,y)) | (c,x) <- xs]

-- Add x and y to individual characters. adds y to the whole row
grid :: Grid -> [([(Char, Int)], Int)]
grid g = zip (map (\r -> zip r [0..]) g) [0..]
