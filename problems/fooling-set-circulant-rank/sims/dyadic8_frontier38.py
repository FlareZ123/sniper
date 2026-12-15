#!/usr/bin/env python3
"""Exact frontier check: X=256, P=81, q=257. Frozen inherited predicates
plus Agent38 mixed-sign high-mean theorem. A nonempty residual is NOT a disproof."""
import json,sys,os
from collections import Counter
from multiprocessing import get_context
from dyadic7_adjacent45 import cover
from dyadic_fastcheck45 import FastCheck, expand_bits

old_lb=cover.exactlb
def improved_lb(b,p,a,q):
    if (b,p,a,q)==(8,3,2,257): return 2560
    if (b,p,a,q)==(8,3,3,257): return 7166
    if b==7:
        return 128+127*p**a-p**(a-2) if q==127 and p**a<128 and a>=2 else cover.target((128,p**a,q))
    return old_lb(b,p,a,q)
cover.exactlb=improved_lb

def strengthened(S,b,a):
    if b<3 or a<3:return None
    Z={(i,j) for i,j,k in S if k}
    if not Z or any(i>1 for i,j in Z):return None
    if len(Z)!=len({j for i,j in Z}):return None
    H=[{j for i,j,k in S if i==h and k==0} for h in range(2,b+1)]
    d=max((j for h in H for j in h),default=0)
    L={(i,j) for i,j in Z if j<=d}
    r=max((j for i,j in L),default=-1)
    if not (1<=r<d<a and len({i for i,j in L})==2 and
            any(not (h & set(range(1,r+1))) for h in H)):
        return None
    if {j for i,j in L}!=set(range(r+1)) or {j for i,j in Z if j>d}!=set(range(d+1,a+1)):
        return 'A38_missing_q'
    sig={j:i for i,j in Z}
    low={j:{i for i in range(2) if (i,j,0) in S} for j in range(d+1,a+1)}
    if any(not t for t in low.values()):return 'A38_missing_mean'
    if any(len(t)==1 and sig[j] not in t for j,t in low.items()):return 'A38_unique_mean_mismatch'
    m=max((j for j,t in low.items() if len(t)==2),default=d)
    if any(sig[j]!=sig[a] for j in range(m+1,a+1)):return 'A38_tail_sign'
    return None

def test_mask(m):
    S=FC.tuple(m)
    for bx in range(FC.b-2):
        for cy in range(FC.a-1):
            P=frozenset((max(0,i-bx),max(0,j-cy),k) for i,j,k in S)
            reason=strengthened(P,FC.b-bx,FC.a-cy)
            if reason:return reason
    return FC.exclude(m)

def batch(B):
    c=Counter();left=[]
    for m,mul in B:
        s=test_mask(m);c[s]+=mul
        if s=='surviving':left.append((mul,FC.tuple(m)))
    return c,left

def main():
    global FC
    a=int(sys.argv[2]) if len(sys.argv)>2 else 4
    b,p,q=8,3,257
    T=q+256*p**a-p**(a-2)
    T,n,mins=cover.search(b,p,a,q,T,sys.argv[1])
    print('SEARCH',b,p,a,q,T,n,len(mins),flush=True)
    FC=FastCheck(b,p,a,q)
    full=expand_bits(b,p,a,q,T,mins,FC);N=len(full)
    reps=[]
    for m in full:
        t=FC.twist(m)
        if t<m and t in full:continue
        reps.append((min(m,t),1+int(t!=m and t in full)))
    assert sum(v for _,v in reps)==N
    del full
    print('STRICT MASKS',N,'representatives',len(reps),flush=True)
    c=Counter();left=[]
    with get_context('fork').Pool(min(4,os.cpu_count() or 1)) as pool:
        for i,(ct,L) in enumerate(pool.imap_unordered(batch,(reps[j:j+256] for j in range(0,len(reps),256)))):
            c.update(ct);left.extend(L)
            if i%100==0:print('PROGRESS',i,sum(c.values()),len(left),flush=True)
    assert sum(c.values())==N
    print('COUNTS',dict(c),'RESIDUAL',len(left),flush=True)
    result=dict(profile=[b,p,a,q,T],nodes=n,minima=len(mins),masks=N,counts=dict(c),residual=left)
    with open('agent38-exponent8-result.json','w') as f:json.dump(result,f,sort_keys=True)
    for s in left[:12]:print('RESIDUAL',s,flush=True)
    print('LOWER BOUND PASSES CONDITIONAL ON INHERITED LEMMAS' if not left else 'RESIDUAL SUPPORTS REMAIN',flush=True)

if __name__=='__main__':main()
