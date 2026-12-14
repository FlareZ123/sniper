#!/usr/bin/env python3
"""Necessary-condition sieve only: surviving branches are not constructions."""
import json, math
from functools import lru_cache
from pathlib import Path

@lru_cache(None)
def factors(n):
    out=[]
    q=2
    while q*q<=n:
        if n%q==0:
            e=0
            while n%q==0:
                n//=q; e+=1
            out.append((q,e))
        q+=1
    if n>1: out.append((n,1))
    return tuple(out)

@lru_cache(None)
def divisors(n):
    out=[]
    for q in range(1,math.isqrt(n)+1):
        if n%q==0:
            out.append(q)
            if q*q!=n: out.append(n//q)
    return tuple(sorted(out))

@lru_cache(None)
def vf(n,q):
    out=0
    while n:
        n//=q; out+=n
    return out

def divides_factorials(n, parts):
    return all(e<=sum(mult*vf(size,q) for size,mult in parts) for q,e in factors(n))

def choose(n,k):
    return math.comb(n,k) if 0<=k<=n else 0

def least_prime(n):
    return factors(n)[0][0]

def candidates(d, use_saturation_cliques=False):
    p=least_prime(d); C=p*(p+1)
    records=[]
    for kap in range(2,C):
      for k in divisors(d):
        if not 2<=k<=kap: continue
        t=d//k
        for b in range(1,kap+1):
          r=d-b
          if kap*t%b: continue
          a=kap*t//b
          if a<r+1 or a*r%2: continue
          for mu in divisors(math.gcd(a,t)):
            N=a//mu
            # N=1 would give d<=p(p+2)<p^3 in this domain.
            if N<2 or N>choose(kap,b): continue
            # Boundary-incidence flag orbit of size N*b.
            if not divides_factorials(N*b,((kap,1),)): continue
            # Connected edge-transitive atom => invariant label fibers independent.
            z=a-1-r-(mu-1)
            if z<0: continue
            for c in range(min(b-1,b*(t-1)//r)+1):
              R=b*(t-1)-r*c-b*(mu-1)
              if not 0<=R<=(b-1)*z: continue
              label_cap=min(N-1,choose(b,c)*choose(kap-b,b-c))
              if r>mu*label_cap: continue
              if c==1 and R==0 and N*choose(b,2)>choose(kap,2): continue
              if use_saturation_cliques and c==0 and b>=3 and R==(b-1)*z:
                s=t//mu
                numerator=b*(s-1)
                if numerator%(b-1): continue
                D=1+numerator//(b-1)
                if N%D: continue
                if D*b%s: continue
                V=D*b//s
                if D>choose(V,b): continue
              for eps in (1,2):
                if r%eps: continue
                m=r//eps
                if not divides_factorials(m,((mu,N),(b,1),(kap-b,1))): continue
                ells=[ell for ell in divisors(m)
                      if ell<=label_cap and m//ell<=mu
                      and divides_factorials(ell,((b,1),(kap-b,1)))]
                if not ells: continue
                records.append(dict(kappa=kap,k=k,t=t,b=b,a=a,r=r,mu=mu,N=N,
                                    overlap=c,epsilon=eps,ells=ells))
    return records

def run(use_saturation_cliques=False):
    found=[]
    for d in range(9,1001,2):
        p=least_prime(d)
        if p<5 or d==p: continue
        T=d//p
        if len(factors(T))==1 and factors(T)[0][1]==1: continue
        C=p*(p+1)
        if T<p+2: continue
        records=candidates(d,use_saturation_cliques)
        found.append(dict(d=d,p=p,T=T,C=C,excluded_all=not records,
                          surviving_branches=len(records),
                          surviving_kappas=sorted({x["kappa"] for x in records}),
                          branches=records))
    suffix="with_cliques" if use_saturation_cliques else "basic"
    path=Path(__file__).with_name("composite-cofactor-frontier91"+("-cliques" if use_saturation_cliques else "")+".json")
    path.write_text(json.dumps([{k:v for k,v in item.items() if k != "branches"} for item in found],indent=2)+"\n")
    print(json.dumps({"mode":suffix,"degrees":len(found),
                      "exact_candidates":[{k:x[k] for k in ("d","p","T","C")} for x in found if x["excluded_all"]],
                      "residuals":[{"d":x["d"],"branches":x["surviving_branches"],"kappas":x["surviving_kappas"]} for x in found if not x["excluded_all"]]},indent=2))
if __name__=="__main__":
    import sys
    run("--cliques" in sys.argv)
