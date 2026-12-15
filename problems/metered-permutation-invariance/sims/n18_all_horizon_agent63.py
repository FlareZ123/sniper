#!/usr/bin/env python3
"""Exact all-horizon paired gate for n=18, 10->11 (Agent 63, #6134).

Native signed grouped row certificates are the input hypotheses. No floating
point number, convergence assumption, or unchecked early stopping is used.
"""
from fractions import Fraction as F
from math import comb
from pathlib import Path
import argparse
import re

N, CAP = 18, 65520
ROW = re.compile(r"h=(\d+) min=(\d+) max=(\d+) empty=(\d+) divisor=(\d+) ratio_num=(\d+) ratio_den=(\d+) cert=(\d+)")
HEADER = re.compile(r"n=(\d+) t=(\d+) groups=(\d+) state=(\d+) tails=(\d+) cap=(\d+) tasks=(\d+)")

def census(t, caps):
    v = [1] + [0]*t
    for c in caps:
        v = [sum(comb(k,i)*v[k-i] for i in range(min(c,k)+1)) for k in range(t+1)]
    return v

def read(path, meter, caps):
    assert sum(caps) == N and min(caps) > 0
    lines = Path(path).read_text().splitlines()
    hdr = HEADER.fullmatch(lines[0])
    assert hdr, (path, "missing native header")
    n,t,g,s,tail,cap,task = map(int,hdr.groups())
    v = census(t,caps)
    assert (n,t,g,s,tail,cap) == (N,meter,len(caps),v[t],v[t-1],CAP)
    assert task > 0
    rows = []
    P = 1
    for line in lines[1:]:
        row = ROW.fullmatch(line)
        assert row, (path, line)
        h,lo,hi,e,d,num,den,cert = map(int,row.groups())
        assert h == len(rows) and 0 < lo <= e <= hi <= CAP
        assert den > 0 and cert in (0,1)
        if h == 0:
            assert (lo,hi,e,d,num,den,cert) == (CAP,CAP,CAP,1,0,1,0)
        else:
            assert d == max(1,(N*rows[-1][2]+CAP-1)//CAP)
            assert 0 < num <= CAP and den <= CAP
        P *= d
        rows.append((F(P*e,CAP), F(d*num,den), hi))
    assert len(rows) >= 2
    # row h+1's ratio certifies the rate of the score at anchor h.
    rates = [(h,rows[h][0],rows[h+1][1]) for h in range(len(rows)-1)]
    return [x[0] for x in rows], rates

def envelope(raw, anchors, m, lower):
    candidates = [(b*r**(m-h),h,r) for h,b,r in anchors if h <= m]
    if m < len(raw):
        candidates.append((raw[m],m,None))
    return (max if lower else min)(candidates, key=lambda x:x[0])

def decide(lower, upper, end=256, start=12):
    L, La = lower
    U, Ua = upper
    assert end >= start
    # Prior exact containment supplies strictness 12..23, but we also
    # report direct certificate comparisons whenever they separate.
    first_open = None
    direct = []
    for m in range(start,end+1):
        a,b = envelope(L,La,m,True),envelope(U,Ua,m,False)
        if a[0] > b[0]:
            direct.append(m)
        if m > 23 and a[0] <= b[0] and first_open is None:
            first_open = m
        if m < 23 or first_open is not None:
            continue
        # A same-rate or increasing ratio of a permanent lower anchor
        # to a permanent upper anchor certifies every later length.
        for h,x,r in La:
            if h > m:
                continue
            low=x*r**(m-h)
            for k,y,s in Ua:
                if k <= m and r >= s:
                    high=y*s**(m-k)
                    if low > high:
                        return {"status":"ALL_LENGTH", "bridge":m,
                                "lower":(h,r), "upper":(k,s),
                                "ratio":low/high, "direct":direct}
    return {"status":"FINITE_ONLY", "first_unseparated":first_open,
            "direct":direct, "best_lower_rate":max(x[2] for x in La),
            "best_upper_rate":min(x[2] for x in Ua)}

def selftest():
    # Deliberately adversarial toy witnesses: the best finite anchor
    # need not have the best rate, and rate separation alone is not enough.
    assert census(3,[1,2]) == [1,2,3,3]
    assert envelope([F(1),F(2)],[(0,F(1),F(3))],1,True)[0] == 3
    assert envelope([F(1),F(4)],[(0,F(1),F(3))],1,False)[0] == 3
    yes = decide(([F(1)],[(0,F(2),F(3))]),
                 ([F(1)],[(0,F(1),F(2))]),30)
    assert yes["status"]=="ALL_LENGTH" and yes["bridge"]==23
    no = decide(([F(1)],[(0,F(1),F(2))]),
                ([F(1)],[(0,F(1000000000),F(2))]),30)
    assert no["status"]=="FINITE_ONLY" and no["first_unseparated"]==24
    # Finite counts can separate forever in the scanned interval while
    # the certified rates fail to separate: never report ALL_LENGTH.
    finite = decide(([F(1)],[(0,F(10)**100,F(2))]),
                    ([F(1)],[(0,F(1),F(3))]),30)
    assert finite["status"]=="FINITE_ONLY" and finite["first_unseparated"] is None
    print("Agent63 gate self-test PASS")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("lower",nargs="?")
    p.add_argument("upper",nargs="?")
    p.add_argument("--lower-caps",nargs="+",type=int,default=[1]*10+[8])
    p.add_argument("--upper-caps",nargs="+",type=int,default=[1]*10+[8])
    p.add_argument("--end",type=int,default=256)
    a=p.parse_args()
    selftest()
    if a.lower or a.upper:
        assert a.lower and a.upper
        l=read(a.lower,10,a.lower_caps); u=read(a.upper,11,a.upper_caps)
        result=decide(l,u,a.end)
        for k,v in result.items():
            print(k, v)
