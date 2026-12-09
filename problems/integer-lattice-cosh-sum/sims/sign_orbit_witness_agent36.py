from itertools import product, permutations
from collections import Counter
u=(1,1,0,0,1,1); v=(0,0,1,1,1,1)
W=[w for w in product(range(2),repeat=6) if sum(a*b for a,b in zip(w,u))%2==sum(a*b for a,b in zip(w,v))%2==0]
u2=tuple(a+2*(i==2) for i,a in enumerate(u))
def build(a,b):
    return {tuple((r*x+s*y+2*z)%4 for x,y,z in zip(a,b,w)) for r,s in product(range(2),repeat=2) for w in W}
H,K=build(u,v),build(u2,v)
assert len(H)==len(K)==64
for A in (H,K):
    assert all(tuple((x+y)%4 for x,y in zip(a,b)) in A for a in A for b in A)
def hist(A): return Counter(tuple(min(x,4-x) for x in a) for a in A)
assert hist(H)==hist(K)
assert all({tuple(s*x%4 for s,x in zip(sign,a)) for a in H}!=K for sign in product((-1,1),repeat=6))
assert all(tuple(w) in H for w in (u,v,tuple(a^b for a,b in zip(u,v))))
for perm in permutations(range(6)):
    hp={tuple(a[i] for i in perm) for a in H}
    if {tuple(x%2 for x in a) for a in hp} != {tuple(x%2 for x in a) for a in K}:continue
    assert hp==H
print('64+64 elements, 8192 addition checks, 64 sign checks, 720 coordinate permutations,',len(hist(H)),'orbit labels; PASS')
