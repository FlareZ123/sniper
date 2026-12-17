#!/usr/bin/env python3
"""Independent exact composite-quotient census; no optional solver."""
import argparse
import csv
import functools
import hashlib
import math
from pathlib import Path
from check_column_residue17 import factor, divisors, sc, moment_rejection, SOURCE, CASES, MARGINAL

HERE=Path(__file__).resolve().parent
CERT=HERE/"composite_residue_certificates_agent17.csv"

@functools.lru_cache(None)
def quotient_exponent(h,group):
    m=1
    for p,f in factor(h):
        exponents=[dict(factor(g)).get(p,0) for g in group]
        assert sum(exponents)>=f
        b=0
        while sum(min(b,a) for a in exponents)<f:
            b+=1
        m*=p**b
    return m

@functools.lru_cache(None)
def normalizer(n,h,m):
    S=1
    for p,e in factor(n):
        if h%p and sc(p,m) is not None:
            if e%2:
                return None
            S*=p**(e//2)
    return S

def certificate(v,k,l,h,m):
    assert h>1 and v%h==0 and h%m==0
    S=normalizer(k-l,h,m)
    assert S is not None,("unexpected Mann obstruction",v,k,l,h,m)
    if S==1:
        return None
    W=(k-l)//(S*S); L=v//h
    assert (k-l)==S*S*W and math.gcd(h,S)==1
    u=(k*pow(h,-1,S))%S
    T=(k-h*u)//S; H=(L-u)//S
    why="capacity" if u>L else moment_rejection(h,W,T,H)
    return (h,m,S,W,L,u,T,H,why) if why is not None else None

@functools.lru_cache(None)
def find(v,k,l,group):
    for h in divisors(v):
        if h==1 or (len(factor(h))==1 and factor(h)[0][1]==1):
            continue
        m=quotient_exponent(h,group) if group else h
        c=certificate(v,k,l,h,m)
        if c:
            return c
    return None

def prior_sets():
    with (HERE/"trace_residue_certificates.csv").open(newline="") as f:
        old={tuple(int(r[c]) for c in ("v","k","l")) for r in csv.DictReader(f)}
    initial={r[:3] for r in CASES+MARGINAL}
    assert len(old)==len(initial)==28 and not old&initial
    return old,initial

def verify_csv():
    old,initial=prior_sets()
    out=[]
    with CERT.open(newline="") as f:
        for r in csv.DictReader(f):
            v,k,l=(int(r[x]) for x in ("v","k","lambda"))
            assert 0<l<k<v and l*(v-1)==k*(k-1)
            key=(v,k,l); scope=r["scope"]; prior=r["prior"]
            assert prior==("A92" if key in old else "A17" if key in initial else "none")
            group=() if r["group"]=="cyclic" else tuple(map(int,r["group"].split("x")))
            assert not group or math.prod(group)==v
            assert scope in ("all","named")
            if scope=="named":
                assert group and find(v,k,l,()) is None
            fields=tuple(int(r[x]) for x in ("h","exponent","S","W","L","u","T","H"))+(r["reason"],)
            h,m,S,W,L,u,T,H,why=fields
            assert h*L==v and h>1 and m== (h if scope=="all" else quotient_exponent(h,group))
            assert S*S*W==k-l and math.gcd(S,h)==1
            # Verify actual self-conjugacy powers, independently of find's extremum choice.
            for p,e in factor(S):
                j=sc(p,m)
                assert j is not None and pow(p,j,m)==(-1)%m and (k-l)%p**(2*e)==0
            assert [x for x in range(S) if (k-h*x)%S==0]==[u]
            assert T*S==k-h*u and H==(L-u)//S
            assert find(v,k,l,() if scope=="all" else group)==fields
            out.append((v,k,l,r["group"],scope,prior,*fields))
    assert len(out)==len({r[:4] for r in out})==382
    from collections import Counter
    counts=Counter(("cyclic" if r[3]=="cyclic" else "abelian",r[4],r[5]) for r in out)
    expected=[[["cyclic","all","none"],217],[["abelian","named","none"],146],[["abelian","all","none"],2],[["abelian","named","A92"],14],[["abelian","named","A17"],3]]
    assert counts=={tuple(k):v for k,v in expected},counts
    assert len({r[:3] for r in out if r[4]=="all" and r[5]=="none"})==219
    print("PASS 382 literal composite certificates",dict(counts))
    return out

def scan(path,typ,records):
    raw=Path(path).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==SOURCE[typ]
    old,initial=prior_sets(); out=[]; nrows=0
    with open(path,newline="") as f:
        for r in csv.DictReader(f):
            if r["status"]!="undecided":
                continue
            nrows+=1
            key=tuple(int(r[x]) for x in ("v","k","lambda"))
            v,k,l=key
            g=r.get("group","cyclic")
            c=find(v,k,l,()); scope="all"
            if c is None and typ=="abelian":
                c=find(v,k,l,tuple(map(int,g.split("x")))); scope="named"
            if c:
                prior="A92" if key in old else "A17" if key in initial else "none"
                out.append((*key,g,scope,prior,*c))
    want=[r for r in records if (r[3]=="cyclic")== (typ=="cyclic")]
    assert out==want,(typ,len(out),len(want))
    assert nrows==(22359 if typ=="cyclic" else 1032)
    print("PASS pinned composite census",typ,len(out),"of",nrows)

def known_controls():
    # McFarland construction: hyperplanes of F_q^3, one per distinct label.
    # q=3 uses C14 labels; q=5 uses elementary abelian C2^5 labels.
    import itertools
    for q,h,elementary in ((3,14,False),(5,32,True)):
        vectors=list(itertools.product(range(q),repeat=3))
        normal=[x for x in vectors if any(x) and next(a for a in x if a)==1]
        assert len(normal)==h-1
        D=[(x,i) for i,a in enumerate(normal) for x in vectors
           if sum(b*c for b,c in zip(x,a))%q==0]
        v=q**3*h; k=len(D); l=k*(k-1)//(v-1)
        assert k*(k-1)==l*(v-1)
        from collections import Counter
        diffs=Counter((tuple((a-b)%q for a,b in zip(x,y)),i^j if elementary else (i-j)%h)
                      for x,i in D for y,j in D)
        assert len(diffs)==v and diffs[((0,0,0),0)]==k
        assert all(c==l for x,c in diffs.items() if x!=((0,0,0),0))
        m=2 if elementary else h
        S=normalizer(k-l,h,m)
        assert S==q*q
        b=Counter(i for x,i in D)
        assert all(b[i]%S==0 for i in range(h))
        assert certificate(v,k,l,h,m) is None
        group=(q,q,q,*( (2,)*5 if elementary else (h,) ))
        assert find(v,k,l,group) is None and find(v,k,l,()) is None
    print("PASS constructed McFarland controls (cyclic and elementary-abelian quotient)")

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--cyclic",type=Path); ap.add_argument("--abelian",type=Path)
    args=ap.parse_args()
    records=verify_csv()
    known_controls()
    for typ in ("cyclic","abelian"):
        p=getattr(args,typ)
        if p:
            scan(p,typ,records)
