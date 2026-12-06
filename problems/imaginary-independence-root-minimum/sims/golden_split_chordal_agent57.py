#!/usr/bin/env python3
"""Exact split/threshold and chordal-complement golden quartic certificate."""
from fractions import Fraction as F
from functools import lru_cache
ONE=(1,0,0,0)
H=(-4,6,-3,1)
CUTS=(
((9,-10,-71,-149),9),((41,-125,-569,-946),41),
((72,-400,-1473,-1932),72),((-11,-13,7,55),1),
((40,267,908,1429),40),((-125,-569,-946,-118),41),
((-71,-149,-102,273),9),((-10,-71,-149,-102),9),
((-4,-11,-13,7),1),((191,10179,22317,10017),191),
((496,39372,83184,30783),496),((127,2043,5394,4959),127),
((55,2581,4784,352),55),((98,-625,-1782,-1013),98),
((124,-875,-2816,-2769),124),((-875,-2816,-2769,4898),124),
((-400,-1473,-1932,1169),72),((-1473,-1932,1169,9334),72),
((1459,137188,278511,77807),1459))
CONE=(0,9,26,28)
WITNESSES={
9:(3,0,0,15,15,0,1,6,0,70),
10:(1,0,0,4,9,4,0,2,5,15,25),
11:(1,0,0,3,11,1,0,0,11,14,15,5),
12:(0,0,0,0,3,11,1,0,0,11,14,15,5),
13:(0,0,0,0,3,11,0,2,0,0,34,4,0,5)}
MINIMAL={11:(WITNESSES[11],),
12:(WITNESSES[12],(1,0,0,3,11,0,2,0,0,34,4,0,5)),
13:(WITNESSES[13],)}
def require(ok,message):
    if not ok: raise AssertionError(message)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def mul_u(R):
    a,b,c,d=R
    return (-5*d,a+10*d,b-9*d,c+4*d)
def div_u(R):
    a,b,c,d=R
    q=F(a,5)
    return (b+10*q,c-9*q,d+4*q,-q)
def step(R,x):
    a,b,c,d=mul_u(R)
    return (a,b-x,c,d)
def verify_cuts():
    t=[ONE]
    for _ in range(12): t.append(div_u(t[-1]))
    w={0:490,3:3434,5:772,6:179,11:23750}
    require(sum(w.values())==28625 and min(w.values())>=0,"convex weights")
    require(tuple(sum(w[j]*t[j][i] for j in w) for i in range(4))
            ==tuple(28625*x for x in t[12]),"convex identity")
    for n,k in CUTS:
        require(k>=0 and all(dot(n,p)<=k for p in t[:12]),"invalid cut")
    require(dot(CONE,H)==dot(CONE,mul_u(H))==4 and
            all(dot(CONE,p)<=0 for p in t[:9]),"short cone")
    require(tuple(x-y for x,y in zip(mul_u(H),H))==(-1,0,0,0),"inverse identity")
def bounds(R,C):
    for n,k in CUTS:
        if dot(n,R)>C*k: return 1,0
    S=mul_u(R)
    lo,hi=0,C
    for n,k in CUTS:
        a=k-n[1]
        b=C*k-dot(n,S)
        if a>0: hi=min(hi,b//a)
        elif a<0: lo=max(lo,-((-b)//a))
        elif b<0: return 1,0
    return lo,hi
def exclude(C,maxlen,start=H):
    nodes=0
    @lru_cache(None)
    def dfs(R,C,m):
        nonlocal nodes
        nodes+=1
        require(nodes<=1000000,"unexpected search size")
        if R==(0,0,0,0): return True
        if C==0 or m==0: return False
        lo,hi=bounds(R,C)
        return any(dfs(step(R,x),C-x,None if m is None else m-1)
                   for x in range(lo,hi+1))
    require(not dfs(start,C,maxlen),f"unexpected witness C={C}, length={maxlen}")
    return nodes
def verify_witness(b):
    R=H
    for x in b:
        require(isinstance(x,int) and x>=0,"invalid coefficient")
        R=step(R,x)
    require(R==(0,0,0,0),"witness residue")
def enumerate_minimal(C,m):
    ans=[]
    def dfs(R,C,m,prefix):
        if R==(0,0,0,0):
            require(C==0,"smaller witness contradicts minimum")
            ans.append(prefix+(0,)*m)
            return
        if C==0 or m==0: return
        lo,hi=bounds(R,C)
        for x in range(lo,hi+1):
            dfs(step(R,x),C-x,m-1,prefix+(x,))
    dfs(H,C,m,())
    return tuple(ans)
def main():
    verify_cuts()
    print("unbounded clique part <=58:",exclude(58,None),"states")
    for r,b in WITNESSES.items():
        C=sum(b)
        require(len(b)==r+1 and b[-1]>0,"witness support")
        verify_witness(b)
        print("r",r,"clique minimum",C,"exclusion states",exclude(C-1,r+1))
    require([sum(WITNESSES[r]) for r in range(9,14)]==[110,65,61,60,59],"minima")
    require(min(r+sum(b) for r,b in WITNESSES.items())==72,"minimum order")
    for r in range(9,14):
        got=enumerate_minimal(72-r,r+1)
        require(set(got)==set(MINIMAL.get(r,())),f"histogram classification r={r}")
        for b in got: verify_witness(b)
        print("order 72 r",r,"histograms",len(got))
    chordal={10:(0,2,0,0,15,15,0,1,6,0,70),
             11:(0,0,0,0,4,9,4,0,2,5,15,25),
             12:WITNESSES[12],13:WITNESSES[13]}
    for r,b in chordal.items():
        C=sum(b)
        require(len(b)==r+1 and b[0]==0,"chordal support")
        verify_witness(b)
        print("chordal clique number",r,"exterior minimum",C,
              "exclusion states",exclude(C-1,r,start=mul_u(H)))
    require([sum(chordal[r]) for r in range(10,14)]==[109,64,60,59],"chordal minima")
    print("PASS: exact all-r split and chordal minima, order 72, four minimum histograms")
if __name__=="__main__": main()
