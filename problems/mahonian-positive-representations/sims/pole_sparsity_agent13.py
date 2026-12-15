#!/usr/bin/env python3
"""Exact finite positive-series budget for near-critical MAK rank histories."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
import argparse
from rank_run_transfer_agent124 import Automaton, ORDERS, shapes, reversed_negative
from pole_jet_agent13 import mex,chamber_data,shape_lb,run_cutoff

def shape_counts(A,p,K):
    """Count complete paths by (adjusted exponent, #states with mex>p).
    Shortest-terminal reduced costs are nonnegative even with signed H.
    """
    @lru_cache(None)
    def succ(s): return tuple(A.successors(s))
    @lru_cache(None)
    def ell(s):
        W=[e for u,e,_,_ in succ(s) if u==s]
        assert len(W)==len(set(W)) and min(W,default=0)>=0
        return mex(set(W))
    @lru_cache(None)
    def dist(s):
        if A.terminal(s): return 0
        ans=None
        reward=min(p,ell(s))
        for u,w,_,_ in succ(s):
            if u==s:continue
            d=dist(u)
            if d is not None:
                v=w-reward+d
                ans=v if ans is None else min(v,ans)
        return ans
    d0=dist(A.start)
    if d0 is None:return Counter()
    start=A.const+p+d0
    if start<0:raise ValueError(('negative exponent',A.sh,A.order,p,start))
    if start>K:return Counter()
    cap=K-start
    @lru_cache(None)
    def walk(s):
        if A.terminal(s):return {(0,0):1}
        out=Counter()
        reward=min(p,ell(s))
        over=int(ell(s)>p)
        for u,w,_,_ in succ(s):
            if u==s:continue
            d=dist(u)
            if d is None:continue
            red=w-reward+d-dist(s)
            assert red>=0
            if red>cap:continue
            for (j,v),n in walk(u).items():
                if j+red<=cap:
                    out[j+red,v+over]+=n
        return out
    out=Counter({(j+start,v):n for (j,v),n in walk(A.start).items()})
    for j,v in out:
        if v>j+1:raise ValueError(('negative next-tier exponent',A.sh,A.order,p,j,v))
    return out

def lambda_exact(p,R):
    N=6*R+2
    q=Fraction(1,N)
    z=1-q-q**(p+1)
    return z**(6*R)*(1-q)**(6*R+1)

def budget(counts,p,R):
    N=6*R+2
    mass=sum(Fraction(n,2**v*N**(j+1-v)) for (j,v),n in counts.items())
    return mass*lambda_exact(p,R)

def count_gate(W,p,K,max_r=None):
    assert p>=1 and K>=0
    data=chamber_data(W)
    full_R=run_cutoff(data,p,K)
    if full_R<=0:return Counter(),0,True
    R=full_R if max_r is None else min(full_R,max_r)
    assert R>=1
    N=6*R+2
    lam=lambda_exact(p,R)
    # All included paths have j<=K and e_(p+1)>=0.
    # Common integer denominator for weights 2^-v*N^-(j+1-v).
    D=(2*N)**(K+1)
    numer=0
    counts=Counter()
    for r in range(1,R+1):
        for sh in shapes(r):
            for o in ORDERS:
                if shape_lb(sh,p,*data[o])>K:continue
                add=shape_counts(Automaton(sh,o,W),p,K)
                counts.update(add)
                for (j,v),n in add.items():
                    den=2**v*N**(j+1-v)
                    assert D%den==0
                    numer+=n*(D//den)
                if numer*lam.numerator>D*lam.denominator:
                    raise ValueError(('positive count budget exceeded',p,K,R,dict(counts)))
    assert Fraction(numer,D)*lam==budget(counts,p,R)
    return counts,R,R==full_R

def selftest():
    W=[0]*50
    for p,want in [(1,7),(2,10)]:
        counts,R,complete=count_gate(W,p,1)
        assert complete
        # A148 leading-chain counts and the new exact first-defect terminal count.
        assert counts[0,0]==2 and counts[0,1]==1
        assert counts[1,1]==want,(p,counts,want)
        # Unique tight history at the next tier with its t_(p+1)=2.
        assert counts[1,2]==1
        mass=budget(counts,p,R)
        assert 0<mass<=1
        print('PASS tier',p,'R',R,'counts',dict(sorted(counts.items())),
              'exact budget fraction',mass,flush=True)
    print('PASS pure MAK first-defect terminals 7 and 10; complete finite gates',flush=True)

if __name__=='__main__':
    a=argparse.ArgumentParser()
    a.add_argument('--vector',nargs=50,type=int)
    a.add_argument('--tier',type=int,default=1)
    a.add_argument('--defect',type=int,default=1)
    a.add_argument('--max-r',type=int)
    a.add_argument('--both-tails',action='store_true')
    x=a.parse_args()
    if x.vector is None:selftest()
    else:
        vs=[x.vector,reversed_negative(x.vector)] if x.both_tails else [x.vector]
        for W in vs:
            c,R,complete=count_gate(W,x.tier,x.defect,x.max_r)
            print('counts',dict(sorted(c.items())),'R',R,
                  'complete near-critical set' if complete else 'partial run prefix only')
            print('PASS necessary budget',budget(c,x.tier,R) if R else 0)
