#!/usr/bin/env python3
"""Exact order-five regression for all ten W-type profiles and both plane-free J geometries.
Coordinates (t,x,y,z,w), field arithmetic mod prime q. All proofs are analytic.
"""
from itertools import product, combinations
from collections import Counter

p=5; d=5
points=list(product(range(p),repeat=d)); N=len(points)

def add(a,b): return tuple((x+y)%p for x,y in zip(a,b))
def sub(a,b): return tuple((x-y)%p for x,y in zip(a,b))
def mul(k,a): return tuple(k*x%p for x in a)
def basis(vectors):
    B={}
    for v in vectors:
        v=list(v)
        for i,b in sorted(B.items()):
            c=v[i]
            if c: v=[(x-c*y)%p for x,y in zip(v,b)]
        if any(v):
            i=next(i for i,x in enumerate(v) if x); v=[x*pow(v[i],-1,p)%p for x in v]
            B[i]=v
    return tuple(tuple(b) for _,b in sorted(B.items()))
def flat(a,B):
    Q=[a]
    for v in B: Q=[add(x,mul(k,v)) for x in Q for k in range(p)]
    return Q

def w_construct(H,G):
    H=set(H); G=set(G)
    assert 0<len(G)<=len(H)<5 and G<=H
    blocks=[]; kinds=[]
    def put(kind,cond):
        blocks.append([v for v in points if cond(*v)]); kinds.append(kind)
    for t0 in range(1,5):
        for c in range(1,5):
            put('large',lambda t,x,y,z,w: t==t0 and (x+t*y+t*t*z)%5==c)
        for a in range(5):
            if a not in G:
                put('occupied-horizontal',lambda t,x,y,z,w: t==t0 and (x+t*y+t*t*z)%5==0 and (y+t*z)%5==a)
    for a,z0 in product(sorted(G),range(5)):
        put('transverse',lambda t,x,y,z,w: z==z0 and x==(-t*a)%5 and y==(a-t*z0)%5)
    for a in sorted(H-G):
        put('empty-horizontal-K',lambda t,x,y,z,w: t==0 and x==0 and y==a)
    for b,m in product(sorted(set(range(5))-H),range(5)):
        put('empty-rays',lambda t,x,y,z,w: t==0 and y==(m*x+b)%5 and w==m)
    for a,b in product(range(1,5),sorted(H)):
        put('empty-columns',lambda t,x,y,z,w: t==0 and x==a and a*w%5==(y-b)%5)
    return blocks,kinds

def j_construct(rotating):
    # Missing-line direction (0,1) if constant, (t,1) if rotating.
    blocks=[]; kinds=[]
    def put(kind,cond):
        blocks.append([v for v in points if cond(*v)]); kinds.append(kind)
    def X(t,x,y): return (x-t*y)%5 if rotating else x
    for r in range(1,5):
        put('large',lambda t,x,y,z,w: y==r and X(t,x,y)==0)
    for t0 in range(2,5):
        for a in range(1,5):
            put('large',lambda t,x,y,z,w: t==t0 and X(t,x,y)==a)
    for t0 in (0,1):
        for m in range(5):
            put('marked-rays',lambda t,x,y,z,w: t==t0 and y==m*X(t,x,y)%5 and (z,w)[t0]==m)
        for a,h in product(range(1,5),repeat=2):
            put('marked-columns',lambda t,x,y,z,w: t==t0 and X(t,x,y)==a and a*(z,w)[t0]%5==(y+a*h)%5)
    for t0 in range(2,5):
        put('center',lambda t,x,y,z,w: t==t0 and x==0 and y==0)
    return blocks,kinds

def verify(blocks,kinds,large_dim):
    idx={}; reps=[]; dirs=[]
    for i,block in enumerate(blocks):
        a=block[0]; B=basis(sub(x,a) for x in block)
        assert len(block)==5**len(B) and set(flat(a,B))==set(block)
        reps.append((a,B)); dirs.append(set(flat((0,)*d,B)))
        for x in block:
            assert x not in idx; idx[x]=i
    assert len(idx)==N
    assert Counter(map(len,blocks))=={25:45,125:16}
    assert len(set.intersection(*dirs))==1
    assert len(set.intersection(*(dirs[i] for i,k in enumerate(kinds) if k=='large')))==5**large_dim
    rounds=Counter()
    for i,j in combinations(range(len(blocks)),2):
        a=reps[i][0]; S={i,j}; step=0
        while True:
            B=basis(v for k in S for v in (sub(reps[k][0],a),)+reps[k][1]); dim=len(B)
            if dim==d: rounds[step]+=1; break
            T={idx[v] for v in flat(a,B)}
            assert T!=S, (i,j,dim,sorted(S))
            S=T; step+=1
    assert sum(rounds.values())==1830
    return dict(sorted(rounds.items()))

if __name__=='__main__':
    for h in range(1,5):
        for g in range(1,h+1):
            print('W',h,g,verify(*w_construct(range(1,h+1),range(1,g+1)),1),flush=True)
    for r in (False,True):
        print('J rotating',r,verify(*j_construct(r),2),flush=True)
    print('PASS: 12 inequivalent extremal partitions, all 21960 block-pair closures.')
