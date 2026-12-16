import Std

example : 6103515625 <= 104857600000 := by decide -- unary
example : 1 <= 160 := by decide -- unary
example : 100000000000000 <= 2684354560000000 := by decide -- unary
example : 1 <= 1 := by decide -- unary
example : 16384 <= 25600 := by decide -- binary refined < binary
example : 1 <= 1 := by decide -- cherry
example : 16777216000000 <= 100000000000000 := by decide -- binary (0, 1)
example : 1 <= 1 := by decide -- binary (0, 2)
example : 2684354560000000 <= 1638400000000000000 := by decide -- binary (0, 3)
example : 10995116277760000000000 <= 610351562500000000000000 := by decide -- binary (1, 1)
example : 655360000 <= 6103515625 := by decide -- binary (1, 2)
example : 1759218604441600000000000 <= 10000000000000000000000000000 := by decide -- binary (1, 3)
example : 16384 <= 25600 := by decide -- binary (2, 2)
example : 104857600000 <= 100000000000000 := by decide -- binary (2, 3)
example : 281474976710656000000000000 <= 10000000000000000000000000000 := by decide -- binary (3, 3)
example : 29192926025390625 <= 429496729600000000 := by decide -- ternary (0, 0, 0)
example : 268435456 <= 655360000 := by decide -- ternary (0, 0, 1)
example : 478296900000000000000 <= 10995116277760000000000 := by decide -- ternary (0, 0, 2)
example : 16384 <= 4096000 := by decide -- ternary (0, 0, 3)
example : 1 <= 1 := by decide -- ternary (0, 1, 1)
example : 4398046511104 <= 16777216000000 := by decide -- ternary (0, 1, 2)
example : 2621440 <= 6103515625 := by decide -- ternary (0, 1, 3)
example : 268435456 <= 104857600000 := by decide -- ternary (0, 2, 3)
example : 25600 <= 6103515625 := by decide -- ternary (0, 3, 3)
example : 655360000 <= 6103515625 := by decide -- ternary (1, 1, 1)
example : 4398046511104 <= 156250000000000 := by decide -- ternary (1, 1, 2)
example : 1717986918400000 <= 37252902984619140625 := by decide -- ternary (1, 1, 3)
example : 72057594037927936 <= 429496729600000000 := by decide -- ternary (1, 2, 2)
example : 268435456 <= 976562500000 := by decide -- ternary (1, 2, 3)
example : 16777216000000 <= 37252902984619140625 := by decide -- ternary (1, 3, 3)
example : 7205759403792793600000000000000 <= 7205759403792793600000000000000 := by decide -- ternary (2, 2, 2)
example : 4398046511104 <= 2684354560000000 := by decide -- ternary (2, 2, 3)
example : 16384 <= 6103515625 := by decide -- ternary (2, 3, 3)
example : 2684354560000000 <= 37252902984619140625 := by decide -- ternary (3, 3, 3)
example : 610351562500000000000000 <= 281474976710656000000000000 := by decide -- two cherries
example : 7205759403792793600000000000000 <= 7205759403792793600000000000000 := by decide -- one noncherry
