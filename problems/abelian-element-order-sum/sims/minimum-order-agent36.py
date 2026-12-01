#!/usr/bin/env python3
"""Exhaustive search for equal-order equal-element-order-sum nonisomorphic abelian groups.
Only powerful orders need scanning: remove every prime-to-first-power Sylow group.
All arithmetic exact, no smoothness filter, no probabilistic pruning.
"""
from functools import lru_cache
from math import isqrt
import argparse, json, time

@lru_cache(None)
def partitions(n, maximum):
    if n == 0:
        return ((),)
    return tuple((j,) + tail for j in range(min(n,maximum),0,-1)
                 for tail in partitions(n-j,j))

@lru_cache(None)
def local_values(p,e):
    powers=[1]
    for _ in range(2*e): powers.append(powers[-1]*p)
    out=[]
    for lam in partitions(e,e):
        h=lam[0]
        v=powers[e+h]-(p-1)*sum(powers[j+sum(min(j,l) for l in lam)] for j in range(h))
        z=1; last=1
        for j in range(1,h+1):
            cur=powers[sum(min(j,l) for l in lam)]
            z+=powers[j]*(cur-last);last=cur
        assert z==v
        out.append(v)
    assert len(set(out))==len(out)
    return tuple(out)

def prime_sieve(n):
    flags=bytearray(b'\x01')*(n+1)
    flags[0:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if flags[p]: flags[p*p:n+1:p]=b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if flags[p]]

def search(bound):
    primes=prime_sieve(isqrt(bound)); counts={}; collisions=[]; best=bound+1
    def decode(index, specs):
        parts=[]
        for p,e in reversed(specs):
            ps=partitions(e,e)
            index, i=divmod(index,len(ps)); parts.append([p,list(ps[i])])
        assert index==0
        return list(reversed(parts))
    def visit(order,start,specs,values):
        nonlocal best
        k=len(specs)
        if k:
            record=counts.setdefault(k,[0,0,0,0]);record[0]+=1;record[1]+=len(values)
            seen={}; ncol=0
            for i,v in enumerate(values):
                if v in seen:
                    j=seen[v]
                    record[2]+=1;ncol+=1
                    if order<best:
                        best=order; collisions.clear()
                        print('NEW MIN',best,v,decode(j,specs),decode(i,specs),flush=True)
                    if order==best:
                        collisions.append([order,v,decode(j,specs),decode(i,specs)])
                else: seen[v]=i
            record[3]+=int(ncol>0)
        cap=bound//order
        for idx in range(start,len(primes)):
            p=primes[idx];power=p*p;e=2
            if power>cap:break
            while power<=cap:
                loc=local_values(p,e)
                visit(order*power,idx+1,specs+[(p,e)],[a*b for a in values for b in loc])
                power*=p;e+=1
    t=time.monotonic();visit(1,0,[],[1])
    return dict(bound=bound,counts=counts,min_order=None if best>bound else best,min_collisions=collisions,seconds=round(time.monotonic()-t,3))

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('bound',nargs='?',type=int,default=21069103104);args=parser.parse_args()
    print(json.dumps(search(args.bound),sort_keys=True,indent=2))
