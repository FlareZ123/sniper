from itertools import combinations
from math import comb
expected={3:1,5:2,7:3,11:4,13:4,17:5,19:5}
for p,cap in expected.items():
    best=1
    for t in range(2,p+1):
        if comb(t,t//2)>p: break
        total=injective=allowed=0
        for z in combinations(range(2,p),t-2):
            a=(0,1)+z
            total+=1
            if any(len({sum(s)%p for s in combinations(a,k)})!=comb(t,k) for k in range(2,t//2+1)): continue
            injective+=1
            if len({(x-y)%p for x in a for y in a})==p: continue
            if p==7 and t==3:
                assert any((2*x-y-z)%p==0 for x,y,z in [(a[0],a[1],a[2]),(a[1],a[0],a[2]),(a[2],a[0],a[1])])
            allowed+=1
        if allowed: best=t
        print(p,t,total,injective,allowed)
    assert best==cap,(p,best,cap)
print('PASS',expected)
