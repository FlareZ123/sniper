#!/usr/bin/env python3
"""Partial exact certificate for X=256,P=81,q=257; NOT an unrestricted proof.
Usage: python3 dyadic_fixedq_agent49.py PATH_TO_FIXED_ENGINE [--full]
See ../im-results/large-q-outer-projection-agent49.md, sections 2--5.
Default reproduces fixed-pattern enumeration and new exact quick exclusions.
--full also tests the remaining masks by the existing exact predicates.
"""
import inspect,subprocess,sys,json,time,multiprocessing as mp
from itertools import product
from collections import Counter
from fractions import Fraction as F
import dyadic_cover_next49 as cover
from dyadic_exact6_agent49 import IntLinear,exclude
b,p,a,q,T=8,3,4,257,20984

def setup():
    oldlb=cover.exactlb
    extra={(8,3,2,257):2560,(8,3,3,257):7166,(7,3,3,127):3554,(7,5,3,127):15998}
    extra.update({(6,p0,a0,q0):cover.target((64,p0**a0,q0)) for p0,a0,q0 in cover.profiles(6)})
    cover.exactlb=lambda b,p,a,q:extra.get((b,p,a,q),oldlb(b,p,a,q))
    # Exactly the existing preparation, except the proved large-q restriction.
    src=inspect.getsource(cover.prepare)
    old='bl=[x for x in allbl if wt(x)<T]'
    new='bl=[x for x in allbl if wt(x)<T and not (q>=2**b-1 and q-1>=3*p**a and x[2] and x[0]>=2)]'
    assert old in src
    exec(src.replace(old,new),cover.__dict__)

def quick(S,b,p,a,q):
    Z=[(i,j) for i,j,k in S if k]
    if not Z or any(i>1 for i,j in Z) or len({j for i,j in Z})!=len(Z):return None
    r=max(j for i,j in Z);d=p**r
    if not r:return None
    js=sorted(j for i,j in Z);sign={j:1-2*i for i,j in Z}
    if any(not any((i,j,0) in S for i in (0,1)) for j in range(r+1,a+1)):return 'missing_high_mean'
    unique=any(((0,j,0) in S)!=((1,j,0) in S) for j in range(r+1,a+1))
    L=IntLinear(len(js));L.add([1]*len(js),1)
    if unique:L.add([sign[j] for j in js],0)
    means=[j for j in range(r+1) if any((i,j,0) in S for i in (0,1))]
    if not means:return 'missing_low_mean'
    k0=max(means);ks=set()
    for i in range(2,b+1):
        I=[j for j in range(r+1) if (i,j,0) in S]
        if not I:return 'missing_origin_binary'
        k=max(I)
        if k<r:ks.add(k)
    for k in ks:
        L.add([int(j<=k) for j in js],F(p**k,d))
        if k0<=k:
            if any(j not in js for j in range(k+1,r+1)) or not any(j<=k for j in js):return 'centered_delta'
            if unique and len({sign[j] for j in js if j<=k})==1:return 'centered_delta_sign'
    if L.bad:return 'mean_sign_linear'
    return None

def enumerate_masks(exe):
    setup()
    _,bl,w,req,pr=cover.prepare(b,p,a,q,T)
    N=len(bl);index={x:1<<i for i,x in enumerate(bl)}
    assert N<128 and all(len(x[2])<=128 for x in pr)
    allG=sum(index[x] for x in bl if not x[2]);patterns=[]
    for pat in product((-1,0,1),repeat=a+1):
        if 0 not in pat or 1 not in pat or next(x for x in pat if x>=0)!=0 or all(x<0 for x in pat[1:]):continue
        Z=[(i,j,1) for j,i in enumerate(pat) if i>=0]
        if any(z not in index for z in Z):continue
        qm=sum(index[z] for z in Z);r=max(j for i,j,k in Z)
        G=[(i,j,0) for i in range(2,b+1) for j in range(r+1,a+1)]
        if any(z not in index for z in G):continue
        seed=qm|sum(index[z] for z in G)
        if sum(w[i] for i in range(N) if seed>>i&1)>=T:continue
        patterns.append((seed,allG|qm))
    lines=[f'{N} {T} {len(req)} {len(pr)}',' '.join(map(str,w))]
    lines += [' '.join(map(str,[len(r)]+sorted(r))) for r in req]
    for lb,mapping,wt,mix in pr:lines += [' '.join(map(str,[lb,mix,len(wt)]+wt+mapping))]
    lines.append(str(len(patterns)));lines += [f'{s} {A}' for s,A in patterns]
    out=subprocess.check_output([exe],input='\n'.join(lines).encode()).decode().splitlines()
    nodes,k=map(int,out[0].split());m=[]
    for line in out[1:]:
        c,s=map(int,line.split());m.append((c,frozenset(bl[i] for i in range(N) if s>>i&1)))
    assert (nodes,k,len(m))==(91521,6270,6270)
    print('B&B',nodes,k,flush=True)
    ALL=set();idx={z:i for i,z in enumerate(bl)}
    for cost,S in m:
        R=[(z,w[idx[z]]) for z in bl if not z[2] and z not in S and w[idx[z]]<T-cost]
        def dfs(i,c,s):
            if i==len(R):ALL.add(frozenset(s));return
            dfs(i+1,c,s);z,j=R[i]
            if c+j<T:dfs(i+1,c+j,s|{z})
        dfs(0,cost,S)
    assert len(ALL)==372266
    return ALL

def test(S):
    key=exclude(S,b,p,a,q)
    return key,sorted(S) if key=='surviving' else None

def main():
    ALL=enumerate_masks(sys.argv[1]);ct=Counter();remain=[]
    for S in ALL:
        key=quick(S,b,p,a,q)
        if key:ct[key]+=1
        else:remain.append(S)
    assert ct==Counter(mean_sign_linear=265930,centered_delta_sign=18716)
    assert len(remain)==87620
    print('PARTIAL CERTIFICATE PASS',dict(ct),'remaining',len(remain),flush=True)
    del ALL
    if '--full' not in sys.argv:return
    left=[]
    with mp.Pool(3) as pool:
        for i,(key,S) in enumerate(pool.imap_unordered(test,remain,chunksize=128),1):
            ct[key]+=1
            if S:left.append(S)
            if i%5000==0:
                print('PROGRESS',i,len(remain),dict(ct),flush=True)
                with open('fixed81_partial_residual.json','w') as f:json.dump(left,f)
    print('FINAL PARTIAL RESULT',dict(ct),flush=True)
    with open('fixed81_residual.json','w') as f:json.dump(left,f)

if __name__=='__main__':main()
