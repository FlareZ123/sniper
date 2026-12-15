#!/usr/bin/env python3
"""Exact replay of the infinite fixed-charge obstruction (A115)."""
from collections import Counter
from fractions import Fraction
from axis_core_propagation115 import sp
from island_pressure115 import first_defect


def residuals(U,V):
    assert not set(U)&set(V)
    return {v[len(u):] for u in U for v in V if v.startswith(u)} | {u[len(v):] for u in U for v in V if u.startswith(v)}


def check(m):
    M=2*m;e=M+1;n=M+2
    C0=['a'*(2*i)+'b'+tail for i in range(m) for tail in ('','a')]+['b'+'a'*M]
    H='aab'+'a'*M
    W=['a'+H,'b'+H,'aab'+H]
    C=C0+W
    assert first_defect(C)==(e,1) and sp(C)
    S1={v[len(u):] for u in C for v in C if v!=u and v.startswith(u)}
    long={'a'*(M-1),'a'*M}
    assert S1=={'a','ab'+'a'*M,'aab'+'a'*M}|long
    S2=residuals(S1,C)
    assert S2=={'a'*(2*i-1)+'b'+tail for i in range(1,m) for tail in ('','a')}|{'aab'+'a'*M,'abaab'+'a'*M}|long
    assert residuals(S2,C)==long and not residuals(long,C)
    p,q=Fraction(2,3),Fraction(1,3)
    mass=lambda w:p**w.count('a')*q**w.count('b')
    assert sum(map(mass,W))/(p**n*q)==Fraction(31,27)>1
    P=['a'*s+'b' for s in range(e)]+['a'*e+w for w in ('aab','abb','aaabb')]
    hist=lambda V:Counter((w.count('a'),w.count('b')) for w in V)
    assert hist(C)==hist(P) and all('b' in w for w in P)
    assert not any(u!=v and v.startswith(u) for u in P for v in P)


if __name__=='__main__':
    for m in range(3,65):check(m)
    print('PASS 62 literal UD fixed-charge obstructions, symbolic SP layers and exact prefix repairs')
