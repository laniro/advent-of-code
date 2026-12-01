import Data.List (sort)

main :: IO ()
main = do
    x <- readFile "input.txt"
    print $ part2 $ lines x

part1 :: [String] -> Int
part1 x = winners $ result x

part2 :: [String] -> Int
part2 x = winners $ reverse $ result x

count :: Eq a => a -> [a] -> Int
count x xs = length $ filter (== x) xs

rmdups :: Eq a => [a] -> [a]
rmdups [] = []
rmdups (x:xs) = x : filter (/= x) (rmdups xs)

result :: Ord a => [a] -> [(Int,a)]
result [] = []
result xs = reverse $ sort [ (count x xs,x) | x <- rmdups xs ]

winners :: [(Int,String)] -> Int
winners [] = 0
winners (a:b:c:xs) = (read (snd a) :: Int) * (read (snd b) :: Int) * (read (snd c) :: Int)