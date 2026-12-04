from collections import Counter
from itertools import product
W = [0,3,4,14,17,21,27,28,30,37,39,47,48,49,57,59,62,67,70,73,78,83,86,87,91,96,104,105,108,111,112,116,121,126,132,134,136,141,146,150,152,156,161,162,170,173,183,187,189,191,195,200,201,205,207,209,210,213,216,220,229,231,234,242,244,247,250]
assert len(W) == len(set(W)) == 67 and all(0 <= w < 256 for w in W)
words = [tuple((w // 4**i) % 4 for i in range(4)) for w in W]
counts = [sum(sum(a != b for a,b in zip(v,c)) <= 1 for c in words) for v in product(range(4), repeat=4)]
assert max(counts) <= 4
assert [Counter(counts)[i] for i in range(5)] == [1,8,25,75,147]
print('PASS: 67 distinct words; all 256 closed balls have at most 4 codewords')
