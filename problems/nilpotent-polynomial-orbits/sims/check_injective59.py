"""Exact bounded Newton-orbit replay; no use of residue-injectivity for pruning."""
from functools import lru_cache
from math import isqrt, prod
import sys

@lru_cache(maxsize=262144)
def divisors(n):
    ds=set()
    for i in range(1,isqrt(n)+1):
        if n%i==0: ds.update((i,n//i))
    return tuple(sorted(ds | {-i for i in ds}))

def value(xs,cs,x):
    y=0
    for a,c in zip(reversed(xs[:-1]),reversed(cs)):
        y=c+(x-a)*y
    return y

def check(R,limit):
    # limit is merely a finite diagnostic bound, not an assumed theorem.
    todo=[((R,),())]; nodes=hits=exceptions=0
    while todo:
        xs,cs=todo.pop(); x=xs[-1]; m=len(cs); nodes+=1
        if x==0:
            hits+=1
            residues=[a%R for a in xs[:-1]]
            if len(set(residues))!=m:
                assert m==2 and xs==(R,2*R,0), (R,xs)
                exceptions+=1
            continue
        if m==limit: continue
        # All first-zero trajectories have positive distinct states,
        # and successive steps divide the current state and one another.
        z=value(xs,cs,x); D=prod(x-a for a in xs[:-1]); M=abs(D)
        last=xs[-1]-xs[-2] if m else 1
        if M>2*x:
            # At most one candidate y in [0,2x] satisfying y=z (mod M).
            y=z%M
            candidates=(y-x,) if y<=2*x and y!=x and x%(y-x)==0 else ()
        else:
            candidates=divisors(x)
        for d in candidates:
            if d%last: continue
            y=x+d
            if y in xs or (y-z)%D: continue
            todo.append((xs+(y,),cs+((y-z)//D,)))
    return nodes,hits,exceptions

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 500
    totals=[0,0,0]
    for r in range(3,N+1):
        # Full search through the source bound m<=r, not using the new result.
        a=check(r,r)
        totals=[x+y for x,y in zip(totals,a)]
    print(f'PASS r=3..{N}: {totals[0]} prefix nodes, {totals[1]} exact trajectories, {totals[2]} repeated-residue trajectories (all r,2r,0)')
