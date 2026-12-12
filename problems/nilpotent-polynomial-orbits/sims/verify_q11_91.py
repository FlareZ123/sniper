#!/usr/bin/env python3
"""Exact independent verifier of the seven-interval quotient-eleven cubic certificate.
Run without -O: python verify_q11_91.py q11_cubic91.json
Requires Python 3 and SymPy 1.14. Generation/LLL is not used.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb
from pathlib import Path
import json,sys
import sympy as sp
from sympy.polys.rings import ring
from sympy import ZZ
R,a=ring('a',ZZ);q=a-1;s=a*q
R10=sum(a**i for i in range(10));R11=R10+a**10
A,K=sp.symbols('A K')

def divcheck(f,g):
    z,r=f.div(g);assert not r
    return z

def divisors(row):
    h,m,u,v=row['hs']; assert all(type(z)==int and z>=0 for z in (h,m,u,v))
    assert all(type(c)==int for r in row['H'] for c in r)
    H=[sum((c*a**i for i,c in enumerate(r)),R.zero) for r in row['H']]
    while H and not H[-1]:H.pop()
    assert H;D=len(H)-1
    # q-adic P=K^2-K-10 expansion, via independent repeated monic division.
    cur=H[:]
    for r in range(h):
        rem=cur[:];quo=[R.zero]*max(0,len(rem)-2)
        for j in range(len(rem)-1,1,-1):
            c=rem[j];quo[j-2]=c;rem[j-1]+=c;rem[j-2]+=10*c
        for z in rem[:2]:divcheck(z,q**(h-r))
        cur=quo
    # Taylor expansion S^D H(A,(B-1)/S), S=A(A-1).
    for e in range(m):
        z=sum(((-1)**(j-e)*comb(j,e)*H[j]*s**(D-j) for j in range(e,D+1)),R.zero)
        divcheck(z,R11**(m-e))
    for e in range(u):divcheck(H[e] if e<=D else R.zero,R10**(u-e))
    # Taylor expansion A^D H(A,(C+1)/A), C=AK-1.
    for e in range(v):
        z=sum((comb(j,e)*H[j]*a**(D-j) for j in range(e,D+1)),R.zero)
        divcheck(z,R10**(v-e))
    return H

@lru_cache(None)
def floor_power(S,e):
    assert e>0
    n=2**(S*e.numerator);z=int(sp.integer_nthroot(n,e.denominator)[0]);assert z**e.denominator<=n<(z+1)**e.denominator
    return z

def endpoint(H,hs,S,b,mult):
    h,m,u,v=hs;T=h+2*m+v;s=m+u+v
    loss=2**max(h,u,v)*5**max(u,v) if h and (u or v) else 1
    C=F(100,99)**(h+m+v)*loss
    terms=[(T-i[0]+b*(s-j),C*abs(int(c))*mult**(j-s)) for j,r in enumerate(H) for i,c in r.items() if c]
    assert terms and all(e>0 for e,c in terms)
    z=sum(c/floor_power(S,e) for e,c in terms);assert z<1
    return z

def strip(H):
    f=sp.Poly(sum(int(c)*A**i[0]*K**j for j,r in enumerate(H) for i,c in r.items()),A,K,domain=sp.ZZ).primitive()[1]
    for h in (A,A-1,A+1,K,A*K-1,1+A*(A-1)*K):
        g=sp.Poly(h,A,K,domain=sp.ZZ)
        while True:
            z,r=f.div(g)
            if not r.is_zero:break
            f=z
    assert f.degree(K)>0
    return f

def bareiss(M):
    M=[r[:] for r in M];n=len(M);sgn=1;prev=1
    for k in range(n-1):
        if M[k][k]==0:
            j=next((j for j in range(k+1,n) if M[j][k]),None)
            if j is None:return 0
            M[k],M[j]=M[j],M[k];sgn=-sgn
        pivot=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=M[i][j]*pivot-M[i][k]*M[k][j];M[i][j],rem=divmod(z,prev);assert rem==0
            M[i][k]=0
        prev=pivot
    return sgn*M[-1][-1]

def eliminate(f,g,modulus,degree):
    n,m=f.degree(K),g.degree(K);N=m*f.degree(A)+n*g.degree(A)
    fcs=[sp.Poly(f.as_expr().coeff(K,j),A,domain=sp.ZZ) for j in range(n,-1,-1)]
    gcs=[sp.Poly(g.as_expr().coeff(K,j),A,domain=sp.ZZ) for j in range(m,-1,-1)]
    res=sp.Poly(sp.resultant(f.as_expr(),g.as_expr(),K),A,domain=sp.ZZ);assert not res.is_zero and res.degree()<=N
    # Verify symbolic resultant up to sign by exact evaluations at N+1 distinct integers.
    sign=None
    for a0 in range(N+1):
        U=[int(z.eval(a0)) for z in fcs];V=[int(z.eval(a0)) for z in gcs]
        M=[[0]*i+U+[0]*(m-1-i) for i in range(m)]+[[0]*i+V+[0]*(n-1-i) for i in range(n)]
        z=bareiss(M);r=int(res.eval(a0))
        if sign is None and r:
            assert z in (r,-r);sign=z//r
        assert z==(sign or 1)*r
    assert sign is not None
    res=res.primitive()[1]
    for a0 in (0,1,-1):
        h=sp.Poly(A-a0,A,domain=sp.ZZ)
        while True:
            z,r=res.div(h)
            if not r.is_zero:break
            res=z
    assert res.degree()==degree and type(modulus)==int and modulus>=2
    cs=[int(c)%modulus for c in res.all_coeffs()]
    for r in range(modulus):
        z=0
        for c in cs:z=(z*r+c)%modulus
        assert z!=0
    return N+1

def main(path):
    data=json.loads(Path(path).read_text());S=data['cutoff_bits'];den=data['denominator'];assert S==17 and den==480
    prev=den//2;checks=0;number=0
    for rec in data['intervals']:
        lo,hi=rec['lo'],rec['hi'];assert prev==lo<hi<=den*5//3;prev=hi
        low=F(9,10) if lo==den//2 else F(1);up=F(11,10) if hi==den*5//3 else F(1)
        assert len(rec['rows'])==2;polys=[];ratios=[]
        for row in rec['rows']:
            H=divisors(row)
            ratios.extend([endpoint(H,row['hs'],S,F(lo,den),low),endpoint(H,row['hs'],S,F(hi,den),up)])
            polys.append(strip(H))
        n=eliminate(*polys,rec['p'],rec['deg']);checks+=n;number+=1
        print(lo,hi,'max endpoint ratio <=',float(max(ratios)),'modulus',rec['p'],'determinants',n,flush=True)
    assert prev==den*5//3 and number==7
    print('VERIFIED',number,checks,flush=True)
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('q11_cubic91.json'))
