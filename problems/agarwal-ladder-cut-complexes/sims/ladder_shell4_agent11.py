#!/usr/bin/env python3
"""Literal complementary shelling order, Q9.3 at k=4 for both ladders.
Independent exhaustive connectivity and shelling-exchange replay.
Usage: python3 ladder_shell4_agent11.py [max_n] (default 15).
"""
from itertools import combinations
import sys


def graph(n, t):
    g = [set() for _ in range(2*n)]
    def edge(a,b):
        g[a].add(b); g[b].add(a)
    for i in range(n):
        edge(2*i,2*i+1)
        for s in (0,1):
            edge(2*i+s, 2*((i+1)%n)+(s^(t if i==n-1 else 0)))
    return g


def connected(g, subset):
    subset=set(subset)
    seen={min(subset)}; todo=list(seen)
    while todo:
        v=todo.pop()
        for w in (g[v]&subset)-seen:
            seen.add(w);todo.append(w)
    return seen==subset


def mask(xs):
    return sum(1<<x for x in xs)


def order4(n,t):
    assert n>=5 and t in (0,1)
    g=graph(n,t); V=set(range(2*n))
    u,a=0,1; l,r=2*(n-1)+t,2
    L,R=l^1,r^1
    EL=frozenset((a,l,L,r)); ER=frozenset((a,l,r,R)); F=frozenset((l,L,r,R))
    exc={EL,ER,F}
    order=[u,a,L]; rem=V-set(order)
    while rem:
        w=min(w for w in rem if g[w]&set(order))
        order.append(w);rem.remove(w)
    out=[]
    for i,w in enumerate(order):
        W=set(order[i+1:]); C=g[w]&W; I=W-C
        # Type 0: anchor isolated, lex on non-neighbor triples.
        for T in combinations(sorted(I),3):
            S=frozenset((w,*T)); assert S not in exc
            out.append(mask(S))
        # Type 1: nonedges of a split graph (one extra isolated edge at L).
        for c in sorted(C):
            J=g[c]&I
            peo=sorted(I-J)+sorted(J)
            if w==L and c==l:
                assert r in I-J and R in I-J
                peo.remove(r);peo.insert(0,r)
                peo.remove(R);peo.insert(1,R)
            def forbidden(x,y):
                return (x in J and y in J) or ((x in J or y in J) and y in g[x]) or frozenset((w,c,x,y)) in exc
            for j,x in enumerate(peo):
                for y,z in combinations(peo[j+1:],2):
                    assert not (forbidden(x,y) and forbidden(x,z)) or forbidden(y,z)
                for y in peo[j+1:]:
                    if not forbidden(x,y):
                        out.append(mask((w,c,x,y)))
        # Type 2: one non-neighbor isolated; at u the two rails are first.
        ps=list(combinations(sorted(C),2))
        if w==u:
            P=tuple(sorted((l,r)));ps.remove(P);ps.insert(0,P)
        for c,d in ps:
            for x in sorted(I-g[c]-g[d]):
                S=frozenset((w,c,d,x));assert S not in exc
                out.append(mask(S))
    out.extend(map(mask,(F,EL,ER)))
    return out


def check(n,t):
    g=graph(n,t); N=2*n; V=set(range(N))
    order=order4(n,t)
    true={mask(S) for S in combinations(range(N),4) if not connected(g,S)}
    assert len(order)==len(set(order)) and set(order)==true
    # For B, a good x has a one-exchange predecessor B-y+x. The exact
    # shelling criterion says every predecessor A contains a good x.
    # Use integer incidence bitsets, NOT a sample of earlier pairs.
    seen=set(); incidence=[0]*N; previous=0
    for i,B in enumerate(order):
        bs=[v for v in range(N) if (B>>v)&1]
        good=[x for x in range(N) if not (B>>x)&1 and any((B^(1<<y))|(1<<x) in seen for y in bs)]
        covered=0
        for x in good: covered|=incidence[x]
        if covered!=previous:
            a=((previous&~covered)&-(previous&~covered)).bit_length()-1
            raise AssertionError((n,t,i,order[a],B,good))
        seen.add(B);bit=1<<i;previous|=bit
        for x in bs: incidence[x]|=bit
    return len(order), len(order)*(len(order)-1)//2


if __name__=='__main__':
    mx=int(sys.argv[1]) if len(sys.argv)>1 else 15
    total=0; pairs=0
    for n in range(5,mx+1):
        for t in (0,1):
            count,checked=check(n,t);total+=count;pairs+=checked
            print(n,t,count,checked,flush=True)
    print('PASS',2*(mx-4),'graphs',total,'facets',pairs,'ordered facet pairs',flush=True)
