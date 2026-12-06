#!/usr/bin/env python3
"""Exact rational certificate for the X-ray entropy separation (Agent 9).
Only the standard library is needed. No fitted or floating-point value is
used for acceptance. The polynomial is a fixed rational witness.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import comb

P = [6933502552, 5937728634, 7136376541, 1758127658, 7923722665,
     -46327560096, 101007837954, -161228350504, 146660348751,
     -64919712584, 10839616875]
DEG = len(P) - 1
A = [F(v, 10**10) for v in P]

def indices(d):
    return [(i, j, d-i-j) for i in range(d+1) for j in range(d-i+1)]

def multinomial(i, j, k):
    return comb(i+j+k, i)*comb(j+k, j)

def multiply(p, q):
    out = defaultdict(F)
    for (i,j,k), a in p.items():
        for (l,m,n), b in q.items():
            out[(i+l,j+m,k+n)] += a*b
    return out

def solve(M, v):
    # Exact Gauss-Jordan on an augmented square matrix.
    a = [[F(x) for x in row]+[F(y)] for row,y in zip(M,v)]
    n = len(a)
    for i in range(n):
        j = next(j for j in range(i,n) if a[j][i])
        a[i],a[j] = a[j],a[i]
        d = a[i][i]
        a[i] = [x/d for x in a[i]]
        for j in range(n):
            if j != i and a[j][i]:
                d = a[j][i]
                a[j] = [x-d*y for x,y in zip(a[j],a[i])]
    assert all(a[i][j] == (i==j) for i in range(n) for j in range(n))
    return [row[-1] for row in a]

def split(b, t):
    left, right = [b[0]], [b[-1]]
    while len(b)>1:
        b = [(1-t)*x+t*y for x,y in zip(b,b[1:])]
        left.append(b[0]); right.append(b[-1])
    return left,right[::-1]

def verify():
    d=DEG
    # Univariate Bernstein coefficients of the fixed a(t).
    b=[sum(A[k]*F(comb(i,k),comb(d,k)) for k in range(i+1))
       for i in range(d+1)]
    assert min(b)>F(2,3)
    assert max(b)<2
    inner=split(b,F(1,20))[0]
    outer=split(b,F(9,10))[1]
    mid=split(split(b,F(9,20))[1],F(1,11))[0]
    assert min(outer)>F(21,10)*max(inner)
    assert min(mid)>F(11,10)
    assert F(11,10)**2*F(2,3)>F(3,4)
    # Homogeneous power coefficients in s,t,u with u=1-s-t.
    T=indices(d)
    f={(i,j,k):b[i]*multinomial(i,j,k) for i,j,k in T}
    g={(i,j,k):b[j]*multinomial(i,j,k) for i,j,k in T}
    h={(i,j,k):b[i+j]*multinomial(i,j,k) for i,j,k in T}
    Q={key:v/multinomial(*key) for key,v in multiply(multiply(f,g),h).items()}
    D=3*d; T=indices(D); sym=[(i,j,k) for i,j,k in T if i<=j]
    assert set(T)==set(Q)
    assert all(Q[i,j,k]==Q[j,i,k] for i,j,k in T)
    assert min(Q.values())>F(1,4)
    assert max(Q.values())<3
    # Row integral coefficients for integral_0^x F(t,x-t) dt
    # + 2 integral_0^{1-x} F(x,t) dt, in degree D+1 Bernstein basis.
    r=[F(2*(D+1)) for _ in range(D+2)]
    M=[[0]*len(sym) for _ in range(D+2)]
    for i,j,k in T:
        r[i+j+1]-=Q[i,j,k]; r[i]-=2*Q[i,j,k]
    for l,(i,j,k) in enumerate(sym):
        for u,v in [(i,j)] if i==j else [(i,j),(j,i)]:
            M[u+v+1][l]+=1; M[u][l]+=2
    # Correction M^T (M M^T)^(-1) r, with a direct exact audit.
    H=[[sum(x*y for x,y in zip(row,col)) for col in M] for row in M]
    z=solve(H,r)
    c=[sum(M[i][j]*z[i] for i in range(D+2)) for j in range(len(sym))]
    assert [sum(x*y for x,y in zip(row,c)) for row in M]==r
    bound=F(1,30000)
    assert max(map(abs,c))<bound
    Fcoef=dict(Q)
    for (i,j,k),v in zip(sym,c):
        Fcoef[i,j,k]+=v
        if i!=j: Fcoef[j,i,k]+=v
    rr=[F(0) for _ in range(D+2)]
    for i,j,k in T:
        rr[i+j+1]+=Fcoef[i,j,k]; rr[i]+=2*Fcoef[i,j,k]
    assert rr==[F(2*(D+1))]*(D+2)
    assert min(Fcoef.values())>F(1,4)-bound
    # Entropy gap using log(21/20) >= 1/21.
    eps=F(1,100); l=F(1,20)
    assert F(1,4)-bound-eps>0
    err=4*bound**2+F(4,3)*(eps**2+2*eps*bound)*l*l
    gain=eps*l*l/2/21
    assert err==F(17,50000000)
    assert gain-err==F(67,262500000)>F(1,5000000)
    print('PASS: exact degree-30 symmetric Bernstein certificate:',len(T),'coefficients;',len(sym),'symmetric variables;',D+2,'row identities')
    print('PASS: global Q > 1/4; patch Q > 3/4; |F-Q| < 1/30000; outer/inner ratio > 21/10')
    print('PASS: strict entropy gap >=',gain-err,'>',F(1,5000000))
    return Fcoef

if __name__=='__main__':
    verify()
