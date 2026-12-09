from itertools import product
from collections import Counter
R=(-1,0,1)
vec=list(product(R,repeat=6))
balanced=[v for v in vec if sum(v)==0]
red=lambda v:tuple((x+1)%3-1 for x in v)
planes=set()
for a in balanced:
    if not any(a):continue
    for u in balanced:
        if u in [(0,)*6,a,tuple(-x for x in a)]:continue
        W=frozenset(red(i*x+j*y for x,y in zip(a,u)) for i,j in product(R,repeat=2))
        if all(sum(w)==0 for w in W):planes.add(W)
print('balanced vectors',len(balanced),'balanced planes',len(planes))
classes=Counter(); checks=0; fixed=Counter()
for W in planes:
    a=next(w for w in W if any(w));u=next(w for w in W if w not in [(0,)*6,a,tuple(-x for x in a)])
    groups=Counter()
    for x,y in zip(a,u):
        if not (x or y):groups[(0,0)]+=1
        else:groups[(x,y) if x>0 or (x==0 and y>0) else (-x,-y)]+=1
    classes[tuple(sorted(groups.values()))]+=1
    for b in vec:
        if any(sum(x*y*z for x,y,z in zip(p,q,b))%3 for p,q in [(a,a),(a,u),(u,u)]):continue
        checks+=1
        n=sum(b)%9
        assert n not in (4,5)
        q=(sum(x*y*y for x,y in zip(a,b))%3,sum(x*y*y for x,y in zip(u,b))%3)
        if q!=(0,0):assert n%3==0
print('plane patterns',sorted(classes.items()),'affine checks',checks)
for b in vec:
    if sum(b)%9 not in (4,5):continue
    for a in balanced:
        if not any(a):continue
        if sum(x*x*y for x,y in zip(a,b))%3 or sum(x*y*y for x,y in zip(a,b))%3:continue
        sup=[i for i in range(6) if a[i]]
        assert len(sup)==2 and sum(b[i] for i in sup)==0
        assert len(set(b[i] for i in range(6) if i not in sup))==1
        assert all(b[i] for i in range(6) if i not in sup)
        fixed[sum(b)%9]+=1
print('fixed-target checks',sorted(fixed.items()))
