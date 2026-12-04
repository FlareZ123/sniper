#!/usr/bin/env python3
"""Exact rational diagnostics for the all-order planar harmonic theorem.
No external libraries. Run without python -O.
The all-order inequality itself has a coefficient proof; finite tests are diagnostics.
"""
from fractions import Fraction as F
from math import comb

TABLES = {
    8: ["7/10", "2/5", "2/5", "3/5", "2/5", "2/5", "1", "1",
        "1", "9/10", "1", "4/5", "23/20", "61/40",
        "1", "7/10", "143/140", "13/10", "3/5", "4/5"],
    9: ["3/5", "7/5", "51/50", "23/25", "43/50", "1", "46/25", "1", "1",
        "31/50", "31/50", "37/50", "11/25", "1321/2100", "1", "19/75",
        "61/50", "41/50", "1133/1080", "91/75", "73/50",
        "19/25", "37/50", "51/50", "29/50"],
}

def weights(m):
    return [F(comb(m, i), 2**m) for i in range(m + 1)]

def gap(m, h):
    d = weights(m)
    c = sum(x*x for x in d)
    W = sum(d[i]*d[i+h] for i in range(m+1-h))
    R = sum(2*d[i]*d[i+h]/(d[i]+d[i+h]) for i in range(m+1-h))
    assert W/c == F(comb(2*m, m+h), comb(2*m, m))
    if h == 1:
        assert c*R == W
    else:
        assert c*R > W
    n = m-h
    lhs = F(2**h, 2**n)*sum(comb(n,i)*comb(i+h,h) for i in range(n+1))
    rhs = sum(comb(h,j)*2**j*comb(n,h-j) for j in range(h+1) if 0<=h-j<=n)
    assert lhs == rhs
    assert (rhs == comb(m+h,h)) if h == 1 else (rhs < comb(m+h,h))

def certificate(m):
    d = weights(m)
    c = sum(x*x for x in d)
    assert c == {8:F(6435,32768), 9:F(12155,65536)}[m]
    reps = sorted({min((i,j),(m-j,m-i)) for i in range(m+1) for j in range(i+1,m+1)})
    assert len(reps) == len(TABLES[m])
    t = dict(zip(reps,map(F,TABLES[m])))
    def T(i,j):
        if i==j:return c/d[i]
        if i>j:i,j=j,i
        return t[min((i,j),(m-j,m-i))]
    assert all(v>0 for v in t.values())
    for h in range(3,m+1):
        assert sum(d[i]*d[i+h]*(T(i,i+h)-1) for i in range(m+1-h))==0
    assert sum(d[i]**2*T(i,i) for i in range(m+1))==c
    def D(i,j):
        return 1/T(i,j)-(d[i]+d[j])/(2*c)
    assert all(D(i,i)==0 for i in range(m+1))
    a=m//2
    I=[i for i in range(m+1) if i!=a]
    G=[[(D(i,a)+D(j,a)-D(i,j))/2 for j in I] for i in I]
    for k in range(m):
        p=G[k][k]
        assert p>F(1,20),(m,k,p)
        for i in range(k+1,m):
            for j in range(k+1,m):G[i][j]-=G[i][k]*G[k][j]/p
    print(f'p={2*m} z2=0: {m-2} exact lag constraints, {m} LDL pivots > 1/20 PASS')

if __name__=='__main__':
    for m in range(2,41):
        for h in range(1,m+1):gap(m,h)
    print('binomial harmonic-gap and coefficient identities m=2..40 PASS')
    for m in TABLES:certificate(m)
