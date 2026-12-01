#!/usr/bin/env python3
"""Exact adaptive anchor/weighted context certificates, increments 27--30."""
from collections import Counter
from functools import lru_cache
from itertools import product
from fractions import Fraction as F
from math import comb
from pathlib import Path
import runpy
prior=runpy.run_path(str(Path(__file__).with_name('check-weighted-capacity-agent16.py')))
obstruction_profiles=prior['obstruction_profiles'];degree_parts=prior['degree_parts']
leaves=prior['leaves'];anchor_sides=prior['anchor_sides']
DEN=100000
BONUSES={
27:{(3,11):24602,(5,7):39542,(5,11):3936,(5,12):1999,(6,7):17405,(6,16):67,(7,13):368,(8,9):891,(8,10):570,(8,16):19,(9,5):13519,(9,6):7076,(9,12):129,(10,6):5757,(10,12):50,(10,13):1,(11,7):231,(12,7):186},
28:{(5,13):3763,(6,7):20893,(6,8):12706,(7,10):1977,(7,18):6,(8,4):59796,(8,10):905,(9,6):9876,(9,11):261,(9,15):40,(9,16):5,(10,6):7771,(10,12):58,(10,13):5},
29:{(4,6):283131,(4,13):2972,(5,11):10802,(7,7):14729,(7,14):213,(8,3):72905,(8,4):35883,(8,7):6554,(8,8):3672,(8,14):86,(8,16):42,(8,17):21,(9,4):13782,(9,8):1596,(9,10):517,(10,13):3,(11,12):69,(12,10):17,(14,7):144},
30:{(5,14):4978,(6,11):2469,(7,16):140,(8,5):34800,(8,9):2117,(8,17):56,(9,6):9151,(9,9):1044,(9,10):583,(10,10):250,(10,11):168,(10,12):88,(11,12):75,(11,13):3,(12,7):944},
}
@lru_cache(None)
def anchor_types(parts,k):
    c=Counter(parts);keys=sorted(c,reverse=True)
    out=[]
    for ns in product(*(range(min(c[w],k)+1) for w in keys)):
        if sum(ns)>k:continue
        marked=tuple(w for w,n in zip(keys,ns) for _ in range(n))+(0,)*(k-sum(ns))
        unmarked=tuple(w for w,n in zip(keys,ns) for _ in range(c[w]-n))
        out.append((marked,unmarked))
    return tuple(out)

@lru_cache(None)
def union_leaves(marked,unmarked,budget,anchorfirst,descending):
    total=sum(marked)+sum(unmarked)
    @lru_cache(None)
    def rec(M,U,yes,no,dead):
        if total-yes<=budget or (not dead and not M):return Counter({(0,0):1})
        weightdead=no>budget
        if weightdead and dead:return Counter()
        M=tuple(w for w in M if not dead or w>0)
        if weightdead or (anchorfirst and not dead):
            if not M:return Counter()
            is_marked=True;idx=0 if descending else len(M)-1
        else:
            opts=[(w,True,i) for i,w in enumerate(M) if w>0]+[(w,False,i) for i,w in enumerate(U)]
            if not opts:return Counter()
            if descending:_,is_marked,idx=max(opts,key=lambda x:(x[0],x[1]))
            else:_,is_marked,idx=min(opts,key=lambda x:(x[0],not x[1]))
        if is_marked:w=M[idx];M=M[:idx]+M[idx+1:]
        else:w=U[idx];U=U[:idx]+U[idx+1:]
        out=Counter({(x+1,y):c for (x,y),c in rec(M,U,yes+w,no,dead).items()})
        out.update({(x,y+1):c for (x,y),c in rec(M,U,yes,no+w,dead or is_marked).items()})
        return out
    return rec(marked,unmarked,0,0,False)

@lru_cache(None)
def side_union_options(parts,k,budget):
    return tuple(tuple(union_leaves(M,U,budget,i,j) for i in [True,False] for j in [True,False]) for M,U in anchor_types(parts,k))

def check(d,B):
    @lru_cache(None)
    def P(x,y):
        if x>d+1 or y>d+1:return 0
        return max(0,DEN*(d-x*(y+1)) if x else 0,B.get((x,y),0),P(x+1,y)+P(x,y+1))
    ws=[((x+1)*(y+2)-1,comb(x+y,x)) for x in range(d) for y in range(d) if (x+1)*(y+2)-1<=d]
    optimum=sum((d-w)*c for w,c in ws);n=sum(c for w,c in ws);cost=sum(w*c for w,c in ws)
    assert P(0,0)==DEN*optimum==DEN*(d*n-cost)
    @lru_cache(None)
    def cap(A,C,a,b):
        return sum(P(b+x+w,a-1+z+y)*m*k for (x,z),m in A for (y,w),k in C)
    def best(A,C,a,b):return max(cap(tuple(x.items()),tuple(y.items()),a,b) for x in A for y in C)
    nprof=ncases=refined=0;slack=None
    def record(val,need):
        nonlocal slack
        assert val>=need,(d,a,b,u,v,e,val,need)
        slack=val-need if slack is None else min(slack,val-need)
    for a,b,u,v,e in obstruction_profiles(d):
        nprof+=1;need=DEN*(d-(a*b+a*v+b*u+e))
        if e==u+v-1:
            val=sum(P(b+v+s,a-1+u+t)*comb(u+s-1,s)*comb(v+t-1,t) for s in range(v) for t in range(u))
            record(val,need);ncases+=1;continue
        As,Bs=anchor_sides(u,v,e)
        for cols in degree_parts(e,v,u):
            A=[leaves(cols,u-1),leaves(cols[::-1],u-1),As]
            for rows in degree_parts(e,u,v):
                C=[leaves(rows,v-1),leaves(rows[::-1],v-1),Bs]
                base=best(A,C,a,b);ncases+=1
                if base>=need:record(base,need);continue
                for aa in side_union_options(cols,v,u-1):
                    for cc in side_union_options(rows,u,v-1):
                        val=max(base,best(aa,cc,a,b));record(val,need);refined+=1
    print(f'd={d}: {nprof} tuples, {ncases} degree pairs, {refined} refined anchor pairs, min slack={F(slack,DEN)}, root={optimum}, n={n}, T(n)={cost}',flush=True)
if __name__=='__main__':
    for d,B in BONUSES.items():check(d,B)
