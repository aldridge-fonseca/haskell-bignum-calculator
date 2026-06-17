import BigNum

main :: IO ()
main = do
  putStrLn "Addition"
  putStrLn $ show $ bigAdd [999] [456]
  putStrLn $ show $ bigAdd [999,1] [456,1]
  putStrLn $ show $ bigAdd [999,234,681] [456]
  putStrLn $ show $ bigAdd [456] [999,234,681]
  putStrLn $ show $ bigAdd [999,0,681] [456]

  putStrLn "Subtraction"
  putStrLn $ show $ bigSubtract [0,1] [1]
  putStrLn $ show $ bigSubtract [291,643,9] [329,8]
  putStrLn $ show $ bigSubtract [999,999] [998,999]
  putStrLn $ show $ bigSubtract [9,10] [9,10]

  putStrLn "Multiplication"
  putStrLn $ show $ bigMultiply [3] [4]
  putStrLn $ show $ bigMultiply [987,1] [0]
  putStrLn $ show $ bigMultiply [98,74,1,3] [4]
  putStrLn $ show $ bigMultiply [98,74,1,3] [291,456,128,493]

  putStrLn "Power Of"
  putStrLn $ show $ bigPowerOf [2] [8]
  putStrLn $ show $ bigPowerOf [832,1] [0]
