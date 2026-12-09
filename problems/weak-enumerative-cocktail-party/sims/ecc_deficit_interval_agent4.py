#!/usr/bin/env python3
"""Bounded within-pair deficits, arbitrary palette: exact interval certificate."""
from ecc_palette_interval_agent4 import P,lower
from functools import lru_cache
from math import comb
from fractions import Fraction as Q
import argparse,time

@lru_cache(None)
def first(m,k,d,h):
    X,Y=P(m-1,k-1),P(m-1,k-2)
    return (k-d)*X*Q(k,k-1)**h+(k*k-k+d)*Y*Q(k,k-2)**(h-1)>=P(m,k)

def ratio(m,k):
    X,Y=P(m-1,k-1),P(m-1,k-2)
    return (k-1)*X<=(k-1+(m-1)*k)*Y

def cover(m,k,d,D):
    target=P(m,k); nodes=0;covered=0;leaves=0; pruned=0;minratio=Q(1000)
    def visit(groups):
        nonlocal nodes,covered,leaves,minratio,pruned
        nodes+=1
        lo=[];hi=[];count=1
        for n,b,c in groups:
            lo.extend([b]*n);hi.extend([c]*n);count*=comb(n+c-b,n)
        H=0;sumd=0
        for c in reversed(hi):
            H+=1;sumd+=c
            if sumd>=k:break
        if sumd<k or first(m,k,hi[0],H):
            covered+=count;leaves+=1;pruned+=1;return True
        z=lower(m,k,lo,hi)
        if z>=target:
            covered+=count;leaves+=1;minratio=min(minratio,Q(z,target));return True
        choices=[(n*(c-b),i) for i,(n,b,c) in enumerate(groups) if n and b<c]
        if not choices:
            print('FAILED PROFILE',m,k,lo,'ratio',float(Q(z,target)),flush=True);return False
        _,i=max(choices);n,b,c=groups[i];mid=(b+c)//2
        for t in range(n+1):
            gg=groups[:i]+([(t,b,mid)] if t else [])+([(n-t,mid+1,c)] if n-t else [])+groups[i+1:]
            if not visit(gg):return False
        return True
    ok=visit([(m,d,D)])
    if ok:assert covered==comb(m+D-d,m)
    return ok,nodes,covered,leaves,pruned,minratio

def run(D,kmin=3,kmax=None):
    if kmax is None:kmax=D*D
    assert 3<=kmin<=kmax<=D*D
    t=time.monotonic();total=bad=nodes=profiles=leaves=pruned=0;worst=Q(1000);maxm=maxn=0
    for k in range(kmin,kmax+1):
        H=(k+D-1)//D
        for m in range(2,k):
            if k>m*D:continue
            if ratio(m,k):continue
            total+=1
            ds=[d for d in range(1,min(k,D)+1) if not first(m,k,d,H)]
            if not ds:continue
            assert ds==list(range(ds[0],min(k,D)+1))
            bad+=1
            ok,n,pr,l,ps,mr=cover(m,k,ds[0],min(k,D));nodes+=n;profiles+=pr;leaves+=l;pruned+=ps;worst=min(worst,mr);maxm=max(maxm,m);maxn=max(maxn,n)
            if not ok:print('FAILED PARAM',D,m,k,H,ds,n,pr,flush=True);return False
    print('D',D,'k',kmin,kmax,'ratio_fail_params',total,'profile_params',bad,'nodes',nodes,'profiles',profiles,'boxes',leaves,'compression_boxes',pruned,'min_ratio',str(worst),'max_m',maxm,'max_nodes',maxn,'seconds',round(time.monotonic()-t,2),flush=True)
    return True
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('D',type=int);ap.add_argument('--kmin',type=int,default=3);ap.add_argument('--kmax',type=int);args=ap.parse_args();assert run(args.D,args.kmin,args.kmax)
