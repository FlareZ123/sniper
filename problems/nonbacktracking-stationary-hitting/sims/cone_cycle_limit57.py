"""Exact 12-bit support certificate; no numerical LP used."""
from fractions import Fraction as F

def valid(w):
    return all(m//3<=sum((w>>j)&1 for j in range(i,i+m))<=(m+2)//3
               for m in range(1,13) if m%3 for i in range(13-m))
def lag(w,d):
    return sum(((w>>i)&1)*((w>>(i+d))&1) for i in range(12-d))
words=[w for w in range(4096) if valid(w)]
assert len(words)==61
assert words==[292,293,296,297,324,325,328,329,548,549,552,553,580,581,584,585,586,593,594,649,650,657,658,1097,1098,1105,1106,1161,1162,1169,1170,1172,1186,1188,1298,1300,1314,1316,2194,2196,2210,2212,2322,2324,2338,2340,2341,2344,2345,2372,2373,2376,2377,2596,2597,2600,2601,2628,2629,2632,2633]
coef={2:-1,3:1,4:-1,6:2,8:-1,9:1,10:-1,11:-2}
assert all(sum(c*lag(w,d) for d,c in coef.items())>=0 for w in words)
assert sum(c*F(12-d,9) for d,c in coef.items())==-F(2,9)
print('61 feasible 12-bit words, exact inequality and negative expectation -2/9 verified')
