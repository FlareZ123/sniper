#!/usr/bin/env python3
"""Exact diagnostics for the common-deficit clique-saturation construction."""
from itertools import combinations

def triangle_set(k, t):
    assert k >= 1 and 0 <= t <= (k-1)//3
    q = 2*k+1
    s = k+1-t
    m = q+s
    if t == 0:
        S = set(range(s, m-s+1))
    else:
        L = {s+2*j for j in range(t)}
        S = L | {(-x)%m for x in L} | set(range(s+2*t, m-s-2*t+1))
    return m, S

def components(r, n):
    assert r >= 3
    a, b = divmod(r-1, 2)
    T = 3 if b == 0 else 4
    K = 3*T+1
    threshold = (3*a+2*b)*K+(2-T)*a+b
    assert n >= threshold
    k = (n-((2-T)*a+b))//(3*a+2*b)
    assert k >= K
    slack = (3*a+2*b)*k+2*a+b-n
    assert 0 <= slack <= T*a
    ts = []
    for _ in range(a):
        t = min(T, slack)
        ts.append(t)
        slack -= t
    assert slack == 0
    return k, ts, b

def verify_full_graph(r, n):
    k, ts, b = components(r,n)
    q = 2*k+1
    sizes=[]
    masks=[]
    for t in ts:
        m,S=triangle_set(k,t)
        sizes.append(m)
        masks.append(S)
    if b:
        sizes.append(q)
        masks.append(set())
    assert sum(sizes)==n
    adj=[0]*n
    offset=0
    for m,S in zip(sizes,masks):
        outside=((1<<n)-1)^(((1<<m)-1)<<offset)
        for i in range(m):
            adj[offset+i] = outside | sum(1<<(offset+(i+s)%m) for s in S)
        offset+=m
    assert all(x.bit_count()==n-q for x in adj)
    def clique_at_least(mask, s):
        if s==0: return True
        while mask.bit_count()>=s:
            bit=mask&-mask
            v=bit.bit_length()-1
            mask ^= bit
            if clique_at_least(mask & adj[v],s-1): return True
        return False
    assert not clique_at_least((1<<n)-1,r)
    pairs=0
    for u,v in combinations(range(n),2):
        if not (adj[u]>>v)&1:
            assert clique_at_least(adj[u]&adj[v], r-2)
            pairs+=1
    return pairs

def main():
    count=0
    for k in range(1,101):
        for t in range((k-1)//3+1):
            m,S=triangle_set(k,t)
            assert len(S)==k+1-t and 0 not in S and S=={(-x)%m for x in S}
            assert {(x+y)%m for x in S for y in S}==set(range(m))-S, (k,t,m)
            count+=1
    arith=0
    for r in range(3,101):
        a,b=divmod(r-1,2)
        T=3+b
        K=3*T+1
        N=(3*a+2*b)*K+(2-T)*a+b
        for n in range(N,N+1000):
            k,ts,bb=components(r,n)
            assert bb==b and sum(3*k+2-t for t in ts)+b*(2*k+1)==n
            arith+=1
    graphs=0; pairs=0
    for r in range(3,7):
        a,b=divmod(r-1,2); T=3+b; K=3*T+1
        N=(3*a+2*b)*K+(2-T)*a+b
        for n in range(N,N+3):
            pairs+=verify_full_graph(r,n); graphs+=1
    print(f'PASS: {count} exact cyclic sumsets, {arith} order decompositions, {graphs} graph checks, {pairs} nonedges')

if __name__=='__main__':
    main()
