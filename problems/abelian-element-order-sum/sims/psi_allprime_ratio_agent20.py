#!/usr/bin/env python3
"""All-prime rank refinement and unbounded local-ratio rigidity census.
Imports the canonical carry schema implementation. Standard library only.
"""
from psi_canonical_ratio_agent20 import (valuation,ceil_log,psi,decode,gaps,schemas,
    materialize,finite_slice,partitions,CASES,EXPECTED)
from collections import Counter,defaultdict
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from math import gcd
import argparse,time

def first_bad(n,d,p):
    """Agent29 rank-inversion prefix test, with explicit proved cutoff."""
    assert n>0 and d>0 and n!=d and gcd(d,p)==1
    k=valuation(abs(n-d),p)
    cap=k*(ceil_log(p,2*(n+d))+k+1)+1
    inv=pow(d,-1,p)
    last=prev=None
    for i in range(cap+1):
        x=n*inv%p;n=(n-d*x)//p
        if x not in (0,1) or (i==0 and x!=1):return i
        if x:
            if last is not None:
                g=i-last
                if prev is not None and g>prev:return i
                prev=g
            last=i
        elif prev is not None and i-last>=prev:return i
    raise AssertionError('quantitative prefix bound violated')

def rank_bounds(p,a,b):
    return first_bad(b,a,p)-1,first_bad(a,b,p)-1

def allschemas(p,a,b):
    assert a>b>0 and gcd(a,b)==1
    if gcd(a*b,p*(p-1))!=1 or (a-b)%(p*(p-1))!=0:return None,[],[]
    k=valuation(a-b,p)
    if k<2:return None,[],[]
    A,B=rank_bounds(p,a,b)
    # One side also has rank <=k-1, so use the union of two possible
    # orientations only if both prefix bounds exceed k-1. Otherwise the
    # better prefix bound applies to all witnesses; a single orientation suffices.
    if A<=B and A<=k-1:orientations=[('A',(A,B))]
    elif B<A and B<=k-1:orientations=[('B',(B,A))]
    else:orientations=[('A',(min(A,k-1),B)),('B',(min(B,k-1),A))]
    term=[];stats=[]
    for o,(K,H) in orientations:
        if min(K,H)<1:continue
        for d in gaps(p,a,b):
            t,st=schemas(p,a,b,o,d,(K,H))
            term.extend((o,x) for x in t);stats.append((o,d,K,H,st))
    return (A,B),term,stats

def test_minimum():
    for p,a,b in CASES:
        ranks,term,stats=allschemas(p,a,b);found=set()
        for o,(w,blocks,h) in term:
            assert all(per==0 for _,_,per,_ in blocks)
            if w==0:found.add(materialize(p,a,b,o,blocks,h,[0]*len(blocks)))
        assert found=={EXPECTED[p]}
        print('minimum',p,ranks,stats,found,flush=True)

def census_job(args):
    p,N=args;t0=time.time();counts=Counter();seen=set();maxcalls=0
    for e in range(2,N+1):
        vals=sorted((psi(h,p),h) for h in partitions(e))
        for i,(A,x) in enumerate(vals):
            for B,y in vals[:i]:
                g=gcd(A,B);a,b=A//g,B//g
                if (a,b) in seen:continue
                seen.add((a,b));counts['ratios']+=1
                ranks,term,stats=allschemas(p,a,b)
                assert ranks is not None
                for o,d,K,H,st in stats:
                    counts['calls']+=st[1];counts['orbitcycles']+=st[3];maxcalls=max(maxcalls,st[1])
                found=set();termcyc=[]
                for o,(w,blocks,h) in term:
                    if any(per for _,_,per,_ in blocks):termcyc.append((o,w,blocks,h))
                    elif w==0:found.add(materialize(p,a,b,o,blocks,h,[0]*len(blocks)))
                if termcyc:
                    counts['terminal_cycles']+=1
                    print('CYCLE',p,e,a,b,x,y,termcyc[:3],flush=True)
                elif len(found)!=1 or (x,y) not in found:
                    print('MULTIPLE OR MISSING',p,e,a,b,x,y,found,flush=True)
                    counts['multiple_or_missing']+=1
                else:counts['unique']+=1
        print('PROGRESS',p,e,dict(counts),'maxcalls',maxcalls,'seconds',round(time.time()-t0,2),flush=True)
    return p,dict(counts),maxcalls

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--census',type=int,default=0);args=ap.parse_args()
    test_minimum()
    if args.census:
        with ProcessPoolExecutor(max_workers=4) as E:
            print('TOTAL',list(E.map(census_job,[(p,args.census) for p in (2,3,5,7)])),flush=True)
