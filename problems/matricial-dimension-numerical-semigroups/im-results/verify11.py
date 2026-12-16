"""Pure-Python exact certificates for CFGJ IV, Problem 6.1.
Run: python3 verify11.py table11.txt
The gcd lower bound uses Chhabra-Garcia III, Thm 7.2.
The three exceptional lower bounds are proved in the accompanying manuscript.
"""
from itertools import combinations
from math import gcd
from pathlib import Path
from sys import argv
from collections import Counter

F = 11
SPECIAL = {(5,7,8,10), (5,7,9,10), (6,8,9)}

def det(cols):
    n = len(cols)
    a = [list(row) for row in zip(*cols)]
    sign, prev = 1, 1
    for k in range(n-1):
        p = next((i for i in range(k,n) if a[i][k]), None)
        if p is None: return 0
        if p != k:
            a[k],a[p] = a[p],a[k]
            sign = -sign
        q = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = q*a[i][j]-a[i][k]*a[k][j]
                assert x%prev == 0
                a[i][j] = x//prev
            a[i][k] = 0
        prev = q
    return sign*a[-1][-1]

def powers(f,N):
    v = [1]+[0]*(len(f)-1)
    out = [v]
    for _ in range(N):
        v = [-v[-1]*f[0]]+[v[i-1]-v[-1]*f[i] for i in range(1,len(f))]
        out.append(v)
    return out

def verify_upper(s,d,f):
    assert len(f)==d and f[0]!=0
    P = powers(f,F+d)
    B = [P[n][1:] for n in list(s)+list(range(F+1,F+d+1))]
    I = gcd(*(det(C) for C in combinations(B,d-1)))
    assert I>1, (s,d,I)
    for g in range(1,F+1):
        if g not in s:
            assert any(det(C+(P[g][1:],))%I for C in combinations(B,d-2)), (s,d,g)

def lower(s):
    b = 2
    for t in range(1,F+1):
        Q = {n//t for n in s if n%t==0}
        G = max((n for n in range(1,F//t+1) if n not in Q),default=0)
        if not G: continue
        streak = 0
        for n in range(1,G+1):
            if n in Q: streak += 1
            else:
                b = max(b,1+streak)
                streak = 0
        if gcd(*(n for n in Q if 0<n<G))==1: b = max(b,3)
    return max(b,4) if s in SPECIAL else b

# Integer symbolic polynomials in a,b,c. Keys are exponent triples.
def add(x,y):
    z = x.copy()
    for k,v in y.items(): z[k] = z.get(k,0)+v
    return {k:v for k,v in z.items() if v}
def neg(x): return {k:-v for k,v in x.items()}
def mul(x,y):
    z = {}
    for i,v in x.items():
        for j,w in y.items():
            k = tuple(a+b for a,b in zip(i,j))
            z[k] = z.get(k,0)+v*w
    return {k:v for k,v in z.items() if v}
def scale(x,k): return {i:k*v for i,v in x.items() if k*v}
def pw(x,n):
    r = {(0,0,0):1}
    for _ in range(n): r = mul(r,x)
    return r
def sub(x,y): return add(x,neg(y))
def sm(xs):
    r = {}
    for x in xs: r = add(r,x)
    return r

def verify_symbolic():
    a,b,c = [{tuple(int(i==j) for i in range(3)):1} for j in range(3)]
    P = [[{(0,0,0):1},{},{}]]
    for _ in range(13):
        x,y,z = P[-1]
        P.append([neg(mul(a,z)),sub(x,mul(b,z)),sub(y,mul(c,z))])
    identities = [
        {5:neg(pw(a,2)),7:sub(pw(b,2),mul(a,c)),8:sub(mul(b,c),scale(a,2)),10:neg(c)},
        {5:pw(a,2),7:sub(scale(mul(a,c),2),pw(b,2)),9:sub(pw(c,2),scale(b,2))},
    ]
    for q in identities:
        for i in (1,2): assert P[11][i] == sm(mul(v,P[n][i]) for n,v in q.items())
    def D(i,j): return sub(mul(P[i][1],P[j][2]),mul(P[i][2],P[j][1]))
    fac = mul(sub(a,mul(b,c)),sm([scale(mul(pw(a,2),b),2),scale(mul(pw(a,2),pw(c,2)),3),scale(mul(mul(a,pw(b,2)),c),-4),pw(b,4)]))
    assert D(6,8)==fac
    for u in (6,8):
        for i,j,k in D(u,11):
            assert i+2*j+k-5>=1 and i+j-3>=0 and 2*i+4*j+k-9>=1
    print('Two universal cubic identities, determinant factorization and valuation supports verified.')

def main():
    rows = []
    for line in Path(argv[1] if len(argv)>1 else 'table11.txt').read_text().splitlines():
        if not line or line.startswith('#'): continue
        s,d,f = line.split(';')
        s = tuple(map(int,s.split(','))) if s!='-' else ()
        rows.append((s,int(d),tuple(map(int,f.split(',')))))
    all_s = set()
    for mask in range(1<<(F-1)):
        s = tuple(n for n in range(1,F) if mask>>(n-1)&1)
        if all(a+b>F or a+b in s for a in s for b in s): all_s.add(s)
    assert len(rows)==len(all_s)==51
    assert {s for s,d,f in rows}==all_s
    for s,d,f in rows:
        verify_upper(s,d,f)
        assert lower(s)==d, (s,d,lower(s))
    verify_symbolic()
    print('All 51 semigroups and 51 matching lower/upper certificates verified.')
    print(dict(sorted(Counter(d for s,d,f in rows).items())))

if __name__=='__main__': main()
