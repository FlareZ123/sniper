#!/usr/bin/env python3
"""Compile/replay a rational Bernstein certificate for a central bridge cell.

For n>=3, 1<=r<=n-2 and rational K>0, proves
  binom(n,r)*q^(r*(n-1)/n)*(1-q)^((n-r)*(n-1)/n)
     <= K*(1-q^(n-1))  for every 0<=q<=1.

Only rational/integer arithmetic; no success inferred from finite sampling.
"""
from fractions import Fraction as Q
from math import comb
from collections import Counter
import argparse, json

def polymul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def certificate_polynomial(n,r,K):
    assert n>=3 and 1<=r<=n-2 and K>0
    u,v=K.numerator,K.denominator
    a=r*(n-1);b=(n-r)*(n-1)-n
    assert a>=0 and b>=0
    p=[1]
    for _ in range(n):p=polymul(p,[1]*(n-1))
    p=[c*u**n for c in p]
    z=(v*comb(n,r))**n
    for j in range(b+1): p[a+j]-=z*comb(b,j)*(-1)**j
    assert len(p)==n*(n-2)+1
    return p

def bernstein(power):
    d=len(power)-1
    return [sum((Q(power[i]*comb(k,i),comb(d,i)) for i in range(k+1)),Q(0))
            for k in range(d+1)]

def halves(b):
    left=[b[0]];right=[b[-1]]
    while len(b)>1:
        b=[(a+c)/2 for a,c in zip(b,b[1:])]
        left.append(b[0]);right.append(b[-1])
    return left,right[::-1]

def compile_certificate(n,r,K,max_depth=20):
    leaves=[]
    def rec(b,path):
        if min(b)>=0:
            leaves.append(path)
            return
        if len(path)>=max_depth:
            raise RuntimeError("No certificate at permitted subdivision depth")
        l,rr=halves(b)
        rec(l,path+"0");rec(rr,path+"1")
    rec(bernstein(certificate_polynomial(n,r,K)),"")
    return {"n":n,"r":r,"K":[K.numerator,K.denominator],
            "basis":"Bernstein after dividing (1-q)^n",
            "degree":n*(n-2),"dyadic_leaf_paths":leaves}

def verify(cert):
    n,r=cert["n"],cert["r"];K=Q(*cert["K"])
    assert cert["degree"]==n*(n-2)
    paths=cert["dyadic_leaf_paths"]
    assert len(paths)==len(set(paths))
    for p in paths:assert set(p)<=set("01")
    assert sum((Q(1,2**len(p)) for p in paths),Q(0))==1
    assert not any(a!=b and b.startswith(a) for a in paths for b in paths)
    cache={"":bernstein(certificate_polynomial(n,r,K))}
    minima=[]
    for path in sorted(paths,key=len):
        for k in range(len(path)):
            pref=path[:k]
            if pref+"0" not in cache:
                a,b=halves(cache[pref]);cache[pref+"0"]=a;cache[pref+"1"]=b
        assert min(cache[path])>=0, "negative Bernstein coefficient"
        minima.append(min(cache[path]))
    return {"status":"PASS","n":n,"r":r,"K":str(K),
            "leaves":len(paths),"max_depth":max(map(len,paths)),
            "strict":all(m>0 for m in minima),"floating_point_used":False}

def main():
    p=argparse.ArgumentParser();p.add_argument("--n",type=int,default=8)
    p.add_argument("--r",type=int,default=3);p.add_argument("--K",default="11/20")
    p.add_argument("--output");p.add_argument("--verify");a=p.parse_args()
    if a.verify:
        with open(a.verify) as f:c=json.load(f)
    else:
        c=compile_certificate(a.n,a.r,Q(a.K))
        if a.output:
            with open(a.output,"w") as f:json.dump(c,f,indent=2);f.write("\n")
    print(json.dumps(verify(c),indent=2))

if __name__=="__main__":main()
