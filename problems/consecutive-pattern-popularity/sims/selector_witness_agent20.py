#!/usr/bin/env python3
"""Polynomial signed-selector test with constructive short cyclic witnesses."""
from collections import defaultdict, deque, Counter
from itertools import permutations
from random import Random
from positive_radius_agent20 import rank, decide, mixed_cycle

def edges_for(S,m):
    E=defaultdict(list);R=defaultdict(list);V=set();k=m-1
    for p in sorted(S):
        a,b=rank(p[:k]),rank(p[1:]); V|={a,b};E[a].append((b,p));R[b].append(a)
    return V,E,R

def components(V,E,R):
    seen=set();finish=[]
    for start in sorted(V):
        if start in seen:continue
        seen.add(start);stack=[(start,0)]
        while stack:
            v,i=stack[-1]
            if i==len(E[v]):finish.append(v);stack.pop();continue
            stack[-1]=(v,i+1);w=E[v][i][0]
            if w not in seen:seen.add(w);stack.append((w,0))
    seen=set();out=[]
    for v in reversed(finish):
        if v in seen:continue
        C=set();q=[v]
        while q:
            u=q.pop()
            if u in seen:continue
            seen.add(u);C.add(u);q+=R[u]
        out.append(C)
    return out

def propagate(E,C,k,sgn):
    """Return signed ranks, or a path whose signed forward reachability dies."""
    j={v:0 for v in C}; paths={v:() for v in C};start={v:v for v in C}
    q=deque(sorted(C));in_q=set(C); maps={}
    for a in C:
        maps[a]=[]
        for b,p in E[a]:
            if b not in C:continue
            x=sorted(sgn*z for z in p[:k]);y=sorted(sgn*z for z in p[1:]);l=0;f=[]
            for z in x:
                while l<k and y[l]<z:l+=1
                f.append(l)
            maps[a].append((b,p,f))
    updates=0
    while q:
        a=q.popleft();in_q.remove(a)
        for b,p,f in maps[a]:
            z=f[j[a]]
            if z>=k:
                path=paths[a]+(p,)
                assert len(path)<=(k-1)*len(C)+1
                return None,(start[a],b,path)
            if z>j[b]:
                j[b]=z;paths[b]=paths[a]+(p,);start[b]=start[a];updates+=1
                if b not in in_q:q.append(b);in_q.add(b)
    assert updates<=(k-1)*len(C)
    for a in C:
        for b,p,f in maps[a]:assert j[b]>=f[j[a]]
    return j,None

def connect(E,C,a,b):
    q=deque([a]);paths={a:()}
    while q:
        v=q.popleft()
        if v==b:return paths[v]
        for w,p in E[v]:
            if w in C and w not in paths:paths[w]=paths[v]+(p,);q.append(w)
    raise AssertionError('not strongly connected')

def quotient_witness(P,k):
    t=len(P);assert t>=2*k;E=[set() for _ in range(t)]
    for i,p in enumerate(P):
        for a in range(k+1):
            for b in range(k+1):
                if p[a]<p[b]:E[(i+a)%t].add((i+b)%t)
    deg=[0]*t
    for es in E:
        for b in es:deg[b]+=1
    q=deque(i for i,d in enumerate(deg) if d==0);z=[-1]*t;c=0
    while q:
        a=q.popleft();z[a]=c;c+=1
        for b in E[a]:
            deg[b]-=1
            if deg[b]==0:q.append(b)
    assert c==t,('cyclic quotient',P)
    z=tuple(z)
    assert all(rank((z+z)[i:i+k+1])==p for i,p in enumerate(P))
    return z

def decide_fast(S,m):
    S=frozenset(S);k=m-1;V,E,R=edges_for(S,m);certs=[]
    for C in components(V,E,R):
        a,P=propagate(E,C,k,+1)
        if a is not None:certs.append((+1,a));continue
        b,Q=propagate(E,C,k,-1)
        if b is not None:certs.append((-1,b));continue
        p0,p1,p=P;q0,q1,q=Q
        assert len(p)>=k and len(q)>=k
        path=p+connect(E,C,p1,q0)+q+connect(E,C,q1,p0)
        assert len(path)<=2*k*len(C)
        z=quotient_witness(path,k)
        return z,certs
    return None,certs

def check():
    from itertools import product
    for m in (2,3,4):
        P=list(permutations(range(m))); rng=Random(20261201+m); lengths=Counter();N=(1<<len(P)) if m<=3 else 1000
        for i in range(N):
            if m<=3:S={p for j,p in enumerate(P) if i>>j&1}
            else:
                prob=rng.choice([.08,.15,.25,.5,.75]);S={p for p in P if rng.random()<prob}
            a,_=decide(S,m);b,c=decide_fast(S,m)
            assert bool(a)==bool(b),(m,S,a,b)
            lengths[len(b) if b else 0]+=1
        print('exact BFS cross-check',m,N,dict(sorted(lengths.items())),flush=True)
    for m,N in ((5,2000),(6,400),(7,100)):
        rng=Random(20261201+m);P=list(permutations(range(m)));L=Counter()
        for _ in range(N):
            prob=rng.choice([.005,.02,.08,.2,.4,.7]);S={p for p in P if rng.random()<prob}
            b,c=decide_fast(S,m);L[len(b) if b else 0]+=1
            if b:assert all(rank((b+b)[i:i+m]) in S for i in range(len(b)))
        print('constructive witness tests',m,N,'positive',N-L[0],'max length',max(L),flush=True)
    for m in (3,4,5):
        k=m-1;P=list(permutations(range(m)));W=list(product(range(2),repeat=k));buckets={w:[] for w in W};rng=Random(23+m)
        for p in P:buckets[tuple(int(a>b) for a,b in zip(p,p[1:]))].append(p)
        masks=range(1<<len(W)) if m<=4 else [rng.randrange(1<<len(W)) for _ in range(5000)]
        L=Counter()
        for mask in masks:
            V={w for i,w in enumerate(W) if mask>>i&1};S=[p for w in V for p in buckets[w]]
            b,c=decide_fast(S,m);assert bool(b)==mixed_cycle(V,k),(m,V,b);L[bool(b)]+=1
        print('sign languages',m,dict(L),flush=True)
if __name__=='__main__':check()
