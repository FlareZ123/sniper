#!/usr/bin/env python3
"""Exact polynomial permanent exclusion by integer Bareiss/interpolation/Bernstein."""
from fractions import Fraction as F
from math import comb,factorial,lcm
import sys

def det_bareiss(A):
    n=len(A);A=[row[:] for row in A];prev=1;sgn=1
    for k in range(n-1):
        if A[k][k]==0:
            j=next((j for j in range(k+1,n) if A[j][k]),None)
            if j is None:return 0
            A[k],A[j]=A[j],A[k];sgn=-sgn
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=A[i][j]*p-A[i][k]*A[k][j]
                A[i][j],rem=divmod(v,prev);assert rem==0
            A[i][k]=0
        prev=p
    return sgn*A[-1][-1]

def poly_det(q,m):
    r,s=q.numerator,q.denominator;deg=m*(m-1)
    sp=[s**n for n in range(2*m)];rp=[r**n for n in range(2*m)]
    ds=[[s**((i-j)**2) for j in range(m)] for i in range(m)]
    vals=[]
    for z in range(deg+1):
        h=[0]+[(sp[n]*z+rp[n])**(n-1) for n in range(1,2*m)]
        vals.append(det_bareiss([[ds[i][j]*h[i+j+1] for j in range(m)] for i in range(m)]))
    out=[0]*(deg+1);fall=[1];fact=1
    for k in range(deg+1):
        a,rem=divmod(vals[0],fact);assert rem==0
        for i,c in enumerate(fall):out[i]+=a*c
        vals=[vals[i+1]-vals[i] for i in range(len(vals)-1)]
        fall=[-k*fall[0]]+[fall[i-1]-k*fall[i] for i in range(1,len(fall))]+[fall[-1]]
        fact*=k+1
    while out[-1]==0:out.pop()
    # The degree bound is the sum of n-1 across every permutation, and exact interpolation uses all deg+1 values.
    return out

def bernstein(P,a,b):
    d=len(P)-1;D=lcm(a.denominator,b.denominator);A=a.numerator*(D//a.denominator);B=b.numerator*(D//b.denominator)
    coeff=[P[j]*D**(d-j) for j in range(d+1)]
    c=[(B-A)**k*sum(coeff[j]*comb(j,k)*A**(j-k) for j in range(k,d+1)) for k in range(d+1)]
    c=[c[k]*factorial(k)*factorial(d-k) for k in range(d+1)]
    return [sum(c[k]*comb(i,k) for k in range(i+1)) for i in range(d+1)]

def split(B):
    d=len(B)-1;left=[0]*(d+1);right=left.copy();v=B
    for k in range(d+1):
        left[k]=v[0]<<(d-k);right[d-k]=v[-1]<<(d-k)
        v=[v[i]+v[i+1] for i in range(len(v)-1)]
    return left,right

def prove(q,Z,M):
    P={m:poly_det(q,m) for m in range(3,4)}
    # Permanent exclusion from the cubic-order polynomial beyond an integer T.
    T=1
    while True:
        d=len(P[3])-1
        coeff=[sum(P[3][j]*comb(j,k)*T**(j-k) for j in range(k,d+1)) for k in range(d+1)]
        if coeff[0]<0 and all(c<=0 for c in coeff):break
        T*=2;assert T<2**20
    assert Z<T
    print('D3 negative for z>=',T,flush=True)
    # Build successively more polynomials; use exact Bernstein subdivision.
    for m in range(4,M+1):
        P[m]=poly_det(q,m);print('polynomial',m,'degree',len(P[m])-1,flush=True)
    todo=[(Z,F(T),{m:bernstein(p,Z,F(T)) for m,p in P.items()},0)];n=0;deep=0;used={}
    while todo:
        a,b,bb,k=todo.pop()
        witness=next((m for m,v in bb.items() if max(v)<0),None)
        if witness is not None:
            n+=1;deep=max(deep,k);used[witness]=used.get(witness,0)+1
            continue
        if k>=22:
            print('FAILED uncovered',a,b,'signs',[(m, v[0]>0,v[-1]>0) for m,v in bb.items()],flush=True);return False
        mid=(a+b)/2;LL={};RR={}
        for m,v in bb.items():
            LL[m],RR[m]=split(v)
        todo.extend([(mid,b,RR,k+1),(a,mid,LL,k+1)])
    print('permanent Bernstein cover',Z,T,'boxes',n,'depth',deep,'witnesses',used,flush=True)
    return True
if __name__=='__main__':
    q=F(sys.argv[1]);Z=F(sys.argv[2]);M=int(sys.argv[3]);assert prove(q,Z,M)
