#!/usr/bin/env python3
"""Exact certificate for index-stable triples in finite abelian groups.
No solver or non-standard library is required.
The analytic reduction of all ranks/orders is in the companion manuscript.
"""
from collections import Counter
from itertools import product
from math import gcd

D = {(0,0),(1,0),(-1,0),(0,1),(0,-1),(1,-1),(-1,1)}

def add(B,C,g=None):
    if g is None:
        return {(x+u,y+v) for x,y in B for u,v in C}
    return {((x+u)%g,y+v) for x,y in B for u,v in C}

def independent(B,D,g=None):
    if g is None:
        return all((x-u,y-v) not in D
                   for x,y in B for u,v in B if (x,y)!=(u,v))
    return all(((x-u)%g,y-v) not in D
               for x,y in B for u,v in B if (x,y)!=(u,v))

def norm(x,y):
    return max(abs(x),abs(y),abs(x+y))

def plane():
    Z={(-3,0),(-3,3),(0,-3),(0,3),(3,-3),(3,0)}
    X={(-2,1),(-1,-1),(-1,2),(0,0),(1,-2),(1,1),(2,-1)}
    Y={(-1,0),(0,1),(1,-1)}
    B=Z|X; C=Z|Y
    assert (len(B),len(C))==(13,9)
    assert max(norm(*z) for z in B|C)==3
    assert independent(B,D) and independent(C,D)
    assert add(B,D)==add(C,D)

# h=(a,b), complementary basis vector (r,s), and two packing lists.
# Coordinates in C_g x Z; g=gcd(a,b).
# These are literal certificates, not solver status assertions.
STRIPS = [
((2,0),(0,1),[(0,0),(0,6),(1,2),(1,4)],[(1,0),(1,3),(1,6)]),
((1,1),(-1,0),[(0,0),(0,3),(0,6),(0,9)],[(0,0),(0,5),(0,9)]),
((3,0),(0,1),[(0,1),(0,4),(1,2),(2,0),(2,3)],[(0,4),(2,0),(2,2)]),
((2,1),(-1,0),[(0,0),(0,4),(0,9),(0,13)],[(0,0),(0,7),(0,13)]),
((4,0),(0,1),[(0,1),(1,4),(2,0),(2,2),(3,3)],[(0,3),(1,4),(2,0),(3,1)]),
((3,1),(-1,0),[(0,0),(0,5),(0,7),(0,12)],[(0,0),(0,6),(0,12)]),
((2,2),(-1,0),[(0,3),(0,6),(1,0),(1,3),(1,6),(1,9)],[(0,3),(0,5),(1,0),(1,9)]),
((5,0),(0,1),[(0,1),(1,3),(2,0),(3,1),(4,3)],[(1,3),(2,0),(4,1),(4,3)]),
((4,1),(-1,0),[(0,0),(0,6),(0,8),(0,14)],[(0,0),(0,7),(0,14)]),
((3,2),(1,1),[(0,0),(0,4),(0,10),(0,11),(0,17),(0,18)],[(0,0),(0,4),(0,8),(0,17),(0,18)]),
((6,0),(0,1),[(1,0),(1,2),(2,3),(3,1),(5,0),(5,3)],[(1,0),(2,1),(2,3),(5,0),(5,3)]),
((5,1),(-1,0),[(0,0),(0,4),(0,7),(0,14),(0,18),(0,21)],[(0,0),(0,4),(0,8),(0,18),(0,21)]),
((4,2),(-1,0),[(0,0),(0,5),(0,7),(0,11),(1,0),(1,6)],[(0,0),(0,7),(0,11),(1,0),(1,7)]),
((3,3),(-1,0),[(0,0),(0,3),(1,3),(2,0),(2,3),(2,7)],[(0,0),(0,4),(1,3),(2,0),(2,7)]),
((7,0),(0,1),[(0,0),(1,1),(2,2),(3,0),(3,3),(4,1),(5,2),(6,3)],[(0,0),(1,2),(3,0),(3,3),(5,1),(6,3)]),
((6,1),(-1,0),[(0,0),(0,5),(0,8),(0,10),(0,13),(0,18)],[(0,0),(0,5),(0,9),(0,13),(0,18)]),
((5,2),(2,1),[(0,0),(0,1),(0,9),(0,12),(0,15),(0,18),(0,21),(0,27)],[(0,0),(0,1),(0,10),(0,11),(0,21),(0,27)]),
((4,3),(1,1),[(0,0),(0,5),(0,6),(0,14),(0,15),(0,20),(0,25),(0,26)],[(0,0),(0,5),(0,6),(0,11),(0,20),(0,25),(0,26)]),
]

def strips():
    expected={(m-b,b) for m in range(2,8) for b in range(m//2+1)}
    assert len(STRIPS)==18 and {t[0] for t in STRIPS}==expected
    bounds=[]
    for (a,b),(r,s),B,C in STRIPS:
        g=gcd(a,b); u,v=a//g,b//g
        assert u*s-v*r==1
        assert len(B)==len(set(B)) and len(C)==len(set(C))
        B,C=set(B),set(C)
        assert len(B)>len(C)
        assert all(0<=k<g for k,l in B|C)
        Q={((s*x-r*y)%g,-v*x+u*y) for x,y in D}
        assert independent(B,Q,g) and independent(C,Q,g)
        assert add(B,Q,g)==add(C,Q,g)
        delta=max(l for k,l in B|C)-min(l for k,l in B|C)
        bounds.append(g*(delta+u+v))
    assert max(bounds)==34
    return bounds

def closed_masks(a,b,c):
    def red(x,y):
        q,r=divmod(y,c)
        return ((x-q*b)%a)*c+r
    if len({red(0,0),red(1,0),red(0,1)})<3:
        return None
    return tuple(sum(1<<j for j in {red(x+dx,y+dy) for dx,dy in D})
                 for x in range(a) for y in range(c))

def check(n,N):
    """Enumerate independent dominating sets, stopping only on two sizes.
    dom = already dominated vertices; avail = vertices not forbidden by
    selected centers or earlier branch choices; k = number selected.
    An undominated vertex must be dominated by at least one available
    member of its closed neighborhood. Branch on the first such member
    in the final set, excluding earlier alternatives in later branches.
    """
    full=(1<<n)-1
    sizes=set(); nodes=0
    def go(dom,avail,k):
        nonlocal nodes
        nodes+=1
        if len(sizes)>1:
            return
        if dom==full:
            sizes.add(k)
            return
        missing=full^dom
        choices=None
        while missing:
            bit=missing&-missing
            missing^=bit
            u=bit.bit_length()-1
            S=N[u]&avail
            if not S:
                return
            if choices is None or S.bit_count()<choices.bit_count():
                choices=S
        while choices:
            bit=choices&-choices
            choices^=bit
            v=bit.bit_length()-1
            go(dom|N[v],avail&~N[v],k+1)
            avail^=bit
            if len(sizes)>1:
                return
    go(0,full,0)
    assert sizes
    return (next(iter(sizes)) if len(sizes)==1 else None),nodes

# (a,b,c,common subindex) with lattice generated by (a,0),(b,c).
EXPECTED={
3:[(3,1,1,1)],
4:[(2,0,2,1),(2,1,2,1),(4,1,1,1),(4,2,1,1)],
5:[(5,1,1,1),(5,2,1,1),(5,3,1,1)],
6:[(2,0,3,1),(2,1,3,1),(3,0,2,1),(3,1,2,1),(3,2,2,2),(6,1,1,2),(6,2,1,1),(6,3,1,1),(6,4,1,2)],
7:[(7,1,1,2),(7,2,1,1),(7,3,1,2),(7,4,1,1),(7,5,1,2)],
8:[(2,0,4,2),(2,1,4,2),(4,0,2,2),(4,1,2,2),(4,2,2,2),(4,3,2,2),(8,1,1,2),(8,2,1,2),(8,3,1,2),(8,4,1,2),(8,5,1,2),(8,6,1,2)],
9:[(3,0,3,3),(3,1,3,2),(3,2,3,2),(9,2,1,2),(9,3,1,2),(9,5,1,2),(9,6,1,2)],
10:[(2,0,5,2),(2,1,5,2),(5,0,2,2),(5,1,2,2),(5,2,2,2),(5,3,2,2),(10,2,1,2),(10,3,1,2),(10,4,1,2),(10,5,1,2),(10,6,1,2),(10,7,1,2)],
11:[(11,1,1,3),(11,2,1,2),(11,3,1,2),(11,4,1,2),(11,5,1,3),(11,6,1,2),(11,7,1,2),(11,8,1,2),(11,9,1,3)],
13:[(13,3,1,3),(13,9,1,3)],
14:[(2,0,7,3),(2,1,7,3),(7,0,2,3),(7,5,2,3),(14,6,1,3),(14,7,1,3)],
15:[(5,3,3,3),(5,4,3,3),(15,2,1,3),(15,6,1,3),(15,8,1,3),(15,12,1,3)],
16:[(4,2,4,4),(8,2,2,4),(8,4,2,4)],
19:[(19,7,1,4),(19,11,1,4)]
}

def census():
    observed={}; total=nodes=0
    cyclic=Counter()
    for n in range(3,35):
        for a in range(1,n+1):
            if n%a:
                continue
            c=n//a
            for b in range(a):
                N=closed_masks(a,b,c)
                if N is None:
                    continue
                total+=1
                s,nn=check(n,N)
                nodes+=nn
                if s is not None:
                    observed.setdefault(n,[]).append((a,b,c,s))
                    if gcd(gcd(a,b),c)==1:
                        cyclic[n]+=1
    assert total==859
    assert observed==EXPECTED
    assert sum(map(len,observed.values()))==81
    weights={n:k*sum(gcd(i,n)==1 for i in range(1,n+1))
             for n,k in cyclic.items()}
    assert weights=={3:2,4:6,5:12,6:18,7:30,8:36,9:36,10:48,
                     11:90,13:24,14:36,15:48,19:36}
    assert sum(weights.values())==422
    return total,nodes,weights

if __name__=="__main__":
    plane()
    print("strip bounds:",strips())
    print("HNF census:",census())
    print("PASS: plane, all 18 strips, complete 859-quotient census")
