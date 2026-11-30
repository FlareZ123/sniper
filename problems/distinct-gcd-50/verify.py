from math import gcd
from itertools import combinations
G={(a,b):gcd(a,b) for a,b in combinations(range(1,51),2)}
counts=[]
for k in (4,5):
 c=sum(len({G[e] for e in combinations(A,2)})==k*(k-1)//2 for A in combinations(range(1,51),k))
 print(k,c);counts.append(c)
assert counts==[432,0]
assert len({gcd(a,b) for a,b in combinations([4,6,9,36],2)})==6
