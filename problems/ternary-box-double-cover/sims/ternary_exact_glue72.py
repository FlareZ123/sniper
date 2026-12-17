"""Independent finite checks of exact pointed gluing and padding identities.
The theorem is analytic; this test deliberately includes arbitrary holes,
not just skeleton complements. Standard library only, no solver assumptions.
"""
from functools import lru_cache
from itertools import product
import random

@lru_cache(None)
def model(d):
    pts=list(product(range(3),repeat=d)); n=len(pts)
    sides=[(0,),(1,),(2,),(0,1),(0,2),(1,2)]
    box=[]; tests=[]; bypt=[[] for _ in pts]
    for s in product(sides,repeat=d):
        z=sum(1<<i for i,p in enumerate(pts) if all(x in t for x,t in zip(p,s)))
        box.append(z)
        for i in range(n):
            if z>>i&1:bypt[i].append(z)
    for s in product(sides[:3]+[(0,1,2)],repeat=d):
        tests.append(sum(1<<i for i,p in enumerate(pts) if all(x in t for x,t in zip(p,s))))
    A=sum(1<<i for i,p in enumerate(pts) if all(x<2 for x in p))
    return (1<<n)-1,A,box,tests,bypt

@lru_cache(None)
def optimum(d,R):
    if not R:return 0
    full,A,box,tests,bypt=model(d)
    if R in box:return 1
    # Branch on the uncovered point with fewest contained masks.
    candidates=min(([b for b in bypt[i] if b&R==b] for i in range(3**d) if R>>i&1),key=len)
    # Odd-test lower bound for any residual set. Search can stop at it.
    lb=(sum((R&t).bit_count()%2 for t in tests)+(1<<d)-1)//(1<<d)
    best=R.bit_count()
    for b in sorted(candidates,key=int.bit_count,reverse=True):
        best=min(best,1+optimum(d,R^b))
        if best==lb:break
    return best

def tensor(d,e,X,Y):
    return sum(Y<<(i*3**e) for i in range(3**d) if X>>i&1)

def subsets(X):
    s=X
    while True:
        yield s
        if not s:break
        s=(s-1)&X

for d in range(1,5):
    full,A,boxes,tests,_=model(d)
    N=1<<d
    bad=[t for t in tests if (t&A).bit_count()%2==0]
    assert len(bad)==N*(N-1)
    for b in boxes:
        assert sum((b&t).bit_count()%2 for t in tests)==N
        assert sum((b&t).bit_count()%2 for t in bad)==N-(b&A).bit_count()
    print('odd signatures',d,len(boxes),len(tests))

cases=0
for d,e in [(1,1),(1,2),(2,1)]:
    full,A,*_=model(d);F,B,*_=model(e)
    for H,J in product(subsets(full^A),subsets(F^B)):
        R=tensor(d,e,H,B)|tensor(d,e,A,J)|tensor(d,e,full^A,F^B)
        want=optimum(d,H)+optimum(e,J)+((1<<d)-1)*((1<<e)-1)
        assert optimum(d+e,R)==want,(d,e,H,J,want)
        cases+=1
print('all small gluing instances',cases)
# Sampled four-dimensional instances; seed fixed and all optima exact.
d=e=2;full,A,*_=model(d);F,B,*_=model(e)
rng=random.Random(72);S=list(subsets(full^A));T=list(subsets(F^B))
for H,J in [(0,0),(full^A,F^B),*( (rng.choice(S),rng.choice(T)) for _ in range(8))]:
    R=tensor(d,e,H,B)|tensor(d,e,A,J)|tensor(d,e,full^A,F^B)
    want=optimum(d,H)+optimum(e,J)+9
    assert optimum(4,R)==want
print('four-dimensional gluing instances',10)
for d,e in [(1,1),(1,2),(2,1)]:
    full,A,*_=model(d);F,B,*_=model(e)
    for H in subsets(full^A):
        R=tensor(d,e,H,B)|tensor(d,e,full,F^B)
        assert optimum(d+e,R)==optimum(d,H)+(1<<d)*((1<<e)-1)
print('all small padding instances passed')
