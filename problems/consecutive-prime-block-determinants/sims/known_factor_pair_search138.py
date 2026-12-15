#!/usr/bin/env python3
"""Targeted known Mersenne-factor mutual-pair search, not an exhaustive prime census.

Sources: Will Edgington's mers.sourceforge.io/mersenne.html and mersfmt.txt.
The input archive/files are data only. Every included factor/order is checked
exactly for p < 2**64. Width filtering is deliberately heuristic; a hit in a
literal source block is certified by exact primecount ranks and modular tests.
"""
import argparse
import bz2
from collections import defaultdict
from functools import lru_cache
import hashlib
import itertools
import json
import math
from pathlib import Path
import re
import subprocess
import zipfile

BASES=(2,325,9375,28178,450775,9780504,1795265022)
def prime64(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n%p == 0: return n == p
    if n >= 1<<64: raise ValueError("outside deterministic MR domain")
    d=n-1; s=0
    while d%2==0: d//=2; s+=1
    for b in BASES:
        if b%n==0: continue
        x=pow(b,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1: break
        else: return False
    return True

@lru_cache(maxsize=500000)
def factors(n):
    out=[]
    k=2
    while k*k<=n:
        if n%k==0:
            out.append(k)
            while n%k==0: n//=k
        k=3 if k==2 else k+2
    if n>1: out.append(n)
    return tuple(out)

def effective(p,e):
    if not prime64(p) or pow(2,e,p)!=1: return None
    d=math.gcd(e,p-1)
    assert pow(2,d,p)==1
    for f in factors(d):
        while d%f==0 and pow(2,d//f,p)==1: d//=f
    return math.lcm(2,d)

def phi2(e):
    # Exact Mobius product, with nonprimitive prime factors permitted;
    # every recovered small residual is independently order-checked.
    fs=factors(e); num=den=1
    for mask in range(1<<len(fs)):
        d=1
        for i,p in enumerate(fs):
            if (mask>>i)&1: d*=p
        z=(1<<(e//d))-1
        if mask.bit_count()%2: den*=z
        else: num*=z
    q,r=divmod(num,den)
    assert r==0
    return q

def source_block(rank):
    assert rank>=3
    return (1+math.isqrt(1+8*rank))//2

def pi_exact(p, extra=()):
    return int(subprocess.check_output(["primecount",str(p),*extra],text=True,timeout=300).strip().replace(",",""))

def nth_exact(k):
    return int(subprocess.check_output(["primecount",str(k),"--nth-prime"],text=True,timeout=300).strip().replace(",",""))

def selftest():
    assert all(prime64(p) for p in (2,3,5,309583,311347,36005625697))
    assert all(not prime64(p) for p in (1,9,341,561,3215031751))
    assert effective(309583,882)==effective(311347,882)==882
    assert [source_block(r) for r in range(3,10)]==[3,3,3,4,4,4,4]
    assert phi2(1)==1 and phi2(6)==3 and phi2(12)==13 and phi2(15)==151
    print("known shifted-pair and rank selftests PASS",flush=True)

C_RE=re.compile(r"^M\(\s*(\d+)\s*\)C:\s*(\d+)")
D_RE=re.compile(r"^M\(\s*(\d+)\s*\)[DSd](?:\s|:|$)")
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("inputs",nargs="*",type=Path)
    ap.add_argument("--max-p",type=int,default=10**16)
    ap.add_argument("--min-p",type=int,default=100000)
    ap.add_argument("--recover-e",type=int,default=10000)
    ap.add_argument("--rank-limit",type=int,default=100)
    ap.add_argument("--output",type=Path,default=Path("factor-pair-candidates.json"))
    args=ap.parse_args()
    selftest()
    by_e=defaultdict(set); completed=set(); records=0
    def add(e,p):
        nonlocal records
        records+=1
        # Keep small factors for recovery too; large factors prevent recovery
        # only when they genuinely exceed our target prime range.
        if e<=args.recover_e or args.min_p<=p<=args.max_p:
            by_e[e].add(p)
    def parse_text(lines):
        for line in lines:
            m=C_RE.match(line)
            if m:
                e=int(m.group(1)); digits=m.group(2)
                # Handle arbitrarily large integer strings without changing
                # Python's global safety limit. Such a factor is irrelevant
                # to the target size; mark the exponent as unrecoverable.
                if len(digits)>4300:
                    completed.discard(e)
                    continue
                add(e,int(digits))
            else:
                m=D_RE.match(line)
                if m: completed.add(int(m.group(1)))
    for path in args.inputs:
        if not path.exists(): continue
        digest=hashlib.sha256(path.read_bytes()).hexdigest()
        print("INPUT",path.name,path.stat().st_size,digest,flush=True)
        if path.suffix==".zip":
            with zipfile.ZipFile(path) as z:
                for n in z.namelist():
                    if n.lower().endswith(("lowm.txt","factoredm.txt")):
                        print("MEMBER",n,flush=True)
                        with z.open(n) as f: parse_text(l.decode("ascii",errors="ignore") for l in f)
        elif path.suffix==".bz2":
            e=None
            with bz2.open(path,"rt",encoding="ascii",errors="ignore") as f:
                for line in f:
                    if "," not in line: continue
                    a,b=line.strip().split(",",1)
                    if a:
                        if not a.isdigit(): continue
                        e=int(a)
                    if e is None or not b.isdigit() or len(b)>40: continue
                    p=2*e*int(b)+1
                    if p<=args.max_p: add(e,p)
        else:
            with path.open(encoding="ascii",errors="ignore") as f: parse_text(f)
    recovered=0
    for e in sorted(completed):
        if not 1<=e<=args.recover_e: continue
        residual=phi2(e)
        for p in by_e[e]:
            if p<=1: continue
            while residual%p==0: residual//=p
        # Only the small largest prime itself is required; any unknown
        # composite residual is not asserted factored or exhaustive.
        if args.min_p<=residual<=args.max_p and prime64(residual):
            if residual not in by_e[e]: by_e[e].add(residual); recovered+=1
    known={}
    rejected=0
    for e,ps in by_e.items():
        for p in ps:
            if not args.min_p<=p<=args.max_p: continue
            h=effective(p,e)
            if h is None: rejected+=1; continue
            if p in known: assert known[p]==h
            known[p]=h
    print("RECORDS",records,"RECOVERED",recovered,"UNIQUE_PRIMES",len(known),"REJECTED",rejected,flush=True)
    # A heuristic 4*sqrt(p log p) filter is broader than typical triangular
    # widths, but does NOT certify completeness of all possible literal hits.
    ps=sorted(p for p,h in known.items() if h<=4*math.sqrt(p*math.log(p)))
    pairs=[]
    for i,p in enumerate(ps):
        h=known[p]; bound=4*math.sqrt(p*math.log(p))
        for j in range(i+1,len(ps)):
            q=ps[j]; gap=q-p
            if gap>bound: break
            k=known[q]
            if gap%h==gap%k==0:
                pairs.append(dict(p=p,q=q,h=h,k=k,gap=gap,relative=gap/bound,equal=h==k))
    print("ELIGIBLE",len(ps),"MUTUAL_PAIRS",len(pairs),flush=True)
    pairs.sort(key=lambda t:(not t["equal"],t["relative"],t["p"]))
    args.output.write_text(json.dumps(pairs,indent=2))
    hits=[]
    for v in pairs[:args.rank_limit]:
        p,q,h,k=(v[key] for key in ("p","q","h","k"))
        rp,rq=pi_exact(p),pi_exact(q)
        n=source_block(rp)
        same=n==source_block(rq)
        v.update(rank_p=rp,rank_q=rq,block_p=n,block_q=source_block(rq),same_block=same)
        print("PAIR",json.dumps(v,sort_keys=True),flush=True)
        if not same: continue
        if n<=55641:
            print("WARNING hit inside previous claimed acyclic range",flush=True)
        if h==k:
            # All odd row primes have the same divisibility condition in
            # these two columns, so determinant is exactly zero.
            v["identical_columns"]=True; hits.append(v)
        else:
            lo=nth_exact(n*(n-1)//2)
            hi=nth_exact(n*(n+1)//2-1)
            assert lo<=p<q<=hi
            first=None
            for mod,other in ((h,k),(k,h)):
                for z in range(1+((lo-1+mod-1)//mod)*mod,hi+1,mod):
                    if (z-1)%other and prime64(z):
                        first=z; break
                if first: break
            v.update(first_distinguishing_row=first,block_lo=lo,block_hi=hi)
            if first is None: v["identical_columns"]=True; hits.append(v)
        print("SAME_BLOCK",json.dumps(v,sort_keys=True),flush=True)
        args.output.write_text(json.dumps(pairs,indent=2))
    args.output.write_text(json.dumps(pairs,indent=2))
    print("CERTIFIED_IDENTICAL_COLUMN_HITS",json.dumps(hits,sort_keys=True),flush=True)

if __name__=="__main__": main()
