#!/usr/bin/env python3
"""Exact finite-grid certificate of the all-order nine-band theorem.
Requires Python 3; SymPy for the small polynomial-determinant checks.
No numerical floating-point calculations enter the assertions.
"""
from functools import lru_cache
from fractions import Fraction
from math import comb, factorial, prod
import argparse

def mul(a,b,K):
    c=[0]*min(K+1,len(a)+len(b)-1)
    for i,ai in enumerate(a):
        if ai:
            for j,bj in enumerate(b[:len(c)-i]):
                if bj: c[i+j]+=ai*bj
    while len(c)>1 and not c[-1]: c.pop()
    return c

def sub(a,b):
    c=[(a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0)
       for i in range(max(len(a),len(b)))]
    while len(c)>1 and not c[-1]: c.pop()
    return c

def div(a,b,K):
    assert b[0]
    c=[0]*(K+1)
    for i in range(K+1):
        v=(a[i] if i<len(a) else 0)-sum(b[j]*c[i-j] for j in range(1,min(i+1,len(b))))
        c[i],rem=divmod(v,b[0])
        assert rem==0,(i,v,b[0])
    while len(c)>1 and not c[-1]: c.pop()
    return c

@lru_cache(None)
def parts(n,lo=1):
    if n==0: return ((),)
    return tuple((i,)+p for i in range(lo,n+1) for p in parts(n-i,i))

@lru_cache(None)
def deriv_coeff(p):
    rs=[i+2 for i in p]; r=sum(rs)
    den=prod(factorial(i) for i in rs)*prod(factorial(rs.count(i)) for i in set(rs))
    w,rem=divmod(factorial(r),den)
    assert rem==0
    return r,w

def hermite(q,K,m):
    coeff=[{} for _ in range(K+1)];coeff[0][0]=1
    for a0 in range(1,K+1):
        for p in parts(a0):
            r,w=deriv_coeff(p)
            coeff[a0][r]=coeff[a0].get(r,0)+w*prod(q[i] for i in p)
    mat=[]
    for i in range(m):
        row=[]
        for j in range(m):
            vals=[]
            for a0 in range(K+1):
                v=0
                for r,c0 in coeff[a0].items():
                    if (r+i-j)%2: continue
                    a=(r+i-j)//2;b=r-a
                    if 0<=a<=i and 0<=b<=j:
                        v+=c0*(factorial(i)//factorial(a))*comb(j,b)
                vals.append(v)
            while len(vals)>1 and not vals[-1]:vals.pop()
            row.append(vals)
        mat.append(row)
    d=[1]
    for i in range(m-1):
        p=mat[i][i]
        for j in range(i+1,m):
            for l in range(j,m):
                v=sub(mul(mat[j][l],p,K),mul(mat[j][i],mat[i][l],K))
                mat[j][l]=mat[l][j]=div(v,d,K)
        d=p
    g=mat[m-1][m-1] if m else [1]
    return Fraction(g[K] if K<len(g) else 0,prod(factorial(i) for i in range(m)))

def diffs(vals):
    out=[]
    while vals:
        out.append(vals[0]);vals=[vals[i+1]-vals[i] for i in range(len(vals)-1)]
    return out

def interp(vals):
    P=[Fraction(0)]*len(vals);b=[Fraction(1)]
    for k,d in enumerate(diffs(list(vals))):
        for i,bi in enumerate(b): P[i]+=bi*d
        if k+1<len(vals):
            b=[Fraction(0)]+b
            for i in range(len(b)-1): b[i]-=k*b[i+1]
            b=[v/(k+1) for v in b]
    while len(P)>1 and not P[-1]: P.pop()
    return P

def conn(n,u):
    return sum((factorial(n)//factorial(n-j)*n**(n-j-1) if j<n else factorial(n)//n)*u**j
               for j in range(1,n+1))

def scaled_q(u,K,fam):
    if fam=="root":
        return [0]+[(u+a+1)**(a+1)*(u+1)**(a-1) for a in range(1,K+1)]
    c2=conn(2,u)
    return [0]+[conn(a+2,u)*c2**(a-1) for a in range(1,K+1)]

def certificate(k,fam,loose=False):
    K=2*k; md=(4 if loose else 3)*k; ud=(4 if fam=="root" else 6)*k
    mat=[]
    for u in range(ud+1):
        q=scaled_q(u,K,fam)
        mat.append(diffs([hermite(q,K,m) for m in range(md+1)]))
    P=[interp([mat[u][m] for u in range(ud+1)]) for m in range(md+1)]
    assert all(c>=0 for p in P for c in p),(fam,k,"negative Newton polynomial coefficient")
    assert all(not any(p) for p in P[3*k+1:])
    count=sum(any(p) for p in P)
    expected=[0,1,3,6,8,11,14,16,19]
    if k<len(expected): assert count==expected[k],(fam,k,count)
    print(f"{fam} k={k}: {count} nonzero Newton polynomials, {(md+1)*(ud+1)} exact grid evaluations",flush=True)

def direct_checks():
    from sympy.polys.rings import ring
    from sympy.polys.domains import ZZ
    R,X,U=ring("X,U",ZZ)
    def det(A):
        m=len(A); A=[r[:] for r in A]; d=R.one
        for i in range(m-1):
            p=A[i][i]; assert p
            for j in range(i+1,m):
                for l in range(i+1,m): A[j][l]=(A[j][l]*p-A[j][i]*A[i][l]).exquo(d)
            d=p
        return A[-1][-1]
    def moments(c,N):
        B=[R.one]
        for n in range(1,N+1): B.append(X*sum(comb(n-1,j-1)*c[j]*B[n-j] for j in range(1,n+1)))
        return B
    def hankel(B,m):return det([[B[i+j] for j in range(m)] for i in range(m)])
    N=12
    for fam,counts in [("root",[1,2,8,29,84,200,412]),("conn",[1,2,9,34,98,231,472])]:
        c=[R.zero]+([(U+j-1)**(j-1) for j in range(1,N+1)] if fam=="root" else [conn(j,U) for j in range(1,N+1)])
        B=moments(c,N)
        for m,count in enumerate(counts,1):
            h=hankel(B,m);assert len(h)==count and all(v>=0 for v in h.values())
        print(f"{fam} all coefficients for m<=7: PASS")
    def sf(weights,N):
        A={0:R.one};S=[R.one]
        for j in range(1,2*N+1):
            B={}
            for h,v in A.items():
                if h<len(weights):B[h+1]=B.get(h+1,R.zero)+v
                if h:B[h-1]=B.get(h-1,R.zero)+v*weights[h-1]
            A=B
            if j%2==0:S.append(A.get(0,R.zero))
        return S
    b=sf([R.one,R.one,U],5)
    M=moments([R.zero]+b,6)
    H=M[4]*M[6]-M[5]**2
    assert H==U**3*X**2+(7*U**3-2*U**2+36*U+128)*X**3+(6*U**3+16*U**2+76*U+344)*X**4+(U**3+21*U**2+66*U+429)*X**5+(4*U**2+36*U+272)*X**6+(6*U+94)*X**7+16*X**8+X**9
    S=sf([X,R.one,U],6)
    H=hankel([factorial(n)*v for n,v in enumerate(S)],4)
    coeff=sum(v*U**b for (a,b),v in H.items() if a==8)
    assert coeff==288*(147+72*U+61*U**2-10*U**3)
    g=[R.one]+[sum(comb(n-1,k-1)*n**(n-k)*S[k] for k in range(1,n+1)) for n in range(1,5)]
    assert hankel(g,3)==X**2*(2*X**2+(38-4*U)*X+119+10*U+2*U**2)
    print("Three generic obstruction identities: PASS")

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--max-k",type=int,default=8)
    ap.add_argument("--family",choices=["root","conn","both"],default="both")
    ap.add_argument("--loose-dimension-bound",action="store_true")
    ap.add_argument("--direct-only",action="store_true")
    args=ap.parse_args()
    direct_checks()
    if not args.direct_only:
        for fam in (["root","conn"] if args.family=="both" else [args.family]):
            for k in range(1,args.max_k+1): certificate(k,fam,args.loose_dimension_bound)
    print("PASS")
