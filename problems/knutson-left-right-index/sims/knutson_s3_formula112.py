#!/usr/bin/env python3
"""Independent exact formula check, using HNF of literal S3 multiplication.
Finite checks are diagnostics; the manuscript is the all-weight proof.
Requires Python 3 and SymPy (tested 1.14.0).
"""
from itertools import permutations, product
from math import gcd, lcm
from random import Random
from sympy import Matrix
from sympy.matrices.normalforms import hermite_normal_form
P = list(permutations(range(3)))
T = [[P.index(tuple(g[h[i]] for i in range(3))) for h in P] for g in P]

def conv(x, y):
    z = [0]*6
    for i, j in product(range(6), repeat=2):
        z[T[i][j]] += x[i]*y[j]
    return z

def mulmat(x, left):
    return Matrix(6,6,lambda i,j: sum(x[k] for k in range(6)
        if (T[k][j] if left else T[j][k]) == i))

def index(x,left):
    # H columns form a Z-basis of the full image; solve in this basis.
    H = hermite_normal_form(mulmat(x,left))
    coeffs = H.gauss_jordan_solve(Matrix([1]*6))[0]
    return lcm(*(int(y.q) for y in coeffs))

def compositions(n,k):
    if k==1:
        yield (n,); return
    for i in range(n+1):
        for c in compositions(n-i,k-1):
            yield (i,)+c

def norm(A):
    a,b=A
    return a*a-a*b+b*b

def eval_eis(row):
    a,b,c=row
    return a-c,b-c

def valuation(A):
    a,b=A
    v=0
    assert (a,b)!=(0,0)
    while (a+b)%3==0:
        assert (2*a-b)%3==0
        a,b=(2*a-b)//3,(a+b)//3
        v+=1
    return v,(a+b)%3

def formula(x):
    # Lexicographic permutations: rotation row e,c,d; reflection row a,b,f.
    p=(x[0],x[3],x[4]); q=(x[1],x[2],x[5])
    a,b=sum(p),sum(q)
    t=a if a==b else a+b
    A,B=eval_eis(p),eval_eis(q)
    N,M=norm(A),norm(B)
    if N!=M:
        return t,t
    reduced=t//gcd(t,3)
    if N==0:
        return reduced,reduced
    v,ra=valuation(A); w,rb=valuation(B)
    assert v==w
    sigma=(ra*rb)%3 # inverses equal themselves in F3^*
    return (reduced if sigma==2 else t,
            reduced if ((-1)**v*sigma)%3==2 else t)

def check(x):
    actual=index(x,True),index(x,False)
    expected=formula(x)
    assert actual==expected,(x,actual,expected)
    return actual

if __name__=='__main__':
    x=(2,2,1,1,0,0); y=(-1,1,1,0,0,0); z=(1,0,1,1,0,0)
    assert conv(y,x)==[1]*6 and conv(x,z)==[3]*6
    L=mulmat(x,True)
    assert list(L[4,:]+L[5,:])==[0,0,3,3,3,3]
    checked=0
    for n in range(1,9):
        diff={}
        for x in compositions(n,6):
            a,b=check(x);checked+=1
            if a!=b:diff[a,b]=diff.get((a,b),0)+1
        if n<6:assert not diff
        if n==6:assert diff=={(3,1):18,(1,3):18}
        print(n,diff,flush=True)
    rng=Random(112)
    for i in range(100):
        # Random arbitrary, and random singular equal-norm pairs (including conjugates).
        x=tuple(rng.randrange(50) for _ in range(6))
        check(x);checked+=1
        row=[rng.randrange(100) for _ in range(3)]
        row2=list(row);rng.shuffle(row2);delta=rng.randrange(100)
        row2=[a+delta for a in row2]
        x=(row[0],row2[0],row2[1],row[1],row[2],row2[2])
        if sum(x):check(x);checked+=1
    print('Exact independent HNF checks PASS:',checked,flush=True)
