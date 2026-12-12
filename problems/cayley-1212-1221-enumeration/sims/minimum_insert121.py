#!/usr/bin/env python3
"""Exact minimum-triple insertion and independent literal tests for saturated 1221 diagrams.
A token 3*a+j represents opening (j=0), assigned marker (1), closing (2)
of lower rank a, with ranks 0..n-1 and implicit exterior root n.
"""
from collections import Counter
from itertools import combinations_with_replacement
import argparse
import random


def describe(w):
    n = len(w)//3
    N = 3*n
    pos = [0]*N
    for s, token in enumerate(w, 1):
        pos[token] = s
    f = pos[::3]+[0]
    m = pos[1::3]
    l = pos[2::3]+[N+1]
    par = [min(b for b in range(n+1) if f[b]<f[a]<l[a]<l[b]) for a in range(n)]
    anc = [0]*(n+1)
    anc[n] = 1<<n
    for a in reversed(range(n)):
        assert par[a]>a, (w,a,par[a])
        anc[a] = (1<<a) | anc[par[a]]
    active = [min(a for a in range(n+1) if f[a]<=j<l[a]) for j in range(N+1)]
    free = [0]
    for s, x in enumerate(w,1):
        a,kind=divmod(x,3)
        free.append(free[-1]+(kind!=1 and not any(f[b]<s<l[b] for b in range(a))))
    bases = sorted((a for a in range(n) if par[a]==n),key=f.__getitem__)
    extra = [a for a in range(n) if par[a]!=n]
    bonds = [False]*(max(0,len(bases)-1))
    for a in extra:
        support=[i for i,b in enumerate(bases) if f[a]<l[b] and f[b]<l[a]]
        assert support and support==list(range(support[0],support[-1]+1)) and len(support)<=3
        for i in range(support[0],support[-1]): bonds[i]=True
    crossing=[f[bases[i+1]]<l[bases[i]] for i in range(len(bases)-1)]
    assert all(not x or y for x,y in zip(bonds,crossing))
    return n,f,m,l,par,anc,active,free,bases,extra,bonds,crossing


def literal_valid(w):
    """Independent check by the reconstructed actual word and latest-closing witness."""
    n=len(w)//3
    pos=[0]*len(w)
    for j,x in enumerate(w,1):pos[x]=j
    f=pos[::3]+[0]; l=pos[2::3]+[len(w)+1]
    if any(not f[a]<pos[3*a+1]<l[a] for a in range(n)):
        return False
    p=[min(b for b in range(n+1) if f[b]<f[a]<l[a]<l[b]) for a in range(n)]
    if any(p[a]<=a for a in range(n)):
        return False
    full=[n]+[p[x//3] if x%3==1 else x//3 for x in w]+[n]
    for a in range(n):
        seen=set()
        for b in full[f[a]+1:l[a]]:
            if b>a:
                if b in seen:return False
                seen.add(b)
    for a in range(n):
        j=pos[3*a+1]; b=p[a]
        wit=[c for c in range(b) if f[c]<j<l[c]]
        if not wit or max(wit,key=l.__getitem__)!=a:return False
    return True


def rectangles(desc):
    n,f,m,l,par,anc,active,*_=desc
    for j,b in enumerate(active):
        L,R=f[b],l[b]-1
        for a,s in enumerate(m):
            if not (anc[b]>>a)&1:
                if s<=j:L=max(L,s)
                else:R=min(R,s-1)
        assert L<=j<=R
        yield L,j,R,b


def build(w,i,j,k):
    out=[]
    for g in range(len(w)+1):
        if g==i:out.append(0)
        if g==j:out.append(1)
        if g==k:out.append(2)
        if g<len(w):out.append(w[g]+3)
    return tuple(out)


def insertions(desc):
    for L,j,R,b in rectangles(desc):
        for i in range(L,j+1):
            for k in range(j,R+1):
                yield i,j,k,b


def units(desc):
    n,f,m,l,par,anc,active,free,bases,extra,bonds,crossing=desc
    if not bases:return []
    out=[]; start=0
    for i,yes in enumerate(bonds):
        if not yes:out.append(bases[start:i+1]);start=i+1
    out.append(bases[start:])
    return out


def connected(desc):
    return bool(desc[8]) and all(desc[10])


def type_class(desc,i,j,k,b):
    n,f,m,l,par,anc,active,free,bases,extra,bonds,crossing=desc
    r=len(units(desc))
    if b!=n:
        sup=[s for s,a in enumerate(bases) if i<l[a] and f[a]<=k]
        assert sup and len(sup)<=3 and sup==list(range(sup[0],sup[-1]+1))
        conn=all(yes or (sup[0]<=s<sup[-1]) for s,yes in enumerate(bonds))
        return conn,len(bases),len(extra)+1,r,False
    # New smallest base. It cannot contain an old span, and lies at a root gap.
    left=[a for a in bases if l[a]<=j]
    right=[a for a in bases if f[a]>j]
    assert len(left)+len(right)==len(bases)
    aleft=[a for a in extra if l[a]<=j]
    aright=[a for a in extra if f[a]>j]
    assert len(aleft)+len(aright)==len(extra)
    # Every old bond must remain; the seam, if any, is replaced by two new bonds.
    seam=len(left)-1
    conn=all(yes or (left and right and s==seam) for s,yes in enumerate(bonds))
    if left:conn=conn and any(i<l[a] for a in aleft)
    if right:conn=conn and any(f[a]<=k for a in aright)
    return bool(conn),len(bases)+1,len(extra),r,True


def exact_bridges(desc):
    """Weighted insertion histogram by local one-, two-, three-unit bridge formula.
    Used only when the resulting diagram is support connected.  Independent of
    the rectangular enumeration (except one-unit internal extra insertion).
    """
    n,f,m,l,par,anc,active,free,bases,extra,bonds,crossing=desc
    U=units(desc); r=len(U); N=3*n
    out=Counter()
    # Type B: minimum base, at a root gap.  One or two predecessor units.
    if r==0:
        out[True,0,0]+=1
    elif r<=2:
        for j,b in enumerate(active):
            if b!=n:continue
            left=[a for a in bases if l[a]<=j]; right=[a for a in bases if f[a]>j]
            if r==1 and left and right:continue
            if r==2 and (not left or not right or len(left)!=len(U[0])):continue
            L=max((s for s in m if s<=j),default=0)
            R=min((s-1 for s in m if s>j),default=N)
            imax=j; kmin=j
            if left:
                ends=[l[a] for a in extra if l[a]<=j]
                if not ends:continue
                imax=min(imax,max(ends)-1)
            if right:
                starts=[f[a] for a in extra if f[a]>j]
                if not starts:continue
                kmin=max(kmin,min(starts))
            for i in range(L,imax+1):
                for k in range(kmin,R+1):
                    out[True,r,free[k]-free[i]]+=1
    # Type E: crossing bonds forced between units.  No root gap insertion.
    if r==0 or r>3 or not all(crossing):return out
    if r==1:
        for L,j,R,b in rectangles(desc):
            if b==n:continue
            for i in range(L,j+1):
                for k in range(j,R+1):out[False,1,free[k]-free[i]]+=1
        return out
    if r==3:
        # The middle unit must be a bare base atom; otherwise the new minimum
        # would contain at least one of its extra spans.
        if len(U[1])!=1:return out
        b=U[1][0]
        if any(f[b]<f[a]<l[a]<l[b] for a in extra):return out
        a=U[0][-1]; c=U[2][0]
        out[False,3,(a<b)+(c<b)]+=2+(b<a)+(b<c)
        return out
    # r=2: the old seam has adjacent endpoints B.open, A.close.
    a=U[0][-1]; b=U[1][0]; s=f[b]
    assert l[a]==s+1
    # Entire new triple in the single overlap gap.
    out[False,2,0]+=1
    # A-only: left endpoint and marker in the terminal fringe of the left unit;
    # optionally put the marker in the seam itself if a<b.
    L=max(f[a],max((x for c,x in enumerate(m) if c!=a and x<s),default=0))
    for i in range(L,s):
        number=sum(active[j]==a for j in range(i,s))+(a<b)
        if number:out[False,2,free[s-1]-free[i]+(b<a)]+=number
    # B-only, reflected.  The seam opening endpoint is outside the new interval,
    # while A.close lies inside it.  Use the prefix of the right unit.
    R=min(l[b]-1,min((x-1 for c,x in enumerate(m) if c!=b and x>s),default=N))
    for k in range(s+1,R+1):
        number=sum(active[j]==b for j in range(s+1,k+1))+(b<a)
        if number:out[False,2,free[k]-free[s+1]+(a<b)]+=number
    return out


def check(nmax, brute_n, sample, seed):
    rng=random.Random(seed)
    words=[()]
    stats=Counter()
    for n in range(nmax+1):
        print('level',n,'all',len(words),flush=True)
        hist=Counter(); bridge=Counter(); next_words=[]
        for w in words:
            d=describe(w);e=2*n-d[7][-1]
            if connected(d):hist[len(d[8]),len(d[9]),e]+=1
            allowed={(i,j,k):(b) for i,j,k,b in insertions(d)}
            if n<=brute_n:
                for i,j,k in combinations_with_replacement(range(len(w)+1),3):
                    assert ((i,j,k) in allowed)==literal_valid(build(w,i,j,k)),(w,i,j,k)
                    stats['literal']+=1
            elif rng.random()<sample:
                for _ in range(10):
                    i,j,k=sorted(rng.randrange(len(w)+1) for _ in range(3))
                    assert ((i,j,k) in allowed)==literal_valid(build(w,i,j,k)),(w,i,j,k)
                    stats['literal']+=1
            local=Counter()
            for (i,j,k),b in allowed.items():
                c,p,q,r,isbase=type_class(d,i,j,k,b)
                inc=d[7][k]-d[7][i]
                if c:
                    assert r<=2 if isbase else r<=3
                    local[isbase,r,inc]+=1
                    bridge[p,q,isbase,r,e+inc]+=1
                if n<nmax:
                    w2=build(w,i,j,k)
                    next_words.append(w2)
                    if n<=brute_n or rng.random()<sample:
                        d2=describe(w2)
                        assert connected(d2)==c
                        assert (len(d2[8]),len(d2[9]))==(p,q)
                        assert 2*(n+1)-d2[7][-1]==e+inc
                        stats['update']+=1
            direct=exact_bridges(d)
            assert direct==local,(w,direct,local)
            stats['bridge']+=1
        print('connected polynomial',dict(sorted(hist.items())),flush=True)
        if n==nmax:
            print('next connected bridge totals',dict(sorted(bridge.items())),flush=True)
        if n<nmax:
            assert len(next_words)==len(set(next_words))
        words=next_words
    print('PASS',dict(stats))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--nmax',type=int,default=4);ap.add_argument('--brute-n',type=int,default=3);ap.add_argument('--sample',type=float,default=0.01);ap.add_argument('--seed',type=int,default=121);a=ap.parse_args();check(a.nmax,a.brute_n,a.sample,a.seed)
