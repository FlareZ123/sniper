#!/usr/bin/env python3
"""Exact finite-to-limit certificate for HAMP C4.3.
Usage: python3 hamp43-critic.py /path/to/compiled/hamp43-critic
Published Table 1 and Appendix A inputs are explicitly distinguished
from new independent-set computations. All assertions use exact integers
or Fraction; decimal output is only an integer-scaled bound.
"""
import functools
import subprocess
import sys
from fractions import Fraction as F

BIN = sys.argv[1]
GAP = F(149, 50000)  # .00298
P2_LO = F(18713, 100000)
P3_HI = F(16019, 100000)
OTHER_HI = F(12119, 100000)  # k>=4 (see manuscript)
P0_HI = F(12255, 100000)

@functools.lru_cache(None)
def run(mode, n, t):
    out = subprocess.check_output([BIN, mode, str(n), str(t)], text=True)
    return tuple(tuple(map(int, row.split())) for row in out.splitlines())

def finite(mode, n, t):
    (row,) = run(mode, n, t)
    return tuple(F(x, 2**(n-2)) for x in row)

def prefix(n, t):
    return finite("prefix", n, t)

def inf_rows(mode, h, t):
    rows = run(mode, h, t)
    end = 2*h-1 if mode == "exactinf" else max(h, 2*t-1)
    assert [r[0] for r in rows] == list(range(h, end+1))
    return tuple(tuple(F(x, 2**(2*u)) for x in a) for u, *a in rows)

def inf_sum(mode, h, t, skip=0):
    rows = inf_rows(mode, h, t)
    assert 0 <= skip < len(rows)
    return tuple(sum(r[j] for r in rows[skip:-1])+4*rows[-1][j]
                 for j in range(len(rows[0])))

def simple_inf(h, t):
    return inf_sum("simpleinf", h, t)

def exact_inf(h, t):
    rows = inf_rows("exactinf", h, t)
    return inf_sum("exactinf", h, t), tuple(max(r[j] for r in rows) for j in range(3))

# Direct independent-set path recurrence, with endpoints forced for anchored law.
@functools.lru_cache(None)
def late(n, anchored):
    numerator = 0
    for d in range(1, n-n//2):
        ways = 1
        for i in range(d):
            a, b = 1, 0
            for v in range(i, n, d):
                a, b = (0 if anchored and v in (0, n-1) else a+b), a
            ways *= a+b
        numerator += ways
    return F(numerator, 2**(n-2*anchored))

def tverror(n):
    return late(n, False)+3*F(3,4)**(n//2)+F(1,2**n)

def coarse_loss(n):
    return (late(n,True)+late(n-1,True))/4 + F(3,16)*late(n-2,True) \
         + (F(3,4)**(n//2-1)+F(3,4)**((n-1)//2-1))/2

def prefix_loss(n,t):
    f0,f1,f2 = (prefix(n-i,t) for i in range(3))
    i0,i1 = (simple_inf((n-i)//2,t) for i in range(2))
    return (f0[2]+f1[1])/4+F(3,16)*f2[0]+(i0[1]+i1[0])/2

def single_loss(n,t):
    f0,f1,f2 = (finite("single",n-i,t) for i in range(3))
    i0,i1 = (simple_inf((n-i)//2,t) for i in range(2))
    # Row: S0,S1,S2,M0,M1,M2.
    return (f0[0]+f0[2]-f0[4]+f1[1]-f1[3])/4 \
         + F(3,16)*f2[0]+(i0[1]+i1[0])/2

def sharp_loss(n,t):
    f0,f1,f2 = (finite("single",n-i,t) for i in range(3))
    b0,b1 = (finite("pair",n-i,t) for i in range(2))
    s0,m0 = exact_inf(n//2,t)
    s1,m1 = exact_inf((n-1)//2,t)
    pos0=max(f0[4],2*f0[1]-3*b0[1])
    pos1=max(f1[3],2*f1[0]-3*b1[0])
    finite_loss=(f0[0]+f0[2]-pos0+f1[1]-pos1)/4+F(3,16)*f2[0]
    inf_loss=(s0[0]+2*s0[1]-m0[2]+2*s1[0]-m1[1])/4
    return finite_loss+inf_loss

def lower2_loss(n,t):
    f0,f1,f2 = (prefix(n-i,t) for i in range(3))
    i0,i1 = (simple_inf((n-i)//2,t) for i in range(2))
    return (f0[2]+i0[1]+f1[1]+i1[0])/4+F(3,16)*f2[0]

def upper3_gain(n,t):
    f0,f1,f2 = (prefix(n-i,t) for i in range(3))
    i0,i1,i2,i3 = (simple_inf((n-i)//2,t) for i in range(4))
    return (f0[2]+i0[3]+f1[1]+i1[2])/4+F(3,16)*(f2[0]+i2[1])+i3[0]/8

def ceiling_1e9(x):
    return -((-x.numerator*10**9)//x.denominator)

# Independently enumerate small instances of each counting kernel.
def regression():
    for n in range(6,13):
        h=n//2;t=(h+1)//2
        ps=[0]*3;sing=[[0]*3 for _ in range(n-h)];bs=[0]*2
        for v in range(1,1<<n,2):
            if not (v>>(n-1)&1):continue
            miss=[d for d in range(1,n) if not (v&(v<<d))]
            c=sum(d>=n-h for d in miss)
            k=sum(d>=n-t for d in miss)
            fs=[d for d in miss if d<n-h]
            for j in range(k,3):ps[j]+=len(fs)
            if c<=2:
                for d in fs:sing[d][c]+=1
            if c<=1:bs[c]+=len(fs)*(len(fs)-1)//2
        assert run("prefix",n,t)==(tuple(ps),)
        ss=tuple(sum(r[j] for r in sing) for j in range(3))
        ms=tuple(max(r[j] for r in sing) for j in range(3))
        assert run("single",n,t)==(ss+ms,)
        assert run("pair",n,t)==(tuple(bs),)
    for h,t in ((3,2),(4,2)):
        for mode in ("exactinf","simpleinf"):
            for u,*row in run(mode,h,t):
                ans=[0]*len(row)
                for a in range(1,1<<(u+1),2):
                    for b in range(1,1<<(u+1),2):
                        sums=0
                        for i in range(u+1):
                            if a>>i&1:sums|=b<<i
                        if sums>>u&1:continue
                        c=(h if mode=="exactinf" else t)
                        k=c-(sums&((1<<c)-1)).bit_count()
                        if mode=="exactinf":
                            if k<len(ans):ans[k]+=1
                        else:
                            for j in range(k,len(ans)):ans[j]+=1
                assert ans==row,(h,t,u,mode,ans,row)
    ties=[]
    for n in range(2,15):
        count=[0]*(2*n)
        for v in range(1<<n):
            size=0 if not v else 1+2*sum(bool(v&(v<<d)) for d in range(1,n))
            count[2*n-1-size]+=1
        if n>=3 and count[2]==count[4]:ties.append(n)
        if n==2:assert count[2]>0
    assert ties==[3,11,12,14]
    print("PASS small literal enumeration: all five counting modes; positive ties through n=14",flush=True)

regression()

# HAMP Table 1: anchored C_23=0 and C_23=2 counts, denominator 2^44.
# Adding holes after index 22 can decrease the signed renewal kernel
# only when C_23=2. This implies C_22 in {1,2}. Union sum starts at u=23.
central=F(2367846591103,4*2**44)-F(8592305829704,16*2**44)
tail=inf_sum("exactinf",22,11,skip=1)
assert central-(tail[1]+tail[2])/4>GAP
print("PASS limiting gap > 0.00298; source Table 1 + exact conditional tail",flush=True)

# Published Appendix A column maxima (target, largest other entry);
# imported from Tables 2 and 3, not newly enumerated.
small=[
(6022,5911),(11985,11880),(24103,23734),(48377,47474),
(96676,94885),(193562,190623),(388606,380805),(776640,763402),
(1557467,1528095),(3117611,3061916),(6244117,6125358),
(12494664,12278446),(25038586,24564954),(50090752,49200792),
(100303312,98478615),(200765677,197164774),(401837351,394536002),
(804070333,789993459),(1609586119,1580640910),
(3220331421,3163602123),(6444236200,6330608624),
(12894355828,12668987317)]
assert len(small)==22 and all(a>b for a,b in small)
print("PASS imported source Appendix A maxima: n=15..36",flush=True)

for n in range(37,160):
    if n<=41:loss=sharp_loss(n,10)
    elif n<=45:loss=single_loss(n,11)
    elif n==46:loss=prefix_loss(n,10)
    elif n<=52:loss=prefix_loss(n,8)
    else:loss=coarse_loss(n)
    assert loss<GAP,(n,loss,GAP)
    if n<=52:print("n",n,"loss ceiling in 1e-9:",ceiling_1e9(loss),flush=True)
    if n<=47:
        lower=P2_LO-lower2_loss(n,8)
        assert lower>P3_HI+upper3_gain(n,8)
        assert lower>OTHER_HI+tverror(n)
        assert lower>P0_HI+simple_inf(n//2,8)[0]/4
        assert lower>F(1,2**n)
    else:
        assert 2*tverror(n)<P2_LO-P3_HI
# Closed-form tail for every n>=160: matching >=(n-d)/2 edges;
# sqrt(3/4)<7/8 and conditioning on two endpoints costs <=4.
assert F(11,16)*28*F(7,8)**79+F(3,4)**78<GAP
assert 2*(7*F(7,8)**80+3*F(3,4)**80+F(1,2**160))<P2_LO-P3_HI
# Theorem 3.20 for k<=10; for k>=11, renewal+mean gives <=3p2/(k-3).
assert max(F(12119,100000),F(8523,100000),F(5700,100000),
           F(3685,100000),F(2335,100000),F(1471,100000),
           F(937,100000),3*F(18959,100000)/8)==OTHER_HI
assert P0_HI<P3_HI and OTHER_HI<P3_HI
print("PASS every n>=37, all competitors; C4.3 and no subsequent positive ties",flush=True)
