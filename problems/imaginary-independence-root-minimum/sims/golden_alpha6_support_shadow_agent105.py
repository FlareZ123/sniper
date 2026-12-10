#!/usr/bin/env python3
"""Support-sensitive exact shadow propagation; no optimizer or float comparisons.
Run alongside the first local-shadow checkpoint's Python and C++ files.
"""
from bisect import bisect_left
from collections import defaultdict
from functools import lru_cache
from math import prod
from pathlib import Path
from runpy import run_path
from subprocess import check_call, check_output
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
base=run_path(str(HERE/'golden_alpha6_local_shadow_agent105.py'))
L,C,EXT,P=(base[k] for k in ('L','C','EXT','P'))
cap,lower,mincost,lower_hull=(base[k] for k in ('cap','lower','mincost','lower_hull'))
MAX=969

def parts(m,r,lo=1):
    if r==1:
        if m>=lo: yield (m,)
    else:
        for x in range(lo,m//r+1):
            for a in parts(m-x,r-1,x): yield (x,)+a

@lru_cache(None)
def gap(r,m):
    q,s=divmod(m,r); p=(q,)*(r-s)+(q+1,)*s; top=prod(p)
    second=max([0]+[prod(a) for a in parts(m,r) if a!=p]); pre=0
    for i in range(r):
        a=list(p); a[i]-=1; old=prod(a)
        for j in range(r):
            b=a.copy(); b[j]+=1; full=prod(a[k] for k in range(r) if k!=j)
            if tuple(sorted(b))!=p: pre=max(pre,old+full)
            else:
                for k in range(r):
                    if k!=j and a[k]>0: pre=max(pre,old+prod(a[h]-(h==k) for h in range(r) if h!=j))
    return top,max(second,pre)

M={}; T={}
for r in range(2,7):
    if r not in L:
        cr=cap(r,r-1,3000); assert cr[-1]>=MAX
        L[r]=[bisect_left(cr,b) for b in range(MAX+1)]
    M[r]=[0]; T[r]=[-1]*(MAX+1)
    for b in range(1,MAX+1):
        m=r
        while gap(r,m)[0]<b or gap(r,m)[1]<b<gap(r,m)[0]: m+=1
        # Agent 4's exact 19-vertex six-clique classification.
        if r==6 and m==19 and 869<=b<=969 and b!=891: m=20
        M[r].append(m)
        if r>2:
            L[r][b]=max(L[r][b],min(L[r-1][d]+L[r][b-d] for d in range(1,r*b//m+1)))

def thresholds():
    # T[r][b]: a graph with b r-cliques and <=T[r][b] (r-1)-cliques
    # must contain Q_(3r), the balanced complete r-partite graph.
    for r in (5,6):
        for b in range(3**r,MAX+1):
            if b==3**r:
                T[r][b]=min(L[r-1][d]+L[r][b-d] for d in range(1,r*b//(3*r+1)+1))-1
            else:
                T[r][b]=min(L[r-1][d]+max(L[r][b-d],T[r][b-d]+1) for d in range(1,r*b//M[r][b]+1))-1

# Classify each local pair by two exact interval cuts. Retain the minimum p
# for each (d,near-balanced link,forced deletion core) type.
products=[max(k for k in P if k<=d) for d in range(MAX+1)]
def allowed(b,n):
    out={}
    for d in range(1,b+1):
        lo,hi=L[5][d],n-L[6][b-d]
        if lo>hi: continue
        cutF=n-T[6][b-d] if b-d>=729 else n+1
        cutR=T[5][d] if 243<=d<=269 else -1
        for forced in (False,True):
            f0,f1=(max(lo,cutF),min(hi,n-1458-(d-products[d]))) if forced else (lo,min(hi,cutF-1))
            if f0>f1: continue
            for regular in (False,True):
                p0,p1=(f0,min(f1,cutR)) if regular else (max(f0,cutR+1),f1)
                if p0<=p1: out[d,regular,forced]=p0
    return out

def core_impossible(b,n,mmin,dmin):
    t=b-729
    # Inclusion-exclusion on the t six-cliques outside Q18. Every outside
    # high-support vertex has incidence >=dmin, so k<=floor(6t/dmin).
    for k in range(max(1,mmin-18),6*t//dmin+1):
        if k*dmin-(k-1)*t>(3**(6-k) if k<=6 else 0): continue
        if dmin>t: continue
        if k<=3 and EXT[k,t]>n-1458: continue
        return False
    return True

def exclude(b,n,mcap,EC):
    a=allowed(b,n)
    if not a: return 'no local'
    mmin=M[6][b]; dmin=min(d for d,r,f in a)
    no_core=core_impossible(b,n,mmin,dmin)
    if no_core:
        a={k:p for k,p in a.items() if not k[2]}
        if not a: return 'forced core'
    aa={}
    for (d,r,f),p in a.items(): aa[d,r]=min(p,aa.get((d,r),10**9))
    a=aa; mmax=6*b//min(d for d,r in a)
    if mmax<mmin: return 'support'
    if mmax>mcap: return None
    h0=lower({d:p for (d,r),p in a.items() if not r}); h1=lower({d:p for (d,r),p in a.items() if r})
    for m in range(mmin,mmax+1):
        if EC is not None and m<=42 and EC[6,b][m]>n: continue
        for k in range(m+1):
            R=m-k
            if R and not h1: continue
            if k and not h0: continue
            low=max(R*h1[0][0] if R else 0,6*b-k*h0[-1][0] if k else 6*b)
            high=min(R*h1[-1][0] if R else 0,6*b-k*h0[0][0] if k else 6*b)
            if low>high: continue
            probes={low,high}|{R*x for x,y in h1 if low<=R*x<=high}|{6*b-k*x for x,y in h0 if low<=6*b-k*x<=high}
            best=min(mincost(h1,R,s)+mincost(h0,k,6*b-s) for s in probes)
            if best>5*n: continue
            if k>=12: return None
            if not no_core and (m>21 or EXT[m-18,b-729]<=n-1458): return None
    return 'near-core'

def propagate(mcap,EC=None):
    thresholds(); old=L[6][:]; stats=defaultdict(int)
    for b in range(730,970):
        n=L[6][b]
        while n<=1862 and n<=old[b]+100:
            why=exclude(b,n,mcap,EC)
            if why is None: break
            stats[why]+=1; n+=1
        L[6][b]=n
    return dict(stats)

def report():
    for n in range(1734,1863):
        cand=[b for b in range(869,C[6][n]+1) if L[6][b]<=n and lower_hull(b,n)<=1]
        if cand: break
    else: raise AssertionError('all lower orders excluded; inspect new result')
    maxb=max(b for b in range(869,970) if L[6][b]<=1862)
    print('first arithmetic row',n,cand,'max b',maxb,flush=True)
    return n,cand,maxb

print('near-balanced prepass',propagate(100),flush=True); report()
with TemporaryDirectory() as tmp:
    exe=Path(tmp)/'support-dp'
    check_call(['g++','-O3','-std=c++17',str(HERE/'golden_alpha6_support_dp_agent105.cpp'),'-o',str(exe)])
    # Iterated valid bounds: every new pass starts from proved preceding bounds.
    for i in range(4):
        data=''.join(f'{L[r][b]} {M[r][b]}\n' for r in range(2,7) for b in range(MAX+1))
        raw=check_output([str(exe)],input=data,text=True)
        EC={}
        for line in raw.splitlines():
            r,b,g,*e=map(int,line.split()); assert len(e)==43 and (r,b) not in EC
            L[r][b]=max(L[r][b],g); EC[r,b]=e
        assert set(EC)=={(r,b) for r in range(2,7) for b in range(MAX+1)}
        print('pass',i+1,propagate(42,EC),flush=True); result=report()
print('PASS: support-sensitive alpha-six bound',result)
assert result==(1749,[875],944)
