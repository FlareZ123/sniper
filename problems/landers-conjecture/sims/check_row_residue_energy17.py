#!/usr/bin/env python3
"""Row-residue/energy incompatibility: independent exact integer replay."""
import argparse
import csv
import hashlib
import itertools
from collections import Counter
from pathlib import Path
from check_column_residue17 import factor, divisors, sc, roots, normalization, column_ok, SOURCE
from check_composite_residue17 import normalizer, prior_sets, CERT as COMPOSITE

HERE=Path(__file__).resolve().parent
CERT=HERE/"row_residue_energy_certificates_agent17.csv"
FIELDS=("q","d","Q","S","u","T","H","W","N","R","Kmin","Kmax",
        "reject_residue","reject_interval","reject_column")

def ceil(a,b):
    return -((-a)//b)

def min_sq(h,T):
    a,r=divmod(T,h)
    return h*a*a+r*(2*a+1)

def max_sq(T,H):
    if H==0:
        assert T==0
        return 0
    a,r=divmod(T,H)
    return a*H*H+r*r

def energy_bounds(q,d,Q,H,K,U,Z):
    M=H//Q
    Rmax=min(Q-1,H)
    Rlow=min(Q-1,H-Q)
    a=ceil(K,q*M)
    if U<0 or U>(d-a)*Rmax+a*Rlow:
        return None
    Vmin=min_sq(d,U)
    Vmax=max_sq(U,Rmax)
    Emin=max(0,q*M*U-Rmax*(q*M*d-K))
    Emax=min(Rlow*K,q*M*U)
    return (ceil(Z-q*Vmax-2*Q*Emax,Q*Q),
            (Z-q*Vmin-2*Q*Emin)//(Q*Q))

def certificate(v,k,l,q,d,Q,S):
    assert l*(v-1)==k*(k-1) and 0<l<k<v
    assert factor(q)==((q,1),) and factor(Q)[0][0]==q and len(factor(Q))==1
    h=q*d
    assert v%h==0 and d%q and sc(q,d) is not None
    n=k-l
    assert n%(S*S*Q*Q)==0 and (S==1 or normalizer(n,h,h)==S)
    L=v//h
    u=0 if S==1 else k*pow(h,-1,S)%S
    T=(k-h*u)//S
    H=(L-u)//S
    W=n//(S*S)
    N=W//(Q*Q)
    Z,rem=divmod(T*T+(h-1)*W,h)
    if u>L or T<0 or T>h*H or rem or T%q:
        return None
    M=H//Q
    R=normalization(q,N)
    if M==0:
        return q,d,Q,S,u,T,H,W,N,R or 0,0,-1,0,0,0
    B=Z-T
    Kmin=max(0,ceil(N,M),ceil(Q*Q*N-B,Q),ceil(T-q*d*min(Q-1,H),Q))
    Kmax=min(T//Q,q*M*d,B//(Q*(Q-1)))
    rejects=[0,0,0]
    for r in roots(q,N):
        for K in range(r+q*max(0,ceil(Kmin-r,q)),Kmax+1,q):
            U,rem=divmod(T-Q*K,q)
            bound=None if rem else energy_bounds(q,d,Q,H,K,U,Z)
            if bound is None:
                rejects[0]+=1
                continue
            lo=max(N,K,ceil((q-1)*N+min_sq(d,K),q),bound[0])
            hi=min(M*K,(B+Q*K)//(Q*Q),
                   ((q-1)*N+max_sq(K,q*M))//q,bound[1])
            lo+=(K-lo)%2
            if lo>hi:
                rejects[1]+=1
                continue
            if R is None or not column_ok(q,N,R,M*d,K):
                rejects[2]+=1
                continue
            return None
    return q,d,Q,S,u,T,H,W,N,R or 0,Kmin,Kmax,*rejects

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

def excluded_before():
    a,b=prior_sets()
    out=a|b
    with COMPOSITE.open(newline="") as f:
        out.update(tuple(int(r[c]) for c in ("v","k","lambda")) for r in csv.DictReader(f) if r["scope"]=="all")
    assert len(out)==275
    return out

def load():
    before=excluded_before()
    got={}
    with CERT.open(newline="") as f:
        for r in csv.DictReader(f):
            v,k,l=key=tuple(int(r[c]) for c in ("v","k","lambda"))
            mode=r["mode"]
            fields=tuple(int(r[c]) for c in FIELDS)
            assert mode in ("energy","normalized")
            assert key not in before and key not in got
            q,d,Q,S=fields[:4]
            assert certificate(v,k,l,q,d,Q,S)==fields
            assert (S==1)==(mode=="energy")
            got[key]=(mode,fields)
    assert Counter(m for m,_ in got.values())=={"energy":73,"normalized":1}
    print("PASS 74 disjoint all-abelian row-energy certificates")
    return got

def scan(path,typ,records):
    raw=Path(path).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==SOURCE[typ]
    before=excluded_before()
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
            mode="energy"
            if x is None:
                x=find(v,k,l,True)
                mode="normalized"
            if x is not None:
                out[key]=(mode,x)
    assert n==(22359 if typ=="cyclic" else 1032)
    assert out==(records if typ=="cyclic" else {}),(typ,len(out))
    print("PASS pinned row-energy census",typ,len(out))

def literal_controls():
    # Test the energy inequalities on actual arrays, independently of any DS hypothesis.
    count=0
    for q,d,Q,H in ((2,2,2,3),(2,3,2,4),(3,2,3,4),(2,2,4,6)):
        row_options=[]
        for r in range(min(Q-1,H)+1):
            for t in itertools.product(range((H-r)//Q+1),repeat=q):
                row_options.append((r,t))
        for rows in itertools.product(row_options,repeat=d):
            U=sum(r for r,t in rows)
            K=sum(sum(t) for r,t in rows)
            P=sum(sum(x*x for x in t) for r,t in rows)
            Z=sum(sum((r+Q*x)**2 for x in t) for r,t in rows)
            lo,hi=energy_bounds(q,d,Q,H,K,U,Z)
            assert lo<=P<=hi
            count+=1
    # Known McFarland parameters, including noncyclic groups with q | n and v.
    for v,k,l in ((378,117,36),(4000,775,150)):
        assert find(v,k,l,False) is None
        assert find(v,k,l,True) is None
    print("PASS literal energy arrays",count,"and known McFarland controls")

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
