#!/usr/bin/env python3
"""Exact seed coverage and literal finite counterexamples for short-weights-agent39.md."""
from collections import defaultdict, deque
from itertools import product

def comps(n, k):
    if k == 1:
        yield (n,)
        return
    for i in range(n+1):
        for t in comps(n-i,k-1):
            yield (i,)+t

def expected(k,m,l,x,y,p,u,v,s):
    if k == 2:
        assert m == 1
        if l: return u+v+s==0 or u>0 or s>=2 or (s>0 and v>0)
        if x or p: return u+s>0
        assert y
        return s>=2 or (s>=1 and u+v>0) or (u>0 and v>0)
    if m == 2:
        if (l,x,y,p)==(2,0,0,0): return u+v+s==0 or u>0 or s>=2 or (s>0 and v>0)
        if (l,x,y,p)==(0,0,2,0): return s>0 or (u>0 and v>0)
        if (l,x,y,p) in [(0,2,0,0),(1,0,1,0)]: return u+s>0
        if (l,x,y,p) in [(0,1,1,0),(1,0,0,1)]: return u+v+s>0
        return True
    assert m == 3
    if (l,x,y,p)==(0,0,3,0): return s>0 or (u>0 and v>0)
    if (l,x,y,p) in [(0,3,0,0),(1,0,2,0),(2,0,1,0)]: return u+s>0
    if l==3: return u+v+s==0 or u+s>0
    return True

def slots_of(r):
    k,m,l,x,y,p,u,v,s=r
    mat=(l,x+p,y,x,u,s+p,y+p,s,v)
    return [(j//3+1,j%3+1) for j,c in enumerate(mat) for _ in range(c)]

def seeds(k,m):
    C=2*(k-1)
    for l,x,y,p in comps(m,4):
        base=m+2*x+3*y+5*p
        done=set()
        for d in range(3*C+1):
            for uv in comps(d,3):
                if max(uv)>C: continue
                u,v,s=uv
                if not expected(k,m,l,x,y,p,u,v,s): continue
                if not any(uv[i]>0 and tuple(t-(j==i) for j,t in enumerate(uv)) in done
                           and base+sum(t*w for t,w in zip(uv,(2,3,5)))-w >= (k-1)*(w-1)
                           for i,w in enumerate((2,3,5))):
                    yield (k,m,l,x,y,p,u,v,s)
                done.add(uv)

def edges(k,slots):
    for labels in product(range(k),repeat=len(slots)):
        l=[0]*k;r=[0]*k
        for (a,b),i in zip(slots,labels):
            l[i]+=a;r[i]+=b
        yield tuple(l),tuple(r)

def aligned(k,slots):
    N=sum(a for a,b in slots)
    assert N==sum(b for a,b in slots)
    par={}
    def root(x):
        while x in par:
            x=par[x]
        return x
    for x,y in edges(k,slots):
        a,b=root((0,x)),root((1,y))
        if a!=b: par[a]=b
    return all(root((0,x))==root((1,x)) for x in comps(N,k))

def perm(t):
    from itertools import permutations
    return set(permutations(t))

def closed(k,r,L,R,w):
    slots=slots_of(r);N=sum(a for a,b in slots)
    if k==2:
        L={(x,N-x) for x in L};R={(x,N-x) for x in R};w=(w,N-w)
    assert w in L and w not in R
    assert all((x in L)==(y in R) for x,y in edges(k,slots)),r

def main():
    allseeds=[]
    for k,m,expected_count in [(2,1,12),(3,2,21),(3,3,27)]:
        P=list(seeds(k,m))
        assert len(P)==expected_count
        for r in P: assert aligned(k,slots_of(r)),r
        allseeds+=P
    closed(2,(2,1,1,0,0,0,0,0,1),{2,4},{3},2)
    closed(2,(2,1,0,0,1,0,0,0,1),{1,2,6},{3,7,8},1)
    closed(3,(3,2,0,1,1,0,0,0,0),perm((1,1,5)),perm((2,2,3)),(1,1,5))
    closed(3,(3,2,1,0,0,1,0,0,0),perm((1,2,4))|perm((2,2,3)),
           perm((1,3,3))|perm((2,2,3)),(1,2,4))
    closed(3,(3,2,2,0,0,0,0,0,1),{(1,2,4),(1,4,2)},{(1,3,3)},(1,2,4))
    print("PASS",len(allseeds),"positive seeds and 5 closed-set counterexamples")
if __name__=="__main__": main()
