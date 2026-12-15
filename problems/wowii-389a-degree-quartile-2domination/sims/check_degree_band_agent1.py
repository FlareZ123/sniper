#!/usr/bin/env python3
"""Exact scalar and constructive graph checks for Agent1's degree-band bound."""
from fractions import Fraction as F
from collections import Counter, deque
from functools import lru_cache

P = (376,329,294,266,244,226,211,197,186,176,167,159,151,145,139,
     134,129,124,120,116,112,109,106,103,100,97,95,92,90,88)
PS = tuple(F(x,1000) for x in P)
TAIL = F(85,1000)


def h(d,r,j,p):
    z,t=1-2*p,1-p
    k=d-r-2*j
    assert r in (0,1) and j>=0 and k>=0 and 0<p<F(1,2)
    return (z if r else t)*z**j*t**k*(1+(2*j+r)*p/z+k*p/t)


@lru_cache(None)
def H(d,r,p):
    return max(h(d,r,j,p) for j in range((d-r)//2+1))


def band(d):
    assert d>=3
    return -1 if d<=6 else min((d-7)//2,len(PS))


def prob(i):
    assert i>=0
    return PS[i] if i<len(PS) else TAIL


@lru_cache(None)
def excess(i):
    l=7+2*i
    p=prob(i)
    return max(F(0),H(l,0,p)-H(l,1,p),H(l+1,0,p)-H(l+1,1,p))


@lru_cache(None)
def weight(d):
    i=band(d)
    if i<0: return F(1,2)
    p=prob(i)
    if i==len(PS): return p+H(67,0,p)
    return p+H(d,1,p)+excess(i)/F(7+2*i)


def envelope(q):
    return sum((weight(d) for d in range(3,4*q-5)), F(0))


def graph_certificate(adj):
    """Return exact bound, penalty breakdown, q and M. Adjacency sets, simple graph."""
    n=len(adj)
    ds=[len(x) for x in adj]
    assert n>=2 and min(ds)>=3
    for v,row in enumerate(adj):
        assert v not in row and all(v in adj[u] for u in row)
    ids=[band(d) for d in ds]
    low=[v for v in range(n) if ids[v]<0]
    comp={}
    for v in low:
        if v in comp: continue
        comp[v]=v; queue=deque([v])
        while queue:
            u=queue.popleft()
            for w in adj[u]:
                if ids[w]<0 and w not in comp:
                    comp[w]=v; queue.append(w)
    low_pen=F(0); dup_pen=F(0); gradient_pen=F(0); matching_pen=F(0)
    for v in range(n):
        i=ids[v]
        if i<0:
            inside=sum(ids[u]<0 for u in adj[v]); c=ds[v]-inside
            if inside==0: low_pen+=F(1,2)
            elif inside<=2: low_pen+=F(1,2)*(1-TAIL)**c
            continue
        p=prob(i)
        lows=[u for u in adj[v] if ids[u]<0]
        dup_pen+=p*(len(lows)-len({comp[u] for u in lows}))
        if i<len(PS):
            c=sum(ids[u]!=i for u in adj[v])
            matching_pen+=excess(i)*c/F(7+2*i)
        for u in adj[v]:
            if u>v and ids[u]>=0: gradient_pen+=abs(p-prob(ids[u]))
    penalties=(low_pen,dup_pen,gradient_pen,matching_pen)
    base=sum((weight(d) for d in ds),F(0))
    q=sorted(ds)[(n-1)//4]
    M=max(Counter(ds).values())
    assert base<=M*envelope(q) if 4<=q<=18 else True
    return base+sum(penalties,F(0)),penalties,q,M


def connected_fixture(M,q,switches):
    """Saturated degree histogram d=3,...,4q-6; connected by exact 2-switches."""
    hi=4*q-6
    assert M%4==0 and M>hi and 2*switches<=M//4
    n=M*(hi-2); adj=[set() for _ in range(n)]
    def add(a,b):
        assert a!=b and b not in adj[a];adj[a].add(b);adj[b].add(a)
    def rem(a,b):
        adj[a].remove(b);adj[b].remove(a)
    def off(d): return M*(d-3)
    for d in range(3,hi+1):
        o=off(d)
        for k in range(1,d//2+1):
            for j in range(M): add(o+j,o+(j+k)%M)
        if d%2:
            for j in range(M//2): add(o+j,o+j+M//2)
    def edge(d,j):
        o=off(d)
        return (o+j,o+j+M//2) if d==3 else (o+4*j,o+4*j+2)
    for d in range(3,hi):
        count=switches if band(d)!=band(d+1) else 1
        for j in range(count):
            a,b=edge(d,switches+j);c,e=edge(d+1,j)
            rem(a,b);rem(c,e);add(a,c);add(b,e)
    assert Counter(map(len,adj))=={d:M for d in range(3,hi+1)}
    seen={0}; queue=deque([0])
    while queue:
        for u in adj[queue.popleft()]:
            if u not in seen: seen.add(u);queue.append(u)
    assert len(seen)==n
    return adj


def main():
    assert len(PS)==30 and all(F(0)<p<F(1,2) for p in (*PS,TAIL))
    assert all(a>b for a,b in zip((*PS,TAIL),(*PS,TAIL)[1:]))
    assert all(weight(d)>=weight(d+1) for d in range(3,67))
    margins={}
    for q in (4,*range(9,19)):
        bound=envelope(q);margin=q-bound
        assert margin>0
        margins[q]=margin
        print(f'q={q:2d} base={float(bound):.12f} margin={float(margin):.12f}')
    assert margins[4]>F(28,100)
    assert margins[9]>F(1,10)
    for M,q,s in ((64,4,8),(64,9,8),(96,9,12)):
        adj=connected_fixture(M,q,s)
        bound,pen,actual_q,actual_M=graph_certificate(adj)
        assert (actual_q,actual_M)==(q,M)
        assert bound<q*M
        cross=sum(1 for v,row in enumerate(adj) for u in row if u>v and band(len(row))!=band(len(adj[u])))
        print(f'fixture q={q} M={M} vertices={len(adj)} cross_edges={cross} bound/M={float(bound/M):.12f} penalties/M={[float(x/M) for x in pen]}')
    print('PASS: exact rational monotonicity, margins, and connected saturated fixtures')

if __name__=='__main__': main()
