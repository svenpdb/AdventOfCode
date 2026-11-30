module Day01 where


day01 :: IO ()
day01 = do
  inputLine <- getLine
  putStrLn (show (part1 inputLine))
  putStrLn (show (part2 inputLine))


part1 :: [Char] -> Int
part1 input = findFloor 0 input

part2 :: [Char] -> Int
part2 input = findBasement 0 0 input


findFloor :: Int -> [Char] -> Int
findFloor res []                 = res
findFloor res (x:xs) | x == '('  = findFloor (res + 1) xs
                     | otherwise = findFloor (res - 1) xs

findBasement :: Int -> Int -> [Char] -> Int
findBasement _ pos []                     = pos
findBasement res pos (x:xs) | res == (-1) = pos
                            | x   ==  '(' = findBasement (res + 1) (pos + 1) xs
                            | otherwise   = findBasement (res - 1) (pos + 1) xs
