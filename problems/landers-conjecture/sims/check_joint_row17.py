#!/usr/bin/env python3
"""Exact joint row-marginal / defect search for binary projected rows."""
import argparse
import csv
import hashlib
from pathlib import Path
from math import gcd,isqrt
from functools import lru_cache
from check_column_residue17 import factor, divisors, sc, SOURCE
from check_composite_residue17 import normalizer
from check_row_residue_energy17 import ceil
from check_sparse_weighing17 import prior as prior_sparse, CERT as SPARSE

HERE=Path(__file__).resolve().parent
CERT=HERE/"joint_row_certificates_agent17.csv"
FIELDS=("q","d","Q","S","u","T","H","W","N","Rrow","urow","center","F","E","D","types","minrows")
INF=10**9

def minimum_rows(q,H,Q,R,urow,c,F,E,D):
    B=Q//q
    vals=set()
    zeros=[]
    for e in range(-isqrt(E),isqrt(E)+1):
        a=urow+R*(c+e)
        if not 0<=a<=H:
            continue
        if e:
            zeros.append(e)
        jmin=max(1,ceil(a-(H-Q),B))
        jmax=min(q-1,a//B)
        for j in range(jmin,jmax+1):
            delta=j*(q-j)
            if delta<=D:
                vals.add((e,e*e,delta))
    vals=tuple(sorted(vals))
    @lru_cache(None)
    def zero(ec,f):
        if ec<0 or abs(f)>ec:
            return INF
        if ec==0:
            return 0 if f==0 else INF
        return min((1+zero(ec-e*e,f-e) for e in zeros if e*e<=ec),default=INF)
    @lru_cache(None)
    def solve(ec,dc,f):
        if ec<0 or abs(f)>ec:
            return INF
        if dc==0:
            return zero(ec,f)
        if dc<q-1:
            return INF
        return min((1+solve(ec-e2,dc-delta,f-e) for e,e2,delta in vals
                    if e2<=ec and delta<=dc),default=INF)
    return len(vals),min(INF,solve(E,D,F))

def certificate(v,k,l,q,d,Q,S):
    assert l*(v-1)==k*(k-1) and 0<l<k<v
    assert q>=5 and d>=2 and factor(q)==((q,1),) and factor(Q)[0][0]==q and len(factor(Q))==1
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
    if u>L or T<0 or T>h*H or (T*T+(h-1)*W)%h or T%q or N>25 or not Q<=H<2*Q:
        return None
    D=(q-1)*N
    A=W//(q*q)
    T0=T//q
    R=normalizer(A,d,d)
    if D>2000 or R is None:
        return None
    urow=0 if R==1 else T0*pow(d,-1,R)%R
    Ts=(T0-d*urow)//R
    Ws=A//(R*R)
    Zs,rem=divmod(Ts*Ts+(d-1)*Ws,d)
    if Ts<0 or rem:
        return None
    c=(2*Ts+d)//(2*d)
    F=Ts-d*c
    E=Zs-2*c*Ts+d*c*c
    if not 0<=E<=16 or abs(F)>E or not 0<=urow+R*c<=H:
        return None
    types,count=minimum_rows(q,H,Q,R,urow,c,F,E,D)
    if count>d:
        return (q,d,Q,S,u,T,H,W,N,R,urow,c,F,E,D,types,-1 if count>=INF else count)
    return None

def find(v,k,l,normalized):
    n=k-l
    for q,e in factor(n):
        if q<5 or e<2 or v%q:
            continue
        w=v
        while w%q==0:
            w//=q
        for d in divisors(w):
            if d<2 or sc(q,d) is None:
                continue
            S=normalizer(n,q*d,q*d) if normalized else 1
            if S is None or (normalized and S==1):
                continue
            for b in range(1,e//2+1):
                c=certificate(v,k,l,q,d,q**b,S)
                if c is not None:
                    return c
    return None

def prior():
    out=prior_sparse()
    with SPARSE.open(newline="") as f:
        out.update(tuple(int(r[c]) for c in ("v","k","lambda")) for r in csv.DictReader(f))
    assert len(out)==398
    return out

def load():
    before=prior()
    out={}
    with CERT.open(newline="") as f:
        for r in csv.DictReader(f):
            v,k,l=key=tuple(int(r[c]) for c in ("v","k","lambda"))
            assert key not in before and key not in out
            fields=tuple(int(r[c]) for c in FIELDS)
            assert certificate(v,k,l,*fields[:4])==fields
            assert r["mode"]==("joint" if fields[3]==1 else "normalized")
            out[key]=(r["mode"],fields)
    assert len(out)==5
    print("PASS five joint row-moment certificates")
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
            mode="joint"
            if x is None:
                x=find(v,k,l,True)
                mode="normalized"
            if x is not None:
                out[key]=(mode,x)
    assert n==(22359 if typ=="cyclic" else 1032)
    assert out==(records if typ=="cyclic" else {}),(typ,len(out))
    print("PASS pinned joint row census",typ,len(out))

def controls():
    # Literal feasible rows verify the coupled count, independently of DS existence.
    import itertools
    q,Q,H=5,5,7
    options=[]
    for a in range(H+1):
        for j in range(q+1):
            r=a-j
            if 0<=r<Q and (not j or r+Q<=H):
                options.append((a,j*(q-j)))
    count=0
    for rows in itertools.combinations_with_replacement(options,3):
        F=sum(a-3 for a,d in rows)
        E=sum((a-3)**2 for a,d in rows)
        D=sum(d for a,d in rows)
        if E>16:
            continue
        _,m=minimum_rows(q,H,Q,1,0,3,F,E,D)
        assert m<=3
        count+=1
    print("PASS actual binary row multiset controls",count)

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--cyclic",type=Path)
    ap.add_argument("--abelian",type=Path)
    args=ap.parse_args()
    records=load()
    controls()
    for typ in ("cyclic","abelian"):
        p=getattr(args,typ)
        if p:
            scan(p,typ,records)
