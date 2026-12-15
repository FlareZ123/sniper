#!/usr/bin/env python3
"""Exact projective-line descent sieve for odd symmetric-power eigenvalues.

Uses only Python's standard library. The folded implementation computes all
projective eigenvalues in a reversal sector simultaneously by a finite-field
characteristic polynomial. It does not construct matrices of degree m.
"""
from math import isqrt, lcm
import argparse

PRIMES = (5,7,11,13,17,19,23,29,31,37,41,43,47,53,61,73)

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def ev(p,m,x,y):
    x%=p; y%=p
    if x:
        return y*pow(x,-1,p)%p, pow(x,m,p)
    assert y
    return p,pow(y,m,p)

def fold(p,m,eps):
    # Values at (1,t), t=0,...,p-1, and (0,1).
    # J maps each point to another point times a scalar.
    points=[(1,t) for t in range(p)]+[(0,1)]
    basis=[]; rel={}
    for i,(x,y) in enumerate(points):
        if i in rel: continue
        j,c=ev(p,m,y,x)
        if i==j and c!=eps%p:
            rel[i]=(-1,0)
        else:
            k=len(basis); basis.append(i); rel[i]=(k,1)
            if i!=j:
                rel[j]=(k,eps*pow(c,-1,p)%p)
    assert len(rel)==p+1 and len(basis)==(p+1)//2
    # H acts on J-eigenvectors. At each representative evaluate U+L.
    H=[]
    for i in basis:
        x,y=points[i]; row=[0]*len(basis)
        for X,Y in ((x,x+y),(x+y,y)):
            j,c=ev(p,m,X,Y); k,b=rel[j]
            if k>=0: row[k]=(row[k]+c*b)%p
        H.append(row)
    return H

def charpoly(A,p):
    """Monic characteristic polynomial, low coefficients first.
    Similarity Hessenberg reduction, then leading-principal recurrence.
    """
    H=[r[:] for r in A]; n=len(H)
    for i in range(1,n):
        j=next((k for k in range(i,n) if H[k][i-1]),None)
        if j is None: continue
        H[i],H[j]=H[j],H[i]
        for r in H: r[i],r[j]=r[j],r[i]
        a=pow(H[i][i-1],-1,p)
        for j in range(i+1,n):
            c=H[j][i-1]*a%p
            if c:
                H[j]=[(x-c*y)%p for x,y in zip(H[j],H[i])]
                for r in H:r[i]=(r[i]+c*r[j])%p
    C=[[1]]
    for i in range(n):
        f=[0]+C[-1]; h=H[i][i]
        for j,c in enumerate(C[-1]): f[j]=(f[j]-h*c)%p
        prod=1
        for k in range(i-1,-1,-1):
            prod=prod*H[k+1][k]%p
            if not prod:break
            c=prod*H[k][i]%p
            if c:
                for j,a in enumerate(C[k]): f[j]=(f[j]-c*a)%p
        C.append(f)
    return C[-1]

def peval(c,x,p):
    y=0
    for a in reversed(c):y=(y*x+a)%p
    return y

def order2(p):
    assert prime(p) and p>2
    a=2;r=1
    while a!=1:a=a*2%p;r+=1
    assert (p-1)%r==0
    return r

def exclusion(p):
    o=order2(p)
    lams={((sg*pow(2,a,p))-1)%p for a in range(o) for sg in (-1,1)}
    bad={1:set(),-1:set()}
    for m in range(1,p-1,2):
        for e in (1,-1):
            C=charpoly(fold(p,m,e),p)
            roots={v for v in lams if peval(C,v,p)==0}
            if p%4==3:
                for l in (1,-1):bad[l]|=roots
            else:bad[e*(-1)**((m-1)//2)]|=roots
    return o,{l:lams-bad[l] for l in (1,-1)}

def sieve(primes):
    allowed={(s,l):{0} for s in (-1,1) for l in (-1,1)}
    M=1
    for p in primes:
        o,ex=exclusion(p);N=lcm(M,o)
        for (s,l),R in allowed.items():
            allowed[s,l]={r for u in R for r in range(u,N,M)
                         if (s*pow(2,r,p)-1)%p not in ex[l]}
        M=N
        print('prime',p,'order',o,'period',M,'counts',
              [len(allowed[k]) for k in sorted(allowed)],flush=True)
    return M,allowed

def first_other(M,R,exceptions):
    # Only small exponents 0,1 are disregarded; exceptions are explicitly stated.
    return min(a+k*M for a in R for k in range(2)
               if a+k*M>=2 and a+k*M not in exceptions)

def verify(primes):
    M,R=sieve(primes)
    for s,l in sorted(R):
        e={2} if (s,l)==(1,1) else ({3} if (s,l)==(1,-1) else set())
        print('sign',s,'lane',l,'period',M,'count',len(R[s,l]),
              'first nonexceptional a>=2',first_other(M,R[s,l],e),flush=True)
    if tuple(primes)==PRIMES:
        assert M==8288280
        expected={(-1,-1):(4872,3151),(-1,1):(2184,6031),
                  (1,-1):(8330,2341),(1,1):(7140,2521)}
        for k,(cnt,bnd) in expected.items():
            assert len(R[k])==cnt
            e={2} if k==(1,1) else ({3} if k==(1,-1) else set())
            assert first_other(M,R[k],e)==bnd
        print('PASS: all four exact residue-class counts and minima')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--primes',type=int,nargs='+',default=list(PRIMES))
    args=parser.parse_args();verify(args.primes)
