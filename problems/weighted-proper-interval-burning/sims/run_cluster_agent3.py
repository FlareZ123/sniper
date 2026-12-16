#!/usr/bin/env python3
"""Exact diagnostics and extremizers for long-heavy-run LP mass bounds."""
from fractions import Fraction as F
from itertools import product
from math import isqrt,ceil
from bisect import bisect_right
import argparse,random
from anchor_cluster_agent3 import coordinates,demand,make_partition,exact_opt


def interior_runs(w,t):
    n=len(w);runs=[];i=0
    while i<n:
        if w[i]!=2:i+=1;continue
        j=i+1
        while j<n and w[j]==2:j+=1
        if i>0 and j<n and j-i>=2:runs.append((t[i+1],t[j-1]))
        i=j
    return runs


def run_clusters(runs):
    """Optimal grouping, minimizing J+psi^{-1}(L) over consecutive groups.
    A singleton run costs zero span; a larger group costs last high - first low.
    """
    q=len(runs)
    if q==0:return [],0,F(0)
    # dp[j][i] = minimum span for j groups of the first i runs.
    dp=[[None]*(q+1) for _ in range(q+1)];dp[0][0]=0
    prev=[[None]*(q+1) for _ in range(q+1)]
    best=None
    # For each j, maintain min_{h<=i-2}(dp[j-1][h]-runs[h][0]).
    # Thus O(q^2) arithmetic, rather than O(q^3).
    for j in range(1,q+1):
        v=None;arg=None
        for i in range(j,q+1):
            h=i-2
            if h>=0 and dp[j-1][h] is not None:
                x=dp[j-1][h]-runs[h][0]
                if v is None or x<v:v,arg=x,h
            opt=(dp[j-1][i-1],i-1)
            if v is not None and (opt[0] is None or v+runs[i-1][1]<opt[0]):
                opt=v+runs[i-1][1],arg
            dp[j][i],prev[j][i]=opt
        L=dp[j][q];k=isqrt(L);K=F(j+k)+F(L-k*k,2*k+1)
        cand=(K,j,L)
        if best is None or cand<best:best=cand
    K,j,L=best;groups=[];i=q
    while j:
        h=prev[j][i];groups.append((h,i));i=h;j-=1
    groups.reverse()
    assert sum(runs[i-1][1]-runs[h][0] for h,i in groups if i-h>1)==L
    return groups,L,K


def brute_clusters(runs):
    q=len(runs)
    if not q:return F(0)
    best=None
    for mask in range(1<<(q-1)):
        edges=[0]+[i for i in range(1,q) if mask>>(i-1)&1]+[q]
        L=sum(runs[i-1][1]-runs[h][0] for h,i in zip(edges,edges[1:]) if i-h>1)
        k=isqrt(L);v=F(len(edges)-1+k)+F(L-k*k,2*k+1)
        best=v if best is None else min(best,v)
    return best


def test_mixture(w,parts):
    n=len(w);den=len(parts);t,hh,light=coordinates(w)
    runs=interior_runs(w,t);q=len(runs);groups,L,K=run_clusters(runs)
    if q<=10:assert K==brute_clusters(runs)
    starts=[a for a,b in runs]
    rg={i:j for j,(a,b) in enumerate(groups) for i in range(a,b)}
    arcs=[];cuts=lights=rcount=ll=0;selected=set()
    for ip,part in enumerate(parts):
        run_rep={};x=y=z=0
        for j,(a,b) in enumerate(part):
            d,c=demand(w,t,a,b);arcs.append((d,ip,j,a,b,c));y+=w[c]==1
            if a and w[a-1]==w[a]==1:z+=1
            if a and w[a-1]==w[a]==2:
                x+=1
                u=bisect_right(starts,t[a])-1
                if u>=0 and t[a]<=runs[u][1]:run_rep[u]=j
        assert x+y<=len(part)+len(run_rep),(w,part,x,y,run_rep)
        cuts+=x;lights+=y;rcount+=len(run_rep);ll+=z
        by_group={}
        for u,j in sorted(run_rep.items()):by_group.setdefault(rg[u],[]).append(j)
        for js in by_group.values():
            for j in js[:-1]:selected.add((ip,j))
    ds=[a[0] for a in arcs]
    B=max(r+ceil(F(sum(d>=r for d in ds),den)) for r in set([0]+ds))
    arcs.sort(reverse=True);used=[0]*B;defect=slack=0;sel_count=sel_mass=sel_cap=0
    for d,ip,j,a,b,c in arcs:
        r=next(r for r in range(d,B) if used[r]<den);used[r]+=1
        m=t[b]-t[a];s=2*r-(t[c+1]-t[a+1])-(t[b-1]-t[c]);slack+=s
        cap=2 if r==0 else 2*r+3;defect+=cap-m
        if (ip,j) in selected:
            assert w[a]==2;assert s>=2*r+1-m
            sel_count+=1;sel_mass+=m;sel_cap+=2*r+1
    defect+=sum((den-u)*(2 if r==0 else 2*r+3) for r,u in enumerate(used))
    e=(w[0]==1)+(w[-1]==1);D=B*B+2*B-1-t[-1]
    assert defect==D*den
    k=F(len(arcs),den);u=F(rcount,den);s=F(slack,den)
    assert D>=B-2+e-u+F(ll,den)+s
    assert D>=e
    assert sel_mass<=L*den and F(sel_count,den)>=u-len(groups)
    assert s>=F(sel_cap-sel_mass,den)
    if L:
        p=2*isqrt(L)+1;assert s>=p*(u-K)
    else:assert u<=K
    assert D>=B-2+e-K
    assert t[-1]<=B*B+B+1-e+min(B-2,K)
    return len(arcs)


def extremizer(B,q,e):
    """Integral schedule with maximum mass at most q interior long runs."""
    assert B>=2 and q>=0 and 0<=e<=2
    if B==2:
        w=[(2,2,1,2),(2,2,1,1),(1,2,1,1)][e]
        # r=0 singleton then radius 1 triple
        return w,[(0,1,0),(1,4,1)]
    order=[1,0]+list(range(2,B));heavy_zero=q>=B-2
    left=[2]*B;right=[2]*B
    if e>=1:left[0]=1
    if e>=2:right[-1]=1
    if not heavy_zero:
        left[1]=right[1]=1
        # All other cuts mixed except the first q among them.
        for i in range(2+q,B-1):left[i+1]=1
    w=[];blocks=[]
    for i,r in enumerate(order):
        z=[2 if heavy_zero else 1] if r==0 else [left[i]]+[1]*(2*r-1)+[right[i]]
        a=len(w);w.extend(z);blocks.append((a,len(w),r))
    return tuple(w),blocks


def test_extremizers(max_B):
    count=0;mass=0
    for B in range(2,max_B+1):
        for q in range(B+1):
            for e in range(3):
                w,blocks=extremizer(B,q,e);t,_,_=coordinates(w)
                assert (w[0]==1)+(w[-1]==1)==e
                assert len(interior_runs(w,t))<=q
                assert t[-1]==B*B+B+1-e+min(q,B-2),(B,q,e,t[-1])
                assert sorted(r for a,b,r in blocks)==list(range(B))
                for a,b,r in blocks:
                    assert demand(w,t,a,b)[0]<=r
                count+=1;mass+=t[-1]
    return count,mass


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--exhaustive',type=int,default=10);ap.add_argument('--random',type=int,default=3000);ap.add_argument('--max-B',type=int,default=55);args=ap.parse_args()
    rng=random.Random(3102026);words=mixes=arcs=0
    for n in range(2,args.exhaustive+1):
        for w in product((1,2),repeat=n):
            B=exact_opt(w);t,_,_=coordinates(w);runs=interior_runs(w,t);K=run_clusters(runs)[2];e=(w[0]==1)+(w[-1]==1)
            if B>=2:assert t[-1]<=B*B+B+1-e+min(B-2,K)
            words+=1
            parts=[make_partition(n,[j for j in range(1,n) if rng.random()<0.3]) for _ in range(3)]
            arcs+=test_mixture(w,parts);mixes+=1
    for i in range(args.random):
        n=rng.randrange(2,130);w=tuple(2 if rng.random()<rng.random() else 1 for _ in range(n))
        parts=[make_partition(n,[j for j in range(1,n) if rng.random()<p]) for p in (rng.random() for _ in range(rng.randrange(1,10))) ]
        arcs+=test_mixture(w,parts);mixes+=1
    print(f'PASS {words} exact optima; {mixes} rational mixtures; {arcs} labelled arcs',flush=True)
    c,m=test_extremizers(args.max_B);print(f'PASS {c} exact extremizers, total mass {m}',flush=True)
if __name__=='__main__':main()
