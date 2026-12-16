#!/usr/bin/env python3
"""Independent exact checks for the one-extra-coordinate fort and lift."""
from collections import Counter, deque
from itertools import combinations
import random

def neighbors(v,d): return [v^(1<<i) for i in range(d)]
def duplicate(v,m): return sum(3<<(2*i) for i in range(m) if v>>i&1)
def connected(C,m):
    seen={next(iter(C))}; q=list(seen)
    for v in q:
        for w in neighbors(v,m):
            if w in C and w not in seen: seen.add(w);q.append(w)
    return seen==C

def make(C,m):
    centers={duplicate(c,m):c for c in C}; h=Counter();owner={}
    for v,c in centers.items():
        for u in neighbors(v,2*m): h[u]+=1;owner[u]=c
    assert max(h.values())<=2
    z=1<<(2*m)
    F={u for u,n in h.items() if n==1}|{v|z for v in centers}
    owner={v:owner[v] for v in F if v<z}|{v|z:c for v,c in centers.items()}
    assert all(v.bit_count()%2==1 for v in F)
    checks=Counter(w for v in F for w in neighbors(v,2*m+1))
    assert all(n>=2 for n in checks.values())
    links={v:set() for v in F}
    for u,n in checks.items():
        if n==2:
            a,b=[v for v in neighbors(u,2*m+1) if v in F]
            links[a].add(b);links[b].add(a)
    seen={next(iter(F))};q=list(seen)
    for v in q:
        for w in links[v]-seen:seen.add(w);q.append(w)
    assert seen==F
    return F,owner

def peel(W,d):
    W=set(W); actors=[]; rounds=[]
    while W:
        cnt=Counter(u for v in W for u in neighbors(v,d))
        targets={next(v for v in neighbors(u,d) if v in W):u for u,n in cnt.items() if n==1 and u not in W}
        assert targets
        W-=targets.keys();actors.extend(targets.values());rounds.append(set(targets))
    assert len(actors)==len(set(actors))
    return actors,rounds

def ordinary(W,d):
    W=set(W);t=0
    while W:
        cnt=Counter(u for v in W for u in neighbors(v,d))
        targets={next(v for v in neighbors(u,d) if v in W) for u,n in cnt.items() if n==1 and u not in W}
        assert targets
        W-=targets;t+=1
    return t

def test(C,m,root,with_lift):
    F,own=make(C,m);d=2*m+1;p=duplicate(root,m)|(1<<(2*m));W=F-{p}
    A,rounds=peel(W,d);active={root};dist={root:0};q=[root]
    for c in q:
        for w in neighbors(c,m):
            if w in C and w not in dist:dist[w]=dist[c]+1;q.append(w)
    for t,R in enumerate(rounds,1):
        new={own[v] for v in R}-active
        assert all(dist[c]<=2*t for c in new)
        for c in new:
            near={c}|(set(neighbors(c,m))&C)
            near|={w for v in tuple(near) for w in neighbors(v,m) if w in C}
            assert near&active
        active|=new
    assert len(rounds)>=(max(dist.values())+1)//2
    if with_lift:
        n=1<<d;B=set(range(n))-W;S=B|{a+n for a in A}
        assert len(S)==n
        t=ordinary(set(range(2*n))-S,d+1)
        assert t>=len(rounds)
    return len(rounds)

def gray_snake(k):
    cs=[duplicate(i^(i>>1),k) for i in range(1<<k)];P=[cs[0]]
    for a,b in zip(cs,cs[1:]):P.extend([a^( (a^b)&-(a^b)),b])
    C=set(P);assert len(C)==len(P)
    assert sum(sum(w in C for w in neighbors(v,2*k)) for v in C)==2*(len(P)-1)
    return P

def main():
    count=0
    for mask in range(1,1<<8):
        C={i for i in range(8) if mask>>i&1}
        if connected(C,3) and all(any(w not in C for w in neighbors(v,3)) for v in C):
            for root in C:test(C,3,root,True);count+=1
    print('exhaustive dimension-3 rooted admissible sets:',count)
    rng=random.Random(67);count=0
    for _ in range(500):
        C={i for i in range(16) if rng.random()<.45}
        if C and connected(C,4) and all(any(w not in C for w in neighbors(v,4)) for v in C):
            test(C,4,min(C),True);count+=1
    print('dimension-4 sampled admissible sets:',count)
    for k in (2,3):
        P=gray_snake(k);t=test(set(P),2*k,P[0],True)
        print('Gray snake',k,'edges',len(P)-1,'base peeling time',t)
if __name__=='__main__':main()
