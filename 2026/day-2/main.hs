import Data.List (sort)

main :: IO ()
main = do
    x <- readFile "input.txt"
    print $ solve 0 (sort (map char2colour x))
    -- dont sort for part 1, sort for part 2

repeating :: [Colour]
repeating = map char2colour "roygbv"

solve :: Int -> [Colour] -> Int
solve _ [] = 0
solve c (x:xs) = n + solve (index x) xs 
    where n = (index x - c - 1) `mod` 6 + 1

index :: Colour -> Int
index x | x == Red = 0
        | x == Orange = 1
        | x == Yellow = 2
        | x == Green = 3
        | x == Blue = 4
        | x == Violet = 5

data Colour = Red | Violet | Blue | Green | Yellow | Orange
    deriving (Read, Show, Enum, Eq, Ord)

char2colour :: Char -> Colour
char2colour 'r' = Red
char2colour 'o' = Orange
char2colour 'y' = Yellow
char2colour 'g' = Green
char2colour 'b' = Blue
char2colour 'v' = Violet