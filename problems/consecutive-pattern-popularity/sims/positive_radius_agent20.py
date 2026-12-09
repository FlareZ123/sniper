#!/usr/bin/env python3
"""Finite cyclic-witness test; exact diagnostic against direct cycle enumeration."""
from collections import deque, Counter
from itertools import permutations, product, combinations
from random import Random

def rank(xs):
    return tuple(sorted(range(len(xs)),key=xs.__getitem__).index(i) for i in range(len(xs)))

def total_rows(order):
    return tuple(sum(1<<j for j in range(len(order)) if order[i]<order[j]) for i in range(len(order)))

def closure(rows):
    rows=list(rows); n=len(rows)
    for i in range(n):
        for j in range(n):
            if rows[j]>>i&1: rows[j]|=rows[i]
    return None if any(rows[i]>>i&1 for i in range(n)) else tuple(rows)

def extend(state,p,k):
    old=2*k
    for a in range(k):
        for b in range(k):
            if bool(state[k+a]>>(k+b)&1)!=(p[a]<p[b]): return None
    rows=list(state)+[0]
    for i in range(k):
        a=k+i
        if p[i]<p[k]: rows[a]|=1<<old
        else: rows[old]|=1<<a
    rows=closure(rows)
    if rows is None:return None
    keep=list(range(k))+list(range(k+1,2*k+1))
    return tuple(sum(1<<b for b,j in enumerate(keep) if rows[i]>>j&1) for i in keep)

def compatible_orders(state,k):
    first=sorted(range(k),key=lambda i:-(state[i]&((1<<k)-1)).bit_count())
    last=sorted(range(k,2*k),key=lambda i:-(state[i]>>k).bit_count())
    for a in combinations(range(2*k),k):
        aset=set(a); b=[j for j in range(2*k) if j not in aset]
        v=[0]*(2*k)
        for i,j in zip(first,a):v[i]=j
        for i,j in zip(last,b):v[i]=j
        if all(not (state[i]>>j&1) or v[i]<v[j] for i in range(2*k) for j in range(2*k)):
            yield tuple(v)

def closing(state,S,k):
    for v in compatible_orders(state,k):
        w=v[k:]+v[:k]
        if all(rank(w[i:i+k+1]) in S for i in range(k)):return v
    return None

def witness(start,ps,end,k):
    n=2*k+len(ps); edges=[set() for _ in range(n)]
    def add(ids,order):
        for i,j in product(range(len(ids)),repeat=2):
            if order[i]<order[j]:edges[ids[i]].add(ids[j])
    add(list(range(2*k)),start)
    for t,p in enumerate(ps):add(list(range(k+t,2*k+t+1)),p)
    add(list(range(k))+list(range(n-k,n)),end)
    indeg=[0]*n
    for es in edges:
        for j in es:indeg[j]+=1
    q=deque(i for i,d in enumerate(indeg) if d==0); ans=[-1]*n; t=0
    while q:
        i=q.popleft();ans[i]=t;t+=1
        for j in edges[i]:
            indeg[j]-=1
            if not indeg[j]:q.append(j)
    assert t==n
    return tuple(ans)

def decide(S,m):
    k=m-1; S=frozenset(S)
    initial=[]
    for v in permutations(range(2*k)):
        if all(rank(v[i:i+m]) in S for i in range(k)):
            initial.append((total_rows(v),v))
    seen={}; q=deque()
    # A separate first-append layer guarantees n>=2k+1.
    for st,v in initial:
        for p in S:
            nxt=extend(st,p,k)
            if nxt is not None and nxt not in seen:
                seen[nxt]=(v,(p,));q.append(nxt)
    while q:
        st=q.popleft(); v,ps=seen[st]
        c=closing(st,S,k)
        if c is not None:
            ans=witness(v,ps,c,k); n=len(ans)
            assert all(rank((ans+ans)[i:i+m]) in S for i in range(n))
            return ans,len(seen)
        for p in S:
            nxt=extend(st,p,k)
            if nxt is not None and nxt not in seen:
                seen[nxt]=(v,ps+(p,));q.append(nxt)
    return None,len(seen)

def direct_masks(m,limit):
    k=m-1; pats=list(permutations(range(m))); idx={p:i for i,p in enumerate(pats)}
    masks={}
    for n in range(2*k+1,limit+1):
        for tail in permutations(range(1,n)):
            a=(0,)+tail; b=a+a; mask=0
            for i in range(n):mask |= 1<<idx[rank(b[i:i+m])]
            masks.setdefault(mask,n)
    return masks

def desc(p):return tuple(int(a>b) for a,b in zip(p,p[1:]))

def mixed_cycle(W,k):
    V=set(w[:-1] for w in W)|set(w[1:] for w in W)
    g={v:[w[1:] for w in W if w[:-1]==v] for v in V}
    for v in V:
        q=list(g[v]);seen=set()
        while q:
            u=q.pop()
            if u in seen:continue
            seen.add(u);q+=g[u]
        if v in seen and len(set(v))>1:return True
    if k==1:return (0,) in W and (1,) in W
    a=(0,)*(k-1);b=(1,)*(k-1)
    def reach(a,b):
        q=[a];seen=set()
        while q:
            u=q.pop()
            if u==b:return True
            if u in seen:continue
            seen.add(u);q+=g.get(u,[])
        return False
    return reach(a,b) and reach(b,a)

def main():
    p=list(permutations(range(3))); masks=direct_masks(3,9)
    lengths=Counter(); tested=0
    for mask in range(1<<len(p)):
        S={x for i,x in enumerate(p) if mask>>i&1}; a,ns=decide(S,3)
        known=any(v&~mask==0 for v in masks)
        assert bool(a)==known,(S,a,known)
        lengths[len(a) if a else 0]+=1;tested+=1
    print('all m=3:',tested,'shortest cyclic witness lengths',dict(sorted(lengths.items())))
    rng=Random(20261201);p=list(permutations(range(4)));masks=direct_masks(4,9)
    tested=0; positive=0; beyond=0
    for _ in range(240):
        prob=rng.choice([.08,.15,.25,.5,.75]);S={x for x in p if rng.random()<prob};mask=sum(1<<i for i,x in enumerate(p) if x in S)
        a,ns=decide(S,4);known=any(v&~mask==0 for v in masks)
        assert not known or a
        if a:
            positive+=1
            if len(a)<=9:assert known
            else:beyond+=1
        tested+=1
    print('m=4 random direct checks:',tested,'positive:',positive,'beyond direct cutoff:',beyond)
    tested=0
    for m in (3,4):
        k=m-1; p=list(permutations(range(m)));words=list(product(range(2),repeat=k))
        for mask in range(1<<len(words)):
            W={w for i,w in enumerate(words) if mask>>i&1};S={x for x in p if desc(x) in W}
            a,_=decide(S,m)
            assert bool(a)==mixed_cycle(W,k),(m,W,a)
            tested+=1
    print('descent-only m=3,4 all sign languages:',tested,'passed')
if __name__=='__main__':main()
