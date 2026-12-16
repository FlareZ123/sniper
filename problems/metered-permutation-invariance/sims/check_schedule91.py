#!/usr/bin/env python3
"""Exact independent checks for Agent 91's arbitrary-lifetime obstructions."""
from itertools import product, permutations, combinations
from collections import Counter
from functools import lru_cache
from math import factorial, prod

A = (2,0,0,1,2,0,0)
B = (3,0,0,1,2,0,0)
A5 = (0,1,2,0,0)
B5 = (1,1,2,0,0)
A3 = (3,1,1,3,1,3,1,1,1)
B3 = (4,1,1,3,1,3,1,1,1)

def count(n, ls, w=None):
    """Finite transfer on actual active positions, with all preferences summed by gaps."""
    if w is None: w = (1,)*n
    alive = [tuple(j for j in range(i) if i-j <= ls[j]) for i in range(len(ls)+1)]
    d = {(): 1}
    for i, ids in enumerate(alive[:-1]):
        keep = tuple(-1 if j == i else ids.index(j) for j in alive[i+1])
        e = Counter()
        for p, mult in d.items():
            prev = 0
            for h in range(1,n+1):
                if h in p: continue
                wt = sum(w[prev:h]); prev = h
                state = tuple(h if j == -1 else p[j] for j in keep)
                e[state] += mult*wt
        d = e
    return sum(d.values())

def literal(n, ls, w=None):
    if w is None: w = (1,)*n
    out = 0
    for a in product(range(1,n+1), repeat=len(ls)):
        p = []
        for i, h in enumerate(a):
            u = {p[j] for j in range(i) if i-j <= ls[j]}
            while h in u: h += 1
            if h > n: break
            p.append(h)
        else: out += prod(w[t-1] for t in a)
    return out

def gain(x,y,z):
    return x*x*(x+y)**2*(x+y+z)**2*(y*(x*z-y*(y+z))+(y+z)*(x*(x+y)-z*y)+z*x*(y-z))

def sym_rhs(x,y,z):
    a=(x,y,z)
    m=lambda r,s: sum(a[i]**r*a[j]**s for i in range(3) for j in range(3) if i!=j)
    squares=sum((a[i]**2-a[j]**2)**2 for i,j in combinations(range(3),2))
    b=(x*y,x*z,y*z)
    sq2=sum((b[i]-b[j])**2 for i,j in combinations(range(3),2))
    return (x+y+z)**2*(2*m(6,1)+m(5,2)+m(4,3)+x*y*z*(5*squares+4*sq2))

def prefix_count(n, holes):
    seg=[holes[0]-1]+[b-a-1 for a,b in zip(holes,holes[1:])]+[n-holes[-1]]
    return factorial(sum(seg))//prod(factorial(k) for k in seg)*prod((k+1)**(k-1) if k else 1 for k in seg)

def wave_schedule(n,k,extension):
    # root tag with k leaves, a connector root, n-1 spine vertices each with k leaves
    ls=[k+extension]+[0]*k+[1]
    for j in range(n-1): ls += [k+(j<n-2)]+[0]*k
    return tuple(ls)

def wave_formula(n,k):
    # exact integer transfer, unnormalized star multipliers
    d=[n**k]*(n-1)+[(n-1)**k]
    def T(u):
        S=sum(u);return [S-u[i]+(u[i+1] if i+1<n else 0) for i in range(n)]
    u=d[:]
    for _ in range(n-2):u=[a*b for a,b in zip(d,T(u))]
    f=T(u)
    return d[0]*(f[-1]-f[0])-d[-1]*f[-1]

assert literal(2,A)==30 and literal(2,B)==34
assert literal(2,A5,(2,1))==126 and literal(2,B5,(2,1))==132
assert literal(3,A3)==1014 and literal(3,B3)==1050
for x,y in product(range(1,8),repeat=2):
    assert count(2,B,(x,y))-count(2,A,(x,y))==x**4*y*(x+y)**2
for x,y,z in product(range(1,8),repeat=3):
    assert count(3,B3,(x,y,z))-count(3,A3,(x,y,z))==gain(x,y,z)
    assert sum(gain(*p) for p in permutations((x,y,z)))==sym_rhs(x,y,z)>0
for n in range(3,10):
    prefix=(n+9,)*(n-3)
    lhs=count(n,prefix+B3)-count(n,prefix+A3)
    rhs=sum(prefix_count(n,h)*gain(h[0],h[1]-h[0],h[2]-h[1]) for h in combinations(range(1,n+1),3))
    assert lhs==rhs>0,(n,lhs,rhs)
for n in range(2,7):
    for k in range(1,6):
        assert count(n,wave_schedule(n,k,1))-count(n,wave_schedule(n,k,0))==wave_formula(n,k)
for n in range(2,31):
    k=n*(n*(n-1).bit_length()+2)
    assert wave_formula(n,k)>0,(n,k)
# Minimal unweighted failure horizon for n=2; all effective schedules at each length.
for m in range(1,7):
    schedules=list(product(*(range(m-i) for i in range(m))))
    cs={s:count(2,s) for s in schedules}
    for s in schedules:
        for i,l in enumerate(s):
            if l<m-1-i:
                t=s[:i]+(l+1,)+s[i+1:]
                assert cs[s]>=cs[t],(m,s,t)
print('PASS: 3 literal comparisons, 49 weighted two-hole, 343 weighted three-hole and symmetry, 7 permanent-blocker, 25 literal wave transfers, 29 explicit all-width wave formulas, all n=2 effective schedules m<=6')
