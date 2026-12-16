"""Exact factorial moments for components with no cross-color matching edge.

A fixed matching A0 has N rainbow edges. B ranges over every perfect
matching of the 2N endpoints. Inactive A0+B components have zero cross-color
B edges and necessarily an even number of A0 edges. M(N,l,j) counts pairs
(B, choice of j inactive components), with exactly l components in total.
Consequently # {B: comp(B)=l, inactive(B)>=j} <= M(N,l,j).
"""
from functools import lru_cache as cache
from math import comb,factorial

@cache(None)
def matching_poly(N):
    p=[1]
    for i in range(N):
        q=[0]*(len(p)+1)
        for k,v in enumerate(p):q[k]+=2*i*v;q[k+1]+=v
        p=q
    return tuple(p)

def coeff(poly,k):return poly[k] if 0<=k<len(poly) else 0

@cache(None)
def inactive_only(M,j):
    if M%2:return 0
    h=M//2
    return factorial(M)*coeff(matching_poly(h),j)//((1<<h)*factorial(h))

@cache(None)
def moment(N,l,j):
    if not 0<=j<=l<=N:return 0
    return sum(comb(N,2*h)*inactive_only(2*h,j)*coeff(matching_poly(N-2*h),l-j) for h in range(j,N//2+1))

@cache(None)
def moment_tail(N,l,j):
    if j<=0:return coeff(matching_poly(N),l)
    # Any lower factorial moment gives Markov bound by choose(j,k).
    return min((moment(N,l,k)//comb(j,k) for k in range(j+1)),default=0)

@cache(None)
def distribution(N,l):
    """Exact number of B for each possible inactive-component count."""
    if not 0<=l<=N:return ()
    top=min(l,N//2)
    exact=[0]*(top+1)
    for j in range(top,-1,-1):
        exact[j]=moment(N,l,j)-sum(comb(k,j)*exact[k] for k in range(j+1,top+1))
        assert exact[j]>=0
    assert sum(exact)==coeff(matching_poly(N),l)
    return tuple(exact)

@cache(None)
def tail(N,l,j):
    if j<=0:return coeff(matching_poly(N),l)
    return sum(distribution(N,l)[j:])

@cache(None)
def rank_tail(N,d,j):
    """All signed orders at rank d having at least j inactive components.

    At most N choices of B mark and two orientations per marked B. The
    rank/cycle relation gives l=N-d,N-d+1,N-d+2. No Hamiltonian restriction.
    """
    return 2*N*sum(tail(N,l,j) for l in range(max(0,N-d),min(N,N-d+2)+1))

if __name__=='__main__':
    for N,l in [(90,20),(90,19),(90,18),(94,18)]:
        total=coeff(matching_poly(N),l)
        print('N,l',N,l,[(j,tail(N,l,j)/total) for j in range(1,16)],flush=True)
