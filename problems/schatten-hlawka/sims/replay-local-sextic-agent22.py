"""Independent Bernstein replay of Agent 45's exact local sextic polynomial.
Uses its symbolic Gram construction only as an input; does not use its
Bernstein transform, subdivision, or positivity routines.
"""
import importlib.util
from fractions import Fraction as Q
from math import comb,lcm
from pathlib import Path
import numpy as np
import sympy as sp

root=Path(__file__).parent
spec=importlib.util.spec_from_file_location('certificate',root/'check-local-sextic-anisotropic-matrix-agent45.py')
c=importlib.util.module_from_spec(spec);spec.loader.exec_module(c)
n=27
ij=[(i,j) for i in range(n) for j in range(i,n)]

def transform(d,lo,hi):
    # First substitute x=lo+(hi-lo)*u, then replace u^j by
    # sum_{i>=j} binom(i,j)/binom(d,j)*B_{i,d}(u).
    A=[[Q(comb(k,j))*lo**(k-j)*(hi-lo)**j if j<=k else Q(0)
        for k in range(d+1)] for j in range(d+1)]
    B=[[Q(comb(i,j),comb(d,j)) if j<=i else Q(0)
        for j in range(d+1)] for i in range(d+1)]
    D1=lcm(*(x.denominator for row in A for x in row))
    D2=lcm(*(x.denominator for row in B for x in row))
    return np.array([[int(x*D2) for x in row] for row in B],dtype=object) @ np.array([[int(x*D1) for x in row] for row in A],dtype=object),D1*D2

def axis_apply(X,B,axis):
    Y=np.moveaxis(X,axis,0)
    return np.moveaxis((B@Y.reshape(Y.shape[0],-1)).reshape(Y.shape),0,axis)

def coeff_array(H):
    polys=[H[i,j,a,b] for i in range(3) for j in range(3) for a,b in ij]
    d=max(int(p.degree()) for p in polys if not p.is_zero)
    D=lcm(*(Q(v).denominator for p in polys for v in p.all_coeffs()))
    X=np.array([[int(Q(p.nth(k))*D) for p in polys] for k in range(d+1)],dtype=object)
    return X.reshape(d+1,3,3,len(ij)),D,d

def pd(v):
    # Independent fraction-free LDL: symmetrically round to nearest integer,
    # account for every entry error by n*I, and test exact leading minors.
    # Return a quantitative rational lower bound on lambda_min(v).
    largest=max(abs(x) for x in v)
    s=max(1,largest//10**11)
    A=[[0]*n for _ in range(n)]
    for (i,j),x in zip(ij,v):
        q=int((2*x+s)//(2*s))
        A[i][j]=A[j][i]=q
    if s>1:
        for i in range(n):A[i][i]-=n
    # If reduced matrix is positive definite, original v has at least n*s/2
    # slack against rounding (nearest error <=1/2 per entry).
    previous=1
    for k in range(n):
        pivot=A[k][k]
        if pivot<=0:return False
        for i in range(k+1,n):
            for j in range(k+1,i+1):
                q,r=divmod(pivot*A[i][j]-A[i][k]*A[j][k],previous)
                assert r==0
                A[i][j]=q
        previous=pivot
    return True

def main():
    H=c.build()
    X,D,d=coeff_array(H)
    Bt,Dt=transform(d,Q(725,1000),Q(739,1000))
    Bd,Dd=transform(2,Q(0),Q(27,20))
    X=axis_apply(axis_apply(X,Bt,0),Bd,2)
    stack=[(Q(0),Q(1),0)];leaves=[];tested=0
    while stack:
        lo,hi,depth=stack.pop()
        B,Dh=transform(2,lo,hi)
        C=axis_apply(X,B,1).reshape(-1,len(ij))
        ok=True
        for v in C:
            tested+=1
            if not pd(v):
                ok=False;break
        if ok:
            leaves.append((lo,hi));print('verified theta cell',lo,hi,'depth',depth,flush=True)
        else:
            assert depth<9,(lo,hi)
            mid=(lo+hi)/2
            stack.extend([(mid,hi,depth+1),(lo,mid,depth+1)])
    leaves.sort()
    assert leaves[0][0]==0 and leaves[-1][1]==1 and all(a[1]==b[0] for a,b in zip(leaves,leaves[1:]))
    print('PASS independent direct affine Bernstein replay:',len(leaves),'cells;',len(leaves)*(d+1)*9,'positive controls;',tested,'attempted',flush=True)
if __name__=='__main__':main()
