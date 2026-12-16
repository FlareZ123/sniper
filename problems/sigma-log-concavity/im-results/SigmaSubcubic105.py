#!/usr/bin/env python3
"""Exact rational certificate for two-root four-colour tree bounds (A105)."""
from fractions import Fraction as F
from itertools import permutations
D = 10_000
P = tuple(permutations(range(4)))
U = ((2500,)*4,)

def upper_profile(w):
    z = sum(w)
    a,b,c,_ = sorted(w, reverse=True)
    p = [(D*x+z-1)//z for x in (a,b,c)]
    p.append(D-sum(p))
    assert p[-1] >= 0 and all(p[i]>=p[i+1] for i in range(3))
    return tuple(p)

def prefix(p):
    return p[0],p[0]+p[1],D-p[3]

def prune(cand):
    # Descending lexicographic prefixes; retain all undominated profiles.
    keep = []
    for p in sorted(cand, key=prefix, reverse=True):
        x,y,z = prefix(p)
        if any(b>=y and c>=z for _,b,c in map(prefix,keep)):
            continue
        keep.append(p)
    return tuple(sorted(keep))

def combine(a,b):
    return prune({upper_profile([(D-p[i])*(D-q[j]) for i,j in enumerate(I)])
                  for p in a for q in b for I in P})

def add(p,q):
    return tuple((p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0)
                 for i in range(max(len(p),len(q))))

def mul(p,q):
    return tuple(sum(p[i]*q[k-i] for i in range(max(0,k+1-len(q)),min(k+1,len(p))))
                 for k in range(len(p)+len(q)-1))

def scale(p,c): return tuple(c*x for x in p)
def integral(p): return sum(F(x,i+1) for i,x in enumerate(p))

def next_types(types):
    branches = {k:(0,)+v for k,v in types.items()}
    branches[U] = add(branches[U],(1,-1))
    out = {}
    for i,(a,p) in enumerate(branches.items()):
        for j,(b,q) in enumerate(branches.items()):
            if j<i: continue
            k = combine(a,b)
            w = scale(mul(p,q),1 if i==j else 2)
            out[k] = add(out.get(k,()),w)
    total = ()
    for w in out.values(): total = add(total,w)
    assert total[0]==1 and not any(total[1:])
    return out

def min_dot(a,b):
    return F(min(sum(x*y for x,y in zip(p,reversed(q))) for p in a for q in b),D**2)

def log_upper_integral(a,b):
    z=()
    for p,prob in a.items():
        for q,pr in b.items():
            x=F(4,3)*(F(1,4)-min_dot(p,q))
            assert x>=0
            # log(1+x) <= x-x^2/2+x^3/3, by differentiating.
            z=add(z,scale(mul(prob,pr),x-x*x/2+x*x*x/3))
    return integral(z)

def exp_upper(x):
    assert 0<=x<1
    return 1+x+x*x/(2*(1-x))

def bounds(factor):
    return F(256,243)/factor**3,F(27,16)*factor

if __name__=='__main__':
    # Active boundary count b=0,1,2. Uniform over >=4-b colours
    # is in the convex hull of permutations of the displayed profile/D.
    H=[{U:(1,-2,1),((3334,3333,3333,0),):(0,2,-2),
        ((5000,5000,0,0),):(0,0,1)}]
    for _ in range(3): H.append(next_types(H[-1]))
    assert [len(x) for x in H]==[3,6,21,231]
    assert [sum(map(len,x)) for x in H]==[3,7,57,1757]
    facs=(F(21,20),F(77,76),F(237,236))
    expect=(F(37183385769293960479426189,797343750000000000000000000),
            F(21861199960726465650549979493,1674023203125000000000000000000),
            F(94925998346242142127149428679012396311,22578913377811202343750000000000000000000))
    for r,f in enumerate(facs):
        x=log_upper_integral(H[r],H[r+1]);assert x==expect[r]
        assert exp_upper(x)<f
        print('girth',4+2*r,'integral',x,'factor',f)
    B,A=bounds(facs[1]);assert B>1 and A>1
    assert B**80>F(25,9) and B**6*A**2>F(25,9)
    assert B**171>9 and B**5*A**4>9
    assert B**108>4 and B**25*A**2>4
    B8,A8=bounds(facs[2]);assert B8>1 and A8>1
    assert B8**30>F(25,9) and B8**8*A8**2>F(25,9)
    assert B8**36>4 and B8**9*A8**2>4
    assert B8**56>9 and B8**29*A8**2>9 and B8**8*A8**3<9
    # If e has a locally invalid depth-(1,2) pair of balls, depth-(0,1)
    # still works in a simple bipartite graph. b <= n/10 gives positive rate.
    B6,A6=bounds(facs[1]);assert B6**10*(facs[1]/facs[0])**2>1
    # Deterministic all-active message hulls, with arbitrary missing branches
    # (uniform lies in every permutation-invariant convex hull).
    W=[((5000,5000,0,0),)]
    for _ in range(4): W.append(combine(W[-1],W[-1]))
    print('deterministic hull sizes',[len(w) for w in W])
    assert min_dot(W[3],W[4])>=F(2394,10000)
    c=F(3,4)/F(7606,10000)
    B10=F(256,243)*c; A10=F(27,16)/c
    assert B10>1 and A10>1
    for d in range(4): assert B10**(62-7*d)*A10**d*c*c>9
    assert B10**10*A10**4*c*c>9
    assert F(8,3)**9>3600
    print('PASS: all exact scalar and hull comparisons')
