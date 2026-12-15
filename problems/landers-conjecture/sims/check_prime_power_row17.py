#!/usr/bin/env python3
"""Exact cyclic prime-power quotient certificates (exponent-specific)."""
import argparse
import csv
import hashlib
from pathlib import Path
from math import gcd,isqrt,lcm,prod
from check_column_residue17 import factor, divisors, sc, roots, SOURCE
from check_composite_residue17 import normalizer, CERT as COMPOSITE
from check_row_residue_energy17 import ceil,min_sq,max_sq,energy_bounds
from check_row_defect17 import allowed_defects,MAX_DEFECT
from check_joint_row17 import prior as prior_joint,CERT as JOINT

HERE=Path(__file__).resolve().parent
CERT=HERE/"prime_power_row_certificates_agent17.csv"
FIELDS=("q","a","d","Q","S","u","T","H","W","N")

def certificate(v,k,l,q,a,d,Q,S):
    assert l*(v-1)==k*(k-1) and 0<l<k<v
    assert a>=2 and factor(q)==((q,1),) and factor(Q)[0][0]==q and len(factor(Q))==1
    h=q**a*d
    assert v%h==0 and gcd(q,d)==1 and sc(q,d) is not None
    n=k-l
    assert n%(S*S*Q*Q)==0 and (S==1 or normalizer(n,h,h)==S)
    L=v//h
    m=h//q
    u=0 if S==1 else k*pow(h,-1,S)%S
    T=(k-h*u)//S
    H=(L-u)//S
    W=n//(S*S)
    N=W//(Q*Q)
    Z,rem=divmod(T*T+(h-1)*W,h)
    if u>L or T<0 or T>h*H or rem:
        return None
    pre=(q,a,d,Q,S,u,T,H,W,N)
    if T%q:
        return (*pre,"augmentation")
    M=H//Q
    if M==0:
        return (*pre,"row-constant")
    B=Z-T
    Kmin=max(0,ceil(N,M),ceil(Q*Q*N-B,Q),ceil(T-q*m*min(Q-1,H),Q))
    Kmax=min(T//Q,q*M*m,B//(Q*(Q-1)))
    possible=False
    for r in roots(q,N):
        for K in range(r+q*max(0,ceil(Kmin-r,q)),Kmax+1,q):
            U,rem=divmod(T-Q*K,q)
            bound=None if rem else energy_bounds(q,m,Q,H,K,U,Z)
            if bound is None:
                continue
            lo=max(N,K,ceil((q-1)*N+min_sq(m,K),q),bound[0])
            hi=min(M*K,(B+Q*K)//(Q*Q),
                   ((q-1)*N+max_sq(K,q*M))//q,bound[1])
            lo+=(K-lo)%2
            if lo<=hi:
                possible=True
                break
        if possible:
            break
    if not possible:
        return (*pre,"row-energy")
    D=(q-1)*N
    if D>MAX_DEFECT:
        return None
    A=W//(q*q)
    T0=T//q
    R=normalizer(A,m,m)
    if R is None:
        return (*pre,"odd-row-norm")
    dev=isqrt((m-1)**2*A)
    lo=max(0,ceil(T0-dev,m))
    hi=min(H,(T0+dev)//m)
    urow=0 if R==1 else T0*pow(m,-1,R)%R
    vals=allowed_defects(q,Q,H,lo,hi,R,urow,D)
    bits=1
    mask=(1<<(D+1))-1
    for t in sorted(vals):
        shift=t
        while shift<=D:
            bits=(bits|(bits<<shift))&mask
            shift*=2
        if (bits>>D)&1:
            return None
    return (*pre,"row-defect" if vals else "no-positive-defect")

def exponent(v,group):
    if group=="cyclic":
        return v
    factors=tuple(map(int,group.split("x")))
    assert prod(factors)==v
    return lcm(*factors)

def find(v,k,l,group,normalized):
    n=k-l
    exp=exponent(v,group)
    for q,e in factor(n):
        if e<2 or exp%(q*q):
            continue
        w=v
        while w%q==0:
            w//=q
        a=2
        while exp%(q**a)==0:
            for d in divisors(w):
                if sc(q,d) is None:
                    continue
                h=q**a*d
                S=normalizer(n,h,h) if normalized else 1
                if S is None or (normalized and S==1):
                    continue
                for b in range(1,e//2+1):
                    c=certificate(v,k,l,q,a,d,q**b,S)
                    if c is not None:
                        return c
            a+=1
    return None

def prior():
    out=prior_joint()
    with JOINT.open(newline="") as f:
        out.update(tuple(int(r[c]) for c in ("v","k","lambda")) for r in csv.DictReader(f))
    assert len(out)==403
    named=set()
    with COMPOSITE.open(newline="") as f:
        for r in csv.DictReader(f):
            if r["scope"]=="named":
                named.add((*tuple(int(r[c]) for c in ("v","k","lambda")),r["group"]))
    return out,named

def load():
    before,named=prior()
    out={}
    with CERT.open(newline="") as f:
        for r in csv.DictReader(f):
            v,k,l=key=tuple(int(r[c]) for c in ("v","k","lambda"))
            g=r["group"]
            assert key not in before and (*key,g) not in named and (*key,g) not in out
            fields=tuple(int(r[c]) for c in FIELDS)+(r["reason"],)
            q,a,d,Q,S=fields[:5]
            assert exponent(v,g)%(q**a)==0
            assert certificate(v,k,l,q,a,d,Q,S)==fields
            assert r["mode"]==("power" if S==1 else "normalized")
            out[(*key,g)]=(r["mode"],fields)
    assert len(out)==18 and sum(r[3]=="cyclic" for r in out)==13
    print("PASS 18 exponent-specific prime-power certificates")
    return out

def scan(path,typ,records):
    raw=Path(path).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==SOURCE[typ]
    before,named=prior()
    out={}
    n=0
    with Path(path).open(newline="") as f:
        for r in csv.DictReader(f):
            if r["status"]!="undecided":
                continue
            n+=1
            v,k,l=key=tuple(int(r[c]) for c in ("v","k","lambda"))
            g=r.get("group","cyclic")
            if key in before or (*key,g) in named:
                continue
            x=find(v,k,l,g,False)
            mode="power"
            if x is None:
                x=find(v,k,l,g,True)
                mode="normalized"
            if x is not None:
                out[(*key,g)]=(mode,x)
    assert n==(22359 if typ=="cyclic" else 1032)
    want={r:x for r,x in records.items() if (r[3]=="cyclic")==(typ=="cyclic")}
    assert out==want,(typ,len(out),len(want))
    print("PASS pinned cyclic prime-power census",typ,len(out))

def primitive_trace_control():
    # Verify the prime-power Ramanujan-sum trace identity exactly on arbitrary arrays.
    from itertools import product
    count=0
    for q,a in ((2,2),(2,3),(3,2)):
        h=q**a
        stride=h//q
        for t in product(range(2),repeat=h):
            # Sum_{s primitive} zeta^(s*x) is phi(h) at 0,
            # -stride at nonzero multiples of stride, zero elsewhere.
            trace=sum(t[i]*t[j]*(h-stride if i==j else -stride if (i-j)%stride==0 else 0)
                      for i in range(h) for j in range(h))
            P=sum(x*x for x in t)
            Ks=[sum(t[r+i*stride] for i in range(q)) for r in range(stride)]
            assert trace==stride*(q*P-sum(K*K for K in Ks))
            count+=1
    print("PASS exact prime-power trace controls",count)

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--cyclic",type=Path)
    ap.add_argument("--abelian",type=Path)
    args=ap.parse_args()
    records=load()
    primitive_trace_control()
    for typ in ("cyclic","abelian"):
        p=getattr(args,typ)
        if p:
            scan(p,typ,records)
