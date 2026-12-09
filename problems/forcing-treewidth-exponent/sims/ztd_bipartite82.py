#!/usr/bin/env python3
"""Exact diagnostics for ZTD connected-complement unbounded ratio.
The arbitrary-t proof is analytic; the exhaustive checks are finite diagnostics.
Stdlib only. A row is Z/T singleton regardless of actor color; a zero row
permits D at the row vertex if white. An external root row can be disabled.
"""
from itertools import combinations
from math import comb
import argparse


def adjacency(n, edges):
    A = [0] * n
    for a, b in edges:
        assert 0 <= a < n and 0 <= b < n and a != b
        A[a] |= 1 << b
        A[b] |= 1 << a
    return A


def mask(S):
    return sum(1 << x for x in set(S))


def closure(A, S, disabled=()):
    W = ((1 << len(A)) - 1) & ~mask(S)
    rows = [(i, a) for i, a in enumerate(A) if i not in disabled]
    while W:
        targets = 0
        for i, a in rows:
            h = a & W
            if not h:
                targets |= 1 << i
            elif h & (h - 1) == 0:
                targets |= h
        next_W = W & ~targets
        if next_W == W:
            return W
        W = next_W
    return 0


def check_schedule(A, S, trace, disabled=()):
    W = ((1 << len(A)) - 1) & ~mask(S)
    for a, b in trace:
        assert a not in disabled and W & (1 << b)
        nbr = A[a] & W
        assert nbr == 1 << b or (a == b and nbr == 0), (S, a, b, W, nbr)
        W &= ~(1 << b)
    assert W == 0


def connected(A, S):
    W = ((1 << len(A)) - 1) & ~mask(S)
    if not W:
        return False
    seen = frontier = W & -W
    while frontier:
        bit = frontier & -frontier
        frontier ^= bit
        nxt = A[bit.bit_length() - 1] & W & ~seen
        seen |= nxt
        frontier |= nxt
    return seen == W


def lock(t):
    """Return n, edges, port, forward schedule, reverse seed set, reverse schedule.
    The reverse schedule includes the frozen parent at vertex n. The forward
    schedule assumes only the port is seeded and there is no white parent.
    """
    if t == 1:
        return 4, [(0,1),(1,2),(2,3),(3,0)], 0, [(1,2),(1,1),(3,3)], [2], [(1,0),(1,1),(3,3),(0,4)]
    n, E, child, fw, S, rv = lock(t-1)
    p,a,b,u,q,v = range(n,n+6)
    twins = list(range(n+6,n+6+t+1))
    N = n+6+len(twins)
    E = E + [(p,a),(a,b),(b,u),(v,p),(q,child)]
    E += [(z,x) for z in twins for x in (u,v,q)]
    F = [(a,b),(a,a),(b,u),(p,v),(twins[0],q)]
    F += [(z,z) for z in twins]
    F += [(q,child)] + fw
    # Replace child's external-parent target n by q (n is otherwise not a child vertex).
    R = [(x,q if y==n else y) for x,y in rv]
    R += [(twins[0],u)] + [(z,z) for z in twins]
    R += [(b,a),(b,b),(a,p),(p,N)]
    return N,E,p,F,S+[v],R


def graph(t):
    n,E,p,fw,S,rv = lock(t)
    x,y = 2*n, 2*n+1
    witnesses = list(range(2*n+2,2*n+3+t))
    N = 2*n+3+t
    A = adjacency(N,E+[(a+n,b+n) for a,b in E]+[(x,p),(y,p+n)]+[(w,z) for w in witnesses for z in (x,y)])
    core = [(witnesses[0],y)]+[(w,w) for w in witnesses]
    fw_global = core+[(x,p),(y,p+n)]+fw+[(a+n,b+n) for a,b in fw]
    rv_global = [(a,x if b==n else b) for a,b in rv]+core+[(y,p+n)]+[(a+n,b+n) for a,b in fw]
    return A,[x],fw_global,S,rv_global


def bipartite(A):
    col = {}
    for start in range(len(A)):
        if start in col: continue
        col[start] = 0
        todo = [start]
        while todo:
            x = todo.pop()
            for y in range(len(A)):
                if A[x] & (1<<y):
                    if y in col:
                        if col[y] == col[x]: return False
                    else:
                        col[y] = 1-col[x]; todo.append(y)
    return True


def exact_small(t):
    n,E,p,fw,S,rv=lock(t)
    A=adjacency(n,E)
    B=adjacency(n+1,E+[(p,n)])
    assert n==(t*t+15*t-8)//2
    assert bipartite(A) and all(a.bit_count()>=2 for a in A)
    check_schedule(A,[p],fw)
    assert p not in S and len(S)==t and connected(A,S)
    check_schedule(B,S,rv,disabled=(n,))
    rooted_count=0
    for k in range(t):
        for T in combinations([i for i in range(n) if i!=p],k):
            if connected(A,T):
                rooted_count+=1
                assert closure(B,T,disabled=(n,)), ('rooted counterexample',t,T)
    G,U,fs,C,rs=graph(t)
    assert len(G)==t*t+16*t-5
    assert connected(G,()) and bipartite(G) and all(a.bit_count()>=2 for a in G)
    assert closure(G,())
    check_schedule(G,U,fs)
    assert len(C)==t and connected(G,C)
    check_schedule(G,C,rs)
    global_count=0
    for k in range(t):
        for T in combinations(range(len(G)),k):
            if connected(G,T):
                global_count+=1
                assert closure(G,T), ('global counterexample',t,T)
    print(f't={t} lock={n} graph={len(G)} rooted {rooted_count} global {global_count} connected lower candidates PASS',flush=True)


def prior_review():
    E=[(0,1),(0,2),(1,2),(3,4),(3,7),(3,8),(4,5),(4,8),(5,6),(5,8),(6,7),(0,7),
       (9,10),(9,13),(9,14),(10,11),(10,14),(11,12),(11,14),(12,13),(1,13)]
    A=adjacency(15,E)
    assert connected(A,()) and max(a.bit_count() for a in A)==3
    assert closure(A,())
    assert [s for s in range(15) if not closure(A,[s])]==[0,1]
    assert all(not connected(A,[s]) for s in (0,1))
    assert connected(A,[3,4]) and not closure(A,[3,4])
    f=[(2,1),(2,2),(0,7),(1,13),(6,5),(6,6),(7,3),(4,8),(3,4),(12,11),(12,12),(13,9),(10,14),(9,10)]
    g=[(8,5),(4,8),(3,7),(5,6),(7,0),(2,1),(2,2),(1,13),(12,11),(12,12),(13,9),(10,14),(9,10)]
    check_schedule(A,[0],f);check_schedule(A,[3,4],g)
    for s in range(15):
        if s in (0,1): continue
        E_s=(5,6,7) if s in (5,7) else (11,12,13) if s in (11,13) else (s,)
        F=((1<<15)-1)&~mask(E_s)
        assert F&3==3 and not F&(1<<s)
        for a,bits in enumerate(A):
            d=(bits&F).bit_count()
            assert d!=1 and (not F&(1<<a) or d>=2)
    print('Agent54 independent base-graph/schedule/fort diagnostics PASS')


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--max-t',type=int,default=4)
    args=parser.parse_args()
    prior_review()
    for t in range(1,args.max_t+1): exact_small(t)
