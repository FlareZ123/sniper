#!/usr/bin/env python3
"""Conservative one-mark orbit band bound, dropping the good-border test.
This deliberately counts both borderline strata in full; not a claimed
all-rank improvement. Exact integer arithmetic, with explicit l band.
"""
from functools import lru_cache as cache
from math import comb
from refined import G,L,I,admissible,high,good_symmetric,match_poly,hultman_poly
from stronger import SG
from lift import avoid
from invariant61 import restriction as primary
from update143 import restriction
from coupled_radical123 import coupled_count
from orbit_census123 import one_mark,completion_fraction

@cache(None)
def pure_lift(n,d,r,g,nu,c,eta,maxcap=4):
    m=(d-r)//2;k=r-eta
    total=0
    # Orbit rank threshold: 2t-rank(h|U)>=d-g.
    for t in range((d-g+1)//2,min(n,m+r)+1):
        cap=2*t-d+g
        v=0;extmax=0
        for a in range(max(0,t-m),min(t,r)+1):
            b=t-a
            ext=min(avoid(n-t,r-a+2*(m-b),r-a),SG(n-t))
            if not ext:continue
            ell=cap+2*(m-b)
            lo=max(0,nu-r);hi=min(m,nu+r-2*c)
            q=min(I(m,b),min(high(m,ell),primary(m,ell,lo,hi))*G(m,b)//L(m-b))
            subs=G(r,a)*(1<<((r-a)*b))*q
            if cap<=maxcap and a>cap:
                subs=min(subs,coupled_count(m,r,nu,c,k,a,b,cap))
            v+=subs*ext;extmax=max(extmax,ext)
        total+=min(v,admissible(d,r,t,cap)*extmax)
    return min(total,SG(n))

def count(n,g,max_l):
    # Conservative denominator excluding a in graph. Number invertible symmetric
    # matrices of size n-1 (including alternating) is an upper bound on the loss.
    den=good_symmetric(n)-SG(n-1)
    N=2*n;F=match_poly(N);H=hultman_poly(N)
    total=0
    for l in range(1,max_l+1):
        B=one_mark(N,l);assert sum(B.values())==F[l]
        est=[]
        for (d,r,nu,c,eta,C),v in B.items():
            a,b=completion_fraction(N,C);v=v*a//b
            if not v:continue
            # Exact right-kernel-preserving extension, and rank grows by at most
            # 2(n-t) when extending U inside a Lagrangian K.
            q=min(SG(n),restriction(n,N-d+g,nu,nu))
            if v*q>den//(10000*N):q=min(q,pure_lift(n,d,r,g,nu,c,eta))
            est.append((q,v))
        left=H[l];part=0
        for q,v in sorted(est,reverse=True):
            v=min(v,left);part+=q*v;left-=v
            if not left:break
        assert left==0
        total+=part
        print('n',n,'g',g,'l',l,'cells',len(B),'term relative bits',part.bit_length()-den.bit_length(),'ratio',float(part/den),flush=True)
    print('partial l<=',max_l,'B/den',float(total/den),'B bits',total.bit_length(),'den bits',den.bit_length(),flush=True)
    return total,den

if __name__=='__main__':
    import sys
    count(*map(int,sys.argv[1:4]))
