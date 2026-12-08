#!/usr/bin/env python3
"""Exact certificate for the degree-5 boundary-hole example and its onset.

Only standard library, no numerical approximations.
The manuscript proves completeness of the envelope reduction.
"""
from collections import defaultdict, deque, Counter
from itertools import product

d=5
u=(0,2,0,2,1)
v=(1,0,3,1,0)
n=5
qgens=((0,2,4),(1,0,0),(0,1,0),(0,0,1),(3,0,3))

def addq(p,q):
    return tuple((a+b)%d for a,b in zip(p,q))

def comps(k,n):
    if n==1:
        yield (k,)
        return
    for a in range(k+1):
        for z in comps(k-a,n-1):
            yield (a,)+z

def qdist():
    D={(0,0,0):0}
    queue=deque(D)
    while queue:
        p=queue.popleft()
        for g in qgens:
            q=addq(p,g)
            if q not in D:
                D[q]=D[p]+1
                queue.append(q)
    assert len(D)==125
    maxima=[(q,D[q]) for q in D
            if all(D[addq(q,g)]<D[q] for g in qgens)]
    assert len(maxima)==4 and all(k==8 for q,k in maxima)
    print("quotient distance counts",sorted(Counter(D.values()).items()),
          "local maxima",sorted(maxima))
    return D

mixed=[(s+t,tuple(s*x+t*y for x,y in zip(u,v)))
       for s,t in product(range(d),repeat=2)]

def capacity(a):
    return max(h+sum((x-y)//d for x,y in zip(a,b))
               for h,b in mixed if all(y<=x for x,y in zip(a,b)))

def minimal(xs):
    xs=set(xs)
    return [x for x in xs if not any(y!=x and
             all(a<=b for a,b in zip(y,x)) for y in xs)]

def envelopes(E):
    requirements=[defaultdict(list) for _ in range(n)]
    for i in range(n):
        for h,b in mixed:
            for tail in comps(E,n-1):
                slack=tail[:i]+(0,)+tail[i:]
                w=tuple(b[j]+slack[j]-(i==j) for j in range(n))
                requirements[i][tuple(x%d for x in w)].append(w)
    common=set.intersection(*(set(M) for M in requirements))
    envs=set()
    for r in common:
        for ws in product(*(minimal(M[r]) for M in requirements)):
            a=tuple(map(max,zip(*ws)))
            assert min(a)>=0 and (sum(a)+1-E)%d==0
            envs.add(a)
    return common,envs

def main():
    D=qdist()
    assert D[(0,0,2)]==2
    for E in range(4):
        residues,envs=envelopes(E)
        socles=[]
        for a in envs:
            k=(sum(a)+1-E)//d
            assert k>=1
            assert all(capacity(tuple(x+(j==i) for j,x in enumerate(a)))>=k
                       for i in range(n))
            if capacity(a)<k:
                socles.append((k,a))
        print("E",E,"common residues",len(residues),"envelopes",len(envs),
              "socles",sorted(socles))
        if E<3:
            assert not envs
        else:
            assert len(residues)==25 and len(envs)==27
            assert socles==[(7,(4,8,12,9,4))]
    # Check finite capacity table at the persistent witness. The analytic
    # proof handles all r; these sample r are supplementary.
    a=(4,8,12,9,4)
    for r in range(50):
        ar=(a[0]+5*r,*a[1:])
        assert capacity(ar)==6+r
        assert all(capacity(tuple(x+(j==i) for j,x in enumerate(ar)))==7+r
                   for i in range(n))
    print("PASS exact obstruction minimum 4, actual eventual minimum 3, onset 7")

if __name__=="__main__":
    main()
