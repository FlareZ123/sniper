#!/usr/bin/env python3
"""Independent exact row-marginal / defect semigroup certificates."""
import argparse
import csv
import hashlib
import itertools
from pathlib import Path
from math import isqrt, gcd
from collections import Counter
from check_column_residue17 import factor, divisors, sc, SOURCE
from check_composite_residue17 import normalizer, CERT as COMPOSITE
from check_row_residue_energy17 import ceil, min_sq, max_sq, excluded_before, CERT as ENERGY

HERE=Path(__file__).resolve().parent
CERT=HERE/"row_defect_certificates_agent17.csv"
FIELDS=("q","d","Q","S","u","T","H","W","N","Rrow","Amin","Amax","urow","defects")
MAX_DEFECT=200000

def prior():
    out=excluded_before()
    with ENERGY.open(newline="") as f:
        out.update(tuple(int(r[c]) for c in ("v","k","lambda")) for r in csv.DictReader(f))
    assert len(out)==349
    return out

def allowed_defects(q,Q,H,lo,hi,R,u,D):
    # For each possible row total j, the smallest allowed residue r
    # maximizes the per-entry capacity, so it bounds all other row options.
    t=Q//q
    out=set()
    for j in range(q*(H//Q)+1):
        lower=max(lo,t*j)
        upper=min(hi,t*j+min(Q-1,H-Q*ceil(j,q)))
        a=lower+(u-lower)%R
        if a>upper:
            continue
        r=a-t*j
        cap=(H-r)//Q
        assert j<=q*cap
        low=q*min_sq(q,j)-j*j
        high=min(D,q*max_sq(j,cap)-j*j)
        out.update(range(low or 2*q,high+1,2*q))
    return out

def certificate(v,k,l,q,d,Q,S):
    assert l*(v-1)==k*(k-1) and 0<l<k<v
    assert factor(q)==((q,1),) and factor(Q)[0][0]==q and len(factor(Q))==1
    h=q*d
    assert v%h==0 and gcd(q,d)==1 and sc(q,d) is not None
    n=k-l
    assert n%(S*S*Q*Q)==0 and (S==1 or normalizer(n,h,h)==S)
    L=v//h
    u=0 if S==1 else k*pow(h,-1,S)%S
    T=(k-h*u)//S
    H=(L-u)//S
    W=n//(S*S)
    N=W//(Q*Q)
    if u>L or T<0 or T>h*H or (T*T+(h-1)*W)%h or T%q:
        return None
    D=(q-1)*N
    if D>MAX_DEFECT:
        return None
    A=W//(q*q)
    T0=T//q
    R=1 if d==1 else normalizer(A,d,d)
    pre=(q,d,Q,S,u,T,H,W,N)
    if R is None:
        return (*pre,0,0,0,0,0,"odd-row-norm")
    dev=isqrt((d-1)**2*A)
    lo=max(0,ceil(T0-dev,d))
    hi=min(H,(T0+dev)//d)
    urow=0 if R==1 else T0*pow(d,-1,R)%R
    vals=allowed_defects(q,Q,H,lo,hi,R,urow,D)
    # Independent integer bitset unbounded-knapsack, not a floating solver.
    bits=1
    mask=(1<<(D+1))-1
    for a in sorted(vals):
        shift=a
        while shift<=D:
            bits=(bits|(bits<<shift))&mask
            shift*=2
        if (bits>>D)&1:
            return None
    return (*pre,R,lo,hi,urow,len(vals),"defect-unreachable" if vals else "no-positive-defect")

def find(v,k,l,normalized):
    n=k-l
    for q,e in factor(n):
        if e<2 or v%q:
            continue
        w=v
        while w%q==0:
            w//=q
        for d in divisors(w):
            if sc(q,d) is None:
                continue
            S=normalizer(n,q*d,q*d) if normalized else 1
            if S is None or (normalized and S==1):
                continue
            for b in range(1,e//2+1):
                c=certificate(v,k,l,q,d,q**b,S)
                if c is not None:
                    return c
    return None

def load():
    before=prior()
    named_before=set()
    with COMPOSITE.open(newline="") as f:
        named_before.update((int(r["v"]),int(r["k"]),int(r["lambda"]),r["group"]) for r in csv.DictReader(f))
    out={}
    with CERT.open(newline="") as f:
        for r in csv.DictReader(f):
            v,k,l=key=tuple(int(r[c]) for c in ("v","k","lambda"))
            g=r["group"]
            assert key not in before and (*key,g) not in named_before
            assert (*key,g) not in out
            fields=tuple(int(r[c]) for c in FIELDS)+(r["reason"],)
            assert certificate(v,k,l,*fields[:4])==fields
            assert r["mode"]==("defect" if fields[3]==1 else "normalized")
            out[(*key,g)]=(r["mode"],fields)
    assert len(out)==47 and len({r[:3] for r in out})==44
    assert sum(r[3]=="cyclic" for r in out)==40
    print("PASS 47 literal defect certificates (44 distinct all-abelian triples)")
    return out

def scan(path,typ,records):
    raw=Path(path).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==SOURCE[typ]
    before=prior()
    out={}
    n=0
    with Path(path).open(newline="") as f:
        for r in csv.DictReader(f):
            if r["status"]!="undecided":
                continue
            n+=1
            v,k,l=key=tuple(int(r[c]) for c in ("v","k","lambda"))
            if key in before:
                continue
            x=find(v,k,l,False)
            mode="defect"
            if x is None:
                x=find(v,k,l,True)
                mode="normalized"
            if x is not None:
                out[(*key,r.get("group","cyclic"))]=(mode,x)
    assert n==(22359 if typ=="cyclic" else 1032)
    want={r:x for r,x in records.items() if (r[3]=="cyclic")==(typ=="cyclic")}
    assert out==want,(typ,len(out),len(want))
    print("PASS pinned row-defect census",typ,len(out))

def literal_controls():
    # Exhaustively check that every actual row whose mean is admissible
    # has its positive defect in the computed relaxation.
    count=0
    for q,Q,H in ((2,2,3),(3,3,5),(2,4,6),(5,5,9)):
        for r in range(Q):
            for t in itertools.product(range((H-r)//Q+1),repeat=q):
                j=sum(t)
                a=r+Q//q*j
                delta=q*sum(x*x for x in t)-j*j
                if delta:
                    for R in (1,2,3):
                        assert delta in allowed_defects(q,Q,H,a,a,R,a%R,delta)
                    count+=1
    for v,k,l in ((378,117,36),(4000,775,150)):
        assert find(v,k,l,False) is None and find(v,k,l,True) is None
    print("PASS actual row-defect relaxation",count,"and known McFarland controls")

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--cyclic",type=Path)
    ap.add_argument("--abelian",type=Path)
    args=ap.parse_args()
    records=load()
    literal_controls()
    for typ in ("cyclic","abelian"):
        p=getattr(args,typ)
        if p:
            scan(p,typ,records)
