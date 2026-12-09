#!/usr/bin/env python3
"""Guarded replay for closed-complement and proper-only atom deletion."""
from random import Random
from nci_join_tree_glue_agent6 import closure, coeff, solve, replay, inverse, alternating, lift_bottom

def fold(F,b,rng):
    U=max(F);A=U^b;c=coeff(F)
    assert b in F and all(T^b in F for T in F-{U} if T&b)
    assert A in F or c[U] or (1-sum(c[T] for T in F-{0} if not T&b)==0)
    G={T for T in F if not T&b}|{A};H={T^b for T in F if T&b}
    assert closure(G)==G and closure(H)==H and len(G)<len(F) and len(H)<len(F)
    g,h=coeff(G),coeff(H)
    for T in F-{0,b,U}:
        if T&b:assert c[T]==-h[T^b]
        else:assert c[T]==g[T]
    if A in F:assert c[U]==-h[A]
    else:assert c[U]==g[A]-h[A]
    w=solve(G,rng);v=solve(H,rng)
    if A in F:
        out=w+[(S|b,d) for S,d in inverse(v)]+[(b,1)]
        replay(F-{0},out,c)
    elif c[U]:
        out=[(S,d) for S,d in w if S!=A]+[(S|b,d) for S,d in inverse(v) if S!=A]+[(b,1)]
        replay(F-{0,U},out,c);out=lift_bottom(F-{0,U},out,U,c)
    else:
        assert not g[A] and not h[A]
        out=w+[(S|b,d) for S,d in inverse(v)]+[(b,1)]
        replay(F-{0},out,c)
    return len(out)

if __name__=='__main__':
    rng=Random(20261204);stats=[0,0,0];longest=0;z=0
    for _ in range(2500):
        k=rng.randrange(2,7);A=(1<<k)-1;b=1<<k;U=A|b
        G=closure({0,A}|{1<<i for i in range(k)}|{rng.randrange(1,A) for _ in range(rng.randrange(8))})
        H=closure({0,A}|set(rng.sample(sorted(G-{0,A}),rng.randrange(len(G)-1))))
        F=G|{S|b for S in H}
        assert closure(F)==F
        if len(F)>24:continue
        longest=max(longest,fold(F,b,rng));stats[0]+=1;z+=not coeff(F)[U]
        # Removing the complement is valid iff no two remaining sets intersect there.
        # Here U is its only strict superset, so deletion preserves closure.
        F=F-{A};assert closure(F)==F
        c=coeff(F)
        if c[U]:longest=max(longest,fold(F,b,rng));stats[1]+=1
        elif 1-sum(c[T] for T in F-{0} if not T&b)==0:longest=max(longest,fold(F,b,rng));stats[2]+=1
    print('closed complement',stats[0],'zero bottom',z,'proper-only nonzero bottom',stats[1],'proper-only balanced zero bottom',stats[2],'max word',longest)
