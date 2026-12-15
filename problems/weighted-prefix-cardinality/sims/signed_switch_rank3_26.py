#!/usr/bin/env python3
"""Exact diagnostics for A26's rank-three signed-comparison switch.

Uses the ordered bundle constructor from switch_rank26.py. Every tree
operation is on nonnegative integral rank counts; only comparison stock
is signed. Empirical constants exercise finite profiles, not the proof's
universal analytic constants. The large fixtures are literal-realizable
prefix histograms. No claim of exhaustive UD classification.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb
import random
from switch_rank26 import (P,Q,clean,mass,tails,at,expand,subtract,
                            unit_groups,choose_groups,sp,hist,profile,diag)


def interval(a):
    inds=[i for i,n in enumerate(a) if n]
    return not inds or inds == list(range(inds[0],inds[-1]+1))


def descend(a,w):
    w=F(w); s=[0]*len(a)
    for i,n in enumerate(a):
        s[i]=min(n,int(w*(1<<i)))
        w-=F(s[i],1<<i)
    assert w==0,(a,w)
    return clean(s)


def pay(a,w,T=None):
    """One exact payment; contiguous stock and feasible low-zone target.

    If the resulting mass is large, protect one interior coin per rank.
    While escaping rank one, also protect a rank-two endpoint when possible.
    For mixed payment remove the fractional part of w first, then use an
    ordered list of full (rank-zero) units. High-only payment uses rank-three
    units and no rank < T. Returns retained counts, selected counts, flag.
    """
    assert a and min(a)>=0 and interval(a)
    x=expand(a); w=F(w); post=mass(x)-w
    assert post>0 and w>=0
    maxold=len(a)-1
    assert w*(1<<min(3,maxold+1))==int(w*(1<<min(3,maxold+1)))
    top=maxold==1 and at(a,1)>=2 and post>=2
    protect=post>=2 and (maxold>=2 or top)
    high=False
    if not protect:
        assert T is None
        sel=descend(x,w)
    else:
        lo=next(i for i,n in enumerate(x) if n); hi=len(x)-1
        keep=[int(lo<i<hi or (top and i==hi)) for i in range(len(x))]
        outside=subtract(x,keep)
        assert interval(outside) and len(outside)==len(x)
        assert mass(keep)<=F(5,4) and mass(outside)>=w
        if T is not None and at(tails(outside),T)>=w:
            units=int(w*8); assert w*8==units
            groups=unit_groups(outside,3)
            sel=choose_groups(groups,units,max(len(outside),4))
            assert all(v==0 for v in sel[:T])
            high=True
        else:
            rem=w-int(w)
            r=descend(outside,rem)
            y=subtract(outside,r)
            groups=unit_groups(y,0)
            whole=choose_groups(groups,int(w),max(1,len(y)))
            sel=clean([at(r,i)+at(whole,i) for i in range(max(len(r),len(whole)))])
    free=subtract(x,sel)
    assert mass(sel)==w and mass(free)==post and interval(free)
    if maxold>=2 or top:
        assert len(free)>=3
    for b in range(len(x)+1):
        assert at(tails(free),b)<=max(F(0),at(tails(x),b)-w)+4,(a,w,b,free)
    if T is not None and not high:
        assert at(tails(free),T)<=5
    return free,clean(sel),high


def layer(h,k):
    return clean([h[k,b] for b in range(min(k,3)+1)])


def signed_sub(a,b):
    return clean([at(a,i)-at(b,i) for i in range(max(len(a),len(b)))])


def reference(h,K):
    """Full signed inventory plus virtual nonnegative injections at rank two.

    At depth k=s+2 inject f_s^- where f_s=[z^s]Delta/(1-z)^3.
    This simultaneously corrects signed rank 2 and all higher descendants.
    """
    g=[1]; E=[]; rows=[[1]]; norm=F(0)
    for k in range(1,K+1):
        g=signed_sub(expand(g),layer(h,k))
        E=expand(E) if E else []
        f=at(g,2)-h[k+1,3] if k>=2 else 0
        if k>=2:
            norm+=abs(f)*P**(k-2)
        E=clean([at(E,i)+(max(0,-f) if i==2 else 0)
                 for i in range(max(len(E),3))])
        corr=clean([at(g,i)+at(E,i) for i in range(max(len(g),len(E)))])
        assert min(corr[2:],default=0)>=0,(k,g,E)
        assert at(tails(corr),1)*P**k>=-P**k
        assert at(tails(corr),3)*P**k<=(Q**2+Q**3)*norm
        rows.append(corr)
    return rows,(Q**2+Q**3)*norm


def head(h,e):
    """Return a real exact-weight head, at e or first predeficit overload.

    Implements A21's first overload repair and the historical axis exchange
    for a disconnected exact head {0,2}. Returns the comparison error in
    normalized mass, bounded by one; no signed state is used as actual stock.
    """
    a=[1]; histstock=[a]; cost=0
    for k in range(1,e+1):
        x=expand(a); sel=layer(h,k); g=signed_sub(x,sel)
        if at(g,1)<0:
            d=-at(g,1); v=at(g,2)
            assert at(g,0)==1 and 4*v>=d*d and not any(g[3:])
            z=max(0,d-2)
            y=[at(sel,i) for i in range(4)]
            y[0]+=1; y[1]-=2+z; y[2]+=2*z
            assert min(y)>=0 and mass(y)==mass(sel)
            a=subtract(x,y); cost+=sum(y)
            assert interval(a) and len(a)==3 and a[-1]>0
            for b in range(4):
                assert at(tails(a),b)<=at(tails(g),b)+1
            return k,a,cost,1,'overload'
        assert min(g,default=0)>=0,(k,g)
        a=g; histstock.append(a); cost+=sum(sel)
    assert a and len(a)<=3
    if not interval(a):
        assert len(a)==3 and a[0]==1 and a[1]==0 and a[2]>0
        j=max(j for j in range(e) if at(histstock[j],1)>0)
        l=j+1; a=histstock[j]; cost=sum(n for (k,b),n in h.items() if k<=j)
        for k in range(l,e+1):
            sel=[at(layer(h,k),i) for i in range(4)]
            oldmass=mass(sel)
            if k==l:
                sel[0]+=1; sel[1]-=2
            else:
                assert sel[1]==1
                sel[1]-=1; sel[2]+=2
            assert min(sel)>=0 and mass(sel)==oldmass
            a=subtract(expand(a),sel); cost+=sum(sel)
        assert a==[0,2,histstock[e][2]] and interval(a)
        return e,a,cost,1,'gap'
    return e,a,cost,0,'exact'


def local_constant3(ds,s0):
    """Exact finite-profile constant for the degree-three moving-cut bound."""
    D=ds[-1]; K=len(ds)-1; C=F(1)
    for s in range(min(s0,K),K+1):
        inv=F(1)/ds[s]
        pp=F(1)
        for k in range(s,K+1):
            C=max(C,(ds[k]-D)*inv/pp/(k-s+1)**3)
            pp*=P
    return (C.numerator+C.denominator-1)//C.denominator


def reset_switch(h):
    W,ds=profile(h); K=len(W)-1; D=ds[-1]
    e=next((i for i,c in enumerate(diag(h)) if c),None)
    if not D:
        assert e is None
        a=[1]
        for k in range(1,K+1):
            a=subtract(expand(a),layer(h,k))
        assert not a
        return ('complete',0,0,0,3)
    assert e is not None and diag(h)[e]>0
    start,a,cost,E0,mode=head(h,e)
    c=min(F(1),D/P**start)
    L=1
    while 10*P**L>c/4 or c/P**L<16:
        L+=1
    first=start+L; T=max(7,L+3)
    rows,B=reference(h,max(K,first)+1)
    err=E0*P**start
    for b in range(max(len(a),len(rows[start]))+1):
        assert at(tails(a),b)*P**start<=at(tails(rows[start]),b)*P**start+err
    CH=(B+err+10*P**start)/D; M=max(4,2*(CH+1))
    C=local_constant3(ds,first); r=T-3; J=r
    while F(comb(J,r),2**(r+1))<2*C*(J+1)**3:
        J+=1
    delta=lambda k:ds[min(k,K)]
    target=lambda k:F(at(W,k),1<<k)
    discard=F(0); resets=run=longest=0; origin=first
    maxrank=len(a)-1; k=start
    while True:
        k+=1; a,sel,high=pay(a,target(k),T if k>first else None)
        cost+=sum(sel); maxrank=max(maxrank,len(sel)-1)
        err+=5*P**k
        if k>first:
            if not high:
                loss=at(tails(a),T)*P**k
                assert loss<=5*P**k
                discard+=loss; a=clean(a[:T]); resets+=1; run=0; origin=k
            else:
                run+=1; longest=max(longest,run)
        assert discard<=D/4 and mass(a)*P**k==delta(k)-discard
        assert interval(a)
        if k>=first:
            assert len(a)>=3
        for b in range(max(len(a),len(rows[k]))+1):
            assert at(tails(a),b)*P**k<=at(tails(rows[k]),b)*P**k+err,(k,b,a,rows[k])
        assert at(tails(a),3)*P**k<=CH*D
        if k<first:
            continue
        if run>=J:
            Z=C*delta(origin)*P**J*(J+1)**3
            assert mass(a)*P**k>=2*Z and delta(k)<=D+Z and delta(k)<=2*D
        if delta(k)<=M*D:
            break
        assert run<J
        if not run:
            assert (mass(a)-at(tails(a),3))*P**k>=delta(k)/2
    cutoff=k; S=mass(a)*P**k; gap=D-discard
    assert gap>=F(3,4)*D and gap/S>=F(3,4)/M
    # Finish using the actual finite-profile slack to stress integer reserves.
    l=0; B0=len(a)-1
    while P**(cutoff+l)>gap/(64*(B0+l+1)):
        l+=1
    for k in range(cutoff+1,cutoff+l+1):
        a,sel,_=pay(a,target(k)); cost+=sum(sel); maxrank=max(maxrank,len(sel)-1)
    b=max(range(len(a)),key=lambda b:F(a[b],1<<b)); mu=P**k/(1<<b)
    n=min(a[b]//2,int(gap/(8*mu)))
    assert n>=1 and n<a[b] and b>0
    a[b]-=n; assert interval(a) and len(a)>=3
    birth=k; tagrank=b+6; last_bad=birth
    for k in range(birth+1,K+1):
        need=target(k)*(1<<tagrank); assert need==int(need)
        cap=n*comb(k-birth-2,4) if k>=birth+6 else 0
        if need>cap:
            last_bad=k
    for k in range(birth+1,last_bad+1):
        a,sel,_=pay(a,target(k)); cost+=sum(sel); maxrank=max(maxrank,len(sel)-1)
    for k in range(last_bad+1,K+1):
        need=target(k)*(1<<tagrank); assert need==int(need)
        if need:
            assert k>=birth+6 and need<=n*comb(k-birth-2,4)
            cost+=int(need); maxrank=max(maxrank,tagrank)
    return mode,resets,longest,cutoff-start,maxrank


def prefix_hist(e,tail,close=True):
    """Realizable prefix histogram: complete rank-three exits until e."""
    h=Counter(); a=[1]; K=e+tail
    for k in range(1,K+1):
        x=expand(a); sel=[0]*len(x)
        if len(x)>3:
            sel[3]=x[3]-int(k==e+3)
        if close and k==K:
            for i in range(min(3,len(x))):
                sel[i]=x[i]
        for b,n in enumerate(sel):
            if n: h[k,b]=n
        a=subtract(x,sel)
    return h


def relative_stress(R,K):
    """At absolute depth R, exact head with ranks (1,R,binom(R,2)).

    It is realized by paying every third-b leaf at its birth. Relative
    profile thereafter pays every available rank-three leaf except one at
    depth 3; close all ranks <=2 at the last layer. No enormous literal tree.
    """
    a=[1,R,comb(R,2)]; g=a[:]; actual=a[:]; h={}; ds=[mass(a)]
    for k in range(1,K+1):
        x=expand(g); sel=[0]*len(x)
        sel[3]=x[3]-int(k==3)
        if k==K:
            for i in range(3): sel[i]=x[i]
        h[k]=sel; g=subtract(x,sel); ds.append(mass(g)*P**k)
    D=ds[-1]; assert D>0
    L=1
    while 10*P**L>D/4 or D/P**L<16: L+=1
    T=max(7,L+3); C=local_constant3(ds,L); J=T-3
    while F(comb(J,T-3),2**(T-2))<2*C*(J+1)**3: J+=1
    CH=1+10/D; M=max(4,2*(CH+1)); g=a[:]; E=F(0); loss=F(0)
    resets=run=longest=0; origin=L
    for k in range(1,K+1):
        w=mass(h[k]); actual,sel,high=pay(actual,w,T if k>L else None)
        g=subtract(expand(g),h[k]); E+=5*P**k
        if k>L:
            if not high:
                drop=at(tails(actual),T)*P**k; assert drop<=5*P**k
                loss+=drop; actual=clean(actual[:T]); resets+=1;run=0;origin=k
            else:
                run+=1;longest=max(longest,run)
        assert loss<=D/4 and mass(actual)*P**k==ds[k]-loss
        for b in range(max(len(actual),len(g))+1):
            assert at(tails(actual),b)*P**k<=at(tails(g),b)*P**k+E
        assert at(tails(actual),3)*P**k<=CH*D
        if k<L: continue
        if run>=J:
            Z=C*ds[origin]*P**J*(J+1)**3
            assert mass(actual)*P**k>=2*Z and ds[k]<=D+Z and ds[k]<=2*D
        if ds[k]<=M*D:
            assert resets>0
            print('symbolic width',R,'gap',D,'reset count',resets,'high run',longest,'switch',k,flush=True)
            return resets,longest
        assert run<J
        if not run:
            assert (mass(actual)-at(tails(actual),3))*P**k>=ds[k]/2
    raise AssertionError('no switch')


def main():
    rng=random.Random(262026121503)
    ntest=nhigh=0
    # Exact random tests on contiguous stocks with legitimate root-axis count.
    for _ in range(4000):
        lo=rng.randrange(5); hi=lo+rng.randrange(9)
        a=[0]*lo+[rng.randrange(1,20) for i in range(lo,hi+1)]
        if lo==0:a[0]=1
        m=mass(expand(a)); den=1<<min(3,hi+1)
        top=int(m*den)
        if top<1: continue
        w=F(rng.randrange(top),den)
        T=rng.randrange(4,10) if hi>=2 and m-w>=2 else None
        f,s,h=pay(a,w,T); ntest+=1; nhigh+=h
    pool=[''.join(w) for k in range(1,9) for w in product('ab',repeat=k)
          if w.count('b')<=3]
    modes=Counter(); resets=0; rank=0
    for _ in range(900):
        C=rng.sample(pool,rng.randrange(1,12))
        if sp(C):
            mode,r,run,cut,cap=reset_switch(hist(C)); modes[mode]+=1; resets+=r;rank=max(rank,cap)
    # Genuine mixed one-b overload from the Shor endpoint fixture.
    pairs={0:[0,1,7,13,14],3:[0,2,4,6],8:[0,2,4,6],11:[0,1,2]}
    C=['a'*i+'b'+'a'*j for i,js in pairs.items() for j in js]
    assert sp(C); result=reset_switch(hist(C));modes['Shor']+=1
    print('Shor post-defect overload',result,flush=True)
    # All-bias artificial long predeficit overload, not a literal UD witness.
    # Counts of one-b source words force a collision. Included only as a test
    # of the local first-overload repair with profile-specific constants.
    h=Counter({(1,1):1,(4,1):4}); H=J=0; E=32
    for s in range(E):
        H+=1-h[s+1,1]; J+=H
        assert J>=0
        if J:h[s+3,3]=J
    result=reset_switch(h); assert result[0]=='overload';modes['scalar-overload']+=1
    print('scalar predeficit overload (not UD)',result,flush=True)
    # Explicit disconnected exact head: A21's repair is exercised even if
    # random sampling never hits it. A literal prefix histogram suffices.
    h=Counter({(2,1):2,(3,3):1,(4,3):0})
    # This profile has exact head {aa,bb} at e=2 (rank 3 version).
    # Force first defect at e by one rank-3 missing exit; test head directly.
    k,a,cost,err,mode=head(h,2); assert mode=='gap' and a==[0,2,1]
    modes['head-gap-fixture']+=1
    for e in (3,12,60,200):
        h=prefix_hist(e,45); result=reset_switch(h)
        modes['prefix']+=1;resets+=result[1];rank=max(rank,result[-1])
        print('prefix head',e,result,flush=True)
    for R in (10**6,10**10,10**14):
        r,l=relative_stress(R,120);resets+=r
    print('PASS',ntest,'exact payments',nhigh,'high-only;',dict(modes),resets,'resets; max observed absolute rank',rank,flush=True)

if __name__=='__main__':main()
