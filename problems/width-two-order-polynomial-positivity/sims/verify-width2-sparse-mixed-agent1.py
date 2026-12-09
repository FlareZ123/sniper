#!/usr/bin/env python3
"""Independent coverage certificate via exact integer partition and row-transition counts.
Usage: python verify-width2-sparse-mixed-agent1.py output Nmax areaMax maxG Nmin minG areaMin
Requires numpy; all count operations use int64 with explicit combinatorial bounds.
"""
import sys
import numpy as np
from collections import defaultdict
from math import comb

def parse(path):
    out={}; totals={}
    for line in open(path):
        if line.startswith('NEG'):raise AssertionError(line)
        if not (line.startswith('N=') or line.startswith('TOTAL')):continue
        d={k:int(v) for x in line.split() if '=' in x for k,v in [x.split('=')]}
        key=(d['m'],d['n'],d['lower'],d['upper']) if 'N' in d else (d['lower'],d['upper'])
        data=tuple(d[k] for k in ('pairs','invalid','additive','evaluated','negative'))
        if len(key)==4:
            assert key not in out;out[key]=data
        else:
            assert key not in totals;totals[key]=data
    return out,totals

def histograms(M,N,K,G):
    # Product over positive heights h: 1 + y sum_{ell>=1} x^ell z^(h ell).
    # hist[g,a,h,v] tracks shapes with exactly g positive heights, a rows,
    # greatest height h and area v. Each height is included at most once.
    hist=np.zeros((G+1,M+1,N+1,K+1),dtype=np.int64)
    hist[0,0,0,0]=1
    dp=np.zeros((G+1,M+1,K+1),dtype=np.int64);dp[0,0,0]=1
    for h in range(1,N+1):
        add=np.zeros_like(dp)
        for ell in range(1,min(M,K//h)+1):
            add[1:,ell:,h*ell:]+=dp[:-1,:M+1-ell,:K+1-h*ell]
        hist[:,:,h,:]=add
        dp+=add
    return hist

def pair_counts(hist,m,n,a,b,cap):
    if cap<0:return 0,0
    x=hist[a,:m+1,:n+1,:cap+1];y=hist[b,:m+1,:n+1,:cap+1]
    u=x.sum(axis=(0,1));v=y.sum(axis=(0,1)).cumsum()
    count=int((u*v[::-1]).sum())
    additive=0
    if a>0 and b<=4:
        prefix=y.cumsum(0).cumsum(1).cumsum(2)
        additive=int((x*prefix[::-1,::-1,::-1]).sum())
    if a==b:
        fix=int(x[:,:,:cap//2+1].sum());assert (count+fix)%2==0
        count=(count+fix)//2
        if a>0 and b<=4:
            fix=int(x[:m//2+1,:n//2+1,:cap//2+1].sum());assert (additive+fix)%2==0
            additive=(additive+fix)//2
    return count,additive

def fixed_valid(m,n,g,K,Kmin):
    # Independently construct only duality-fixed profiles, via descending
    # row lengths, permitting zeros after the active rows. They number far
    # fewer than pairs. The duality fixes a pair exactly when shapes coincide.
    ans=0
    def rec(h,last,gleft,area):
        nonlocal ans
        if not gleft:
            if 2*area<Kmin or 2*area>K:return
            p=h+[0]*(m-len(h))
            if all(p[i]+p[m-1-i]<=n for i in range(m)):ans+=1
            return
        for x in range(gleft,last+1):
            for ell in range(1,min(m-len(h)-gleft+1,(K//2-area)//x)+1):
                rec(h+[x]*ell,x-1,gleft-1,area+x*ell)
    rec([],n,g,0)
    return ans

def valid_by_rows(n,M,K,G,Kmin,targets):
    # Full independent monotone-row DP. State stores lower/upper generator
    # counts, previous L,R thresholds, and area. L increases; R decreases.
    # The initial positive blocks count once; later R -> 0 creates no generator.
    gL=max(b for a,b in targets);gR=max(a for a,b in targets)
    dp=np.zeros((gL+1,gR+1,n+1,n+1,K+1),dtype=np.int64)
    for l in range(n+1):
        for r in range(n-l+1):
            if l+r<=K and int(l>0)<=gL and int(r>0)<=gR:dp[int(l>0),int(r>0),l,r,l+r]=1
    for m in range(1,M+1):
        totals=dp[...,Kmin:].sum(axis=(2,3,4))
        yield m,{(a,b):int(totals[b,a]) for a,b in targets}
        if m==M:break
        # Same thresholds; strictly increase L; strictly decrease R; both.
        nxt=dp.copy()
        lp=dp.cumsum(2)
        nxt[1:,:,1:,:,:]+=lp[:-1,:,:-1,:,:]
        rs=dp[:,:,:,::-1,:].cumsum(3)[:,:,:,::-1,:]
        nxt[:,:,:,0,:]+=rs[:,:,:,1,:]
        nxt[:,1:,:,1:-1,:]+=rs[:,:-1,:,2:,:]
        lrs=rs.cumsum(2)
        nxt[1:,:,1:,0,:]+=lrs[:-1,:,:-1,1,:]
        nxt[1:,1:,1:,1:-1,:]+=lrs[:-1,:-1,:-1,2:,:]
        # Enforce validity of the new row and advance area exactly.
        dp.fill(0)
        for l in range(n+1):
            for r in range(n-l+1):
                v=l+r
                if v<=K:dp[:,:,l,r,v:]=nxt[:,:,l,r,:K+1-v]

if __name__=='__main__':
    path=sys.argv[1];Nmax,cap,maxG,Nmin,minG,minArea=map(int,sys.argv[2:])
    out,totals=parse(path);targets=[(a,g-a) for g in range(minG,maxG+1) for a in range(g//2+1) if not(a==0 and g<=4)]
    expect={(m,n,b,a) for n in range(1,Nmax) for m in range(1,min(n,Nmax-n)+1) if m+n>=Nmin for a,b in targets}
    assert set(out)==expect,(len(out),len(expect),len(expect-set(out)))
    # Every state count is bounded by the total number of ordered pairs of
    # shapes with at most gL,gR generators (even dropping all validity/area).
    # For N<=42, g<=5 the products below and their sums fit int64.
    for n in range(1,Nmax):
        m=min(n,Nmax-n)
        for a,b in targets:
            assert sum(comb(m,j)*comb(n,j) for j in range(a+1))*sum(comb(m,j)*comb(n,j) for j in range(b+1))<2**62
    hist=histograms(Nmax//2,Nmax-1,cap,maxG)
    got=defaultdict(lambda:[0]*5)
    for n in range(1,Nmax):
        M=min(n,Nmax-n)
        for m,valid in valid_by_rows(n,M,cap,maxG,minArea,targets):
            if m+n<Nmin:continue
            for a,b in targets:
                c,inv,ad,ev,neg=out[m,n,b,a]
                pairs,add=pair_counts(hist,m,n,a,b,cap)
                p0,a0=pair_counts(hist,m,n,a,b,minArea-1)
                assert (c,ad)==(pairs-p0,add-a0),(m,n,a,b,c,pairs-p0,ad,add-a0)
                v=valid[a,b]
                if a==b:
                    f=fixed_valid(m,n,a,cap,minArea);assert (v+f)%2==0
                    v=(v+f)//2
                assert c-inv==v,(m,n,a,b,c,inv,v)
                assert c==inv+ad+ev and neg==0
                for i,z in enumerate((c,inv,ad,ev,neg)):got[b,a][i]+=z
        print('independently counted n=',n,flush=True)
    assert {k:tuple(v) for k,v in got.items()}==totals
    print('All partition, additive, valid-board and aggregate counts agree exactly.',totals)
