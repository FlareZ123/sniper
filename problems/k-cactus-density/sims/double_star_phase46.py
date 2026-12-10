#!/usr/bin/env python3
"""Exact low-degree-first-hub / second-star counts and integer transition.
Independent literal paths and positive category DP; stdlib only.
"""
from itertools import combinations
from fractions import Fraction
from functools import lru_cache
from math import comb
from random import Random
from pendant_cap46 import literal
from star_phase46 import B as _B
B=lru_cache(None)(_B)


def Q(M,j): return 1+B(M-j)


def pair_count(M,k,h):
    T=(M-3)*B(M)+2*M
    U=B(M)-M
    z=(Fraction(2*(k-h)*T,M-2)+h*U)/(M*(M-1))
    assert z.denominator==1
    return z.numerator


def safe_count(M,C,a,t):
    k=M-C-a; d=a+1
    # Sum h over all unordered pairs is a*t.
    return k*Q(M,1)+comb(d,2)*pair_count(M,k,0)+a*t*(pair_count(M,k,1)-pair_count(M,k,0))


def all_allowed(M,C,a):
    K=M-C
    return (K-a)*Q(M,1)+a*(a+1)*((K-a-2)*(Q(M,2)-Q(M,3))+Q(M,2))


def adjacent_formula(M,C,a):
    K=M-C; J=2*(a+1)*K-M-(a+1)*(3*a+4)
    return J*(Q(M,2)-Q(M,3))+2*a*Q(M,3)


def optimal_a(M,C):
    K=M-C
    for a in range(1,K):
        if 2*(a+1)*K>=M+(a+1)*(3*a+4): return a
    raise ValueError('outside eventual compact-ratio regime')


def literal_safe():
    checks=0
    for n in range(7,11):
        M=n-3; x,v=0,1
        for l in range(1,M+1):
            forbidden=list(range(2,2+l)); allowed=list(range(2+l,n))
            for a in range(1,4):
                C=l-a; d=a+1
                if C<0:continue
                for t in range(d+1):
                    if t>=len(allowed) or d-t>len(forbidden):continue
                    S=allowed[:t]+forbidden[:d-t]; y=allowed[t]
                    deleted=[(v,w) for w in forbidden]+[(x,w) for w in range(1,n) if w not in S]
                    assert literal(n,deleted,v,y)==safe_count(M,C,a,t),(n,l,a,t)
                    checks+=1
    print('literal safe-anchor counts over all placements:',checks,'PASS')


# categories x, v, allowed+S, allowed only, forbidden+S, forbidden only
# all ordinary categories form a clique, x sees 2,4, v sees 2,3.
def adj(i,j):
    if i>=2 and j>=2:return True
    if i==0:return j in (2,4)
    if j==0:return i in (2,4)
    if i==1:return j in (2,3)
    if j==1:return i in (2,3)
    return False


def dp_anchor(M,C,a,t,i,j):
    l=C+a; d=a+1; allowed=M+1-l
    counts=[1,1,t,allowed-t,d-t,l-(d-t)]
    assert adj(i,j) and all(z>=0 for z in counts)
    counts[i]-=1; counts[j]-=1
    assert min(counts)>=0
    @lru_cache(None)
    def go(last,left):
        ans=int(adj(last,j))
        for c,v in enumerate(left):
            if v and adj(last,c):
                nxt=list(left);nxt[c]-=1
                ans+=v*go(c,tuple(nxt))
        return ans
    return go(i,tuple(counts))-1


def dp_cap(M,C,a,t):
    l=C+a; d=a+1; allowed=M+1-l
    counts=[1,1,t,allowed-t,d-t,l-(d-t)]
    return max(dp_anchor(M,C,a,t,i,j) for i in range(6) for j in range(i,6)
        if adj(i,j) and counts[i]>0 and counts[j]>int(i==j))


def dp_checks():
    checks=0
    # Moderate exact cases where all allowed + safe anchor are feasible.
    # The eventual formula is tested as a cap, not just at one anchor.
    for M,C,a in ((50,39,2),(60,48,2),(80,65,2),(100,80,2),(100,82,3),(120,97,3)):
        d=a+1
        for t in (0,d):
            v=dp_cap(M,C,a,t)
            assert v==safe_count(M,C,a,t),(M,C,a,t,v,safe_count(M,C,a,t))
            checks+=1
        assert all_allowed(M,C,a)==safe_count(M,C,a,d)
        assert safe_count(M,C,a,d)<safe_count(M,C,a,0)
    print('positive category-DP whole-cap comparisons:',checks,'PASS')


def degree_checks():
    rng=Random(46); identities=windows=0
    for _ in range(200):
        M=rng.randint(800,2000); K=rng.randint(M//12,M//5); C=M-K
        amax=16
        assert K>=2*amax+1
        caps=[all_allowed(M,C,a) for a in range(amax+1)]
        a0=optimal_a(M,C)
        assert a0==min(range(amax+1),key=lambda a:caps[a])
        assert caps.count(caps[a0])==1
        windows+=1
        for a in range(amax):
            delta=caps[a+1]-caps[a]
            assert delta==adjacent_formula(M,C,a),(M,C,a)
            J=2*(a+1)*K-M-(a+1)*(3*a+4)
            assert (delta<0)==(J<0) and (delta>0)==(J>=0 or a==0 and J>0),(M,C,a,J)
            identities+=1
    print('exact degree windows and adjacent identities:',windows,identities,'PASS')


if __name__=='__main__':
    literal_safe()
    dp_checks()
    degree_checks()
