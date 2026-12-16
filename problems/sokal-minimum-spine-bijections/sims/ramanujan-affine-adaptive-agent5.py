#!/usr/bin/env python3
"""Exact signed-vertex adaptive partition and symmetric low-cut replay."""
import argparse,collections,subprocess,re,sys
from itertools import combinations
from functools import lru_cache
from math import factorial

def mul(p,q):
    c=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): c[i+j]+=a*b
    return c
@lru_cache(None)
def H(t):
    p=[1]
    for k in range(1,t+1): p=mul(p,[k,1])
    return p
@lru_cache(None)
def holds(t,ds,signs):
    # All vertex polynomials, scaled by the product of all denominators.
    den=1;p=[[1]]
    for d,s in zip(ds,signs):
        den*=d
        p=[mul(a,[d,s]) for a in p]+[[c*d for c in a] for a in p]
    h=H(t);f=factorial(t)
    return all(all(c*f<=den*(h[k] if k<len(h) else 0)
                   for k,c in enumerate(a)) for a in p)

def pass_tail(r,Q,L):
    l=len(L)
    for j in range(l,r):
        u=max(Q+j-l,Q+1)
        ds=tuple(max(abs(j-i),u-L[i]) if i<l else abs(j-i)
                 for i in range(r) if i!=j)
        signs=tuple(-1 if i<j else 1 for i in range(r) if i!=j)
        if not holds(Q,ds,signs): return False
    return True

def leaves(r,start=1):
    out=[]
    todo=[(start,tuple(L)) for l in range(min(r,start)+1)
          for L in combinations(range(start),l)]
    while todo:
        Q,L=todo.pop()
        if pass_tail(r,Q,L): out.append((Q,L))
        else:
            todo.append((Q+1,L))
            if len(L)<r: todo.append((Q+1,L+(Q,)))
    return sorted(out)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('rank',type=int)
    p.add_argument('--exe',default='/tmp/affine_sym_cert')
    p.add_argument('--start',type=int,default=0)
    p.add_argument('--stride',type=int,default=1)
    p.add_argument('--stop',type=int)
    p.add_argument('--continue-negative',action='store_true')
    p.add_argument('--threshold-only',action='store_true')
    a=p.parse_args()
    if a.threshold_only:
        for r in range(2,a.rank+1):
            t=1
            while not pass_tail(r,t,()):t+=1
            print(r,t)
        return
    cases=[(Q,L) for Q,L in leaves(a.rank) if len(L)>=2]
    print('rank',a.rank,'cases',len(cases),flush=True)
    tot=collections.Counter();stats=collections.defaultdict(collections.Counter)
    for i,(Q,L) in enumerate(cases):
        if i<a.start or (i-a.start)%a.stride or a.stop is not None and i>=a.stop: continue
        assert len(L)<a.rank, 'all-low leaf needs univariate specialization'
        q=subprocess.run([a.exe,str(a.rank),str(Q),*map(str,L)],capture_output=True,text=True)
        print(i,q.stdout.strip(),flush=True)
        if q.returncode not in (0,1) or not q.stdout.strip():raise RuntimeError(q.stderr)
        m=re.search(r'tuples=(\d+) coeffs=(\d+) neg=(\d+)',q.stdout);assert m
        for d in (tot,stats[len(L)]):
            d['cases']+=1;d['tuples']+=int(m[1]);d['coeffs']+=int(m[2])
            d['neg']+=int(m[3]);d['negative_cases']+=int(q.returncode!=0)
        if q.returncode and not a.continue_negative:sys.exit(1)
    print('TOTAL',dict(tot),'BY_LOW',dict(stats),flush=True)
if __name__=='__main__':main()
