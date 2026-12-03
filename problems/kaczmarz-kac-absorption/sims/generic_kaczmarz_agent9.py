#!/usr/bin/env python3
"""Budgeted modular simulation of generic Kaczmarz projection walk.
The mathematical error bound assumes independent uniform random draws.
Seeded mode is reproducible diagnostic; system mode uses OS randomness.
"""
import argparse
from collections import Counter
from fractions import Fraction
from itertools import combinations
from random import Random, SystemRandom
import json

P_MIN = 2**57
P_MAX = 2**64
# Published deterministic strong pseudoprime test bases for n < 2**64.
BASES = (2, 325, 9375, 28178, 450775, 9780504, 1795265022)

def prime64(n):
    if n < 2:
        return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0:
            return n == p
    d, s = n-1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for a in BASES:
        a %= n
        if not a:
            continue
        x = pow(a,d,n)
        if x == 1 or x == n-1:
            continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1:
                break
        else:
            return False
    return True

def random_prime(rng):
    # Uniform over primes in [2**57, 2**64), by rejection.
    while True:
        p = 2*rng.randrange(P_MIN//2,P_MAX//2)+1
        if prime64(p):
            return p

def dot(x,y,p):
    return sum(a*b for a,b in zip(x,y)) % p

def parallel(x,y,p):
    # x is nonzero. A single pivot suffices for all minors.
    i = next(i for i,v in enumerate(x) if v)
    return all((x[i]*v-y[i]*u)%p == 0 for u,v in zip(x,y))

def classify(x,y,p):
    # 0 parallel, 1 perpendicular, 2 active.
    if parallel(x,y,p):
        return 0
    return 1 if dot(x,y,p)==0 else 2

def terminal_parts(m,status):
    groups=[]
    for i in range(m):
        for g in groups:
            if status[min(i,g[0]),max(i,g[0])] == 0:
                g.append(i)
                break
        else:
            groups.append([i])
    return tuple(sorted(map(len,groups),reverse=True))

def compress(m,a,d,status):
    # Collapse each parallel class to its lowest-degree representative.
    remaining=set(range(m))
    while remaining:
        i=min(remaining)
        group=[j for j in remaining if j==i or status[min(i,j),max(i,j)]==0]
        k=min(group,key=lambda j:(d[j],j))
        for j in group:
            a[j],d[j]=a[k],d[k]
        remaining.difference_update(group)

def cross(x,y,p):
    return [(x[1]*y[2]-x[2]*y[1])%p,
            (x[2]*y[0]-x[0]*y[2])%p,
            (x[0]*y[1]-x[1]*y[0])%p]

def trial(m,r,budget,rng):
    pairs=list(combinations(range(m),2))
    cost=r+m+4*len(pairs)
    if cost > budget:
        return None,0,cost
    p=random_prime(rng)
    a=[[rng.randrange(p) for _ in range(r)] for _ in range(m)]
    if any(not any(x) for x in a):
        return None,0,cost
    d=[1]*m
    status={(i,j):classify(a[i],a[j],p) for i,j in pairs}
    compress(m,a,d,status)
    active_steps=0
    def get(i,j):
        return 0 if i==j else status[min(i,j),max(i,j)]
    def set_pair(i,j,v):
        status[min(i,j),max(i,j)]=v
    while True:
        active=[(i,j) for i,j in pairs if status[i,j]==2]
        if not active:
            parts=terminal_parts(m,status)
            if len(parts)!=r:
                return None,active_steps,cost
            return parts,active_steps,cost
        i,j=active[rng.randrange(len(active))]
        if rng.randrange(2):
            i,j=j,i
        newd=d[j]+2*d[i]
        mode,k,l='projection',None,None
        if r==3:
            common=[k for k in range(m) if get(i,k)==get(j,k)==1]
            copies=[l for k in common for l in range(m) if get(i,l)==get(k,l)==1]
            if copies:
                mode='copy';l=min(copies,key=lambda l:(d[l],l));newd=d[l]
            elif common:
                k=min(common,key=lambda k:(d[k],k))
                if d[i]+d[k] < newd:
                    mode='cross';newd=d[i]+d[k]
        if mode=='copy':
            # Cached relations determine the new line exactly.
            if cost+1>budget:
                return None,active_steps,cost
            cost+=1
            new_status=[(k,get(l,k)) for k in range(m) if k!=j]
            a[j],d[j]=a[l],d[l]
            for k,v in new_status:set_pair(j,k,v)
        else:
            # One nonzero-coordinate witness, two tests per incident pair.
            increment=newd+2*sum(newd+d[k] for k in range(m) if k!=j)
            if cost+increment>budget:
                return None,active_steps,cost
            cost+=increment
            x,y=a[i],a[j]
            if mode=='cross':
                z=cross(x,a[k],p)
            else:
                q,c=dot(x,x,p),dot(x,y,p)
                z=[(q*v-c*u)%p for u,v in zip(x,y)]
            if not any(z):
                return None,active_steps,cost
            a[j]=z
            d[j]=newd
            for k in range(m):
                if k!=j:
                    set_pair(k,j,classify(a[min(k,j)],a[max(k,j)],p))
        compress(m,a,d,status)
        active_steps+=1

def coupling_bound(r,budget):
    # pi(2**64) >= 2**58-2 from the central binomial coefficient.
    # Therefore >= 2**57-2 eligible primes, and log2(p)>=57.
    log_upper=(2*r-1).bit_length() # ceil(log2(2r))
    return Fraction(budget,P_MIN)+Fraction(budget*log_upper,57*(P_MIN-2))

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--m',type=int,default=5)
    ap.add_argument('--rank',type=int,default=3)
    ap.add_argument('--budget',type=int,default=2**48)
    ap.add_argument('--trials',type=int,default=10000)
    ap.add_argument('--seed',type=int,default=None)
    args=ap.parse_args()
    if not 2 <= args.rank <= args.m or args.trials<1 or args.budget<1:
        ap.error('require 2 <= rank <= m, positive trials and budget')
    rng=SystemRandom() if args.seed is None else Random(args.seed)
    counts=Counter(); steps=Counter(); total_cost=0
    for _ in range(args.trials):
        parts,k,c=trial(args.m,args.rank,args.budget,rng)
        counts['undecided' if parts is None else ','.join(map(str,parts))]+=1
        steps['undecided' if parts is None else 'completed']+=k
        total_cost+=c
    err=coupling_bound(args.rank,args.budget)
    print(json.dumps({'m':args.m,'rank':args.rank,'budget':args.budget,'trials':args.trials,'seed':args.seed,'rng':'SystemRandom' if args.seed is None else 'Random(seed)','counts':dict(sorted(counts.items())),'total_active_steps':dict(steps),'total_cost':total_cost,'coupling_bound_fraction':str(err),'coupling_bound':float(err)},sort_keys=True))

if __name__=='__main__':
    main()
