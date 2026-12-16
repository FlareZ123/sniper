#!/usr/bin/env python3
"""Exact low-complement cover census and degree-band saturation.
Run python3 degree_band_agent41.py 16 for complete k=16 certificate.
Uses only standard library and the two earlier pinned Agent41 checkers.
"""
from cover_profiles_agent41 import *
from degree11_saturation_agent41 import budgetcap, high_side
import json,time

@lru_cache(None)
def fastcores(c):
    pairs=list(combinations(range(c),2)); fs=families(c); ps=list(permutations(range(c))); seen=set();res=[]
    for F in fs:
        if F in seen:continue
        orb={transform((),F,p)[1] for p in ps}; seen.update(orb)
        autF=[p for p in ps if transform((),F,p)[1]==F]
        if not girth6(make_core(c,(),F)):continue
        ep=[]
        for a,b in pairs:
            if any(S>>a&1 and S>>b&1 for S in F):continue
            ep.append((a,b))
        seenE=set()
        for em in range(1<<len(ep)):
            E=tuple(ep[i] for i in bits(em)); A=make_core(c,E,F)
            if E in seenE or not girth6(A):continue
            seenE.update(transform(E,F,p)[0] for p in autF)
            aut=tuple(p for p in autF if transform(E,F,p)[0]==E)
            res.append((A,aut))
    return res

def fastgen(k,c):
    for A0,aut in fastcores(c):
        if len(A0)>k:continue
        for L in comps(k-len(A0),c):
            if any(not A0[i] and not L[i] for i in range(c)):continue
            if any(tuple(L[p[i]] for i in range(c))<L for p in aut):continue
            A=A0[:]; groups=[]
            for i,l in enumerate(L):
                g=0
                for j in range(l):
                    v=len(A);A[i]|=1<<v;A.append(1<<i);g|=1<<v
                groups.append(g)
            yield A,len(A0),groups

def high_masks_smalllow(k,core,groups,maxlow):
    V=(1<<k)-1
    opts=[]
    for g in groups:
        tmp=[(0,0)];acc=0
        for b in reversed(list(bits(g))):
            acc|=1<<b
            if acc.bit_count()<=maxlow:tmp.append((acc,acc.bit_count()))
        opts.append(tmp)
    def go(i,mask,n):
        if i==len(opts):
            for j in range(maxlow-n+1):
                for inds in combinations(range(core),j):
                    yield V^(mask|sum(1<<a for a in inds))
            return
        for a,b in opts[i]:
            if n+b<=maxlow:yield from go(i+1,mask|a,n+b)
    yield from go(0,0,0)

def census(k,c0=1,c1=None):
    if c1 is None:c1=(k-1)//3
    cts=Counter(); survivors=[];a=time.time()
    for c in range(c0,c1+1):
        for A,core,groups in fastgen(k,c):
            cts['raw']+=1;dt=data(A);al=dt[0]((1<<k)-1)
            if al!=k-c:continue
            cts['minimum']+=1;beta=min(al,max(dt[1]))
            if al+2*beta<2*k+1:continue
            cts['F']+=1
            for H in high_masks_smalllow(k,core,groups,k-(2*(k-beta)+2)):
                cts['profiles']+=1
                out=profile(A,H,dt);cts[out]+=1
                if out=='survive':survivors.append((A,H))
        print('done',k,c,cts,'elapsed',time.time()-a,flush=True)
    return cts,survivors

def threshold_candidates(A,H):
    k=len(A);V=(1<<k)-1;t=H.bit_count();T=k-t
    alpha,c,ds,B2,B3,E,D,m,cap,compatible=data(A);al=alpha(V);beta=min(al,cap(H));d=D(H);mm=m(H);s=(t-1)*beta-d+mm
    Rs=[(R,r,min(al,r+alpha(V^U))) for R,r,U in compatible(H) if R]
    ids=list(bits(H));w={a:(H&(B3[a]^B2[a])).bit_count() for a in ids};e={a:(H&E[a]).bit_count() for a in ids};Z=max(w[a]+e[a] for a in ids)
    masks=[];U=H
    while True:
        masks.append(U)
        if not U:break
        U=(U-1)&H
    masks.sort(key=int.bit_count,reverse=True)
    qsurv=[]
    for q in range(max(0,mm-sum(alpha(E[a]&H) for a in ids)//2),min(s,mm)+1):
        B=s-q;lower=0
        for z in range(Z):
            eligible=sum(1<<i for i in ids if w[i]<=z)
            forced=sum(1<<i for i in ids if w[i]+min(e[i],q)<=z)
            if not eligible:continue
            L0=min(beta,T+z+2);budget=B;capacity=(t-1)*L0
            for j in range(L0+1,beta+1):
                r=j-(T+z);cost=(r-1)*(r-2)//2
                count=min(t-1,budget//cost);capacity+=count;budget-=count*cost
                if count<t-1:break
            best=None
            for U in masks:
                if U&~eligible or forced&~U:continue
                if D(U)-m(U)+max(0,q-mm+m(U))>capacity:continue
                W=H^U
                if sum(max(0,z+1-w[a]) for a in bits(W))>q+min(q,m(W)):continue
                if q-m(W)>sum(min(e[a],z-w[a]) for a in bits(U)):continue
                if D(U)>budgetcap(U,z,B,t,T,Rs,beta):continue
                if not high_side(U,z,B,t,T,Rs,beta,D,H):continue
                best=U.bit_count();break
            if best is None:lower=2*q+1;break
            lower+=eligible.bit_count()-best
            if lower>2*q:break
        if lower<=2*q:qsurv.append(q)
    return s,qsurv

def band(A,H,q):
    k=len(A);V=(1<<k)-1;t=H.bit_count();T=k-t
    alpha,c,ds,B2,B3,E,D,m,cap,compatible=data(A);al=alpha(V);b=min(al,cap(H));s=b*(t-1)-D(H)+m(H);B=s-q
    # Inclusion-minimal TDS: each selected vertex has a private neighbor.
    # Low vertices with no internal private neighbor force distinct low-only
    # outside vertices with singleton full labels.
    low=[a for a in bits(V^H) if not any(A[v]==1<<a for v in bits(A[a]))]
    if sum(c[a]<=b for a in low)>B:return 'private'
    for j0 in range(1,b+1):
        J=sum(1<<a for a in range(k) if c[a]>=j0)
        if not J or alpha(J)!=1:continue
        # All degree >=j0 vertices in X have singleton selected label in J.
        # Their outside neighborhoods are disjoint and avoid this band.
        g=[max(1,2*j-al-T) for j in range(j0,b+1)]
        gmax=max(g); p=sum(c[a]<j0 for a in low)
        for dn in range(p,B+1):
            L=max(0,(t-1)*sum(g)-gmax*(dn-p))
            if D(H)<=2*b*(t-1)-2*dn-L+B-dn:break
        else:return 'band'+str(j0)
    return 'survive'

def refine(rows):
    cnt=Counter();r=[];nq=0;nr=0
    for A,H in rows:
        s,qs=threshold_candidates(A,H)
        nq+=len(qs);nr+=bool(qs)
        surv=[]
        for q in qs:
            reason=band(A,H,q);cnt[reason]+=1
            if reason=='survive':surv.append(q)
        if surv:r.append((A,H,s,surv))
    print('threshold profiles',nr,'q candidates',nq,'band results',cnt,'remaining',len(r),flush=True)
    return nr,nq,cnt,r

if __name__=='__main__':
    k=int(sys.argv[1]) if len(sys.argv)>1 else 16
    if len(sys.argv)>2:
        # Supply previously generated JSON array of (A,H) rows for quick replay.
        rows=json.load(open(sys.argv[2]))
    else:
        cnt,rows=census(k)
        if k==16:
            assert cnt['raw']==51734 and cnt['minimum']==31903 and cnt['F']==19677
            assert cnt['profiles']==14652891 and len(rows)==189
    nr,nq,cnt,r=refine(rows)
    if k==16:
        assert len(rows)==189 and nr==43 and nq==156
        assert cnt==Counter({'band11':73,'private':57,'band12':26}) and not r
        print('PASS: all k=16 profiles excluded',flush=True)
    for row in r:print('SURVIVOR',row,flush=True)
