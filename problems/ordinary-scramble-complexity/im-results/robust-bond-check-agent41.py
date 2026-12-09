#!/usr/bin/env python3
"""Exact small-instance checker: all low cuts, all (k-1)-sets, exact orientation CSP."""
from itertools import combinations
from functools import lru_cache
from random import Random
from collections import Counter

def oracle(n, edges, k, allowed=None):
    if n < k or (allowed is not None and allowed.bit_count() < k): return False
    allv = (1 << n) - 1
    adj = [0]*n
    for u,v in edges: adj[u] |= 1<<v; adj[v] |= 1<<u
    masks = [(1<<u)|(1<<v) for u,v in edges]
    cuts = []
    for s in range(1,1<<(n-1)):
        c=0
        for m in masks:
            if s&m not in (0,m):
                c+=1
                if c>=k: break
        if c<k: cuts.append(s)
    @lru_cache(None)
    def requirements(e):
        p=q=0
        for i,s in enumerate(cuts):
            if e&s==e: p|=1<<i
            elif not e&s: q|=1<<i
        return p,q
    def components(s):
        while s:
            comp=front=s&-s; s^=comp
            while front:
                v=front&-front; front^=v
                x=adj[v.bit_length()-1]&s; s^=x; comp|=x; front|=x
            yield comp
    clauses=set()
    for h in combinations(range(n),k-1):
        opts=set(requirements(e) for e in components(allv^sum(1<<v for v in h)) if allowed is None or e&allowed)
        if not opts: return False
        if (0,0) in opts: continue
        clauses.add(frozenset((p,q) for p,q in opts if not any((r,s)!=(p,q) and r&p==r and s&q==s for r,s in opts)))
    clauses=sorted(clauses,key=len)
    @lru_cache(None)
    def solve(p,q):
        best=None
        for clause in clauses:
            if any(r&p==r and s&q==s for r,s in clause): continue
            opts=[(p|r,q|s) for r,s in clause if not(r&q or s&p)]
            if not opts: return False
            if best is None or len(opts)<len(best):
                best=opts
                if len(best)==1: break
        return True if best is None else any(solve(r,s) for r,s in best)
    return solve(0,0)

def core(rng,b,mode):
    if mode==0: return 2*b-1,list(combinations(range(2*b-1),2))
    if b==2:
        n=3+rng.randrange(3); return n,[(i,(i+1)%n) for i in range(n)]
    if b==3 and mode==1:
        n=5+rng.randrange(2); return n,[(0,i) for i in range(1,n)]+[(i,1+i%(n-1)) for i in range(1,n)]
    return 2*b,[(i,j) for i in range(b) for j in range(b,2*b)]

def case(rng,b,k,mode,tail_count,density):
    nw,be=core(rng,b,mode); ports=rng.sample(range(nw),b); nb=nw
    for i in rng.sample(range(b),tail_count):
        be.append((ports[i],nb)); ports[i]=nb; nb+=1
    adj=[set() for _ in range(nb)]
    for u,v in be: adj[u].add(v); adj[v].add(u)
    for h0 in combinations(range(nb),b-1):
        h=set(h0); roots=set(range(nw))-h; seen={next(iter(roots))}; todo=list(seen)
        while todo:
            for v in adj[todo.pop()]-h-seen: seen.add(v); todo.append(v)
        assert roots<=seen
        assert sum(p not in seen for p in ports)<=b-1
    na=k+(rng.randrange(2) if b<4 else 0)
    ae=[(i-1,i) for i in range(1,na)]
    for i,j in combinations(range(na),2):
        if rng.random()<density: ae.append((i,j))
        if rng.random()<density/3: ae.append((i,j))
    anchors=[rng.randrange(na) for _ in range(b)]
    e=ae+[(na+u,na+v) for u,v in be]+[(a,na+p) for a,p in zip(anchors,ports)]
    f=ae+[(na+u,na+v) for u,v in combinations(range(2*b-1),2)]+[(a,na+i) for i,a in enumerate(anchors)]
    a=(1<<na)-1
    x=oracle(na+nb,e,k,a); y=oracle(na+2*b-1,f,k,a); z=oracle(na+2*b-1,f,k)
    assert x==y==z,(b,k,mode,tail_count,na,nb,e,x,y,z)
    return x,oracle(na,ae,k)

def main():
    rng=Random(411543); summary=Counter()
    for b,k,count in [(2,3,50),(2,4,50),(3,5,120),(3,6,40),(4,7,12)]:
        for i in range(count):
            x,a=case(rng,b,k,i%3,rng.randrange(min(b,2)+1) if b<4 else 0,[.12,.3,.5,.75,.93][i%5])
            summary[b,k,'YES' if x else 'NO']+=1
            if x and not a: summary[b,k,'genuine lift']+=1
        print(b,k,{t[2]:v for t,v in summary.items() if t[:2]==(b,k)},flush=True)
    print('All robust directional and ordinary replacement comparisons passed.')
if __name__=='__main__': main()
