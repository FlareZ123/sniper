#!/usr/bin/env python3
"""Exact integer certificates for nonconstant almost-Golomb slopes."""
from itertools import accumulate

N = [239,173,666,484,205,311,438,611,145,139,145,169,187,209,232,264,289,318,341,381,413,446,476,520,556]

def by_runs(r, n):
    a = [0,1,2,2,3,4,4] if r == 2 else [0,1,2,2,2]
    m = 5 if r == 2 else 3
    while len(a) <= n:
        assert m+1 < len(a)
        k = a[m+1]-a[max(0,m+1-r)]
        assert k>0
        a.extend([m]*k)
        m += 1
    return a[:n+1]

def by_first_occurrence(r, n):
    a = [0,1,2,2,3,4,4] if r == 2 else [0,1,2,2,2]
    while len(a) <= n:
        j = len(a)
        m = a[-1]+1
        assert m<j
        a.append(m if sum(a[max(0,m-r+1):m+1])<=j else m-1)
    return a[:n+1]

def classical(n):
    g=[0,1,2,2]
    m=3
    while len(g)<=n:
        assert m<len(g)
        g.extend([m]*g[m])
        m+=1
    return g[:n+1]

def classical_first(n):
    g=[0,1,2,2]
    while len(g)<=n:
        j=len(g)
        m=g[-1]
        assert m<j
        g.append(m+1 if j>sum(g[:m+1]) else m)
    return g[:n+1]

def main():
    for r,n in enumerate(N,2):
        a=by_runs(r,n)
        assert a==by_first_occurrence(r,n)
        M=r if r<=4 else a[r]
        D=(r-1)*a[n]-(r+1)*M
        assert D>0 and r*D*D>(r-1)**2*n*n, (r,n,a[n],M)
    g=classical(1023)
    assert g==classical_first(1023)
    T=list(accumulate(g))
    for k in range(1,11):
        assert T[k]**3 <= (k+1)**5
    for r in range(27,1024):
        D=(r-1)*(2+T[r-1])-(r+1)*g[r-1]
        assert D>0 and D*D>r**3*(r-1)**2, r
    assert 1125-96>1024
    print('PASS: 25 small orders, 997 intermediate orders, 10 classical seed inequalities; two independent integer decoders agree.')

if __name__=='__main__':
    main()
