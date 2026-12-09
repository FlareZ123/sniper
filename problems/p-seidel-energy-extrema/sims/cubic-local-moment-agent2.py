#!/usr/bin/env python3
"""Exact standard-library certificate for local shifted energy in cubic graphs.

No numerical optimizer or floating-point arithmetic is used. See the proof
cubic-all-p-agent2.md for why the local enumerations exhaust cubic graphs.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb
from collections import defaultdict

DEN = 10**6
POLYS = (
    (794336,1997734,568744,-467567,65226,33733,-7906),
    (183785,1219698,1630534,-254472,-224586,17332,12801),
    (118326,891507,1282767,-87905,-84039),
    (-384052,-113947,1389665,119899,-101609),
    (-214997,420424,1778154,47037,-237587,-6301,12970),
    (774001,2017611,644114,-558405,74755,48510,-11539),
    (985384,2118940,-124372,-711864,284493,69067,-27256),
    (999000,2000222,-110667,-185210,74025),
)
TRACE_REFINE = {(0,19),(0,21),(0,23),(2,17),(2,19),(2,21),(4,19)}
LOW_REFINE = {(2,19),(2,21),(4,17),(4,19)}
HIGH_REFINE = {(4,19)}
LOW_POLYS = (
    (-213941,392102,503099,-86640,-84270,2728,4130),
    (-131035,443964,275503,-75368,-25340),
    (-63508,595899,85984,-208633,33246,16096,-4772),
)
HIGH_POLYS = (
    (-36188,216037,199665,-35297,-17986),
    (-68374,166141,234413,11110,-17564,-5354,-168),
)
Q=(0,F(1,3),F(11,36),F(-1,18),F(-1,36))
TL=(0,F(1,6),F(1,6));TR=(2,F(-1,6),F(-1,6))
TRACE_PIECES=((-3,F(-1,2),(-1,-2)),(F(-1,2),3,(1,2)))
LOW_PIECES=((-3,-1,Q),(-1,0,(0,F(27,25),F(27,25))),(0,2,Q),(2,3,TR))
HIGH_PIECES=((-3,-1,TL),(-1,0,(0,F(9,25),F(9,25))),(0,2,TL),(2,3,Q))
EXCEPTION = (1,0,3,4,19,40,147)
TIPS = (1,0,3,2,21)


def certify_polynomial(p,pieces):
    """Prove p(x)/DEN <= the piecewise target by exact Bernstein coefficients."""
    def rec(a,b,base,depth):
        d=max(len(p),len(base))-1
        c=[F(-(p[k] if k<len(p) else 0),DEN)+(base[k] if k<len(base) else 0)
           for k in range(d+1)]
        # Power coefficients of target(x)-p(x)/DEN after x=a+(b-a)t.
        z = [sum(c[k]*comb(k,j)*a**(k-j)*(b-a)**j
                 for k in range(j,d+1)) for j in range(d+1)]
        bern = [sum(z[j]*F(comb(i,j),comb(d,j)) for j in range(i+1))
                for i in range(d+1)]
        if min(bern) >= 0:
            return 1, depth
        assert depth < 6, (p,a,b,bern)
        mid = (a+b)/2
        n1,d1=rec(a,mid,base,depth+1)
        n2,d2=rec(mid,b,base,depth+1)
        return n1+n2,max(d1,d2)
    counts=[rec(F(a),F(b),base,0) for a,b,base in pieces]
    return sum(n for n,d in counts),max(d for n,d in counts)


@lru_cache(None)
def partitions(stubs):
    """Unlabeled partitions into nonempty blocks of size <=3, distinct labels."""
    if not stubs:
        return ((),)
    a=stubs[0]; out=set()
    for k in range(min(2,len(stubs)-1)+1):
        for inds in combinations(range(1,len(stubs)),k):
            block=(a,)+tuple(stubs[i] for i in inds)
            if len(set(block)) != len(block):
                continue
            rem=tuple(x for i,x in enumerate(stubs) if i!=0 and i not in inds)
            for rest in partitions(rem):
                out.add(tuple(sorted((block,)+rest)))
    return tuple(sorted(out))


def advance(adj, v):
    return tuple(sum(v[j] for j in row) for row in adj)


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def census(refine,skip_k33=False):
    """Return every required exact moment vector, using radius <=3."""
    basic=set(); moments=set(); refined=defaultdict(set); structures=0
    neigh_pairs=list(combinations(range(1,4),2))
    for mask in range(8):
        inside=[e for i,e in enumerate(neigh_pairs) if mask>>i&1]
        left=[2]*3
        for a,b in inside:
            left[a-1]-=1;left[b-1]-=1
        stubs=tuple(i+1 for i,c in enumerate(left) for _ in range(c))
        for blocks in partitions(stubs):
            k=len(blocks); n=4+k
            adj=[set() for _ in range(n)]
            def add(a,b):
                adj[a].add(b);adj[b].add(a)
            def delete(a,b):
                adj[a].remove(b);adj[b].remove(a)
            for a,b in [(0,j) for j in range(1,4)]+inside+[(a,4+i) for i,bl in enumerate(blocks) for a in bl]:
                add(a,b)
            v1=advance(adj,(1,)+(0,)*(n-1));v2=advance(adj,v1)
            m=(1,0,3,dot(v1,v2),dot(v2,v2)); basic.add(m)
            if m[3] == 6:  # root lies in an isolated K4
                assert m == (1,0,3,6,21)
                continue
            if skip_k33 and m[3:] == (0,27): # isolated K3,3
                continue
            if m[3:] not in refine:
                moments.add(m);continue
            weights=tuple(len(bl) for bl in blocks)
            residual=[3-w for w in weights]
            possible=[(i,j) for i,j in combinations(range(k),2)
                      if residual[i] and residual[j]]
            def rec(i):
                nonlocal structures
                if i==len(possible):
                    structures+=1
                    v3=advance(adj,v2)
                    m5=dot(v2,v3);m6=dot(v3,v3)
                    stubs3=tuple(j for j,r in enumerate(residual) for _ in range(r))
                    for ext in partitions(stubs3):
                        # Each depth-3 vertex contributes (sum parent weights)^2.
                        extra=sum(sum(weights[j] for j in block)**2 for block in ext)
                        mm=m+(m5,m6+extra)
                        moments.add(mm);refined[m].add(mm)
                    return
                a,b=possible[i]
                rec(i+1)
                if residual[a] and residual[b]:
                    add(a+4,b+4);residual[a]-=1;residual[b]-=1
                    rec(i+1)
                    residual[a]+=1;residual[b]+=1;delete(a+4,b+4)
            rec(0)
    assert len(basic)==13
    assert refined[(1,0,3,4,19)]=={EXCEPTION}
    return moments,refined,structures


def verify(name,polys,pieces,refine,skip_k33,expected,threshold):
    bern=[certify_polynomial(p,pieces) for p in polys]
    moments,refined,structures=census(refine,skip_k33)
    assert (len(moments),structures,sum(map(len,refined.values())))==expected
    margins=[]
    for m in sorted(moments):
        t=threshold(m)
        lower=max(dot(p,m) for p in polys if len(p)<=len(m))
        assert lower>=t,(m,lower,t)
        margins.append((lower-t,m))
    print(name,'Bernstein leaf intervals / max depths:',bern)
    print(name,'profiles / refined skeletons / refined profiles:',expected)
    print(name,'minimum exact margin / 10^6:',min(margins)[0])
    return moments


def main():
    # Exact logarithm comparison for the low-exponent scalar chord bound.
    assert 7**6713 > 5**8100
    verify('TRACE',POLYS,TRACE_PIECES,TRACE_REFINE,False,(93,192,88),
           lambda m:2440000 if m==EXCEPTION else 2670000 if m[:5]==TIPS else 2510000)
    verify('LOW',LOW_POLYS,LOW_PIECES,LOW_REFINE,True,(17,18,10),
           lambda m:62000 if m==EXCEPTION else 142000 if m[:5]==TIPS else 105000)
    verify('HIGH',HIGH_POLYS,HIGH_PIECES,HIGH_REFINE,True,(11,3,1),lambda m:105000)
    print('PASS: trace-norm gap; strict normalized chord deficit > 1/10 per non-K4 vertex.')

if __name__=='__main__':
    main()
