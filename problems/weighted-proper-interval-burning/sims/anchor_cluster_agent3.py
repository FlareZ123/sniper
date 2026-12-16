#!/usr/bin/env python3
"""Exact diagnostics for the binary-path geometric anchor LP inequalities.
All arithmetic is integer or Fraction; no numerical LP oracle is used.
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt, ceil
import argparse, random


def clusters(points):
    """Return optimal cluster groups, total span, and effective capacity."""
    points=sorted(set(points)); n=len(points)
    if n==0:return [],0,F(0)
    gaps=sorted(((points[i+1]-points[i],i) for i in range(n-1)),reverse=True)
    span=points[-1]-points[0]
    best=None
    for j in range(1,n+1):
        t=isqrt(span)
        q=F(t)+F(span-t*t,2*t+1)
        cand=(F(j)+q,j,span)
        if best is None or cand<best:best=cand
        if j<n:span-=gaps[j-1][0]
    cap,j,span=best;split=sorted([i+1 for _,i in gaps[:j-1]])
    groups=[points[a:b] for a,b in zip([0]+split,split+[n])]
    assert sum(g[-1]-g[0] for g in groups)==span
    return groups,span,cap


def coordinates(w):
    t=[0]
    for x in w:t.append(t[-1]+x)
    h=[t[i] for i in range(1,len(w)) if w[i-1]==w[i]==2]
    # All light centers have midpoint left-coordinate + 1/2.
    l=[t[i] for i in range(len(w)) if w[i]==1]
    return t,h,l


def demand(w,t,a,b):
    # vertices [a,b), center c in the interval.
    return min((max(t[c+1]-t[a+1], t[b-1]-t[c]),c) for c in range(a,b))


def make_partition(n,boundaries):
    return list(zip([0]+boundaries,boundaries+[n]))


def test_mixture(w,parts):
    """Each partition equally likely; match its arcs fractionally to slots.
    The chosen labels need not be distinct within any individual partition.
    This is exactly the fractional-flow model, not merely integral schedules.
    """
    n=len(w);den=len(parts);t,hh,light=coordinates(w)
    gh,Lh,kh=clusters(hh);gl,Ll,kl=clusters(light)
    mh={x:j for j,g in enumerate(gh) for x in g}
    ml={x:j for j,g in enumerate(gl) for x in g}
    arcs=[]
    cuts_h=centers_l=0
    sel_h={};sel_l={}
    for ip,part in enumerate(parts):
        centers=[];hp={};lp={}
        for j,(a,b) in enumerate(part):
            d,c=demand(w,t,a,b)
            arcs.append((d,ip,j,a,b,c))
            if a and t[a] in mh:hp.setdefault(mh[t[a]],[]).append(j);cuts_h+=1
            if w[c]==1:lp.setdefault(ml[t[c]],[]).append(j);centers_l+=1
        for js in hp.values():
            for j in js[:-1]:sel_h[ip,j]=1
        for js in lp.values():
            if len(js)>=2:
                for j in js[1:]:sel_l[ip,j]=sel_l.get((ip,j),0)|1 # left half
                for j in js[:-1]:sel_l[ip,j]=sel_l.get((ip,j),0)|2 # right half
    ds=[a[0] for a in arcs]
    B=max(r+ceil(F(sum(d>=r for d in ds),den)) for r in set([0]+ds))
    # Assign repeated labelled arc occurrences in nonincreasing minimum radius.
    # Each slot has capacity den; all labels are exact integer copies.
    arcs.sort(reverse=True)
    used=[0]*B;end_l=heavy_c=slack=zero=0
    selected_h=selected_l=0
    sh=sl=mass_h=half_l=0
    for d,ip,j,a,b,c in arcs:
        r=next(r for r in range(d,B) if used[r]<den)
        used[r]+=1
        m=t[b]-t[a];wl,wr,wc=w[a],w[b-1],w[c]
        left=t[c+1]-t[a+1];right=t[b-1]-t[c]
        assert left<=r and right<=r
        e=4-wl-wr;h=wc-1;s=2*r-left-right
        cap=2 if r==0 else 2*r+3
        assert cap-m==e+h+s-(r==0)
        end_l+=e;heavy_c+=h;slack+=s;zero+=r==0
        if (ip,j) in sel_h:
            assert wl==2
            selected_h+=1;sh+=2*r+1;mass_h+=m
            assert s>=2*r+1-m
        if (ip,j) in sel_l:
            assert wc==1
            mask=sel_l[ip,j]
            for arm,weight,bit in [(left,wl,1),(right,wr,2)]:
                if mask&bit:
                    selected_l+=1;sl+=2*r+1;half_l+=2*arm+2*weight-1
                    assert 2*(r-arm)>=2*r+1-(2*arm+2*weight-1)
    K=F(len(arcs),den);x=F(cuts_h,den);y=F(centers_l,den);s=F(slack,den)
    ell=int(w[0]==1)+int(w[-1]==1) if n>=2 else 2*int(w[0]==1)
    D=B*B+2*B-1-t[-1]
    unused=sum((2 if r==0 else 2*r+3)*(den-u) for r,u in enumerate(used))
    assert D==F(end_l+heavy_c+slack-zero+unused,den)
    assert F(end_l,den)>=ell+K-1-x
    assert F(heavy_c,den)==K-y
    assert unused>=2*(B*den-len(arcs))
    assert D>=2*B-2+ell-x-y+s
    # Geometric charges on selected HH-successor intervals and selected light-center halves.
    assert F(selected_h,den)>=x-len(gh)
    assert F(selected_l,2*den)>=y-len(gl)
    assert mass_h<=den*Lh
    assert half_l<=2*den*Ll
    assert s>=F(sh-mass_h,den)
    assert s>=F(sl-half_l,2*den)
    def line_charge(span,groups,count,cap,global_cap):
        if cap>=global_cap:return F(0),count-global_cap
        if span==0:
            assert count<=len(groups)
            return F(0),count-cap
        t=isqrt(span);assert t>=1
        p=2*t+1
        assert cap==len(groups)+F(t*(t+1)+span,p)
        assert s>=p*(count-cap)
        return F(1,p),count-cap
    wh,eh=line_charge(Lh,gh,x,kh,B-1)
    wl,el=line_charge(Ll,gl,y,kl,B)
    assert wh+wl<=1 and eh+el<=s
    a=min(kh,F(B-1));b=min(kl,F(B))
    assert t[-1]<=B*B+1-ell+a+b,(w,B,t[-1],kh,kl)
    return len(arcs),B,(kh,kl),D


def exact_opt(w):
    n=len(w);t,_,_=coordinates(w)
    for B in range(1,n+1):
        Ftab=[[0]*(n+1) for _ in range(B)]
        for r in range(B):
            Ftab[r][n]=n
            for a in range(n):
                c=max(c for c in range(a,n) if t[c+1]-t[a+1]<=r)
                j=max(j for j in range(c,n) if t[j]-t[c]<=r)
                Ftab[r][a]=j+1
        dp=[0]*(1<<B)
        for s in range(1,1<<B):
            dp[s]=max(Ftab[r][dp[s^(1<<r)]] for r in range(B) if s>>r&1)
        if dp[-1]==n:return B
    raise AssertionError


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--exhaustive',type=int,default=10);ap.add_argument('--random',type=int,default=5000);args=ap.parse_args()
    count=0;mix=0;arccount=0;rng=random.Random(3012026)
    for n in range(2,args.exhaustive+1):
        for w in product((1,2),repeat=n):
            B=exact_opt(w);t,h,l=coordinates(w)
            kh=clusters(h)[2];kl=clusters(l)[2];ell=(w[0]==1)+(w[-1]==1)
            assert t[-1]<=B*B+1-ell+min(kh,B-1)+min(kl,B)
            count+=1
            # Three partitions with exact fractional matching, regardless of integrality per path.
            parts=[make_partition(n,[j for j in range(1,n) if rng.random()<0.3]) for _ in range(3)]
            a,*_=test_mixture(w,parts);arccount+=a;mix+=1
    for i in range(args.random):
        n=rng.randrange(2,100)
        w=tuple(2 if rng.random()<rng.random() else 1 for _ in range(n))
        parts=[make_partition(n,[j for j in range(1,n) if rng.random()<p]) for p in (rng.random() for _ in range(rng.randrange(1,10))) ]
        a,*_=test_mixture(w,parts);arccount+=a;mix+=1
    print(f'PASS {count} exact integral optima, {mix} rational flow mixtures, {arccount} labelled arc occurrences')

if __name__=='__main__':main()
