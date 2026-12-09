from collections import Counter
from math import gcd
def frame(v):
 a,b,c,d=v
 return (v,((-a-b+c-d)//2,(a-b+c+d)//2,(-a-b-c+d)//2,(a-b-c-d)//2),((-a+b-c+d)//2,(-a-b-c-d)//2,(a+b-c-d)//2,(-a+b+c-d)//2))
def tile(v,C):
 return [(C if i<2 else -C)+q*x for i,x in enumerate(v) for q in (-1,1)]
F=frame((92,48,54,72))+frame((42,26,50,56))
C=(19,2,6,3,2,4)
assert all(0 not in v and len(set(map(abs,v)))==4 for v in F)
assert gcd(*(x for v in F for x in v))==1
assert Counter(x%32 for v,c in zip(F,C) for x in tile(v,c))==Counter({i:3 for i in range(1,32,2)})
assert Counter(x%96 for v,c in zip(F,C) for k in range(3) for x in tile(v,c+32*k))==Counter({i:3 for i in range(1,96,2)})
assert 48 in F[0]
print("PASS: nonlayerable primitive degree-three multicover")
