"""Exact checks for extrema-class representatives and aligned strips."""
from itertools import permutations, combinations
from collections import defaultdict
from random import Random

def box(p):
    for i,j,k,l in combinations(range(len(p)),4):
        a,b,c,d=(p[t] for t in (i,j,k,l))
        if b<a<d<c and sum(b<=p[t]<=c for t in range(i,l+1))==4:
            return i,j,k,l
    return None

def shape(p, sign):
    if not p: return ()
    i=min(range(len(p)),key=lambda i:sign*p[i])
    return (shape(p[:i],sign),shape(p[i+1:],sign))

def pair(p): return shape(p,1),shape(p,-1)

def canon(p):
    n=len(p); pred=[set() for _ in p]
    for i in range(n):
        lo=hi=i
        for j in range(i,n):
            if p[j]<p[lo]:lo=j
            if p[j]>p[hi]:hi=j
            if lo!=j:pred[j].add(lo)
            if hi!=j:pred[hi].add(j)
            if lo!=i:pred[i].add(lo)
            if hi!=i:pred[hi].add(i)
    remaining=set(range(n));q=[-1]*n
    for a in range(n):
        x=max(i for i in remaining if not pred[i]&remaining)
        q[x]=a;remaining.remove(x)
    return tuple(q)

def strip(cols):
    m=len(cols[0]);return tuple(c*m+cols[c][r] for r in range(m) for c in range(len(cols)))

def compat(p,q):
    m=len(p)
    for i in range(m):
        for j in range(i+1,m):
            L=sorted(range(i,j+1),key=lambda r:-p[r])[:3]
            H=sorted(range(i,j+1),key=lambda r:q[r])[:3]
            if L[0]==i and H[0]==j and L[1]<=H[1]:return False
            if len(H)==3 and H[:2]==[i,j]:
                b=max(range(i+1,j+1),key=lambda r:p[r])
                if b<=H[2] and H[2]<j:return False
            if len(L)==3 and L[:2]==[j,i]:
                c=min(range(i,j),key=lambda r:q[r])
                if i<L[2]<=c:return False
    return True

if __name__=='__main__':
    ns=classes=strips=pairs=0;rng=Random(46)
    for m in range(1,8):
        reps={}; edges=defaultdict(list); av=[]
        for p in permutations(range(m)):
            ns+=1; key=pair(p);q=canon(p)
            assert pair(q)==key and box(q) is None
            assert reps.setdefault(key,q)==q
            if box(p) is None:
                edges[key[0]].append(p);av.append(p)
        classes+=len(reps)
        if m<=5:
            for opts in edges.values():
                for p in opts:
                    for q in edges[pair(p)[1]]:
                        assert box(strip([p,q])) is None
                        strips+=1
            for p in av:
                for q in av:
                    assert compat(p,q)==(box(strip([p,q])) is None)
                    pairs+=1
        for _ in range(200):
            cols=[rng.choice(rng.choice(list(edges.values())))]
            for j in range(3):cols.append(rng.choice(edges[pair(cols[-1])[1]]))
            assert box(strip(cols)) is None;strips+=1
        print(m,ns,classes,strips,pairs,flush=True)
    print('PASS',ns,classes,strips,pairs)
