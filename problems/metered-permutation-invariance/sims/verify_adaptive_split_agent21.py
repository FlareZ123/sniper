#!/usr/bin/env python3
"""Independent closed-form census and exact transported rate gate for adaptive split boards."""
from fractions import Fraction as F
from math import comb,perm
from itertools import product
import argparse,re
from verify_shifted_adjacent_agent124 import CAP,PAT,on_grid,census as backward
from verify_shifted_transport124 import transported,envelope

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def P(n,k):
    return perm(n,k) if 0<=k<=n else 0
def pattern(b,k,O):
    o=min(b,O)
    return sum(C(k,j)*P(o,j)*P(b-o,k-j)*P(b-k,o-j) for j in range(min(k,o)+1))
def visible(L,b,K,O,B,Q):
    # Q<=K+1 implies the demand itself is insertion-closed.
    assert 0<=Q<=min(B,K+1)
    k=min(b,K);v=C(L,b)*pattern(b,k,O)
    if B and b>K:
        extra=sum(C(B-Q,j)*C(L-B,b-Q-j) for j in range(max(0,K+1-Q),B-Q+1))
        v+=extra*(pattern(b,K+1,O)-pattern(b,k,O))
    return v
def hidden(h,G1,G2,q):
    d=min(h,q)
    return sum(C(d,a) for c in range(max(0,h-G2),min(h,G1)+1)
               for a in range(max(0,c-h+d),min(c,d)+1))
def census(n,t,L,K,O,B,Q,G1,q,cut):
    assert 0<=G1<=n-L and -1<=cut<=t
    G2=n-L-G1
    V=[visible(L,b,K,O,B,Q) for b in range(min(t,L)+1)]
    full=total=0
    for p in range(t+1):
        for b in range(min(p,L)+1):
            h=p-b
            if h>n-L:continue
            val=C(p,b)*V[b]*(hidden(h,G1,G2,q) if b<=cut else 1)
            total+=val
            if p==t:full+=val
    return full,total

def test():
    checked=0
    for L in range(1,8):
        for K in range(0,L+1):
            for B in range(L+1):
                for Q in range(min(B,K+1)+1):
                    masks=list(range(1<<L))
                    def d(m):
                        b=m.bit_count()
                        return min(b,K+int(B>0 and (m&((1<<B)-1)).bit_count()>=K+1
                                           and m&((1<<Q)-1)==(1<<Q)-1))
                    for m in masks:
                        for y in range(L):
                            if m>>y&1:continue
                            z=m|(1<<y);r=(m&((1<<y)-1)).bit_count()
                            assert d(z)-int(r<d(z))<=d(m)
                            checked+=1
                    for b in range(L+1):
                        for O in (0,1,2,L):
                            assert visible(L,b,K,O,B,Q)==sum(pattern(b,d(m),O)
                                for m in masks if m.bit_count()==b)
    hidden_checked=0
    for h in range(9):
        for G1 in range(5):
            for G2 in range(5):
                for q in range(5):
                    words={(sum(w),w[:q]) for w in product((0,1),repeat=h)
                           if sum(w)<=G1 and h-sum(w)<=G2}
                    assert hidden(h,G1,G2,q)==len(words)
                    hidden_checked+=1
    print("CLOSED FORM AND INSERTION CLOSURE PASS",checked,"hidden cases",hidden_checked)
    for t,L in ((10,12),(11,11)):
        coarse=census(23,t,L,4,2,8,2,1,1,-1)
        assert coarse==backward(23,t,L,4,2,8,2)
        adaptive=census(23,t,L,4,2,8,2,1,1,6)
        full=census(23,t,L,4,2,8,2,1,1,t)
        assert all(a<=b<=c for a,b,c in zip(coarse,adaptive,full))
        print("n23",t,"coarse/adaptive/full",coarse,adaptive,full)

def read_split(path):
    lines=open(path,encoding="utf-8").read().splitlines()
    p={k:int(v) for k,v in re.findall(r"(\w+)=(-?\d+)",lines[0])}
    n,t,L,K,O,B,Q,G1,q,cut,sgn=(p[k] for k in ("n","t","L","K","old","B","QLOW",
                                               "near","hidden_old","cut","sign"))
    assert 1<=t<n and 1<=L<=n and 0<=O<=t and 0<=K<=t
    assert 0<=Q<=min(B,K+1) and B<=L and p["far"]==n-L-G1
    assert p["cap"]==CAP and p["count"]==1 and sgn in (1,-1)
    assert census(n,t,L,K,O,B,Q,G1,q,cut)==(p["full"],p["total"]),p
    rows=[]
    for line in lines[1:]:
        if not line or line.startswith("#"):continue
        m=PAT.fullmatch(line)
        assert m,line
        h,d,mn,mx,e,a,b=map(int,m.groups())
        assert h==len(rows) and -CAP<=mn<=e<=mx<=CAP
        assert sgn*mn>0 and sgn*mx>0 and all(map(on_grid,(mn,mx,e)))
        assert b>0 and a>=0
        if h==0:assert (d,mn,mx,e,a,b)==(0,sgn*CAP,sgn*CAP,sgn*CAP,0,1)
        else:
            _,_,lo,hi,_,_,_=rows[-1]
            assert d==max(1,(n*max(abs(lo),abs(hi))+CAP-1)//CAP)
            if a:assert F(a,b)<=n*F(max(abs(lo),abs(hi)),min(abs(lo),abs(hi)))
        rows.append((h,d,mn,mx,e,a,b))
    scale=1;finite=[]
    for h,d,mn,mx,e,a,b in rows:
        if h:scale*=d
        finite.append(F(sgn*e*scale,CAP))
    rates={h-1:F(a,b) for h,d,mn,mx,e,a,b in rows if h>0 and a>0}
    return p,finite,rates

def gate(lower,upper):
    lp,l,lr=read_split(lower);up,u,ur=read_split(upper)
    n,t,s=lp["n"],lp["t"],up["t"]
    assert up["n"]==n and lp["sign"]==1 and up["sign"]==-1 and s==t+1 and s<n
    la=transported(lp,l,lr);ua=transported(up,u,ur)
    assert la and ua
    start=t+s+3
    H=max(max(a[0] for a in la),max(a[0] for a in ua),len(l)-1,len(u)-1)
    print("best lower/upper rates",max(a[2] for a in la),min(a[2] for a in ua))
    minimum=None
    for m in range(start,H+1):
        pairs=[(a[1]*a[2]**(m-a[0])/(b[1]*b[2]**(m-b[0])),a,b)
               for a in la for b in ua if a[0]<=m and b[0]<=m and a[2]>=b[2]]
        if pairs:
            ratio,a,b=max(pairs,key=lambda x:x[0])
            if ratio>1:
                print("ALL LENGTHS PASS",n,t,s,"tail",m,"ratio",ratio,
                      "rates",a[2],b[2],"chains",a[4],b[4],"finite minimum",minimum)
                return 0
        lo,hi=envelope(m,l,la,1),envelope(m,u,ua,-1)
        if lo is None or hi is None or lo<=hi:
            print("INCONCLUSIVE finite envelope",m,None if lo is None or hi is None else lo/hi)
            return 2
        ratio=lo/hi
        if minimum is None or ratio<minimum[0]:minimum=ratio,m
    print("INCONCLUSIVE no separated permanent pair through",H)
    return 2

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("lower",nargs="?");ap.add_argument("upper",nargs="?")
    ap.add_argument("--selftest",action="store_true");args=ap.parse_args()
    if args.selftest:test()
    if args.lower or args.upper:
        assert args.lower and args.upper
        return gate(args.lower,args.upper)
    assert args.selftest
    return 0
if __name__=="__main__":raise SystemExit(main())
