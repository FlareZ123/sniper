#!/usr/bin/env python3
"""Exact independent verifier of the quotient-thirteen cubic certificate.
Run without -O: python verify_q13_91.py q13_cubic91.json
Requires Python 3, SymPy 1.14 and compiled resint13.cpp.
Generation/LLL is not used.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb
from pathlib import Path
import json,sys,subprocess
import sympy as sp
from sympy.polys.rings import ring
from sympy import ZZ
R,a=ring('a',ZZ);q=a-1;s=a*q
R12=sum(a**i for i in range(12));R13=R12+a**12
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
    # q-adic P=K^2-K-12 expansion, via independent repeated monic division.
    cur=H[:]
    for r in range(h):
        rem=cur[:];quo=[R.zero]*max(0,len(rem)-2)
        for j in range(len(rem)-1,1,-1):
            c=rem[j];quo[j-2]=c;rem[j-1]+=c;rem[j-2]+=12*c
        for z in rem[:2]:divcheck(z,q**(h-r))
        cur=quo
    # Taylor expansion S^D H(A,(B-1)/S), S=A(A-1).
    for e in range(m):
        z=sum(((-1)**(j-e)*comb(j,e)*H[j]*s**(D-j) for j in range(e,D+1)),R.zero)
        divcheck(z,R13**(m-e))
    for e in range(u):divcheck(H[e] if e<=D else R.zero,R12**(u-e))
    # Taylor expansion A^D H(A,(C+1)/A), C=AK-1.
    for e in range(v):
        z=sum((comb(j,e)*H[j]*a**(D-j) for j in range(e,D+1)),R.zero)
        divcheck(z,R12**(v-e))
    return H

@lru_cache(None)
def floor_power(S,e):
    assert e>0
    n=2**(S*e.numerator);z=int(sp.integer_nthroot(n,e.denominator)[0]);assert z**e.denominator<=n<(z+1)**e.denominator
    return z

def endpoint(H,hs,S,b,mult):
    h,m,u,v=hs;T=h+2*m+v;s=m+u+v
    loss=2**max(h,2*u,2*v)*3**max(u,v) if h and (u or v) else 1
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
    # Compute the exact Sylvester determinant by interpolation at N+1
    # integers, and re-evaluate at N+1 distinct negative integers in C++.
    d,e=f.degree(A),g.degree(A)
    def matrix(h,n,d):
        dd=h.as_dict();return '\n'.join(' '.join(str(dd.get((i,j),0)) for i in range(d+1)) for j in range(n+1))
    raw=f'{n} {m} {d} {e}\n'+matrix(f,n,d)+'\n'+matrix(g,m,e)+'\n'
    zz=list(map(int,subprocess.check_output([str(Path(__file__).with_name('resint').resolve()),'verify'],input=raw.encode()).split()));assert zz[0]==len(zz)-1
    res=sp.Poly.from_list(zz[:0:-1],A,domain=sp.ZZ);assert not res.is_zero and res.degree()<=N
    # Cross-check exact Bareiss samples independently in Python.
    for a0 in (0,1,-1,2,-2,7,-7,31,-31):
        U=[int(z.eval(a0)) for z in fcs];V=[int(z.eval(a0)) for z in gcs]
        M=[[0]*i+U+[0]*(m-1-i) for i in range(m)]+[[0]*i+V+[0]*(n-1-i) for i in range(n)]
        assert bareiss(M)==int(res.eval(a0))
    res=res.primitive()[1]
    for a0 in (0,1,-1):
        h=sp.Poly(A-a0,A,domain=sp.ZZ)
        while True:
            z,r=res.div(h)
            if not r.is_zero:break
            res=z
    assert res.degree()==degree and type(modulus)==int and (modulus==0 or modulus>=2)
    if modulus==0:
        X=2**S_GLOBAL;cs=list(map(int,res.all_coeffs()));tail=0
        for c in cs[1:]:tail=tail*X+abs(c)
        assert abs(cs[0])*X**(len(cs)-1)>tail
        return 2*(N+1)+9
    cs=[int(c)%modulus for c in res.all_coeffs()]
    for r in range(modulus):
        z=0
        for c in cs:z=(z*r+c)%modulus
        assert z!=0
    return 2*(N+1)+9

def special():
    from math import isqrt
    # k=4: (2a-1)^2 divides R13, so 2a-1 divides 2^12 R13=8191 mod 2a-1.
    assert all(8191%d for d in range(2,isqrt(8191)+1))
    for a0 in (4096,-4095):assert sum(a0**i for i in range(13))%(2*a0-1)**2!=0
    # k=-3: exact Bezout identity, and resultant prime 1 mod3.
    U=-8689680*a**11-6257493*a**10-6721866*a**9-6375510*a**8-6183945*a**7-5876928*a**6-5506056*a**5-5032845*a**4-4436010*a**3-3681438*a**2-2727921*a-1522880
    V=33365601-26069040*a
    n=31842721;assert U*(1-3*a*(a-1))+V*R13==n
    assert n%3==1 and all(n%d for d in range(2,isqrt(n)+1))
def main(path):
    global S_GLOBAL
    special()
    data=json.loads(Path(path).read_text());S=data['cutoff_bits'];den=data['denominator'];assert S>=8 and den==480
    S_GLOBAL=S
    prev=den//2;checks=0;number=0
    only=int(sys.argv[2]) if len(sys.argv)>2 else -1
    for rec in data['intervals']:
        lo,hi=rec['lo'],rec['hi'];assert prev==lo<hi<=den*7//3;prev=hi
        low=F(9,10) if lo==den//2 else F(1);up=F(11,10) if hi==den*7//3 else F(1)
        if only>=0 and number!=only:
            number+=1;continue
        assert len(rec['rows'])==2;polys=[];ratios=[]
        for row in rec['rows']:
            H=divisors(row)
            ratios.extend([endpoint(H,row['hs'],S,F(lo,den),low),endpoint(H,row['hs'],S,F(hi,den),up)])
            polys.append(strip(H))
        n=eliminate(*polys,rec['p'],rec['deg']);checks+=n;number+=1
        print(lo,hi,'max endpoint ratio <=',float(max(ratios)),'modulus',rec['p'],'determinants',n,flush=True)
    assert prev==den*7//3 and number==len(data['intervals'])
    print('VERIFIED',number,checks,flush=True)
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('q13_cubic91.json'))
