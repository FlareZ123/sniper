"""Read exact orbit histogram output; independently recompute the sign bound."""
from math import comb, factorial
from pathlib import Path
import sys
lines = Path(sys.argv[1]).read_text().splitlines()
assert lines[0] == 'permutations=479001600'
U = list(map(int, lines[1].removeprefix('U:').split()))
assert U == [118,151,171,181,357,569,589,690,713,902,1101,1173,1317,
             1428,1441,1442,1543,1732,2071,2101,2150,2246,2330,2345,2374,
             2444,2691,3113,3172,3280,3296,3408,3716,3842,3872]
assert len(set(U)) == 35 and all(0 <= u < 4096 and u.bit_count() == 5 for u in U)
h = list(map(int, lines[2].removeprefix('hist:').split()))
assert len(h) == 36 and all(v >= 0 for v in h)
assert sum(h) == factorial(12) and h[-1] == 1
assert h == [95656589,160722131,127887501,64177762,22839761,6140667,1307428,226771,
             35457,5522,1219,416,164,87,43,29,11,10,11,8,6,3,2,1,
             0,0,0,0,0,0,0,0,0,0,0,1]
# Direct product DP, not the binomial convolution in Lean.
k = 121
E = [1] + [0] * k
for d in [5]*462 + [4]*330:
    for j in range(k, 0, -1):
        E[j] += d * E[j-1]
B = 4096*(1+sum(comb(k,j)*4**(k-j)*E[j] for j in range(1,k+1)))
S = sum(v*2**j for j,v in enumerate(h))
G = factorial(12)
assert S == 36531964263
assert 2**792*G > B*S
assert 2*G*2**757 > 2*B + G*2**722*(S-2**35)
assert (12+757-2,2*(12+757)) == (767,1538)
print('PASS: exact orbit, bound, second moment and Bonferroni; parent (767,1538)')
