#!/usr/bin/env python3
"""Sparse weighing-element and sign-energy certificates."""
import argparse
import csv
import hashlib
from pathlib import Path
from math import gcd,isqrt
from check_column_residue17 import factor, divisors, sc, SOURCE
from check_composite_residue17 import normalizer
from check_row_residue_energy17 import ceil
from check_row_defect17 import prior as prior_defect, CERT as DEFECT

HERE=Path(__file__).resolve().parent
CERT=HERE/"sparse_weighing_certificates_agent17.csv"
FIELDS=("q","d","Q","S","u","T","H","W","N","Rrow","Amin","Amax","urow")

def closest_cost(a,b,lo,hi,R,u,d,T0):
    a=max(a,lo); b=min(b,hi)
    x=a+(u-a)%R
    y=b-(b-u)%R
    if x>y:
        return None
    p=max(x,min(y,x+R*((T0-d*x)//(d*R))))
    return min((d*p-T0)**2,(d*min(y,p+R)-T0)**2)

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
    if u>L or T<0 or T>h*H or (T*T+(h-1)*W)%h or T%q or q<=N*N+N+1:
        return None
    pre=(q,d,Q,S,u,T,H,W,N)
    root=isqrt(N)
    if root*root!=N:
        return (*pre,0,0,0,0,"nonsquare")
    A=W//(q*q)
    T0=T//q
    R=1 if d==1 else normalizer(A,d,d)
    if R is None:
        return (*pre,0,0,0,0,"odd-row-norm")
    dev=isqrt((d-1)**2*A)
    lo=max(0,ceil(T0-dev,d))
    hi=min(H,(T0+dev)//d)
    urow=0 if R==1 else T0*pow(d,-1,R)%R
    pre=(*pre,R,lo,hi,urow)
    B=Q//q
    def near(a,b):
        return closest_cost(a,b,lo,hi,R,urow,d,T0)
    if N==4 and d%2 and d%7:
        if H<2*Q or (near(2*B,H-2*Q+2*B) is None and near(2*Q-2*B,H-2*B) is None):
            return (*pre,"weight4-monomial")
    if H<2*Q:
        if d<N:
            return (*pre,"too-few-rows")
        p=near(B,H-Q+B)
        m=near(Q-B,H-B)
        a,b=(N+root)//2,(N-root)//2
        budget=d*(d-1)*A
        def cost(x,c):
            return 0 if c==0 else budget+1 if x is None else x*c
        if min(cost(p,a)+cost(m,b),cost(p,b)+cost(m,a))>budget:
            return (*pre,"binary-sign-energy")
    return None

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

def prior():
    out=prior_defect()
    with DEFECT.open(newline="") as f:
        out.update(tuple(int(r[c]) for c in ("v","k","lambda")) for r in csv.DictReader(f))
    assert len(out)==393
    return out

def load():
    before=prior()
    out={}
    with CERT.open(newline="") as f:
        for r in csv.DictReader(f):
            v,k,l=key=tuple(int(r[c]) for c in ("v","k","lambda"))
            assert key not in before and key not in out
            fields=tuple(int(r[c]) for c in FIELDS)+(r["reason"],)
            assert certificate(v,k,l,*fields[:4])==fields
            assert r["mode"]==("sparse" if fields[3]==1 else "normalized")
            out[key]=(r["mode"],fields)
    assert len(out)==5
    print("PASS five sparse weighing-element certificates")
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
            mode="sparse"
            if x is None:
                x=find(v,k,l,True)
                mode="normalized"
            if x is not None:
                out[key]=(mode,x)
    assert n==(22359 if typ=="cyclic" else 1032)
    assert out==(records if typ=="cyclic" else {}),(typ,len(out))
    print("PASS pinned sparse census",typ,len(out))

def weight4_controls():
    # Exhaustive signed weight-four nonmonomial supports, translated so
    # the unique negative coefficient is at identity.
    from itertools import combinations
    for m in range(3,60):
        for a,b,c in combinations(range(1,m),3):
            s=(0,a,b,c); w=(-1,1,1,1)
            corr=[0]*m
            for x,i in zip(s,w):
                for y,j in zip(s,w):
                    corr[(x-y)%m]+=i*j
            if corr[0]==4 and not any(corr[1:]):
                assert m%2==0 or m%7==0
    for v,k,l in ((378,117,36),(4000,775,150)):
        assert find(v,k,l,False) is None and find(v,k,l,True) is None
    print("PASS weight-four cyclic controls and known McFarland parameters")

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--cyclic",type=Path)
    ap.add_argument("--abelian",type=Path)
    args=ap.parse_args()
    records=load()
    weight4_controls()
    for typ in ("cyclic","abelian"):
        p=getattr(args,typ)
        if p:
            scan(p,typ,records)
