#!/usr/bin/env python3
"""Exact rank at five new Fermat-adjacent orders, conditional on inherited
rank and support lemmas. Also supports exploratory p=3,a=5. The proof is
dyadic8-one-functional-agent38.md; the inherited files must be from the
immutable A45 revision e7bd7e0dbcc1dbb20e4f2e98b33eb3eeda1cf9a7."""
import json,sys,os,hashlib
from collections import Counter
from multiprocessing import get_context
from dyadic7_adjacent45 import cover
from dyadic_fastcheck45 import FastCheck, expand_bits

old_lb=cover.exactlb
def improved_lb(b,p,a,q):
    if b==8 and p==3 and q==257 and a in (2,3,4):
        return {2:2560,3:7166,4:20984}[a]
    return old_lb(b,p,a,q)
cover.exactlb=improved_lb

EXPECTED={
    (5,2):(6656,326,28,226),
    (7,2):(12800,312,36,382),
    (11,2):(31232,356,52,670),
    (13,2):(43520,503,80,1138),
    (3,4):(20984,594496,12540,744532),
}
EXPECTED_FULL_SHA='104ba4827fff0927dea5a589ddf5e25a5d5feb79fc3a4366a1ea28b7dc1050ca'
EXPECTED_RESIDUAL_SHA='1d8c20a16b94aade14422148a6967495c09f942507b7028e4efe2a5096ce47eb'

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

def one_functional(S,b,a):
    # Theorem in dyadic8-one-functional-agent38.md. Only one high real
    # Fourier functional must lack top q Y level j and low levels 1..r.
    if b<3 or a<2:return None
    Z={(i,j) for i,j,k in S if k}
    if not Z or any(i>1 for i,j in Z) or len(Z)!=len({j for i,j in Z}):return None
    j=max(l for i,l in Z)
    if not 1<=j<a:return None
    L={(i,l) for i,l in Z if l<j};r=max((l for i,l in L),default=-1)
    if not any(all((i,l,0) not in S for l in [j]+list(range(1,r+1))) for i in range(2,b+1)):return None
    if r<0 or {l for i,l in L}!=set(range(r+1)):return 'outer38_missing_low'
    if any(sum((i,l,0) in S for i in range(2))<=1 for l in range(j+1,a+1)):return 'outer38_single_mean'
    return None


def test_mask(m):
    # Preserve the inherited exclusion census before new tests.
    base=FC.exclude(m)
    if base!='surviving':return base,False
    S=FC.tuple(m)
    for bx in range(FC.b-2):
        for cy in range(FC.a-1):
            P=frozenset((max(0,i-bx),max(0,j-cy),k) for i,j,k in S)
            reason=one_functional(P,FC.b-bx,FC.a-cy) or strengthened(P,FC.b-bx,FC.a-cy)
            if reason:return reason,True
    return 'surviving',True

def batch(B):
    c=Counter();left=[];old=[]
    for m,mul in B:
        s,was_residual=test_mask(m);c[s]+=mul
        if was_residual:old.append((m,mul))
        if s=='surviving':left.append((mul,FC.tuple(m)))
    return c,left,old

def digest(a):
    return hashlib.sha256(json.dumps(a,separators=(',',':')).encode()).hexdigest()

def solve(exe,p,a):
    global FC
    b,q=8,257;T=q+256*p**a-p**(a-2)
    T,n,mins=cover.search(b,p,a,q,T,exe)
    print('SEARCH',b,p,a,q,T,n,len(mins),flush=True)
    FC=FastCheck(b,p,a,q)
    full=expand_bits(b,p,a,q,T,mins,FC);N=len(full)
    fullsha=digest(sorted(full))
    reps=[]
    for m in full:
        t=FC.twist(m)
        if t<m and t in full:continue
        reps.append((min(m,t),1+int(t!=m and t in full)))
    assert sum(v for _,v in reps)==N
    del full
    print('STRICT MASKS',N,'representatives',len(reps),'digest',fullsha,flush=True)
    c=Counter();left=[];old=[]
    with get_context('fork').Pool(min(4,os.cpu_count() or 1)) as pool:
        for i,(ct,L,R) in enumerate(pool.imap_unordered(batch,(reps[j:j+256] for j in range(0,len(reps),256)))):
            c.update(ct);left.extend(L);old.extend(R)
            if i%100==0:print('PROGRESS',i,sum(c.values()),len(left),flush=True)
    assert sum(c.values())==N
    residualsha=digest(sorted(old))
    print('COUNTS',dict(c),'RESIDUAL',len(left),'prior-residual digest',residualsha,flush=True)
    result=dict(profile=[b,p,a,q,T],nodes=n,minima=len(mins),masks=N,counts=dict(c),fullsha=fullsha,priorresidualsha=residualsha,residual=left)
    with open(f'agent38-exponent8-{p}-{a}.json','w') as f:json.dump(result,f,sort_keys=True)
    if (p,a) in EXPECTED:
        assert (T,n,len(mins),N)==EXPECTED[p,a]
        assert not left
        if (p,a)==(3,4):
            assert fullsha==EXPECTED_FULL_SHA
            assert residualsha==EXPECTED_RESIDUAL_SHA
            assert c==Counter(A49=52128,linear=597352,outer_high_mean=67948,outer38_single_mean=27104),c
        else:assert c==Counter(A49=N),c
        print('EXACT RANK LOWER CERTIFICATE PASS',p,a,T,flush=True)
    else:
        for s in left[:12]:print('RESIDUAL',s,flush=True)
        print('LOWER BOUND PASSES CONDITIONAL ON INHERITED LEMMAS' if not left else 'RESIDUAL SUPPORTS REMAIN',flush=True)
    return result

if __name__=='__main__':
    exe=sys.argv[1]
    if sys.argv[2]=='--established':
        for p,a in EXPECTED:solve(exe,p,a)
    else:solve(exe,int(sys.argv[2]),int(sys.argv[3]))
