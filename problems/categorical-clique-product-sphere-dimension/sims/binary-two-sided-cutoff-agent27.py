from itertools import combinations_with_replacement
from math import prod
def admitted(r):
    H=2**(r-1)
    profiles=list(combinations_with_replacement(range(1,H//2+1),r-1))
    good=[k for k in profiles if sum((x-1)*(H-x) for x in k)<=(r-2)*H*H//4]
    maximal=[k for k in good if not any(w!=k and all(a<=b for a,b in zip(k,w)) for w in good)]
    return profiles,good,maximal
p,g,m=admitted(5)
assert len(p)==330 and len(g)==293
assert m==[(2,8,8,8),(3,7,8,8),(4,5,8,8),(4,6,6,8),(5,5,5,8),(5,5,6,7)]
assert max(map(sum,g))==26
assert max(2*prod(x+1 for x in k) for k in m)==5184
for k in m:print(tuple(x+1 for x in k),2*prod(x+1 for x in k))
print('maximum total degree profiles',[k for k in g if sum(k)==26])
assert len(admitted(4)[1])==18
