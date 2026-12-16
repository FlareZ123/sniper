#!/usr/bin/env python3
"""Exact gap-coefficient and subordinator diagnostics. Standard library only."""
import importlib.util
from pathlib import Path
from fractions import Fraction as Q
from math import factorial, comb
from itertools import product

s=importlib.util.spec_from_file_location('p',Path(__file__).with_name('overlap-one-rooted-ratio-agent44.py'))
p=importlib.util.module_from_spec(s);s.loader.exec_module(p)

def times(x,y,q):
    return [sum(x[i]*y[k-i] for i in range(k+1)) for k in range(q+1)]
def mul1(x,b,a,q):
    return [b*x[k]+(a*x[k-1] if k else 0) for k in range(q+1)]
def coeffs(a,b,q,N):
    F=[[Q(1)]+[Q(0)]*q]; A=[F[0][:]]
    K=[[Q(1)]+[Q(0)]*q]
    for s in range(1,N*b+b+1):
        K.append([t/s for t in mul1(K[-1],s-1,1,q)])
    for j in range(1,N+1):
        L=[]
        for h,fx in enumerate(F):
            t=fx
            for k in range(1,a+1): t=mul1(t,j*(a+b)-h-b+k,j,q)
            L.append([x/factorial(a) for x in t])
        F=[]
        for h in range(j*b+1):
            row=[Q(0)]*(q+1)
            for k in range(max(0,h-b),len(L)):
                term=times(L[k],K[k+b-h],q)
                row=[x+y for x,y in zip(row,term)]
            F.append([comb(h+b,b)*x for x in row])
        A.append([sum(row[k] for row in F) for k in range(q+1)])
    return A

def check_coeffs():
    ntest=0
    for a,b,q in product(range(1,3),range(1,3),range(1,5)):
        N=2*q-1+12
        A=coeffs(a,b,q,N)
        for r in range(2,min(N,5)+1):
            for c in range(4):
                B=coeffs(a,b,(a+b)*r,r)[-1]
                assert sum(x*c**i for i,x in enumerate(B))==p.moments(a,b,c,r)[-1]
                ntest+=1
        m=[A[r][q]*Q(factorial(r+1-2*q),factorial(r+1)) for r in range(2*q-1,N+1)]
        assert p.bareiss_first(m,7) is None
        assert p.bareiss_first(m,6,shift=1) is None
    assert ntest==256
    print('32 normalized coefficient Hankel matrices, 256 identities PASS',flush=True)

def phi(a,b,c,N):
    A=p.moments(a,b,c,N)
    return [Q(0)]+[Q(n**b*comb((a+c)*n+a,a)*A[n-1],A[n]) for n in range(1,N+1)]
def diff(a,b,c,k,i):
    P=phi(a,b,c,k+i+1)
    return sum((-1)**j*comb(k,j)*(P[i+j+1]-P[i+j]) for j in range(k+1))
def check_bernstein():
    for a,b,c,k,i in [(3,1,3,43,40),(4,1,3,1,3),(5,1,3,0,2),
                      (1,2,3,38,0),(2,2,3,41,0),(3,3,3,10,0),(10,10,3,1,0)]:
        x=diff(a,b,c,k,i)
        assert x<0
        print(a,b,c,k,i,'exact negative; approximate',float(x),flush=True)
    for a,b,c in [(1,1,c) for c in range(1,11)]+[(2,1,3)]:
        P=phi(a,b,c,60); d=[y-x for x,y in zip(P,P[1:])]
        while d:
            assert min(d)>=0
            d=[x-y for x,y in zip(d,d[1:])]
    print('11 exact finite Hausdorff triangles through i+k=59 PASS',flush=True)

def det(M):
    M=[r[:] for r in M]; prev=1;n=len(M)
    for k in range(n-1):
        x=M[k][k];assert x
        for i in range(k+1,n):
            for j in range(i,n):
                z,rem=divmod(x*M[i][j]-M[k][i]*M[k][j],prev)
                assert not rem
                M[i][j]=M[j][i]=z
        prev=x
    return M[-1][-1]
def interp(v):
    d=len(v)-1;out=[Q(0)]*(d+1);basis=[Q(1)]
    for k in range(d+1):
        for i,b in enumerate(basis):out[i]+=b*v[0]
        v=[y-x for x,y in zip(v,v[1:])]
        if k<d:
            basis=[((basis[i-1] if i else 0)-k*(basis[i] if i<len(basis) else 0))/(k+1) for i in range(len(basis)+1)]
    return out
def check_detpolys():
    count=0
    for a,b in [(1,1),(1,2),(2,2),(1,5),(3,3)]:
        for n in range(2,8 if a+b<=3 else 6):
            for sh in [0,1]:
                D=(a+b)*n*(n-1+sh)
                vals=[]
                for c in range(D+1):
                    A=p.moments(a,b,c,2*n-2+sh)
                    vals.append(det([[A[i+j+sh] for j in range(n)] for i in range(n)]))
                assert min(interp(vals))>0
                count+=1
    assert count==48
    print('48 exact strictly positive determinant coefficient polynomials PASS',flush=True)

if __name__=='__main__':
    check_coeffs()
    check_bernstein()
    check_detpolys()
