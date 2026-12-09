#!/usr/bin/env python3
"""Exact degree-deficit pair and entropy lower-bound certificates.
Requires girth_gap_agent24.py from the previous checkpoint.
"""
from girth_gap_agent24 import params,excluded,sparse_high_girth,bfs
from fractions import Fraction
from math import factorial
import random


def pair_excludes(g,n,d):
    if n<=d:return False
    r=g//2;M,_=params(g)
    if n>=M:return False
    if g%2 and r>=4:
        a=(r-1)*2**(r-1)
        b=(r-2)*2**(r-2)
        c=(r-3)*2**(r-3)
        # lambda is six times the largest safe multiplier of the lower bound on c.
        lam6=min(6*c,6*a//5,2*b)
        return 12*(n-d)*(M-n)>12*d*((r-2)*2**r+2)-13*lam6*d+3*lam6*n
    if not g%2 and r>=4:
        a=(r-2)*2**(r-1)
        b=(r-3)*2**(r-2)
        c=(r-4)*2**(r-3)
        lam6=min(6*c,6*a//5,2*b)
        # Use the independent b>=3d-2a-n bound, or the c bound.
        C=(r-3)*2**r+4
        return (3*n-5*d)*(M-n)>2*d*C-2*b*(3*d-n) or 6*(3*n-5*d)*(M-n)>12*d*C-13*lam6*d+3*lam6*n
    return False


def entropy_excludes(g,n,d):
    if d>n:return False
    # ln(2)<693148/1000000, prove in check_log().
    # beta=2 exp(-2*d*ln(2)/(3*n-d)) >= 2*truncated Taylor polynomial.
    # Evaluate rationally with common denominator, using degree 7 (odd Taylor lower bound).
    ynum=2*d*693148; yden=(3*n-d)*1000000
    den=5040*yden**7
    num=2*sum((-1)**i*(5040//factorial(i))*ynum**i*yden**(7-i) for i in range(8))
    assert num>0
    r=g//2; denr=den**(r-1)
    s=sum(num**i*den**(r-1-i) for i in range(r))
    return (n*denr+(3*n-d)*s>n*n*denr) if g%2 else (2*s>n*denr)


def check_log():
    # ln 2 = 2*sum_{j>=0} (1/3)^(2j+1)/(2j+1).
    # Bound tail by geometric series, retaining denominator of first omitted term.
    J=8
    top=2*sum(Fraction(1,(2*j+1)*3**(2*j+1)) for j in range(J))+Fraction(2, (2*J+1)*3**(2*J+1))*Fraction(9,8)
    assert top < Fraction(693148,1000000)


def interval(g,k,entropy=False):
    M,C=params(g); start=None
    for n in range(2,M):
        d=min(k,3*n);d-=(d-n)%2
        if excluded(g,n,k) or pair_excludes(g,n,d) or (entropy and entropy_excludes(g,n,d)):
            if start is None:start=n
            if n>=2*start+k-2:return start,2*start+k-2
        else:start=None
    return None

def best(g,entropy=False):
    M,C=params(g);lo=1;hi=M
    while hi-lo>1:
        k=(hi+lo)//2
        if interval(g,k,entropy):lo=k
        else:hi=k
    return lo,interval(g,lo,entropy)


def core(adj):
    keep=set(range(len(adj)))
    while True:
        remove={v for v in keep if len(adj[v]&keep)<2}
        if not remove:break
        keep-=remove
    ix={v:i for i,v in enumerate(sorted(keep))}
    return [{ix[u] for u in adj[v]&keep} for v in sorted(keep)]


def regression(adj,g):
    n=len(adj); d=sum(3-len(a) for a in adj); M,_=params(g);r=g//2
    if n<M and n>0:
        assert not pair_excludes(g,n,d)
        assert not entropy_excludes(g,n,d)
    h=core(adj);N=len(h)
    if not N:return False
    P={v for v in range(N) if len(h[v])==2};D=len(P);Q=set(range(N))-P
    counts=[sum(sum(v in P for v,j in bfs(h,p,r-1).items() if j==i) for p in P)//2 for i in range(1,r)]
    a,b,c=(counts+[0,0,0])[:3]
    if g>=7 and r>=4:
        assert b>=3*D-2*a-N
        if r>=4 and g%2 or r>=5 and not g%2:
            assert 2*c>=-3*N+13*D-10*a-6*b
    if g%2:
        total=non=0
        for v in range(N):
            ball=bfs(h,v,r)
            deficit=sum(2**(r-j)-1 for p,j in ball.items() if p in P and j<r)
            total+=deficit
            if v in Q:non+=deficit
        exact=D*((r-1)*2**r+1)-sum(2*((r-i-2)*2**(r-i-1)+1)*counts[i-1] for i in range(1,r-1))
        exactnon=D*((r-2)*2**r+2)-sum(2*(r-i)*2**(r-i-1)*counts[i-1] for i in range(1,r))
        assert total==exact and non==exactnon
    else:
        total=non=0
        for v in range(N):
            for w in h[v]:
                if v>=w:continue
                A=bfs(h,v,r-1,w);B=bfs(h,w,r-1,v)
                deficit=sum(2**(r-1-j)-1 for ball in (A,B) for p,j in ball.items() if p in P and j<r-1)
                total+=deficit
                if v in Q and w in Q:non+=deficit
        exact=D*((r-2)*2**r+2)-sum(2*((r-2-i)*2**(r-1-i)+1)*counts[i-1] for i in range(1,r-1))
        uppernon=D*((r-3)*2**r+4)-sum(2*(r-1-i)*2**(r-1-i)*counts[i-1] for i in range(1,r-1))
        assert total==exact and non<=uppernon
    return True

if __name__=='__main__':
    check_log()
    for g in range(5,25):
        print(g,best(g),best(g,True),flush=True)
    rng=random.Random(243102)
    tests=cores=0
    for g in range(5,17):
        for j in range(70):
            h=sparse_high_girth(12+2*j,g,rng)
            for H in (h,):
                cores+=regression(H,g);tests+=1
            S=[v for v in range(len(h)) if rng.random()<.9];ix={v:i for i,v in enumerate(S)}
            H=[{ix[u] for u in h[v] if u in ix} for v in S]
            cores+=regression(H,g);tests+=1
    print('PASS',tests,'arbitrary induced graphs,',cores,'nonempty cores')
