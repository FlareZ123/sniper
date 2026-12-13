#!/usr/bin/env python3
"""Exact histogram/slot diagnostics for GapLaneHall89 (not a proof)."""
from collections import Counter, defaultdict
from fractions import Fraction
from math import comb
from random import Random
P=Fraction(2,3); Q=1-P; EPS=Fraction(1,324)
def weak_comps(n,k):
    if k==1:
        yield (n,); return
    for i in range(n+1):
        for x in weak_comps(n-i,k-1): yield (i,)+x
def sp(code):
    c=set(code); r={v[len(u):] for u in c for v in c if v!=u and v.startswith(u)}; seen=set()
    while r:
        if '' in r or c&r: return False
        key=frozenset(r)
        if key in seen: return True
        seen.add(key)
        r={v[len(u):] for u in r for v in c if v.startswith(u)} | {u[len(v):] for u in r for v in c if u.startswith(v)}
    return True
def greedy_rank01(targets):
    free=[1]; cost=0
    for k in range(1,max(targets,default=0)+1):
        new=[0]*(k+1)
        for b,v in enumerate(free): new[b]+=v; new[b+1]+=v
        a,b=targets.get(k,(0,0)); need=a*2**k+b*2**(k-1)
        for j,c in enumerate(new):
            v=min(c,need//2**(k-j)); new[j]-=v; need-=v*2**(k-j); cost+=v
        assert need==0
        nz=[i for i,v in enumerate(new) if v]
        assert nz==list(range(nz[0],nz[-1]+1)) if nz else True
        free=new
    return cost
def assignment(C,d,r=1,M=1):
    L=1
    while 2**(d-2)*M*P**L/Q**r>EPS/2: L+=1
    H=defaultdict(Counter); D=[]
    for w in C:
        parts=w.split('b'); b=len(parts)-1
        assert 1<=b<=d
        if b<d: D.append((len(w),b)); continue
        g=tuple(map(len,parts[1:-1])); s=len(parts[0])+len(parts[-1]); H[g][s]+=1
    gs=set(H)
    for t in range(max((n-L-d+1 for n,b in D),default=-1)+1): gs.update(weak_comps(t,d-1))
    slots=[]; targets={}; hs={}
    for g in gs:
        c=H[g]; m=0
        while c[m]: assert c[m]==1; m+=1
        h=sum(g)+m+d-1; hs[g]=h
        tail=defaultdict(lambda:[0,0])
        for s,v in c.items():
            if s>m and v: tail[s-m+1][1]+=v
        assert sum((b*Q*P**(k-1) for k,(a,b) in tail.items()),Fraction())<=1-EPS
        assert all(b<=3*k for k,(a,b) in tail.items())
        targets[g]=tail
        for u in range(max((n-h-L for n,b in D),default=-1)+1):
            for i in range(M*comb(u+r-1,r-1)): slots.append((h+L+u,g,u,i))
    slots.sort(); D.sort()
    if len(slots)<len(D) or any(slots[i][0]>n for i,(n,b) in enumerate(D)): return False,L
    charged=defaultdict(Fraction); actual=defaultdict(Fraction)
    for (release,g,u,i),(n,b) in zip(slots,D):
        k=n-hs[g]; copies=2**(d-1-b); targets[g][k][0]+=copies
        charged[g]+=copies*P**(release-hs[g]); actual[g]+=copies*P**k
        assert (2**(hs[g]-d+1))*(copies*2**k)==2**(n-b)
    for g,tail in targets.items():
        assert actual[g]<=charged[g]<=EPS/2
        assert sum((a*P**k+b*Q*P**(k-1) for k,(a,b) in tail.items()),Fraction())<=1-EPS/2
        cum=0
        for k in sorted(tail):
            cum+=tail[k][0]
            assert cum<=2**(d-2)*M*(comb(k-L+r,r) if k>=L else 0)
        if tail: greedy_rank01(tail)
    return True,L
SHOR=[(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),(8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)]
if __name__=='__main__':
    count=0
    for d in [2,3,4]:
        for r in [1,2]:
            for M in [1,2]:
                if d==4 and r==2: continue
                C=['a'*i+'b'*d+'a'*j for i,j in SHOR]+['a'*33+'ba']
                assert sp(C)
                ok,L=assignment(C,d,r,M)
                assert ok,(d,r,M,L); count+=1
    _,L=assignment(['bb'],2)
    for e in [10,30,100,250]:
        s0=e+L; K=s0+8
        C=['a'*i+'b'+'a'*g+'b' for i in range(K+1) for g in range(K-i+1) if not(i>=e and g==0) and i!=s0]+['a'*s0+'b']
        assert assignment(C,2)[0]; count+=1
        f=Counter(); n1=Counter(); n2=Counter(w.count('a') for w in C if w.count('b')==2); n1[s0]=1
        for s in range(K+2):
            f[s]=s+1-(s>=s0)-n2[s]
            expected=0 if s<e or s==s0 else 1 if s<=K else s
            assert f[s]==expected
    rng=Random(892024)
    accepted=0
    for t in range(100):
        d=2; C=['a'*i+'b'+'a'*g+'b' for i in range(8) for g in range(8) if rng.random()<.3]
        C+=['a'*i+'b' for i in rng.sample(range(25,41),rng.randint(1,5))]
        ok,L=assignment(C,d,r=1,M=2)
        if ok: accepted+=1
        count+=1
    print('PASS',count,'structured cases;',accepted,'of 100 random prefix mixed families satisfy Hall; exact rational mass and rank-greedy replay')
