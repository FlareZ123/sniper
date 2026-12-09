#!/usr/bin/env python3
"""Independent four-row unsigned binary transfer for FK Q6.5 e=10.
Represent a numerator choice w^2 as digit 2 in the CURRENT position.
This eliminates the pending bit and the intra-column sequential recursion.
"""
from itertools import product
from collections import Counter, defaultdict

WIDTH=4

def choices(S,D):
    m={(0,)*WIDTH}
    for r in range(WIDTH):
        u=tuple(int(i==r) for i in range(WIDTH))
        if S>>r&1:
            assert r+1<WIDTH
            v=tuple(int(i==r+1) for i in range(WIDTH))
            c=Counter(tuple(x+y for x,y in zip(a,b)) for a in m for b in [(0,)*WIDTH,u,tuple(2*x for x in u),tuple(x+y for x,y in zip(u,v))])
            m={a for a,n in c.items() if n%2}
        if D>>r&1:
            c=Counter(tuple(x+y for x,y in zip(a,b)) for a in m for b in [(0,)*WIDTH,u])
            m={a for a,n in c.items() if n%2}
    assert all(0<=x<=4 for a in m for x in a)
    return m

def operation(S,D,J):
    idx=defaultdict(list)
    j=tuple(J>>r&1 for r in range(WIDTH))
    for a in choices(S,D):
        idx[tuple((x-y)%2 for x,y in zip(a,j))].append(tuple(x-y for x,y in zip(a,j)))
    def run(F):
        G={}
        for c,bits in F.items():
            for a in idx[tuple(x%2 for x in c)]:
                d=tuple((x+y)//2 for x,y in zip(c,a))
                assert all(0<=x<=4 for x in d)
                G[d]=G.get(d,0)^bits
        return {k:v for k,v in G.items() if v}
    return run

# Ordinary carry never exceeds 4 because each digit sum <=4 and
# c' = (c+a-j)/2; starting at zero. Guess the three seam carries.
starts=[(0,*s) for s in product(range(5),repeat=3)]
init={c:1<<i for i,c in enumerate(starts)}

def value(F):
    return sum((F.get(c[1:]+(0,),0)>>i)&1 for i,c in enumerate(starts))%2

prefix=[(5,8,13),(3,11,1),(5,12,0),(3,10,1)]
bulk=operation(3,12,1)
F=init
for col in prefix:F=operation(*col)(F)
print('prefix nonzero states',len(F))
states=[F]
for i in range(1,10):
    F=bulk(F)
    print('repeat',i,'states',len(F),'value',value(F))
    assert value(F)==1
    if F in states:
        print('exact full forward vector cycle from',states.index(F),'to',i)
        assert states.index(F)>=1
        break
    states.append(F)
else:raise AssertionError('no cycle')
print('PASS all k>=5; independent ordinary-carry recurrence')
