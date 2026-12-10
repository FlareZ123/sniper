#!/usr/bin/env python3
"""Exact rational refinement of one typed nerve triangle and palette audit."""
from fractions import Fraction as Q
from itertools import combinations, permutations
from collections import Counter

TYPES = range(4)

def palette(face):
    face = tuple(sorted(face))
    return tuple((t, ('anchor', t) if t in face else ('dummy', face, t)) for t in TYPES)

def star(p, a):
    return tuple(frozenset() if c == 0 else frozenset((p[a], p[a ^ c])) for c in TYPES)

def triangle(p, m):
    return tuple(frozenset() if c == 0 else frozenset(p[t] for t in TYPES if t not in (m, m ^ c)) for c in TYPES)

def good(A):
    return len(A) == 2 and len({i[0] for i in A}) == 2

def compatible(A, B):
    return all(good(A[c] ^ B[d]) for c in TYPES for d in TYPES if c != d)

def avg(*points):
    return tuple(sum(x) / len(points) for x in zip(*points))

def inverse(M):
    n = len(M)
    W = [list(row) + [Q(i == j) for j in range(n)] for i, row in enumerate(M)]
    for i in range(n):
        j = next(j for j in range(i, n) if W[j][i])
        W[i], W[j] = W[j], W[i]
        v = W[i][i]
        W[i] = [x / v for x in W[i]]
        for j in range(n):
            if j != i:
                v = W[j][i]
                W[j] = [a-v*b for a,b in zip(W[j], W[i])]
    return [row[n:] for row in W]

def det3(a,b,c):
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])

def verify(types=(0,1,2)):
    V = {}
    S = {}
    F = []
    unit = {t: tuple(Q(i==j) for j in range(3)) for i,t in enumerate(types)}
    def add(key, point, state):
        assert key not in V
        assert sum(point) == 1 and min(point) >= 0
        assert state[0] == frozenset() and all(good(state[c]) for c in (1,2,3))
        V[key], S[key] = point, state
        return key
    pT = palette(types)
    for t in types:
        add(('U',t), unit[t], star(palette((t,)),t))
        A = tuple(Q(2,3) if j==t else Q(1,6) for j in types)
        add(('A',t), A, star(pT,t))
    F.append(tuple(('A',t) for t in types))
    boundary = []
    for u,v in combinations(types,2):
        e = (u,v)
        p0 = palette(e)
        # Two replacements; first introduce third anchor, then the remaining dummy.
        w, = set(types)-set(e)
        other, = set(TYPES)-set(types)
        p1 = tuple(pT[t] if t==w else p0[t] for t in TYPES)
        assert [i for i in TYPES if p0[i]!=p1[i]] == [w]
        assert [i for i in TYPES if p1[i]!=pT[i]] == [other]
        for t,s in ((u,v),(v,u)):
            B = tuple((2*x+y)/3 for x,y in zip(unit[t],unit[s]))
            add(('B',t,s),B,star(p0,t))
            add(('C',t,s),avg(B,V['A',t]),star(p1,t))
            F += [(('U',t),('B',t,s),('C',t,s)),
                  (('U',t),('C',t,s),('A',t))]
        boundary += [(('U',u),('B',u,v)),(('B',u,v),('B',v,u)),(('B',v,u),('U',v))]
        for j, (X,Y,P,m) in enumerate(((('B',u,v),('B',v,u),p0,w),
                                       (('C',u,v),('C',v,u),p1,other))):
            if j == 0:
                Q1,Q2 = ('C',u,v),('C',v,u)
            else:
                Q1,Q2 = ('A',u),('A',v)
            seq = (X,Y,Q2,Q1)
            center = add(('D',u,v,j),avg(*(V[k] for k in seq)),triangle(P,m))
            F += [(center,seq[i],seq[(i+1)%4]) for i in range(4)]
    assert len(V)==24 and len(F)==37
    E=Counter(frozenset((x,y)) for tri in F for x,y in combinations(tri,2))
    assert set(E.values()) <= {1,2}
    assert {e for e,n in E.items() if n==1} == set(map(frozenset,boundary))
    assert sum(abs(det3(*(V[k] for k in tri))) for tri in F)==1
    assert all(compatible(S[x],S[y]) for x,y in map(tuple,E))
    # The affine barycentric coefficient vectors on each refined triangle.
    L=max(abs(a) for tri in F for row in inverse(list(zip(*(V[k] for k in tri)))) for a in row)
    # Face carriers: index anchors and dummies are attached to a subset of carrier.
    for k, point in V.items():
        carrier={types[i] for i,a in enumerate(point) if a>0}
        for label in S[k]:
            for t, origin in label:
                associated={origin[1]} if origin[0]=='anchor' else set(origin[1])
                assert associated <= carrier
    return len(V),len(F),len(E),L

if __name__ == '__main__':
    results={verify(types) for types in permutations((0,1,2))}
    assert len(results)==1
    print('All six type orders:', results.pop())
    # Independent one-dimensional restriction and bound.
    Ledge=max(abs(a) for M in (((Q(1),Q(2,3)),(Q(0),Q(1,3))),
                             ((Q(2,3),Q(1,3)),(Q(1,3),Q(2,3))),
                             ((Q(1,3),Q(0)),(Q(2,3),Q(1))))
              for row in inverse(M) for a in row)
    print('Edge affine coefficient bound:',Ledge)
