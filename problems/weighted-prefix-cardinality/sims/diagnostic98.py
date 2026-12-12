#!/usr/bin/env python3
"""Independent exact inventory census and random UD diagnostics."""
from joint_opt98 import *
from itertools import product,combinations
from collections import defaultdict, Counter
from fractions import Fraction
import random,time

def brute_all(K):
    # Independently enumerate all prefix-tree rank histories: every choice of
    # individual rank multiplicities, without using dyadic splitting.
    best={}
    def visit(k,st,W,cost):
        if k>K:
            mc=marker_cost(st)
            if mc is not None:
                val=cost+mc
                if W not in best or val<best[W]:best[W]=val
            return
        avail=expand(st,1)
        for x in product(*(range(v+1) for v in avail)):
            free=tuple(a-b for a,b in zip(avail,x))
            if any(free): visit(k+1,free,W+(mass(x),),cost+sum(x))
    visit(1,(1,),(),0)
    return best

def tests():
    for K in range(1,5):
        data=brute_all(K)
        for W,want in data.items():
            r=solve(W)
            assert r.exhausted and r.cost==want,(K,W,want,r)
            assert check_witness(W,r)
            q=solve(W,budget=want-1)
            assert q.exhausted and q.cost is None,(K,W,want,q)
        print('independent all-histories K=',K,'profiles=',len(data),flush=True)
    # Include infeasible profiles and zero residual.
    for K in range(1,4):
        data=brute_all(K)
        count=0
        for W in product(*(range(3**k+1) for k in range(1,K+1))):
            r=solve(W)
            assert r.exhausted and r.cost==data.get(W),(K,W,data.get(W),r)
            count+=1
        print('all integer targets K=',K,'profiles=',count,flush=True)


def random_search(seed=9804203,trials=3000,K=12,n=14):
    rng=random.Random(seed)
    pool=[''.join(w) for k in range(1,K+1) for w in product('ab',repeat=k) if 'b' in w]
    cache={};ratios=Counter();maxr=Fraction(0);maxcase=None;aborted=0;worstnodes=0
    for t in range(trials):
        # Sample near-axis as well as unconstrained words; build hereditary UD.
        C=[]
        target=rng.randint(1,n)
        for a in range(target*4+10):
            if len(C)>=target:break
            k=rng.randint(1,K)
            if t%3==0:
                b=rng.randint(1,min(3,k));w=['a']*k
                for j in rng.sample(range(k),b):w[j]='b'
                w=''.join(w)
            elif t%3==1:
                w=rng.choice(pool)
            else:
                # biased short/long mixtures and spine words
                b=rng.randint(1,k);w=''.join(rng.sample('a'* (k-b)+'b'*b,k))
            if w not in C and ud(C+[w]):C.append(w)
        if not C:continue
        W=profile(C);r=cache.get(W)
        if r is None:
            # Detect any candidate larger than twice the source size; then
            # optimize exactly up to a higher bound. No claim from aborts.
            r=solve(W,budget=max(40,4*(len(C)+1)),node_limit=100000)
            if r.exhausted and r.cost is not None:cache[W]=r
        if not r.exhausted or r.cost is None:
            aborted+=1;continue
        assert check_witness(W,r)
        worstnodes=max(worstnodes,r.nodes)
        rho=Fraction(r.cost,len(C)+1);ratios[rho]+=1
        if rho>maxr:
            maxr=rho;maxcase=(C,r)
            print('record',rho,'C',C,'result',r,flush=True)
    print('random',seed,trials,'cached',len(cache),'noncertified',aborted,'max',maxr,'nodes',worstnodes,'ratios',sorted(ratios.items()),flush=True)
    return maxcase

if __name__=='__main__':
    tests()
    random_search()
