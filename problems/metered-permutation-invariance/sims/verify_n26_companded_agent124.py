"""Exact rational count certificate for n=26, adjacent 10->11.
Combine raw-rate and variable-horizon traces; no floating-point rate decisions.
A failed gate is inconclusive, not a counterexample.
"""
from fractions import Fraction as F
from pathlib import Path
from dataclasses import dataclass
import argparse,re

ROW=re.compile(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+) approx .+")
PROGRESS=re.compile(r"BANK progress seed=(\d+) horizon=(\d+) coeff=(\d+) covered=(\d+) total=(\d+) uniform=(\d+)")
BANK=re.compile(r"BANK PASS seed=(\d+) end=(\d+) rate=(\d+)/(\d+) full=(\d+) scale=(\d+) penalty=(\d+) empty_num=(\d+)")

@dataclass(frozen=True)
class Anchor:
    h:int
    rate:F
    value:F
    source:str
    def at(self,m):
        assert m>=self.h
        return self.value*self.rate**(m-self.h)

def read(path,t,sign):
    lines=Path(path).read_text().splitlines()
    head=lines[0]
    assert head.startswith(f"n=26 t={t} ") and f" count=1 sign={sign} " in head
    C=int(re.search(r" cap=(\d+) ",head)[1])
    assert C==1048448
    fullonly=any(line.startswith("# mode fullonly=1 ") for line in lines)
    rows=[tuple(map(int,m.groups())) for line in lines if (m:=ROW.fullmatch(line))]
    assert rows and [r[0] for r in rows]==list(range(len(rows)))
    # Old native extrema have conservative sentinels. The signed empty value is exact.
    assert rows[0][1]==0 and rows[0][4]==sign*C and rows[0][5]==0
    product=1; products=[]; finite=[]; anchors=[]
    for h,d,mn,mx,z,rn,rd in rows:
        assert -C<=mn<=z<=mx<=C and sign*mn>0 and sign*mx>0 and rd>0
        if h:
            assert d>0
            product*=d
        products.append(product)
        finite.append(F(sign*z*product,C))
    for h,d,mn,mx,z,rn,rd in rows:
        if rn:
            assert h>=1
            ah=h-1+(t if fullonly else 0)
            if ah<len(finite):
                anchors.append(Anchor(ah,F(rn,rd),finite[ah],f"{path}:raw@{h-1}"))
    progress={}
    for line in lines:
        if (m:=PROGRESS.fullmatch(line)):
            seed,j,b,covered,total,uniform=map(int,m.groups())
            assert seed+j<len(rows) and j>0 and b>0 and 0<=uniform<=total and 0<=covered<=total
            assert (seed,j) not in progress
            progress[seed,j]=(b,covered,total,uniform)
        if (m:=BANK.fullmatch(line)):
            seed,end,A,D,full,S,penalty,empty=map(int,m.groups())
            assert 0<=seed<end<len(rows) and A>0 and D>0 and full==int(fullonly)
            assert S==1<<32 and penalty>0 and empty>0
            assert (penalty>=S if sign==1 else penalty<=S)
            H=end-seed
            assert all((seed,j) in progress for j in range(1,H+1))
            assert progress[seed,H][1]==progress[seed,H][2]>0
            B=S
            for j in range(1,H+1):
                q=B*rows[seed+j][1]*D
                B=q//A if sign==1 else (q+A-1)//A
                assert B==progress[seed,j][0]
            if full:
                # The g bank is the max of horizons 0..H-1, not the coverage endpoint H.
                ah=seed+t
                candidates=[]
                for j in range(H):
                    z=seed+j+t
                    if z>=len(finite): continue
                    B=S if j==0 else progress[seed,j][0]
                    candidates.append(F(B*products[seed],penalty*products[seed+j])*finite[z])
                if candidates:
                    value=(max if sign==1 else min)(candidates)
                    anchors.append(Anchor(ah,F(A,D),value,f"{path}:bank@{seed}"))
            else:
                value=F(products[seed]*empty,C*penalty)
                anchors.append(Anchor(seed,F(A,D),value,f"{path}:bank@{seed}"))
    return finite,anchors

def envelope(traces,m,lower):
    candidates=[]
    for vals,anchors in traces:
        if m<len(vals): candidates.append(vals[m])
        candidates.extend(a.at(m) for a in anchors if a.h<=m)
    return (max if lower else min)(candidates) if candidates else None

def tail_union(lower,upper,m0,limit=200000):
    """Complete geometric-tail criterion, except an explicit resource guard."""
    pairs=[(a,b) for a in lower for b in upper]
    assert all(a.h<=m0 and b.h<=m0 for a,b in pairs)
    increasing=[]
    for a,b in pairs:
        q=a.at(m0)/b.at(m0); r=a.rate/b.rate
        if r>=1 and q>1:
            return ("PASS",m0,a,b,None)
        if r>1:
            increasing.append((q,r,a,b))
    if not increasing:
        return ("INCONCLUSIVE",m0,None,None,"no strictly increasing/equal strict tail pair")
    first=None
    for q,r,a,b in increasing:
        if first is not None and q*r**(first[0]-m0)<=1: continue
        lo,hi=0,1
        while q*r**hi<=1:
            lo,hi=hi,hi*2
            if hi>limit:
                hi=limit
                break
        if q*r**hi<=1: continue
        while lo+1<hi:
            mid=(lo+hi)//2
            if q*r**mid>1: hi=mid
            else: lo=mid
        candidate=(m0+hi,a,b)
        if first is None or candidate[0]<first[0]: first=candidate
    if first is None:
        return ("INCONCLUSIVE",m0,None,None,"exact crossover exceeds resource guard")
    M,a,b=first
    for c,d in pairs:
        if c.rate<=d.rate and c.at(M-1)>d.at(M-1):
            return ("PASS",M,a,b,(c,d))
    return ("INCONCLUSIVE",M-1,a,b,"no nonincreasing bridge")

def certify(l,u,all_finite=False):
    la=[a for _,aa in l for a in aa]; ua=[a for _,aa in u for a in aa]
    print("best lower rate:",max((a.rate for a in la),default=None),
          "best upper rate:",min((a.rate for a in ua),default=None))
    first=12 if all_finite else 24
    certified=first-1
    maxh=max(len(vals) for vals,_ in l+u)-1
    if not all_finite:
        print("m=12..23 strict by A34 reverse containment; m<=11 equal")
    for m in range(first,maxh+1):
        a,b=envelope(l,m,True),envelope(u,m,False)
        if a is None or b is None or a<=b:
            print("INCONCLUSIVE finite comparison at m=",m,"last certified=",certified)
            return False
        certified=m
    print("strict consecutive finite range through",certified)
    if not la or not ua:
        print("INCONCLUSIVE no permanent pair")
        return False
    # All anchors have time <= maxh (read only creates anchors with finite support).
    status,M,a,b,bridge=tail_union(la,ua,max(certified+1,first))
    print(status,"tail crossover / diagnostic",M)
    if status!="PASS":
        print(bridge)
        return False
    print("lower:",a,"upper:",b,"strict ratio at",M,">",int(a.at(M)/b.at(M)*10**9),"/10^9")
    if bridge:
        print("nonincreasing bridge:",bridge)
    print("PASS all lengths: equality for m<=11, strict for m>=12")
    return True

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("logs",nargs="*")
    p.add_argument("--lower",action="append",default=[])
    p.add_argument("--upper",action="append",default=[])
    p.add_argument("--all-finite",action="store_true")
    args=p.parse_args()
    if args.logs:
        assert len(args.logs)==2 and not args.lower and not args.upper
        args.lower,args.upper=[args.logs[0]],[args.logs[1]]
    assert args.lower and args.upper
    raise SystemExit(0 if certify([read(x,10,1) for x in args.lower],[read(x,11,-1) for x in args.upper],args.all_finite) else 1)
