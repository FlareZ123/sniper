"""Exact finite checks of the orbit-sensitive killed-generator potential.

This is a sanity check, not an exhaustive proof of the unbounded theorem.
Reuse the exact rooted orbit transition generator from fixed-nucleus-agent5.py.
"""
import importlib.util
from fractions import Fraction as F
from pathlib import Path
from math import ceil

s = importlib.util.spec_from_file_location('fixed',Path(__file__).with_name('fixed-nucleus-agent5.py'))
fixed = importlib.util.module_from_spec(s)
s.loader.exec_module(fixed)
sz, nucleus, moves_fringe, coeffs = fixed.sz, fixed.nucleus, fixed.moves_fringe, fixed.coeffs

def internal_status(H):
    # Return (internal secondary hub exists, one of them bears leaves).
    nodes = list(H)
    has_int = bears = False
    while nodes:
        T = nodes.pop()
        if any(c for c in T):
            has_int = True
            if () in T:
                bears = True
        nodes.extend(T)
    return has_int,bears

def potential(H,a):
    j=nucleus(H)
    if j<=2:
        return F(1)
    eps=a/2
    has_int,bears=internal_status(H)
    if has_int:
        return 1+eps/(1+a) if not bears else F(1)
    counts=[len(c) for c in H]
    if len(set(counts))==1:
        return 1+eps/(counts[0]+a)
    return F(1)

def check():
    checked=0
    for a in map(F,['1/5','1/2','1','2','5']):
        eps=a/2
        B=1+eps/(1+a)
        eta=eps/B
        p=ceil(a)+1
        for H in coeffs(15,a,6):
            j=nucleus(H)
            if j<2: continue
            h=sz(H)-1
            f=potential(H,a)
            hub=[(G,r) for G,r in moves_fringe(H,a) if nucleus(G)==j]
            l=sum(r for G,r in moves_fringe(H,a) if nucleus(G)==j+1)
            q=sum(r for G,r in hub)
            lf=sum(r*(potential(G,a)-f) for G,r in hub)
            assert all(sz(G)==sz(H)+1 for G,r in hub)
            assert 2*a<=l<=j*a
            assert q<=h+a*(j-1)
            assert 1<=f<=B
            c=max(1,ceil(a*5),ceil(2*p*eps/eta))
            z=h+2*(6-j)+c
            L=lf-l*f+F(p,z)*(q*f+lf)
            if j==2:
                assert lf==0 and l==2*a
                assert L<=(p-2*a)*f
            else:
                assert lf<=eps
                assert lf-l*f<=-(2*a+eta)*f
                assert L<=(p-2*a-eta/2)*f
            for G,r in moves_fringe(H,a):
                if nucleus(G)==j+1 and j<6:
                    assert sz(G)-1+2*(6-j-1)+c<=z
            checked+=1
    print("PASS exact states for potential, killed generator, reserve:",checked)

if __name__=="__main__":
    check()
