from itertools import product,combinations
from math import gcd
from functools import reduce
from collections import Counter

def norm(a):
    a=tuple(a)
    g=reduce(gcd,a,0)
    if not g:return ()
    if next(x for x in a if x)<0:g=-g
    return tuple(x//g for x in a)
def piv(a):return next(i for i,x in enumerate(a) if x)
def red(a,R):
    a=tuple(a)
    for b in R:
        i=piv(b)
        if a[i]:
            a=norm(b[i]*x-a[i]*y for x,y in zip(a,b))
            if not a:return ()
    return norm(a)
def add(a,R):
    a=red(a,R)
    if not a:return R
    i=piv(a)
    out=[norm(a[i]*x-b[i]*y for x,y in zip(b,a)) if b[i] else b for b in R]
    out.append(a);return tuple(sorted(out,key=piv))
def pad(R,d):return tuple(r+(0,)*(d-len(r)) for r in R)
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def viable(R,vecs):return all(red(a,R) for a in vecs)

def check(N,removed):
    B=list(product((0,1),repeat=3));P=[p for p in B if p not in removed];N=len(P);a0,b0,c0=P[0];P=[(a-a0,b-b0,c-c0) for a,b,c in P]
    cols=[[(a,b,-c,0,0,0) for a,b,c in P],[(a,-b,c,0,0,0) for a,b,c in P],[(-a,b,c,0,0,0) for a,b,c in P]]
    bad=[sub(a,b) for col in cols for a,b in combinations(col,2)]+[(1,0,0,0,0,0),(0,1,0,0,0,0),(0,0,1,0,0,0)]
    masks=[(0,)+s for s in product((0,1),repeat=N-1)] # includes constant
    ext=[];stats=Counter()
    for S in masks:
        X4=[(-a,-b,c,2*s,0,0) for (a,b,c),s in zip(P,S)]
        bad4=bad+[sub(a,b) for a,b in combinations(X4,2)]
        for T in masks:
            R=()
            for (a,b,c),s,t in zip(P,S,T):R=add((0,-b,c,s,-t,0),R)
            if not viable(R,bad4):continue
            stats['12 viable']+=1
            for U in masks:
                R2=R
                for (a,b,c),s,u in zip(P,S,U):R2=add((-a,0,c,s,0,-u),R2)
                if not viable(R2,bad4):continue
                stats['all viable']+=1
                ext.append((S,T,U,R2,X4))
    print('N',N,'removed',removed,'extension stats',stats,flush=True)
    # X5 extends same base weights; its private weights use vars 6,7,8
    # fifth pair sum has 2 values, introduce ninth scale variable.
    checked=0;feasible_pairs=0
    for i,(S,T,U,R,X4) in enumerate(ext):
        R0=pad(R,10);X4p=[x+(0,)*4 for x in X4]
        for S5,T5,U5,R5,X5 in ext[i:]:
            Rj=R0
            for a,b,c,d,e,f in R5:Rj=add((a,b,c,0,0,0,d,e,f,0),Rj)
            X5p=[(a,b,c,0,0,0,d,e,f,0) for a,b,c,d,e,f in X5]
            badboth=[x+(0,)*4 for x in bad]+[sub(a,b) for col in (X4p,X5p) for a,b in combinations(col,2)]
            checked+=1
            if not viable(Rj,badboth):continue
            feasible_pairs+=1
            for V in masks:
                Rk=Rj
                for x,y,v in zip(X4p,X5p,V):Rk=add(plus(plus(x,y),(0,)*9+(-2*v,)),Rk)
                if viable(Rk,badboth):
                    print('FOUND',P,S,T,U,S5,T5,U5,V,Rk,flush=True);return True
    print('NO',N,'checked pairs',checked,'feasible pairs',feasible_pairs,flush=True);return False
if __name__ == '__main__':
    from itertools import permutations
    B=list(product((0,1),repeat=3))
    # Removed patterns of the anchor triangle; cube automorphisms are
    # relabelings of the three triangle edges and reversals of binary values.
    reps={min(tuple(sorted(tuple(x[p[i]]^s[i] for i in range(3)) for x in R))
              for p in permutations(range(3)) for s in B)
          for R in combinations(B,4)}
    assert len(reps)==6
    for R in sorted(reps):
        assert not check(4,set(R))
    X=[[0,-3,2],[0,3,-2],[0,7,2],[0,3,8],[0,-3,-2]]
    assert all(len(set(x))==3 for x in X)
    assert all(len({u+v for u,v in zip(x,y)})<=2 for x,y in combinations(X,2))
    print('PASS: six cube orbits, no four-row five-column model; three-row witness')
