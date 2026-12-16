#!/usr/bin/env python3
"""Exact quintic Schur certificate under B >= (101/100) A.

Python 3.10+ standard library only. Integer Gram matrices, rational trace words,
and exact Sylvester criterion. No floating point arithmetic or optimizer.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product


def poly(*terms):
    p = defaultdict(Q)
    for w, c in terms:
        p[w] += c
    return {w: c for w, c in p.items() if c}


def add(*ps):
    return poly(*(item for p in ps for item in p.items()))


def scale(c, p):
    return {w: c*a for w, a in p.items() if c*a}


def mul(*ps):
    p = {'': Q(1)}
    for q in ps:
        p = poly(*((v+w, a*b) for v, a in p.items() for w, b in q.items()))
    return p


def star(p):
    return {w[::-1]: a for w, a in p.items()}


def canon(w):
    return min(v[i:]+v[:i] for v in (w, w[::-1]) for i in range(len(v)))


def tr(p):
    return poly(*((canon(w), c) for w, c in p.items()))


def leading_minors(M):
    # Fraction-free Bareiss elimination, valid once each leading pivot is positive.
    a = [row[:] for row in M]
    prev = 1
    out = []
    for k in range(len(a)):
        pivot = a[k][k]
        assert pivot > 0, (k, pivot)
        out.append(pivot)
        for i in range(k+1,len(a)):
            for j in range(k+1,len(a)):
                n = a[i][j]*pivot-a[i][k]*a[k][j]
                q,r = divmod(n,prev)
                assert r == 0
                a[i][j] = q
        prev = pivot
    return out


X,Y,Z = ({a: Q(1)} for a in 'xyz')
lam = Q(101,100)
A,B,C = X,add(scale(lam,X),Y),Z
U = [dict(xx=1),dict(xy=1),dict(xz=1),dict(yx=1),dict(yz=1,yy=-1),dict(zx=1),dict(zy=1,yy=-1),dict(zz=1,yy=-1)]
V = [dict(xx=1),dict(xz=1,xy=-1),dict(yz=1,yy=-1,yx=-lam),dict(zx=1,yx=-1),dict(zy=1,yy=-1,xy=-lam),dict(zz=1,yy=-1,xy=-lam,yx=-lam)]
DEN = 102010000000000
G = [
 [41420150601,-1216775280000,-884324690000,-505405994750,99969800000,-10507540050,786701120000,852266517350],
 [-1216775280000,65266610060000,10642601290000,53854853370000,-16731884220000,4180369800000,-51169440120000,-13824938913199],
 [-884324690000,10642601290000,42665172450000,-15549690330000,16714542520000,-16674146560000,838216170000,-24959092730000],
 [-505405994750,53854853370000,-15549690330000,173312031710000,-76418547280000,-10189166840000,-59238839160000,25433175968349],
 [99969800000,-16731884220000,16714542520000,-76418547280000,43600706160000,-3254323020000,14984656940000,-13218789574900],
 [-10507540050,4180369800000,-16674146560000,-10189166840000,-3254323020000,19354051270000,-5501195280000,-2572896220000],
 [786701120000,-51169440120000,838216170000,-59238839160000,14984656940000,-5501195280000,59714409780000,4093915304900],
 [852266517350,-13824938913199,-24959092730000,25433175968349,-13218789574900,-2572896220000,4093915304900,26444052300000],
]
H = [
 [11790417810000,8151313070000,5148783873049,-70590920000,-4547239861951,-25052904373049],
 [8151313070000,10614650550000,2186584350000,-8589344010000,-17325068330000,-12879754855100],
 [5148783873049,2186584350000,31141000740000,-874327710000,-1391305300000,-9880280560000],
 [-70590920000,-8589344010000,-874327710000,15014137830000,24730636921400,-7728035462700],
 [-4547239861951,-17325068330000,-1391305300000,24730636921400,42541212120000,-3257587340000],
 [-25052904373049,-12879754855100,-9880280560000,-7728035462700,-3257587340000,57386133540000],
]
K = [
 [1758754410000,-10529292152350,-8530408490000,-4658439665000,-2053002255000,13383609990000],
 [-10529292152350,81408672460000,64462196570100,10967044095000,-12542843570000,-81575972900000],
 [-8530408490000,64462196570100,51139041140000,10263430120000,-8140602020000,-65976098700000],
 [-4658439665000,10967044095000,10263430120000,27984097270000,28377957880000,-34166103250000],
 [-2053002255000,-12542843570000,-8140602020000,28377957880000,36041765160000,-13721968070000],
 [13383609990000,-81575972900000,-65976098700000,-34166103250000,-13721968070000,102010000000000],
]


def gram(M,W,V):
    return add(*(scale(M[i][j],tr(mul(W,star(V[i]),V[j]))) for i,j in product(range(len(V)),repeat=2)))


def main():
    L = [A,B,C]
    F = tr(add(*(mul(L[i],L[i],L[i],add(L[i],scale(-1,L[(i+1)%3])),add(L[i],scale(-1,L[(i+2)%3]))) for i in range(3))))
    rhs = add(gram(G,X,U),gram(H,Y,V),gram(K,Z,V))
    assert rhs == scale(DEN,F)
    print('PASS: exact real cyclic word identity; %d nonzero target classes'%len(F))
    for name,M in [('G',G),('H',H),('K',K)]:
        assert all(M[i][j]==M[j][i] for i,j in product(range(len(M)),repeat=2))
        minors=leading_minors(M)
        print(name, 'positive leading principal minors:', *minors)
    print('PASS: all 20 exact leading principal minors strictly positive.')


if __name__ == '__main__':
    main()
