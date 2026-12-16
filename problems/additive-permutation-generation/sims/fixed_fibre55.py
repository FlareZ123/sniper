#!/usr/bin/env python3
"""Independent-output fixed-fibre injection: literal replay using A40's baseline."""
from itertools import product
from random import Random
from collections import defaultdict
from third_exponent40 import I, canon, rot, fine, check_matching

P = ((-1,0,1),(0,1,-1),(1,-1,0))
Q = ((-1,1,0),(0,-1,1),(1,0,-1))

def projections(H):
    return tuple(frozenset(e[j] for e in H) for j in range(3))

def same_fibre(q, rng, full=False):
    """Three independently chosen partial matchings with identical projections.

    Balanced base-3 outer digits permit P/Q independently for each selected
    fine row. Deliberately allow holes, and distinct output-family inputs.
    """
    if q == 1:
        H = frozenset({(0,0,0)}) if full or rng.randrange(2) else frozenset()
        return (H,H,H)
    s = q//3
    chosen = [a for a in I(s) if full or rng.randrange(4)]
    result = []
    for i in range(3):
        H = set()
        for a in chosen:
            b = canon(a,s); f = (a,b,-a-b)
            for e in (P if rng.randrange(2) else Q):
                H.add(tuple(s*u+v for u,v in zip(e,f)))
        result.append(frozenset(H))
    return tuple(result)

def build(k, ell, rng, full=False):
    q=9**ell; N=(6*k+1)*q
    R,good=fine(k,ell)
    base={(i,e,t):tuple(N*a+b for a,b in zip(P[i],rot(row,-i)))
          for i in range(3) for (e,t),row in R.items()}
    check_matching(list(base.values()),3*N)
    inputs={g:same_fibre(q,rng,full) for g in good}
    removed=set(); new=[]; wanted=set(); decoupled=0
    for g,Hs in inputs.items():
        A=projections(Hs[0]); assert all(projections(H)==A for H in Hs)
        assert all(len(H)==len(A[0]) and all(len(a)==len(H) for a in A)
                   and all(sum(t)==0 and all(x in I(q) for x in t) for t in H) for H in Hs)
        removed.update((j,rot(g,j),t) for j in range(3) for t in A[j])
        decoupled += len(set(Hs))>1
        for i,H in enumerate(Hs):
            for t in H:
                keys=tuple((j,rot(g,j),t[j]) for j in range(3))
                new.append(tuple(base[keys[(i+h)%3]][h] for h in range(3)))
                wanted.add((g,i,t))
    unchanged=[row for key,row in base.items() if key not in removed]
    output=unchanged+new
    assert len(new)==len(removed)
    check_matching(output,3*N)
    inv=[{row[h]:key for key,row in base.items()} for h in range(3)]
    got=set()
    for row in output:
        i,e,t=inv[0][row[0]]
        j,f,u=inv[1][row[1]]
        l,h,v=inv[2][row[2]]
        if i==j:
            assert (i,e,t)==(j,f,u)==(l,h,v)
            continue
        assert j==(i+1)%3 and l==(i+2)%3
        g=rot(e,-i)
        assert g in inputs and f==rot(g,j) and h==rot(g,l)
        T=[None]*3; T[i]=t; T[j]=u; T[l]=v
        got.add((g,i,tuple(T)))
    assert wanted==got
    return len(output),len(got),decoupled

if __name__=='__main__':
    rng=Random(5501);tot=[0,0,0];tests=0
    for k,ell,full in product((4,5,8,9,12,13,16,17),range(4),(False,True)):
        r=build(k,ell,rng,full);tot=[a+b for a,b in zip(tot,r)];tests+=1
    assert tot[2]>0
    print(f'{tests} full literal matchings, {tot[0]} rows, {tot[1]} independently recovered tuples, {tot[2]} genuinely decoupled good-cell triples PASS')
