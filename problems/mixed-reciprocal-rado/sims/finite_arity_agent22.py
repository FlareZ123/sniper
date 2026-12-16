#!/usr/bin/env python3
"""Exact symbolic interval and sparse reciprocal certificates for P5.2.
Generate the residual bank with residual_bank_agent22.cpp, then run this file.
All arithmetic affecting certification is integer or Fraction; no floating point.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import gcd,isqrt
from heapq import heappush,heappop
from functools import lru_cache
from bisect import bisect_left,bisect_right
from pathlib import Path
import argparse,mmap
BANK_DIR=Path('/tmp/rado22')

@lru_cache(None)
def bank(b):
    import mmap
    with (BANK_DIR / f'bank-{b}.bin').open('rb') as f:
        m=mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ)
    a=memoryview(m).cast('Q');bb,L=a[:2];assert bb==b
    at=2;rs=[]
    for j in range(b):
        n=a[at];at+=1;rs.append(a[at:at+n]);at+=n
    assert at==len(a)
    return L,rs

def ceildiv(x,y):return -(-x//y)
def merge(ints):
    out=[]
    for lo,hi in sorted(ints):
        if lo>hi:continue
        if out and out[-1][1]+1>=lo:out[-1]=(out[-1][0],max(out[-1][1],hi))
        else:out.append((lo,hi))
    return out

def subtract(ints,covers):
    out=[]
    covers=merge(covers)
    i=0
    for lo,hi in ints:
        while i<len(covers) and covers[i][1]<lo:i+=1
        j=i
        while j<len(covers) and covers[j][0]<=hi:
            a,b=covers[j]
            if lo<a:out.append((lo,min(hi,a-1)))
            lo=max(lo,b+1)
            if lo>hi:break
            j+=1
        if lo<=hi:out.append((lo,hi))
    return out

@lru_cache(None)
def divisors(n):
    ds=[1];p=2
    while p*p<=n:
        if n%p==0:
            base=ds[:];v=1
            while n%p==0:n//=p;v*=p;ds.extend(v*d for d in base)
        p=3 if p==2 else p+2
    if n>1:ds.extend(n*d for d in ds[:])
    return ds

def intervals(l,b,L,rs):
    """Greedy union of exact integer intervals; search only endpoints by binary search."""
    k=l+1;out=[]
    while True:
        reach=k-1;nextlo=None
        for j,ar in enumerate(rs):
            if not ar:continue
            t=l-j;assert t>0
            num=t*L
            # Largest mean whose interval contains k.
            rlo=ceildiv(num,k*l*b-1);rhi=num//(k*b)
            i=bisect_left(ar,rlo)
            if i<len(ar) and ar[i]<=rhi:
                reach=max(reach,num//(ar[i]*b))
            # Earliest interval starting strictly after k.
            i=bisect_right(ar,(num-1)//(k*l*b-1))-1
            if i>=0:
                r=ar[i];lo=ceildiv(num+r,r*l*b);hi=num//(r*b)
                assert lo>k and lo<=hi
                if nextlo is None or lo<nextlo:nextlo=lo
        if reach>=k:
            out.append((k,reach));k=reach+1
        elif nextlo is not None:k=nextlo
        else:break
    return merge(out)

def seeds(l,b,L,rs):
    S={b}|{l*i for i in range(1,b)}
    for j,ar in enumerate(rs):
        if not ar:continue
        t=l-j;num=t*L
        for r in divisors(num):
            i=bisect_left(ar,r)
            if i<len(ar) and ar[i]==r:S.add(num//r)
    return sorted(S)

def segments(l,I,overrides={}):
    K=max(hi for lo,hi in I[l])+1
    cuts={l+1,K}
    for ints in I.values():
        for lo,hi in ints:
            if lo<K:cuts.add(lo)
            if hi+1<K:cuts.add(hi+1)
    for k in overrides:cuts.update((k,k+1))
    xs=sorted(cuts);out=[]
    for lo,hi0 in zip(xs,xs[1:]):
        hi=hi0-1
        a=max(b for b in range(3,l+1) if not any(x<=lo<=y for x,y in I[b]))
        if lo==hi:a=max(a,overrides.get(lo,0))
        if out and out[-1][2]==a:out[-1]=(out[-1][0],hi,a)
        else:out.append((lo,hi,a))
    return out,K

def cert_table(b,V,S):
    d=V-b
    coins=[x-b for x in S if b<x<V]
    dist=[None]*d;dist[0]=(0,0)
    heap=[(0,0,0)]
    while heap:
        w,s,r=heappop(heap)
        if dist[r]!=(w,s):continue
        for x in coins:
            v=(r+x)%d;cost=(w+d-x,s+x)
            if dist[v] is None or cost<dist[v]:dist[v]=cost;heappush(heap,(*cost,v))
    g=gcd(b,d)
    mx=[]
    for r in range(g):
        L=dist[r::g]
        mx.append(None if any(x is None for x in L) else (max(x[0] for x in L),max(x[1] for x in L)))
    return dist,mx

def candidates(l,b,S):
    V={l*(b-1)}
    for bound in (l*l,2*l*l,4*l*l,8*l*l):
        i=bisect_right(S,bound)-1
        if i>=0 and S[i]>b:V.add(S[i])
    return sorted(V)

def coverage(l,a,b,lo,hi,S,table):
    cov=[]
    for V,(dist,mx) in table.items():
        d=V-b;g=gcd(b,d)
        for T in S[bisect_left(S,lo*b):bisect_right(S,hi*l*a)]:
            p=mx[T%g]
            if p is None:continue
            w,s=p
            L=max(lo,ceildiv(max(T,V),l*a),ceildiv(T+w,V))
            U=min(hi,(T-s)//b)
            if L<=U:cov.append((L,U))
    return merge(cov)

def fast(l,a,b,k,S,table):
    N=k*l*a;Q=k*b;P=min(k,(b*(k-1))//(l-1)+1);H=Q+P-b
    for T in S[bisect_left(S,Q):bisect_right(S,N)]:
        if T==Q or T>=H:return True
        x=T-Q
        for V,(dist,mx) in table.items():
            if V>N:continue
            d=V-b;v=dist[x%d]
            if v is not None and x>=v[1] and k*d-x>=v[0]:return True
    return False

def residuals(l,b,extras,Q,N):
    """All (t,rho) with positive high t and Q<=t/rho<=N; flag full-small blue solution."""
    L,rs=bank(b);extras=tuple(sorted(extras));out=set();full=False
    def add(alpha,m):
        nonlocal full
        for j,ar in enumerate(rs):
            t=l-j-m
            if t<0:break
            if not ar:continue
            v=alpha*L
            if t==0:
                if v.denominator==1:
                    i=bisect_left(ar,v.numerator)
                    if i<len(ar) and ar[i]==v.numerator:full=True
                continue
            lower=v+F(t*L,N);upper=v+F(t*L,Q)
            lo=ceildiv(lower.numerator,lower.denominator);hi=upper.numerator//upper.denominator
            if lo>hi:continue
            for r in ar[bisect_left(ar,lo):bisect_right(ar,hi)]:
                rho=F(r,L)-alpha
                assert rho>0 and Q<=t/rho<=N
                out.add((t,rho))
    def counts(at,alpha,m):
        if alpha>1:return
        if at==len(extras):add(alpha,m);return
        x=extras[at]
        for z in range(l-m+1):
            a=alpha+F(z,x)
            if a>1:break
            counts(at+1,a,m+z)
    counts(0,F(0),0)
    # A target among extras uses only larger extras as small inputs.
    for i,y in enumerate(extras):
        def gen(at,r,t):
            nonlocal full
            if at==len(extras):
                if r==0 and t==0:full=True
                elif r>0 and t>0 and Q<=t/r<=N:out.add((t,r))
                return
            x=extras[at]
            for z in range(t+1):
                rho=r-F(z,x)
                if rho<0:break
                gen(at+1,rho,t-z)
        gen(i+1,F(1,y),l)
    return out,full

def forced(l,k,a,b,S,cap0=128,verbose=False):
    N=k*l*a;Q=k*b;P=min(k,(b*(k-1))//(l-1)+1);H=Q+P-b
    red=set(x for x in S if x<=N)
    blue=set(range(1,b))|{Q}
    cap=max([cap0]+[x-Q for x in red if Q<=x<H])
    # Restrict to a bounded relevant window near b and Q, and dilation edges.
    lo=set(range(b,b+cap+1));hi=set(range(Q,min(N,Q+cap)+1))
    V=lo|hi|red|blue|{k,k+1,k*a}
    for x in list(V):
        if x*l<=N:V.add(x*l)
        if x%l==0:V.add(x//l)
    V={x for x in V if 1<=x<=N}
    red.update(x for x in V if P<=x<=k*a)
    blue.update(x for x in V if H<=x<=N)
    def isblue(x):return x in blue or H<=x<=N
    def isred(x):return x in red or P<=x<=k*a
    rcache={}
    def res(extras):
        key=tuple(sorted(extras))
        if key not in rcache:rcache[key]=residuals(l,b,key,Q,N)
        return rcache[key]
    def contradiction():return bool(red&blue) or any(H<=x<=N for x in red) or any(P<=x<=k*a for x in blue)
    for rounds in range(1,20):
        old=len(red),len(blue)
        if contradiction():return True,rounds,'colors'
        # Dilation pair (x,ell*x): a blue member forces the other red.
        for x in V:
            if x*l<=N and isblue(x):red.add(x*l)
            if x%l==0 and isblue(x):red.add(x//l)
        if contradiction():return True,rounds,'dilation'
        # Any known red target in [Q,H) may be used for bounded-offset additive forcing.
        # Limit cap for new targets; omitting a rule cannot create a contradiction.
        targets={x-Q for x in red if Q<=x<=Q+cap}
        bound=max(targets,default=cap)
        increments=sorted({x-b for x in red if b<x<=b+max(cap,bound)})
        # Include the forced red interval where it meets this small increment window.
        increments=sorted(set(increments)|set(range(max(1,P-b),min(cap,k*a-b)+1)))
        mask=(1<<(cap+1))-1;sums=[1]
        for _ in range(min(k,cap)):
            prev=sums[-1];v=prev
            for d in increments:
                if d<=cap:v|=prev<<d
            v&=mask
            if v==prev:break
            sums.append(v)
        for h in range(min(cap,N-Q)+1):
            if sums[-1]>>h&1:blue.add(Q+h)
        if contradiction():return True,rounds,'red sum'
        tr=sum(1<<d for d in targets)
        for x in lo-red-blue:
            d=x-b
            if d<=0 or d>bound:continue
            for m in range(1,min(k,bound//d)+1):
                if (sums[min(k-m,len(sums)-1)]<<(m*d))&tr:blue.add(x);break
        if contradiction():return True,rounds,'reverse sum'
        # Blue extra small values are bounded. Enumerate exact residuals for the
        # old small set plus those blue extras (only a modest prefix needed).
        extras=tuple(sorted(x for x in blue if b<x<Q and x<=b+cap))
        # Monotone restriction: use first 4 extras to keep enumeration bounded.
        extras=extras[:4]
        R,full=res(extras)
        if full:return True,rounds,'all small'
        bh=sorted(x for x in blue if Q<=x<=N)
        # Forced red high values from one repeated denominator or two-value identity.
        for t,r in R:
            M=t/r
            if M.denominator==1:
                x=M.numerator
                if isblue(x):return True,rounds,'equal high'
                red.add(x)
            for x in bh:
                for m in range(1,t):
                    rho=r-F(m,x)
                    if rho<=0:break
                    z=F(t-m)/rho
                    if z.denominator==1 and 1<=z<=N:
                        y=z.numerator
                        if isblue(y):return True,rounds,'two high'
                        red.add(y)
        if contradiction():return True,rounds,'high forcing'
        # If an additional low denominator were blue, search an all-small or
        # equal-high solution with known blue high denominator. This forces it red.
        # Work only on offsets relevant to an existing red target, plus a small prefix.
        bound=min(cap,max(16,max((x-Q for x in red if Q<=x<=Q+cap),default=0)))
        for x in range(b+1,b+bound+1):
            if isred(x) or isblue(x):continue
            R1,full=res(tuple(sorted(set(extras)|{x})))
            good=full
            if not good:
                for t,r in R1:
                    M=t/r
                    if M.denominator==1 and isblue(M.numerator):good=True;break
                    # A known blue Q or small blue offset and another high blue.
                    for X in bh[:32]:
                        for m in range(1,t):
                            rho=r-F(m,X)
                            if rho<=0:break
                            Y=F(t-m)/rho
                            if Y.denominator==1 and Q<=Y<=N and isblue(Y.numerator):good=True;break
                        if good:break
                    if good:break
            if good:red.add(x)
        if contradiction():return True,rounds,'low forcing'
        if verbose:print('round',rounds,'red low',[x for x in sorted(red) if b<=x<=b+bound],'red hi',[x-Q for x in sorted(red) if Q<=x<Q+cap+1],'blue low',[x for x in sorted(blue) if b<=x<=b+bound],flush=True)
        if old==(len(red),len(blue)):break
    return False,rounds,('low',sorted(x for x in blue if b<=x<=b+cap),'targets',sorted(x-Q for x in red if Q<=x<=Q+cap))

def prime_factors(x):
    p=2
    while p*p<=x:
        if x%p==0:
            yield p
            while x%p==0:x//=p
        p=3 if p==2 else p+2
    if x>1:yield x

def semigroup_gap(G):
    G=set(G)
    if not G:return True
    if min(G)<=0:return False
    U=max(G)
    S=[h for h in range(U+1) if h not in G]
    return all(x+y not in G for x in S for y in S)

def certify(l,k,b,G,verbose=False):
    Q=k*b;N=k*l*b-1;G=set(G)
    assert semigroup_gap(G) and (not G or b+max(G)<Q and Q+max(G)<=N and 2*Q-b>Q+max(G))
    R,full=residuals(l,b,[b+h for h in G],Q,N)
    if full:return False,'all small'
    pins=[]
    for t,r in sorted(R):
        M=F(t)/r;delta=t-r*Q
        if not 0<=delta<1:return False,('large delta',t,r,M,delta)
        U=min(N-Q,int(Q*delta/(1-delta)))
        for h in range(int(M-Q)+1):
            if h in G or h>U:continue
            x=Q+h
            p=next((p for p in prime_factors(x) if p>t and r.denominator%p!=0 and (Q+U)//p-(Q-1)//p==1),None)
            if p is None:return False,('unisolated low',t,r,M,U,h)
            pins.append((t,str(r),U,h,p))
    if verbose:print('REPAIR',l,k,b,sorted(G),'states',sorted((t,str(r))for t,r in R),'pins',pins,flush=True)
    return True,pins

def search(l,k,b,cap=12):
    for n in range(1,cap+1):
        for tail in range(1<<(n-1)):
            G={n}|{i+1 for i in range(n-1) if tail>>i&1}
            if not semigroup_gap(G):continue
            ok,pins=certify(l,k,b,G)
            if ok:
                certify(l,k,b,G,True);return G
    return None

# Explicit certified noninterval lower colorings. A key (ell,k,b) maps to
# the positive gap set of its numerical semigroup.
REPAIRS={(21,3207,11):{1,3},(21,66621,17):{1,3},(25,90847,17):{1,3},(26,5483,13):{1},(29,67,5):{1}}

def solve(l,explore=False):
    I={};S={};counts={}
    for b in range(3,l+1):
        L,rs=bank(b);I[b]=intervals(l,b,L,rs);S[b]=seeds(l,b,L,rs);counts[b]=sum(map(len,rs))
    segs,K=segments(l,I)
    print('ELL',l,'K',K,'distinct residuals',sum(counts.values()),'seeds',sum(map(len,S.values())),flush=True)
    print('canonical',segs,flush=True)
    tables={b:{V:cert_table(b,V,S[b]) for V in candidates(l,b,S[b])} for b in range(4,l+1)}
    total=remaining=sparse_count=0;bad=[];overrides={};used=[]
    for lo,hi,a in segs:
        for b in range(a+1,l+1):
            total+=hi-lo+1
            cov=coverage(l,a,b,lo,hi,S[b],tables[b]);rem=subtract([(lo,hi)],cov)
            n=sum(y-x+1 for x,y in rem);remaining+=n
            assert n<=100000,('large uncovered interval',l,a,b,rem,n)
            for x,y in rem:
                for k in range(x,y+1):
                    if fast(l,a,b,k,S[b],tables[b]):continue
                    sparse_count+=1
                    ok,rounds,info=forced(l,k,a,b,S[b])
                    if ok:continue
                    G=REPAIRS.get((l,k,b))
                    if G is None and explore:
                        if isinstance(info,tuple) and info[0]=='low':
                            candidate={x-b for x in info[1]}
                            if semigroup_gap(candidate) and (not candidate or max(candidate)<40):
                                if certify(l,k,b,candidate)[0]:G=candidate
                        if G is None:G=search(l,k,b,cap=8)
                    if G is not None:
                        assert certify(l,k,b,G,True)[0]
                        overrides[k]=max(overrides.get(k,0),b);used.append((l,k,b,sorted(G)))
                    else:
                        bad.append((k,l,a,b));print('UNRESOLVED',l,k,a,b,info,flush=True)
    # Raising the lower plateau for a repaired k preserves every already proved
    # larger-minimum contradiction by restricting to the original smaller domain.
    bad=[x for x in bad if x[3]>overrides.get(x[0],x[2])]
    actual,K2=segments(l,I,overrides);assert K2==K
    print('TOTAL',l,total,'after interval',remaining,'after exact residue',sparse_count,'repairs',used,'bad',bad,flush=True)
    print('EXACT' if not bad else 'LOWER ONLY',l,actual,'tail',K,l,flush=True)
    return bad,used

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('ell',type=int,nargs='+');p.add_argument('--dir',type=Path,default=Path('rado-bank'));p.add_argument('--explore',action='store_true');args=p.parse_args();BANK_DIR=args.dir
    allbad=[]
    for l in args.ell:
        bad,used=solve(l,args.explore);allbad.extend(bad)
    if allbad:raise SystemExit('UNRESOLVED '+str(allbad))
    print('PASS all requested arities')
