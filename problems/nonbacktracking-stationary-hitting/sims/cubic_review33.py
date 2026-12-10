#!/usr/bin/env python3
"""Independent exact census for A47's finite cubic bridge-component certificate.
Only Python stdlib and networkx (isomorphism grouping) required.
Choose a MAXIMAL remaining-degree vertex, not the least vertex of A47's code.
Use fraction-free integer determinant cofactors, not Fraction Gauss-Jordan.
"""
from itertools import combinations
from fractions import Fraction as Q
from collections import defaultdict
import networkx as nx


def realize(degrees, fixed=()):
    n = len(degrees)
    adj = [set() for _ in degrees]
    rem = list(degrees)
    for i, j in fixed:
        adj[i].add(j); adj[j].add(i)
        rem[i] -= 1; rem[j] -= 1
    def recurse():
        active = [i for i in range(n) if rem[i]]
        if not active:
            yield tuple(tuple(sorted(x)) for x in adj)
            return
        if min(rem) < 0 or any(rem[i] > sum(j != i and j not in adj[i] for j in active) for i in active):
            return
        v = max(active, key=lambda i:(rem[i],-i))
        r = rem[v]
        opts = [j for j in active if j != v and j not in adj[v]]
        rem[v] = 0
        for N in combinations(opts,r):
            for j in N:
                rem[j] -= 1; adj[v].add(j); adj[j].add(v)
            yield from recurse()
            for j in N:
                rem[j] += 1; adj[v].remove(j); adj[j].remove(v)
        rem[v] = r
    yield from recurse()


def det(M):
    A = [list(row) for row in M]
    n = len(A)
    if n == 0: return 1
    sign, old = 1, 1
    for k in range(n-1):
        if not A[k][k]:
            rows = [i for i in range(k+1,n) if A[i][k]]
            if not rows: return 0
            i = rows[0]; A[i], A[k] = A[k], A[i]; sign = -sign
        p = A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = p*A[i][j]-A[i][k]*A[k][j]
                assert x%old == 0
                A[i][j] = x//old
            A[i][k] = 0
        old = p
    return sign*A[-1][-1]


def adjugate_inverse(M):
    n = len(M); d = det(M); assert d>0
    # inverse[i,j] is cofactor[j,i]/det(M)
    return [[Q((-1)**(i+j)*det([[M[a][b] for b in range(n) if b!=i] for a in range(n) if a!=j]),d) for j in range(n)] for i in range(n)]


def currents(adj, v, doubled):
    n = len(adj); others = [i for i in range(n) if i!=v]
    ix = {u:i for i,u in enumerate(others)}
    M = [[0]*(n-1) for _ in range(n-1)]
    for u in others:
        i = ix[u]
        for w in adj[u]:
            c = 1 if not doubled or w==v else 2
            M[i][i] += c
            if w!=v: M[i][ix[w]] -= c
    inv = adjugate_inverse(M)
    # conductance at target incident edges is 1 in both scaled systems.
    P = [[Q(0)]*n for _ in adj[v]]
    for h,u in enumerate(adj[v]):
        for w in others:
            P[h][w] = inv[ix[u]][ix[w]]
        assert all(Q(0)<=x<=Q(1) for x in P[h])
    for w in others:
        assert sum(row[w] for row in P)==1
    return P


def values(adj):
    n = len(adj); J = [Q(0)]*n
    for v in range(n):
        P = currents(adj,v,False); M = currents(adj,v,True)
        for p,q in zip(P,M):
            for r in range(n): J[r] += p[r]*q[r]
    return J


def run():
    c=Q(395,1512); ell=Q(613,1512)
    rows=[(3,1),(4,2),(5,1),(6,2),(7,1),(9,1)]
    for s,k in rows:
        ds=[2]*k+[3]*(s-k)
        reps=defaultdict(list); labeled=0; bridgefree=0
        for adj in realize(ds, ((0,1),(0,2)) if k==1 else ()):
            labeled+=1
            g=nx.Graph();g.add_nodes_from(range(s));g.add_edges_from((i,j) for i in range(s) for j in adj[i] if i<j)
            assert [g.degree(i) for i in range(s)]==ds
            if not nx.is_connected(g) or list(nx.bridges(g)): continue
            bridgefree+=1
            # Degree sequence + triangle count is an isomorphism-invariant bucket, not a certificate of equality.
            key=tuple(sorted(nx.triangles(g).values()))
            if any(nx.is_isomorphic(g,h) for h,_ in reps[key]):continue
            reps[key].append((g,adj))
        vals=[values(a) for bucket in reps.values() for _,a in bucket]
        A=(c+Q(1,3))*s+ell*(k-2)-1
        mxp=max((max(J[:k]) for J in vals), default=None)
        mxa=max((max(J) for J in vals),default=None)
        if vals:
            assert mxp <= (A if (s,k)==(5,1) else A-Q(s,500))
            assert mxa<=A+Q(1,21)
        print(s,k,labeled,bridgefree,len(vals),mxp,mxa,'port_slack',None if mxp is None else A-mxp,flush=True)
    print('PASS independent cofactor census')
if __name__=='__main__':run()
