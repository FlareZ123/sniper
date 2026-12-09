#!/usr/bin/env python3
"""Exact Kruskal inclusion probabilities for integer exponential rates."""
from fractions import Fraction as Q
from functools import lru_cache

def probabilities(n, edges, marks):
    """edges are (u,v,positive integer rate); marks are distinct indices."""
    e, f = marks
    @lru_cache(None)
    def go(p):
        a = b = j = Q(0)
        z = 0
        for k, (u,v,r) in enumerate(edges):
            if p[u] == p[v]:
                continue
            z += r
            old, new = p[v], p[u]
            q0 = [new if x == old else x for x in p]
            names = {}
            q = tuple(names.setdefault(x,len(names)) for x in q0)
            x,y,w = go(q)
            if k == e:
                x,w = Q(1),y
            elif k == f:
                y,w = Q(1),x
            a += r*x; b += r*y; j += r*w
        return (a/z,b/z,j/z) if z else (Q(0),Q(0),Q(0))
    return go(tuple(range(n)))

def hub(k,r,s):
    return [(0,1,r),(2,3,r)] + [(i,4+j,s) for i in range(4) for j in range(k)]

def integral_probabilities(r,s):
    """Independent exact two-time partition count for the three-hub graph.

    A_i, B_i count m-spoke subsets leaving f disconnected before/after
    e contraction. J_ij counts nested early/late subsets with e
    disconnected early and f disconnected late after e contraction.
    Integrate their binomial expansions exactly.
    """
    E = [(i,4+j) for i in range(4) for j in range(3)]
    m = len(E)
    early, late, late_e = [], [], []
    A, B = [0]*(m+1), [0]*(m+1)
    J = [[0]*(m+1) for _ in range(m+1)]
    for mask in range(1<<m):
        p = list(range(7))
        def root(i):
            while p[i] != i:
                i = p[i]
            return i
        for k,(u,v) in enumerate(E):
            if mask>>k & 1:
                p[root(u)] = root(v)
        early.append(root(0) != root(1))
        late.append(root(2) != root(3))
        p[root(0)] = root(1)
        late_e.append(root(2) != root(3))
        i = mask.bit_count()
        A[i] += late[-1]; B[i] += late_e[-1]
        if late_e[-1]:
            t = mask
            while True:
                if early[t]:
                    J[t.bit_count()][i-t.bit_count()] += 1
                if t == 0:
                    break
                t = (t-1)&mask
    from math import comb
    p = sum(r*(-1)**a*comb(i,a)*(Q(B[i],r+s*(m-i+a))+Q(A[i]-B[i],2*r+s*(m-i+a)))
            for i in range(m+1) for a in range(i+1))
    j = sum(Q(2*r*r*J[i][h]*(-1)**(a+b)*comb(i,a)*comb(h,b),
              (r+s*(b+m-i-h))*(2*r+s*(a+m-i)))
            for i in range(m+1) for h in range(m+1-i) if J[i][h]
            for a in range(i+1) for b in range(h+1))
    assert A == [1,12,63,190,351,384,215,78,18,2,0,0,0]
    assert B == [1,12,63,190,339,336,203,78,18,2,0,0,0]
    expected_J = [
        [1,12,63,190,339,336,203,78,18,2],
        [12,126,570,1356,1680,1218,546,144,18],
        [60,540,1908,3096,2790,1500,462,66],
        [160,1104,2568,3040,2040,756,126],
        [204,840,1440,1284,600,120],
        [48,168,228,144,36],
        [4,12,12,4]]
    assert J == [row+[0]*(13-len(row)) for row in expected_J] + [[0]*13 for _ in range(6)]
    return p,p,j

if __name__ == '__main__':
    old = Q(13938405,13872419)
    for r,s in [(1,1),(4,3),(19,14),(7,5)]:
        a,b,j=probabilities(7,hub(3,r,s),(0,1))
        assert integral_probabilities(r,s)==(a,b,j)
        R=j/(a*b)
        print(r,s,'macro',a,b,j,'copy',a/r,b/r,j/(r*r),'ratio',R,float(R))
        if r==s==1: assert R==old
        else: assert R>old
        if (r,s)==(19,14):
            assert (a,b,j)==(Q(14951814413584682681,29867838307429119800),
                            Q(14951814413584682681,29867838307429119800),
                            Q(6309332451397408083225571,25052560349424550820403900))
            assert R==Q(1867037026465744317935350405730658800,1857812362257163449664457753546770203)
            assert R>Q(1004965,1000000)
        print('independent exact integral PASS',r,s)
