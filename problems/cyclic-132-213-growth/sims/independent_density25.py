#!/usr/bin/env python3
"""Independent exact arithmetic/cyclic-composition replay; standard library."""
from collections import defaultdict, Counter
from itertools import product

def labels(p):
    x, y = p[0], p[-1]
    if x > y:
        yield x-y, (2*x-y,)+p[1:-1]+(x,)
    for r in (p, p[::-1]):
        x, y = r[:2]
        if y:
            yield y, (x+2*y,)+r[2:]+(y,)
        yield x, (2*x,)+r[1:]+(x,)

def renew(k):
    h=[0]*(k+1)
    def dfs(p,cost):
        for d,q in labels(p):
            v=cost+d
            if v>k: continue
            if q[0]==2 and q[-2:]==(2,1): h[v]+=1
            else: dfs(q,v)
    dfs((2,0,2,1),0)
    return h

def potential():
    # Encode interior as a length 0,1,2 tuple of half-lower-bounds.
    states=[(b,d,I) for b in range(1,4) for d in range(1,4)
      for k in range(3) for I in product(range(1,4),repeat=k)]
    ix={s:i for i,s in enumerate(states)}
    cap=lambda t:min(3,t)
    def edge(s):
        b,d,I=s;a=cap(b+d)
        yield d,(a,d,I)
        for x,y,J in ((a,b,I),(b,a,I[::-1])):
            u=J[0] if J else y
            K=() if not J else (y,) if len(J)==1 else (1,y)
            yield u,(u,cap(x+u),K)
            K=J+(y,)
            if len(K)>2:K=(K[0],K[-1])
            yield x,(x,x,K)
    E=[[(c,ix[t]) for c,t in edge(s)] for s in states]
    D=169**3;W=[64**i*169**(3-i) for i in range(4)]
    # Independently computed exact supersolution via ceils.
    V=[1]*len(states)
    for i in range(70):
        V=[1+(sum(W[c]*V[t] for c,t in es)+D-1)//D for es in E]
    assert len(V)==117 and max(V)==97
    assert all(D+sum(W[c]*V[t] for c,t in es)<=D*v for v,es in zip(V,E))
    return V

def is_cyclic(p):
    n=sum(p); perm=[]; k=n
    for a in p:
        k-=a;perm.extend(range(k,k+a))
    i=perm[0];steps=1
    while i!=0:
        i=perm[i];steps+=1
    return steps==n

def balanced(p):
    n=sum(p);s=0
    for a in p[:-1]:
        s+=a
        if 2*s==n:return True
    return False

def direct_bal(p):
    n=sum(p);L=0
    for i,a in enumerate(p):
        R=n-L-a
        if 2*(L+a)>n:
            assert a>abs(R-L)>0
            if L>R:return direct_bal(p[::-1])[::-1]
            d=R-L;r=a%d
            return p[:i]+((r,d-r) if r else (d,))+p[i+1:]
        L+=a
    raise AssertionError(p)

def counts(N=24):
    # Unique oriented tree enumeration, independently cross-checking each
    # generated state using literal permutation cycle traversal.
    levels=defaultdict(set,{2:{(1,1)}})
    fibers=Counter();stats=[]
    for n in range(2,N+1,2):
        B=0
        for p in levels[n]:
            assert is_cyclic(p)
            for q in set([p,p[::-1]]):
                if balanced(q):B+=1
                else:
                    r=direct_bal(q)
                    assert is_cyclic(r) and balanced(r) and sum(r)<n
                    fibers[n,r]+=1
            for c,q in labels(p):
                if n+2*c<=N:levels[n+2*c].add(q)
        C=1 if n==2 else 2*len(levels[n]);stats.append((n,C,B))
    assert max(fibers.values())<=4
    return stats,max(fibers.values())

if __name__=='__main__':
    h=renew(22);S=sum(v*3**i*5**(22-i) for i,v in enumerate(h));assert S>5**22
    print('independent DFS:',h,S,5**22)
    V=potential();print('potential:',V)
    print('literal cycle check:',counts())
