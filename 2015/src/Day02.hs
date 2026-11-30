module Day02 where

import Data.List.Split (splitOn)

data Shape = Box Int Int Int deriving Show

path :: FilePath
path = "inputs/day02.txt"

testPath :: FilePath
testPath = "test/day02.txt"

day02 :: IO ()
day02 = do
  inputLines <- readFile path

  putStrLn (show (part1 (parseInput inputLines)))
  putStrLn (show (part2 (parseInput inputLines)))
  putStrLn "Done"


part1 :: [Shape] -> Int
part1 shapes = sum( map wrapping (shapes))

part2 :: [Shape] -> Int
part2 shapes = sum (map ribbon (shapes))


parseInput :: String -> [Shape]
parseInput []       = []
parseInput ['\n']   = []
parseInput xs       = [interpretInput (map read (splitOn "x" xss))] ++ parseInput (drop (length xss + 1) xs)
  where
    xss = splitLine xs

    interpretInput :: [Int] -> Shape
    interpretInput (x:y:z:[]) = Box x y z
    interpretInput _ = error "Unexpected input"

splitLine :: String -> String
splitLine []                 = []
splitLine (x:xs) | x == '\n' = []
                 | otherwise = x : splitLine xs

wrapping :: Shape -> Int
wrapping (Box x y z) = 2*x*y + 2*x*z + 2*y*z + smallest x y z
  where
    smallest x y z = minimum [(x*y), (x*z), (y*z)]

ribbon :: Shape -> Int
ribbon (Box x y z) = 2 * minimum [(x + y), (x+z), (y+z)] + x * y * z
