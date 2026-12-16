#!/usr/bin/env python3
"""Independent exact diagnostics for long-thread unimodality.
Only Python standard library. The manuscript's proof is analytic; these
checks exercise the closure sandwich, exchange obstruction and integer ranks.
"""
from itertools import combinations
from math import comb
import random


def adjacency(n, edges):
    g=[set() for _ in range(n)]
    for u,v in edges:
        g[u].add(v);g[v].add(u)
    return g


def closure(g, blue, allowed=None):
    if allowed is None: allowed=set(range(len(g)))
    blue=set(blue)
    while True:
        force=set()
        for u in blue:
            w=(g[u]&allowed)-blue
            if len(w)==1: force.update(w)
        if not force: return blue
        blue.update(force)


def all_sets(v):
    a=sorted(v)
    for mask in range(1<<len(a)):
        yield {a[i] for i in range(len(a)) if mask>>i&1}


def core(g, paths):
    interior=set(); ends=set()
    for p in paths:
        assert len(p)>=4 and len(set(p))==len(p)
        assert all(v in g[u] for u,v in zip(p,p[1:]))
        assert not interior.intersection(p[1:-1])
        assert all(len(g[v])==2 for v in p[1:-1])
        interior.update(p[1:-1]);ends.update((p[0],p[-1]))
    assert not ends&interior
    C=set(range(len(g)))-interior
    B=closure(g,ends,C)
    R=C-B
    return C,B,R


def good(W,paths):
    return all(any(u not in W and v not in W for u,v in zip(p[1:-1],p[2:-1])) for p in paths)


def exact_sandwich(g,paths):
    n=len(g);V=set(range(n));C,B,R=core(g,paths)
    acceptable={frozenset(W) for W in all_sets(R) if closure(g,C-W,C)==C}
    q=[0]*(len(R)+1)
    for W in acceptable:q[len(W)]+=1
    f=[0]*(n+1);lo=[0]*(n+1);hi=[0]*(n+1)
    for W in all_sets(V):
        feasible=closure(g,V-W)==V
        proj=frozenset(W&R) in acceptable
        ok=good(W,paths)
        assert not feasible or proj
        if ok: assert feasible==proj
        f[len(W)]+=feasible;lo[len(W)]+=ok and proj;hi[len(W)]+=proj
    assert hi==mul(q,binomial(n-len(R)))+[0]*(n+1-len(mul(q,binomial(n-len(R)))))
    assert all(a<=b<=c for a,b,c in zip(lo,f,hi))
    return 1<<n

# Integer polynomial arithmetic (Kronecker packing for long convolutions).
def trim(a):
    while len(a)>1 and not a[-1]:a.pop()
    return a

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)

def sub(a,b):
    c=add(a,[-x for x in b]);assert all(x>=0 for x in c);return c

def shift(a):return trim([0]+a)

def mul(a,b):
    if not any(a) or not any(b):return [0]
    if min(len(a),len(b))<=16:
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):c[i+j]+=x*y
        return trim(c)
    # Each coefficient is <= min(len(a),len(b))*max(a)*max(b), so no carry.
    w=(max(a).bit_length()+max(b).bit_length()+min(len(a),len(b)).bit_length()+7)//8
    A=int.from_bytes(b''.join(x.to_bytes(w,'little') for x in a),'little')
    B=int.from_bytes(b''.join(x.to_bytes(w,'little') for x in b),'little')
    c=(A*B).to_bytes(w*(len(a)+len(b)-1),'little')
    return trim([int.from_bytes(c[i:i+w],'little') for i in range(0,len(c),w)])

def binomial(n):
    a=[1]
    for k in range(n):a.append(a[-1]*(n-k)//(k+1))
    return a

def demand_path(n):
    if n==0:return [0]
    a=[0]*(n+1)
    for b in range((n-1)//2+1):a[n-b]=comb(n-1-b,b)
    return a

def path_profile(n):
    C=demand_path(n);B=demand_path(n-1)
    return sub(sub(binomial(n),B),C),B,C

def combine(profiles):
    P,Q,R,S=[1],[1],[0],[0]
    for A,B,C in profiles:
        F=add(A,B)
        P,Q,R,S=mul(P,F),mul(Q,B),add(mul(R,F),mul(P,C)),add(mul(S,B),mul(Q,C))
    return add(P,shift(sub(P,Q))),add(R,shift(sub(R,S))),shift(add(Q,S))

def tree_profile(g,root,par=-1):
    # Compress a pendant path at any root of a degree-two chain.
    u,p=root,par;length=1
    while True:
        kids=g[u]-{p}
        if not kids:return path_profile(length)
        if len(kids)>1:break
        v=next(iter(kids));p,u=u,v;length+=1
    a=combine(tree_profile(g,v,u) for v in g[u]-{p})
    for _ in range(length-1):a=combine([a])
    return a


def check_large_tree(g,paths,root,s):
    C,B,R=core(g,paths);m=len(R);n=len(g);N=n-m;t=len(paths)
    e,d=t*7**s,8**s
    assert N>=32 and 16*m*m<=N and 16*s<=N and 2*N*e<d
    q=[0]*(m+1)
    for W in all_sets(R):
        if closure(g,C-W,C)==C:q[len(W)]+=1
    P=mul(q,binomial(N));F=add(*tree_profile(g,root)[:2]);F+= [0]*(n+1-len(F));P+=[0]*(n+1-len(P))
    assert all(a<=b for a,b in zip(F,P))
    for k in range(n//2+1):assert d*F[k]>=(d-e)*P[k]
    for k in range(N//2):assert F[k+1]>F[k]
    for k in range(N//2,n//2+1):assert F[k]**2>F[k-1]*F[k+1]
    for k in range(n//2,n):assert F[k]>=F[k+1]
    mode=max(range(n+1),key=F.__getitem__)
    print('large tree',n,'core',m,'mode',mode,'PASS')


def subdivide(n,edges,lengths):
    out=[];paths=[]
    for (u,v),ell in zip(edges,lengths):
        p=[u]+list(range(n,n+ell))+[v];n+=ell
        out.extend(zip(p,p[1:]));paths.append(p)
    return adjacency(n,out),paths


def attach_long(n,edges,root,lengths):
    paths=[];out=list(edges)
    for ell in lengths:
        p=[root]+list(range(n,n+ell+1));n+=ell+1
        out.extend(zip(p,p[1:]));paths.append(p)
    return adjacency(n,out),paths


def check_exchange():
    g=adjacency(9,[(0,1),(1,2),(2,3),(3,4),(0,5),(5,6),(6,7),(5,8)])
    W={1,4,5,8};D={2,3,6,7};V=set(range(9));pairs=[]
    for S in all_sets(D):
        if closure(g,V-(W|S))==V and closure(g,V-(W|(D-S)))==V:pairs.append(S)
    assert pairs==[{2,3,6},{7}]
    print('nine-vertex fixed intersection/union obstruction PASS')


def main():
    rng=random.Random(74105);count=0
    # Literal closure checks on varied graphs (including cycles/disconnected bases).
    for _ in range(150):
        h=rng.randint(2,6)
        all_edges=list(combinations(range(h),2));rng.shuffle(all_edges)
        edges=all_edges[:rng.randint(1,min(7,len(all_edges)))]
        lens=[0]*len(edges)
        for i in range(rng.randint(1,min(3,len(edges)))):lens[i]=rng.randint(2,3)
        if h+sum(lens)>13:continue
        g,p=subdivide(h,edges,lens);selected=[x for x in p if len(x)>=4 and rng.random()<.8]
        if not selected:selected=[x for x in p if len(x)>=4][:1]
        count+=exact_sandwich(g,selected)
    print('literal sandwich masks',count,'PASS')
    check_exchange()
    # The explicit binomial curvature estimate holds for arbitrary nonnegative Q.
    checks=0
    for m in range(16):
        for rep in range(4):
            N=max(32,16*m*m)+rng.randint(0,30)
            q=[rng.randrange(10**12) if rng.random()<.5 else 0 for _ in range(m+1)]
            q[0]=max(q[0],1);p=mul(q,binomial(N))
            for k in range(N//2,(N+m)//2+1):
                assert N*p[k-1]*p[k+1]<(N-1)*p[k]**2
                checks+=1
    print('exact arbitrary-Q central curvature checks',checks,'PASS')
    for h,edges,root,lengths,s in [
        (5,[(0,1),(0,2),(0,3),(0,4)],0,[2304],128),
        (9,[(0,1),(1,2),(2,3),(3,4),(0,5),(5,6),(6,7),(5,8)],0,[2304],128),
        (5,[(0,1),(1,2),(0,3),(3,4)],0,[1100,1100],80),
    ]:
        g,p=attach_long(h,edges,root,lengths);check_large_tree(g,p,root,s)

if __name__=='__main__':main()
