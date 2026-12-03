#!/usr/bin/env python3
"""Enumerate all disjoint non-A residue pairs of combined rank <= cutoff.
The smaller half is indexed; the full half is streamed. Requires SymPy.
Outputs exact integer pivot differences in a text format for completion.cpp.
"""
import argparse
import collections
import json
import math
from pathlib import Path
import sympy as sp

K = 7
DEN = 1018710

def frame_a(r):
    return [math.prod(range(r+2-2*j, r+2))//math.factorial(j)
            if 2*j <= r+1 else 0 for j in range(K)]

def frame_d(r):
    f = frame_a(r-1)
    return [sum(f[k]*2**k*math.comb(k,j-k)
                for k in range((j+1)//2, j+1)) for j in range(K)]

def frame_e(r):
    if r == 6: n,g = 72,frame_a(5)
    elif r == 7: n,g = 126,frame_d(6)
    elif r == 8: n,g = 240,frame_e(7)
    else: raise ValueError(r)
    assert all(n*g[j-1] % j == 0 for j in range(1,K))
    return [1]+[n*g[j-1]//j for j in range(1,K)]

def vector(t,r):
    f = {'A':frame_a,'D':frame_d,'E':frame_e}[t](r)
    c = [r]
    for j in range(1,K):
        c.append(j*f[j]-sum(c[i]*f[j-i] for i in range(1,j)))
    return c

def count_multisets(types, cutoff):
    dp=[1]+[0]*cutoff
    for _,r in types:
        for b in range(r,cutoff+1): dp[b]+=dp[b-r]
    return sum(dp)

def generate(cutoff, rank_bound, path):
    assert cutoff <= rank_bound*2 and rank_bound >= 7
    P=sp.Matrix([vector('A',r) for r in range(1,K+1)])
    inv=P.inv()
    # Verify the exact integer Lagrange formula on the entire bounded A range.
    for r in range(K+1,rank_bound+1):
        row=[(-1)**(K-i)*math.comb(r,i)*math.comb(r-i-1,K-i)
             for i in range(1,K+1)]
        assert sp.Matrix([row])*P == sp.Matrix([vector('A',r)])
    types=sorted([('D',r) for r in range(4,min(cutoff,rank_bound)+1)]
                 +[('E',r) for r in (6,7,8) if r<=min(cutoff,rank_bound)],
                 key=lambda t:(t[1],t[0]))
    raw=[list(sp.Matrix([vector(t,r)])*inv*DEN) for t,r in types]
    assert all(x.q==1 for col in raw for x in col)
    cols=[tuple(map(int,col)) for col in raw]
    residues=[tuple(x%DEN for x in c) for c in cols]
    half=cutoff//2
    pool=collections.defaultdict(list)
    count=0
    def enum(limit,visit):
        nonlocal count
        count=0
        def rec(i,r,q,L,mask):
            nonlocal count
            count+=1
            visit(r,q,L,mask)
            for j in range(i,len(types)):
                rr=r+types[j][1]
                if rr>limit:break
                rec(j,rr,tuple((a+b)%DEN for a,b in zip(q,residues[j])),L+(j,),mask|(1<<j))
        rec(0,0,(0,)*K,(),0)
        assert count==count_multisets(types,limit)
    enum(half,lambda r,q,L,m:pool[q].append((r,L,m)))
    print('small indexed',count,'residues',len(pool),flush=True)
    pairs=[]
    def visit(r,q,L,m):
        for s,M,mm in pool.get(q,()):
            if r+s>cutoff or m&mm or (r,L)<=(s,M):continue
            # Each unordered pair is represented exactly once with the larger
            # (rank,multiset) streamed. Smaller rank is at most cutoff/2.
            diff=[sum(cols[j][k] for j in L)-sum(cols[j][k] for j in M) for k in range(K)]
            assert all(x%DEN==0 for x in diff)
            qdiff=[x//DEN for x in diff]
            assert sum((i+1)*x for i,x in enumerate(qdiff))==r-s
            pairs.append({'mass':r+s,'left_rank':r,'right_rank':s,
                          'left':[types[j] for j in L],'right':[types[j] for j in M],
                          'q':qdiff})
    enum(min(cutoff,rank_bound),visit)
    pairs.sort(key=lambda c:(c['mass'],c['left_rank'],c['left'],c['right']))
    print('full streamed',count,'pairs',len(pairs),flush=True)
    print('by mass',dict(sorted(collections.Counter(c['mass'] for c in pairs).items())),flush=True)
    with open(path,'w') as f:
        print(len(pairs),file=f)
        for c in pairs: print(c['left_rank'],c['right_rank'],*c['q'],file=f)
    with open(str(path)+'.json','w') as f:json.dump(pairs,f,indent=2)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('cutoff',type=int);p.add_argument('rank_bound',type=int);p.add_argument('path',type=Path);args=p.parse_args()
    generate(args.cutoff,args.rank_bound,args.path)
