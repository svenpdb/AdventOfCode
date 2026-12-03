module Day03 (day03) where

import qualified Data.Set as Set

testPath :: FilePath
testPath = "test/day03.txt"

testPath2 :: FilePath
testPath2 = "test/day03_2.txt"
path :: FilePath
path = "inputs/day03.txt"

day03 :: IO ()
day03 = do
  inputLines <- readFile path
  putStrLn "Done"
  putStrLn (show (part1 (getSide inputLines) (parseInput inputLines)))
  putStrLn (show (part2 (getSide inputLines) (parseInput inputLines)))
  --
parseInput :: String -> Set.Set (Int, Int)
parseInput input = Set.fromList (go 0 0 input)
  where 
    go :: Int -> Int -> String -> [(Int, Int)]
    go _ _ []                 = []
    go x y (z:zs) | z == '\n' =         go 0 (y+1) zs
                  | z == '#'  = (x,y) : go (x+1) y zs
                  | otherwise =         go (x+1) y zs

part1 :: Int -> Set.Set (Int, Int) -> Int
part1 m input = sum [countSquareN m n input | n <- [1..m]]

part2 :: Int -> Set.Set (Int, Int) -> Int
part2 m input = sum [countSquareN' m n input | n <- [1..m]]

getSide :: String -> Int
getSide (x:xs) | x == '\n' = 0
               | otherwise = 1 + getSide xs

countSquareN :: Int -> Int -> Set.Set (Int, Int) -> Int
countSquareN m n input = sum [1 | c <- Set.elems input, Set.isSubsetOf (makeCorners n c) input]

countSquareN' :: Int -> Int -> Set.Set (Int, Int) -> Int
countSquareN' m n input = sum [1 | c <- Set.elems input, r <- [0..(n-1)], Set.isSubsetOf (makeCorners' r n c) input]

makeCorners :: Int -> (Int, Int) -> Set.Set (Int, Int)
makeCorners n c = Set.fromList (c : (fst c + n, snd c) : (fst c, snd c + n) : (fst c + n, snd c + n) : [])

makeCorners' :: Int -> Int -> (Int, Int) -> Set.Set (Int,Int)
makeCorners' r n c = Set.fromList ((fst c, snd c) : (fst c + n - r, snd c + r) : (fst c - r, snd c + n - r) : (fst c + n - 2*r , snd c + n ) : [])
