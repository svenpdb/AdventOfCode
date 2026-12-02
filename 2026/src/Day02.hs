module Day02 (day02) where

data Colour = R | O | Y | G | B | V deriving Show

testPath :: FilePath
testPath = "test/day02.txt"

path :: FilePath
path = "inputs/day02.txt"

toColour :: Char -> Colour
toColour c | c == 'r' = R
           | c == 'o' = O
           | c == 'y' = Y
           | c == 'g' = G
           | c == 'b' = B
           | c == 'v' = V

day02 :: IO ()
day02 = do
  inputLines <- readFile path
  putStrLn "Done"
  putStrLn (show (part1 (R:(parseInput inputLines))))
  putStrLn (show (part2 (parseInput inputLines)))

parseInput :: [Char] -> [Colour]
parseInput [] = []
parseInput (x:xs) | x == '\n' = []
                  | otherwise = toColour x : parseInput xs

part1 :: [Colour] -> Int
part1 xs = sum [cmin b a |(a,b) <- zip xs (drop 1 xs)]

cmin :: Colour -> Colour -> Int
cmin c d = add6 (mod (cToInt c - cToInt d) 6)

add6 :: Int -> Int
add6 n | n == 0 = 6
       | otherwise = n


cToInt :: Colour -> Int
cToInt R = 0
cToInt O = 1
cToInt Y = 2
cToInt G = 3
cToInt B = 4
cToInt V = 5

-- There is no Y in the input
part2 :: [Colour] -> Int
part2 input = (length input ) * 6 - 5

getFreqs :: [Char] -> [(Char, Int)]
getFreqs [] = []
getFreqs (x:xs) = [(x, n)] ++ getFreqs (filter (/= x) xs) 
  where
    getOccs :: Char -> [Char] -> Int
    getOccs c cs = length( filter (==c) cs)
    n = getOccs x xs


