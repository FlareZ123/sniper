#!/usr/bin/env python3
"""Finite exact regressions for the generalized outer-cube charge argument."""
from fractions import Fraction as Q
from random import Random
from math import prod
from binary_short_check_agent44 import histograms, slice_weight
from variable_holes_check_agent44 import construct
from lex_criterion_agent44 import greedy


def test_color_charges():
    n=0
    for t in range(1,5):
        H=histograms(t)
        H=[ds for ds in H if sum(ds)>=2 and ds[0]==0]
        for k in range(3,14):
            for ell in (k,k+1,2*k,5*k):
                h=ell+k-1
                for r in set((1,ell//2,ell)):
                    for sat in [(),(h+1,),(h+3,h+1)]:
                        phi=[slice_weight((*sat,ell),k,d) for d in range(t+1)]
                        for s in range(1,k):
                            a=k-s;E=s*2**a
                            charge=[]
                            for d in range(t+1):
                                good=phi[d]/(k+s if d<a else E)
                                bad=Q(h-d,h+r) if 1<=d<=k-2 else good
                                charge.append(min(good,bad))
                            for ds in H:
                                assert sum(c*w for c,w in zip(ds,charge))>=1,(t,k,ell,r,s,sat,ds,charge)
                                n+=1
        print('Q',t,'charge profiles',len(H),flush=True)
    print('Exact outer cube color charge inequalities:',n,flush=True)


def test_layer_charges():
    n=0
    for k in range(3,101):
        for ell in (k,k+1,2*k,7*k,100*k):
            h=ell+k-1;c=Q(h,ell)
            for s in range(1,k):
                a=k-s;E=s*2**a
                for m in (-100,-3,-1,0,1,2,100):
                    lam=max(Q(0),Q(k*m-s)/c)
                    W=s-k*m+c*lam
                    assert m-lam+W/E<=Q(1,2**a),(k,ell,s,m,lam,W)
                    n+=1
                    if a>=2:
                        lam=max(Q(0),Q(k*m+1)/c)
                        W=s-k*m+c*lam
                        assert W>=s+1
                        assert m-lam+W/(k+s)<=0,(k,ell,s,m,lam,W)
                        n+=1
    print('Exact outer layer charge inequalities:',n,flush=True)


def test_inner_minima():
    rng=Random(44);n=0
    for _ in range(50000):
        k=rng.randrange(3,30);ell=rng.randrange(k,3*k);h=ell+k-1
        r=rng.randrange(1,ell+1)
        S=tuple(rng.randrange(3,ell+1) for _ in range(rng.randrange(0,7)))
        d=rng.randrange(k-1);hp=h-d
        mu=greedy((r,*S),hp-1)
        if mu is not None:assert mu>=ell*(k-d),(k,ell,r,S,d,mu)
        n+=1
    print('Exact reduced-threshold minimum checks:',n,flush=True)


def test_constructions():
    n=0
    for k in range(4,8):
        for ell in (k,k+1,2*k):
            h=ell+k-1
            for r in range(1,k):
                for tail in [(),(k,),(ell,),(ell,k)]:
                    for t in range(1,6):
                        long=(h+r,)
                        if prod(long)*ell*prod(tail)*2**t>4000:continue
                        actual=construct((),long,h,ell,tail,t)
                        b,s=divmod(r*prod(tail),k)
                        expected=ell*prod(tail)*2**t + b*2**t + (2**(t-k+s) if s and t>=k-s else 0)
                        assert actual==expected
                        n+=1
    print('Direct generalized binary-tail partitions:',n,flush=True)

if __name__=='__main__':
    test_color_charges();test_layer_charges();test_inner_minima();test_constructions()
