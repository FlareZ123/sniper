"""Exact finite-skeleton Laurent/logarithm diagonal calculator, 1221.
Run: python monodromy_diagonals_agent16.py 5
      g++ -O3 -std=c++17 monodromy_core_agent16.cpp -o /tmp/core16
      /tmp/core16 7 > /tmp/cores16.txt
      python monodromy_diagonals_agent16.py 5 /tmp/cores16.txt
"""
from collections import defaultdict
from functools import lru_cache
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial

def clean(a):
    return {k:v for k,v in a.items() if v}

@lru_cache(None)
def integral(params):
    # Sparse coefficients of the iterated primitive in U^p log(U)^k.
    if not params:
        return {(0,0):Q(1)}
    e,n=params[-1]
    result=defaultdict(Q)
    for (p,k),v in integral(params[:-1]).items():
        for j in range(e+1):
            c=v*comb(e,j)*(-1)**(e-j)
            pp=p+j-n+1
            if pp==0:
                result[0,k+1]+=c/(k+1)
            else:
                for i in range(k+1):
                    cc=c*(-1)**i*Q(factorial(k),factorial(k-i)*pp**(i+1))
                    result[pp,k-i]+=cc
                    if k==i:
                        result[0,0]-=cc
    return clean(result)

def valid_structure(w,h):
    L=len(w)
    lo=[w.index(i) for i in range(h)]
    hi=[L-1-w[::-1].index(i) for i in range(h)]
    if any(w[lo[i]+1:hi[i]].count(j)>=2 for i in range(h) for j in range(i+1,h)):
        return None
    f=sum(not any(lo[i]<t<hi[i] for i in range(j)) for t,j in enumerate(w))
    n=[0]*(h+1)
    e=[0]*h
    for g in range(L+1):
        th=next((i for i in range(h) if lo[i]<g<=hi[i]),h)
        n[th]+=1
        if 0<g<L and w[g-1]==w[g]:
            assert th<h
            e[th]+=1
    return f,n[-1],tuple(zip(e,n[:-1]))

@lru_cache(None)
def run_excess(s):
    # Sparse x^a z^b R^p log(R)^k representation of S_s.
    result=defaultdict(Q)
    cnt=0
    if s==0:
        return {(0,0,-1,0):Q(1)},1
    for h in range(1,s+1):
        L=h+s
        # Ordered projected split skeletons, not necessarily adjacent-distinct.
        for w in product(range(h),repeat=L):
            if any(w.count(i)<2 for i in range(h)):
                continue
            v=valid_structure(w,h)
            if v is None:
                continue
            f,n0,params=v
            cnt+=1
            sign=(-1)**(h+sum(e for e,n in params))
            for (p,k),a in integral(params).items():
                result[-h,h-f,p-n0,k]+=sign*a
    return clean(result),cnt

def theta(A):
    B=defaultdict(Q)
    for (a,b,p,k),v in A.items():
        B[a,b,p,k]+=a*v
        B[a+1,b-1,p,k]-=b*v
        for i,c in [(k-1,k),(k,p)]:
            if not c:
                continue
            for j in (0,-1):
                B[a,b+j,p,i]+=c*v
                B[a,b+j,p-1,i]-=c*v
    return clean(B)

def bin_theta(A,j):
    for i in range(j):
        B=defaultdict(Q,theta(A))
        for mon,c in A.items():
            B[mon]-=i*c
        A={m:c/(i+1) for m,c in B.items() if c}
    return A

def diagonal(k):
    result=defaultdict(Q)
    for s in range(k+1):
        A,n=run_excess(s)
        for (a,b,p,j),v in bin_theta(A,k-s).items():
            result[a+s,b-p,j]+=v
    return clean(result)

def simple(A):
    # Use x=1-z, clearing any negative x powers before expansion.
    if not A:
        return 0,{}
    den=max(0,-min(a for a,b,j in A))
    B=defaultdict(Q)
    for (a,b,j),v in A.items():
        for i in range(a+den+1):
            B[b+i,j]+=v*comb(a+den,i)*(-1)**i
    return den,clean(B)

def coeff_table(A,nmax):
    logpowers=[[Q(1)]+[Q(0)]*nmax]
    for _ in range(max((j for a,b,j in A),default=0)):
        logpowers.append([Q(0)]+[sum((logpowers[-1][n-i]/i for i in range(1,n+1)),Q(0)) for n in range(1,nmax+1)])
    den,B=simple(A)
    assert den==0
    out=[Q(0)]*(nmax+1)
    for (p,j),v in B.items():
        c=Q(1)
        for k in range(nmax+1):
            for i in range(k,nmax+1):
                out[i]+=v*c*logpowers[j][i-k]
            c=c*Q(k-p,k+1)
    return out

def check_brute(data,kmax=5):
    rows=[tuple(map(int,l.split())) for l in data.splitlines() if l.strip()]
    dmax=max(d for d,r,a,n in rows)
    checked=0
    for k in range(kmax+1):
        cs=coeff_table(diagonal(k),dmax)
        for d in range(k+1,dmax+1):
            m=d-k-1
            direct=sum((Q((-1)**r*n*comb(r+a,r+m+1),factorial(r))
                        for D,r,a,n in rows if D==d and a>=m+1),Q(0))
            assert direct==cs[d],(d,m,direct,cs[d])
            checked+=1
    print('PASS',checked,'independent literal-core diagonal comparisons; total literal cores',
          sum(n for d,r,a,n in rows),'deficit',dmax)

if __name__=='__main__':
    import sys
    kmax=int(sys.argv[1]) if len(sys.argv)>1 else 5
    for k in range(kmax+1):
        A,n=run_excess(k)
        den,B=simple(diagonal(k))
        assert den==0
        assert {p:v for (p,j),v in B.items() if j==k}=={1:Q((-1)**k)}
        print('k',k,'valid split words/chambers',n,'S_s terms',len(A))
        for j in sorted({j for p,j in B}):
            print('log power',j,sorted((p,str(v)) for (p,i),v in B.items() if i==j))
    if len(sys.argv)>2:
        with open(sys.argv[2]) as f:
            check_brute(f.read(),kmax)
