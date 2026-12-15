#!/usr/bin/env python3
"""Independent audit of domain/aggregate receipt coverage, not a histogram replay."""
from pathlib import Path
import csv
from math import comb,isqrt
from collections import Counter

root=Path(__file__).resolve().parent
def read(p):
    with open(root/p) as f:
        return [{k:int(v) if v.isdigit() else v for k,v in a.items()}
                for a in csv.DictReader(f)]

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def M(s,k):
    q,t=divmod(s,k)
    return k*comb(q,2)+t*q

def env(p,r,t,l,cap):
    h=p//2
    s=min(t,p-t)
    b=t-s
    l=max(l,b)
    if comb(t,2)<r*l+(h-r)*b:
        return False
    pre=prev=0
    for i in range(1,r+1):
        pre+=b+max(0,s-i)
        u=min(pre,comb(t,2)-(r-i)*l-(h-r)*b)
        if cap: u=min(u,i*cap)
        if u<prev: return False
        prev=u
    return True

def row(p,r,m):
    x=m+12
    c=p-x
    if m>c or c<20 or m+32>p: return False
    nf=(m-15)*(c-15)<=195
    F=M(16*(m-1),x)<=1800 and c>m
    if not(nf or F): return False
    ka=comb(m,2)-r*(m-14)-(p//2-r)*max(0,2*m-p)
    kx=comb(x,2)-r*(m-2)-(p//2-r)*max(0,2*x-p)
    return ka>=0 and kx>=0 and env(p,r,m,m-14,0 if nf else 15) and env(p,r,x,m-2,0 if nf else 27)

def keys(p,r0,r1,m0,m1):
    return {(p,r,m) for r in range(r0,min(p//2,r1)+1)
            for m in range(m0,m1+1) if row(p,r,m)}

# Large-prime full inclusion bounds. No-full representative is monotonic
# in p; maximize p subject to the actual no-full inequality and normalization.
assert [m for m in range(16,29) if M(16*(m-1),m+12)<=1800]==list(range(16,25))
assert all((m-15)*(257-m-27)>195 for m in range(16,29))
assert all(2*(m+12)<73 for m in range(16,25))
assert all(M(16,1009-m-12)==M(208,1009-m)==0 for m in range(16,25))
reps={}
for m in range(17,29):
    ps=[p for p in range(73,239) if prime(p) and m<=p-m-12 and
        p-m-12>=20 and m+32<=p and (m-15)*(p-m-27)<=195]
    if ps: reps[m]=max(ps)
assert reps=={17:139,18:109,19:89,20:83,21:79,22:73,23:73}
cfg={
"hist16-109.csv":(109,23,27,18,18),
"hist16-139.csv":(139,23,27,17,17),
"hist16-71.csv":(71,23,27,16,28),
"hist16-73-22-23.csv":(73,23,27,22,23),
"hist16-79-21.csv":(79,23,27,21,21),
"hist16-83-20.csv":(83,23,27,20,20),
"hist16-89-19.csv":(89,23,27,19,19),
"hist16-large.csv":(1009,23,26,16,24),
"hist16-r27.csv":(1009,27,27,16,24),
}
sparse=read("ouyang-sixteen/local-scalar16.csv")
assert Counter(a["file"] for a in sparse)==Counter(cfg.keys())
for a in sparse:
    assert a["rows"]==len(keys(*cfg[a["file"]]))
    assert a["pass5"]==a["pass6"]==a["pass7"]==a["pass8"]==0
    s=[a["leaves"]]+[a["pass"+str(i)] for i in range(1,9)]
    assert all(x>=y>=0 for x,y in zip(s,s[1:]))
print("SPARSE SCALAR aggregate row coverage",sum(a["rows"] for a in sparse))

dense=read("ouyang-sixteen-dense/local-scalar-dense.csv")
ps=(53,59,61,67)
assert Counter((a["p"],a["scope"]) for a in dense)==Counter((p,s) for p in ps for s in ("high","low"))
for a in dense:
    p=a["p"]
    r0,r1=(23,p//2) if a["scope"]=="high" else (15,22)
    assert a["rows"]==len(keys(p,r0,r1,16,28))
    assert a["pass5"]==a["pass6"]==a["pass7"]==a["pass8"]==0
    s=[a["leaves"]]+[a["pass"+str(i)] for i in range(1,9)]
    assert all(x>=y>=0 for x,y in zip(s,s[1:]))
assert sum(a["rows"] for a in dense)==437
assert sum(a["leaves"] for a in dense)==314958305
print("DENSE SCALAR 437 aggregate rows, 314958305 leaves")

def parts(n,k,cap=None):
    if k==0: return int(n==0)
    if cap is None: cap=n
    return sum(parts(n-a,k-1,a) for a in range(1,min(cap,n-k+1)+1))

sparse=read("ouyang-sixteen/local-finite16.csv")
assert Counter(a["p"] for a in sparse)==Counter(p for p in range(71,252) if prime(p))
assert len(sparse)==35
assert tuple(p for p in range(48,71) if prime(p))==ps
for a in sparse:
    assert a["jobs"]==10
    assert a["partitions"]==sum(parts(16,16-w) for w in range(6,16))==212
    assert a["leaves"]>=a["exactMax"]>=a["canonical"]>=a["shapeSurv"]>=a["gapSurv"]>=0
    assert a["msurv"]==a["cases"]==a["completed_cases"]
    assert a["distinct_records"]==a["gapSurv"]
    if a["p"]>=113: assert a["cases"]==0
assert sum(a["cases"] for a in sparse)==5404
assert sum(a["leaves"] for a in sparse)==223475592
print("SPARSE SHAPES 35 primes, 350 jobs, 5404 completed cases")

shape=read("ouyang-sixteen-dense/local-shape-dense.csv")
witness=read("ouyang-sixteen-dense/local-witness-dense.csv")
assert Counter((a["p"],a["w"]) for a in shape)==Counter((p,w) for p in ps for w in range(8,16))
assert Counter(a["p"] for a in witness)==Counter(ps)
for a in shape:
    assert a["partitions"]==parts(16,16-a["w"])
    assert a["leaves"]>=a["exactMax"]>=a["canonical"]>=a["shapeSurv"]>=a["gapSurv"]>=0
for a in witness:
    s=[b for b in shape if b["p"]==a["p"]]
    assert sum(b["gapSurv"] for b in s)==a["shape_records"]
    assert sum(b["msurv"] for b in s)==a["exact_cases"]+a["analytic_cases"]
    assert a["found"]==0
    assert a["analytic_cases"]==int(a["p"]==59)
assert sum(a["exact_cases"] for a in witness)==1185
assert sum(a["analytic_cases"] for a in witness)==1
print("DENSE SHAPES 4 primes, 32 jobs, 1185 native cases + 1 analytic case")
print("RECEIPT DOMAIN PASS (aggregate receipts; not execution attestation)")
