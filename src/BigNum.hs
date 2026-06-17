module BigNum (
  BigNum,
  bigAdd,
  bigSubtract,
  bigMultiply,
  bigEq,
  bigDec,
  bigPowerOf,
  prettyPrint,
  stringToBigNum,
) where

type Block = Int -- An Int from 0-999

type BigNum = [Block]

maxblock = 1000

removeErrorBigNum :: BigNum -> Bool
removeErrorBigNum [0] = False
removeErrorBigNum xs = any (\x -> x < 0 || x >= maxblock) xs

bigAdd :: BigNum -> BigNum -> BigNum
bigAdd num1 num2
    | removeErrorBigNum num1 || removeErrorBigNum num2 = error "Invalid Input Data"
    | otherwise = bigAdd' num1 num2 0

bigAdd' :: BigNum -> BigNum -> Block -> BigNum
bigAdd' [] [] 0 = []
bigAdd' [] [] carryOver = [carryOver]
bigAdd' (blk1:rest1) [] carryOver = resultBlock : bigAdd' rest1 [] newCarry
  where
    total = blk1 + carryOver
    newCarry = total `quot` maxblock
    resultBlock = total `rem` maxblock
bigAdd' [] (blk2:rest2) carryOver = resultBlock : bigAdd' [] rest2 newCarry
  where
    total = blk2 + carryOver
    newCarry = total `quot` maxblock
    resultBlock = total `rem` maxblock
bigAdd' (blk1:rest1) (blk2:rest2) carryOver = resultBlock : bigAdd' rest1 rest2 newCarry
  where
    total = blk1 + blk2 + carryOver
    newCarry = total `quot` maxblock
    resultBlock = total `rem` maxblock

bigSubtract :: BigNum -> BigNum -> BigNum
bigSubtract x y =
  if length x < length y
    then error "Negative numbers not supported"
    else reverse $ stripLeadingZeroes $ reverse result
      where result = bigSubtract' x y 0

stripLeadingZeroes :: BigNum -> BigNum
stripLeadingZeroes (0:[]) = [0]
stripLeadingZeroes (0:xs) = stripLeadingZeroes xs
stripLeadingZeroes xs = xs

bigSubtract' :: BigNum -> BigNum -> Block -> BigNum
bigSubtract' [] [] 0 = []
bigSubtract' [] [] borrow = error "Negative numbers not supported"
bigSubtract' (blk1:rest1) [] borrow = resultBlock : bigSubtract' rest1 [] newBorrow
  where
    total = blk1 - borrow
    newBorrow = if total < 0 then 1 else 0
    resultBlock = if total < 0 then total + maxblock else total
bigSubtract' [] (blk2:rest2) borrow = error "Negative numbers not supported"
bigSubtract' (blk1:rest1) (blk2:rest2) borrow = resultBlock : bigSubtract' rest1 rest2 newBorrow
  where
    total = blk1 - borrow - blk2
    newBorrow = if total < 0 then 1 else 0
    resultBlock = if total < 0 then total + maxblock else total

bigEq :: BigNum -> BigNum -> Bool
bigEq x y = stripLeadingZeroes (reverse x) == stripLeadingZeroes (reverse y)

bigDec :: BigNum -> BigNum
bigDec x = bigSubtract x [1]

bigMultiply :: BigNum -> BigNum -> BigNum
bigMultiply num1 [0] = [0]
bigMultiply [0] num2 = [0]
bigMultiply num1 num2
    | removeErrorBigNum num1 || removeErrorBigNum num2 = error "Invalid Input Data"
    | otherwise = multiplyHelper num1 num2 0

multiplyHelper :: BigNum -> BigNum -> Int -> BigNum
multiplyHelper [] _ _ = []
multiplyHelper (blk:rest) num2 shift = bigAdd (shiftLeft partialProduct shift) (multiplyHelper rest num2 (shift + 1))
  where
    partialProduct = multiplyByBlock num2 blk 0

multiplyByBlock :: BigNum -> Block -> Block -> BigNum
multiplyByBlock [] _ 0 = []
multiplyByBlock [] _ carry = [carry]
multiplyByBlock (blk:rest) factor carry = resultBlock : multiplyByBlock rest factor newCarry
  where
    total = blk * factor + carry
    newCarry = total `quot` maxblock
    resultBlock = total `rem` maxblock

shiftLeft :: BigNum -> Int -> BigNum
shiftLeft num shiftAmount = replicate shiftAmount 0 ++ num

bigPowerOf :: BigNum -> BigNum -> BigNum
bigPowerOf base exponent
    | removeErrorBigNum base || removeErrorBigNum exponent = error "Invalid Input Data"
    | exponent == [0] = [1]
    | exponent == [1] = base
    | otherwise = powerHelper base exponent [1]

powerHelper :: BigNum -> BigNum -> BigNum -> BigNum
powerHelper _ [0] result = result
powerHelper base exp result = powerHelper base (bigSubtract exp [1]) (bigMultiply result base)

prettyPrint :: BigNum -> String
prettyPrint [] = ""
prettyPrint xs = show first ++ prettyPrint' rest
  where (first:rest) = reverse xs

prettyPrint' :: BigNum -> String
prettyPrint' [] = ""
prettyPrint' (x:xs) = prettyPrintBlock x ++ prettyPrint' xs

prettyPrintBlock :: Int -> String
prettyPrintBlock x | x < 10     = ",00" ++ show x
                   | x < 100    = ",0" ++ show x
                   | otherwise  = "," ++ show x

stringToBigNum :: String -> BigNum
stringToBigNum "0" = [0]
stringToBigNum s = stringToBigNum' $ reverse s

stringToBigNum' :: String -> BigNum
stringToBigNum' [] = []
stringToBigNum' s | length s <= 3 = read (reverse s) : []
stringToBigNum' (a:b:c:rest) = block : stringToBigNum' rest
  where block = read $ c:b:a:[]
