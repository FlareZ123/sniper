"""Exact rational count certificate for the n=26 adjacent 10->11 lane.
Input: native companded raw-rate logs. No floating-point rate decisions.
A failed gate is only inconclusive; it is not a counterexample.
"""
from fractions import Fraction as F
from pathlib import Path
import re,sys

ROW = re.compile(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+) approx .+")
def read(path,t,sign):
    lines=Path(path).read_text().splitlines()
    head=lines[0]
    assert head.startswith(f"n=26 t={t} ") and f" count=1 sign={sign} " in head
    C=int(re.search(r" cap=(\d+) ",head)[1])
    assert C==1048448
    rows=[tuple(map(int,m.groups())) for line in lines[1:] if (m:=ROW.fullmatch(line))]
    assert rows and [r[0] for r in rows]==list(range(len(rows)))
    assert rows[0][1]==0 and rows[0][4]==sign*C and rows[0][5]==0  # extrema are conservative sentinels
    product=1
    finite=[]; rates=[]
    for h,d,mn,mx,z,rn,rd in rows:
        assert -C<=mn<=z<=mx<=C and sign*mn>0 and sign*mx>0 and rd>0
        if h:
            assert d>0
            product*=d
        finite.append(F(sign*z*product,C))
        if rn:
            assert h>=1
            rates.append((h-1,F(rn,rd)))
    assert rates, "no exact raw-rate anchor"
    return finite,rates

def envelope(vals,rates,m,lower):
    candidates=([vals[m]] if m<len(vals) else [])+[vals[h]*r**(m-h) for h,r in rates if h<=m]
    assert candidates
    return (max if lower else min)(candidates)

def certify(l,lr,u,ur):
    print("best lower rate:",max(r for _,r in lr),"best upper rate:",min(r for _,r in ur))
    maxh=max(len(l),len(u))-1
    first_bad=None
    certified=11
    for m in range(12,maxh+1):
        a,b=envelope(l,lr,m,True),envelope(u,ur,m,False)
        if a<=b and first_bad is None: first_bad=m
        if first_bad is None: certified=m
    print("strict consecutive finite range 12..",certified,"first unseparated",first_bad)
    for h,r in lr:
        for k,s in ur:
            if r<=s: continue
            M=certified
            if M<max(h,k,12): continue
            L=l[h]*r**(M-h); U=u[k]*s**(M-k)
            if L>U:
                print(f"PASS lower anchor={h} rate={r}; upper anchor={k} rate={s}; common time={M}; strict ratio > {int(L/U*10**9)}/10^9")
                print("PASS all lengths: equality for m<=11, strict for m>=12")
                return
    raise SystemExit("INCONCLUSIVE: no separated permanent pair covering every finite prefix")

if __name__=="__main__":
    l,lr=read(sys.argv[1],10,1)
    u,ur=read(sys.argv[2],11,-1)
    certify(l,lr,u,ur)
