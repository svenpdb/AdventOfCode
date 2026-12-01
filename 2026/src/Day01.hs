module Day01 (day01) where

import Data.List

testPath :: FilePath
testPath = "test/day01.txt"

path :: FilePath
path = "inputs/day01.txt"

day01 :: IO ()
day01 = do
  inputLines <- readFile path
  putStrLn (show (part1 (parseInput inputLines)))
  putStrLn (show (part2 (parseInput inputLines)))

parseInput :: String -> [Int]
parseInput []         = []
parseInput (a:b:c:_:xs) = [read (a:b:c:[])] ++ parseInput xs

part1 :: [Int] -> Int
part1 input = calcResult (take 3 (reverse( sort (countOccurence input))))

countOccurence :: [Int] -> [(Int, Int)]
countOccurence []       = []
countOccurence (x:xs) = [(n, x)] ++ countOccurence (filter (/= x) xs)
  where n = (length (filter (== x) xs)) + 1


calcResult :: [(Int, Int)] -> Int
calcResult occs = product (map snd occs)

part2 :: [Int] -> Int
part2 input = calcResult (take 3 ( sort (countOccurence input)))
