"""Explicit all-n shelling of 4-cut complexes, both ladder twists (A72)."""
from itertools import combinations
import argparse

def graph(n, t):
    g=[set() for _ in range(2*n)]
    def add(a,b):g[a].add(b);g[b].add(a)
    for i in range(n):
        add(2*i,2*i+1)
        for s in range(2):add(2*i+s,2*((i+1)%n)+(s^(t if i==n-1 else 0)))
    return g

def connected(g,S):
    S=set(S)
    if not S:return False
    todo=[next(iter(S))]; S.remove(todo[0])
    while todo:
        v=todo.pop(); nxt=g[v]&S; S-=nxt; todo.extend(nxt)
    return not S

def peo(g):
    """Explicit deterministic simplicial elimination, success proved in manuscript."""
    U=set(g);out=[]
    while U:
        x=next((x for x in sorted(U) if all(b in g[a] for a,b in combinations(g[x]&U,2))),None)
        assert x is not None, ('nonchordal',g,U)
        U.remove(x);out.append(x)
    return out

def shelling4(n,t):
    assert n>=5 and t in (0,1)
    g=graph(n,t); N=2*n; V=set(range(N)); u=0; v=2; a=1; c=2*(n-1)+t; d=v^1; e=c^1
    E=[frozenset((v,a,c,d)),frozenset((v,a,c,e))]; Eset=set(E)
    order=[u,v];remaining=V-{u,v}
    while remaining:
        w=min(x for x in remaining if g[x]&set(order)); order.append(w);remaining.remove(w)
    out=[]
    for i,w in enumerate(order):
        W=set(order[i+1:]); diagonals={x for x in W if x not in g[w] and len(g[w]&g[x])==2}
        xs=sorted(W,key=lambda x:(-1 if w==v and x==c else 2 if x in g[w] else 1 if x in diagonals else 0,x))
        for j,x in enumerate(xs):
            Y=xs[j+1:]; L={p:set() for p in Y}
            for b,d0 in combinations(Y,2):
                S=frozenset((w,x,b,d0))
                if connected(g,S) or S in Eset:L[b].add(d0);L[d0].add(b)
            P=peo(L)
            for l,b in enumerate(P):
                for d0 in P[l+1:]:
                    if d0 not in L[b]:out.append(sum(1<<p for p in (w,x,b,d0)))
    out.extend(sum(1<<p for p in S) for S in E)
    return out

def check(n,t):
    g=graph(n,t);N=2*n;V=set(range(N)); order=shelling4(n,t)
    true={sum(1<<x for x in S) for S in combinations(V,4) if not connected(g,S)}
    assert len(order)==len(set(order)) and set(order)==true, ('coverage',n,t)
    seen=set(); inc=[0]*N; allseen=0
    for k,S in enumerate(order):
        B=[x for x in range(N) if S>>x&1]; covered=0
        for x in range(N):
            if S>>x&1:continue
            if any((S^(1<<y))|(1<<x) in seen for y in B): covered|=inc[x]
        if covered!=allseen:
            bad=(allseen^covered)&-(allseen^covered)
            j=bad.bit_length()-1
            raise AssertionError(('exchange',n,t,k,j,B,[x for x in range(N) if order[j]>>x&1]))
        seen.add(S);bit=1<<k;allseen|=bit
        for y in B:inc[y]|=bit
    return len(order)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=15);a=p.parse_args()
    for n in range(5,a.max_n+1):
        for t in (0,1):print(n,t,check(n,t),flush=True)
