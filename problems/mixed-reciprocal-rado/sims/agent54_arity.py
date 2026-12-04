#!/usr/bin/env python3
"""Exact fixed-arity certificates with maximal-prime-power count DP.
Agent54, 2026-12-04. Standard library only; no residual bank.
"""
from math import lcm, gcd, isqrt, prod
from functools import lru_cache
from fractions import Fraction as F
from heapq import heappop, heappush
from collections import defaultdict
from bisect import bisect_left,bisect_right
import sys,time

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def ceildiv(a,b):return -((-a)//b)

def bitinds(m):
    while m:
        a=m&-m;yield a.bit_length()-1;m^=a

def masks_dp(mx, coins):
    dp=[0]*(mx+1);dp[0]=1
    for s in range(1,mx+1):
        a=0
        for w in coins:
            if w<=s:a|=dp[s-w]<<1
        dp[s]=a
    return dp

@lru_cache(None)
def denominators(n):return tuple(range(1,n+1))

def structure(n):return arbitrary_structure(denominators(n))

def combine(a,b):
    # possible sums of counts
    if a.bit_count()>b.bit_count():a,b=b,a
    v=0
    for j in bitinds(a):v|=b<<j
    return v

def counts(n,y,r):return arbitrary_counts(denominators(n),y,r)

def check_small():
    for n in range(1,11):
        L,*_=structure(n)
        for y in range(1,n+1):
            dp=masks_dp(L//y,[L//x for x in range(y+1,n+1)])
            for r in range(0,L//y+1):
                assert counts(n,y,r)==dp[L//y-r],(n,y,r,counts(n,y,r),dp[L//y-r])
    print('small exhaustive counts PASS',flush=True)

@lru_cache(None)
def maxmean(l,b):
    n=b-1;L,*_=structure(n);best=F(l);witness=(1,0,L)
    # By y=1 padding, the least positive attainable deficit is attained at y=1.
    # But for the best mean, all targets and count lengths must be considered.
    r=1
    while r<=L*l//best:
        for y in range(1,n+1):
            m=counts(n,y,r)
            if m:
                j=(m&-m).bit_length()-1
                if j<l:
                    M=F((l-j)*L,r)
                    if M>best:best=M;witness=(y,j,r)
        r+=1
    return best,witness,r-1

def maxima(l):
    return [None,None]+[maxmean(l,b)[0] for b in range(2,l+1)]

def bands(l,ms):
    # Largest a with M_a < k*a. Always provides a certified lower coloring.
    cuts=sorted({l+1}|{int(ms[b]/b)+1 for b in range(2,l+1) if int(ms[b]/b)+1>l+1})
    out=[]
    for i,k in enumerate(cuts):
        a=max(b for b in range(2,l+1) if ms[b]<k*b)
        hi=cuts[i+1]-1 if i+1<len(cuts) else None
        if out and out[-1][2]==a:out[-1]=(out[-1][0],hi,a)
        else:out.append((k,hi,a))
    assert out[-1][2]==l
    return out

def merge(intervals):
    out=[]
    for a,b in sorted(intervals):
        if a>b:continue
        if out and a<=out[-1][1]+1:out[-1]=(out[-1][0],max(out[-1][1],b))
        else:out.append((a,b))
    return out

def subtract(lo,hi,intervals):
    out=[];p=lo
    for a,b in merge(intervals):
        if b<p:continue
        if a>hi:break
        if p<a:out.append((p,min(hi,a-1)))
        p=max(p,b+1)
    if p<=hi:out.append((p,hi))
    return out

def Hcap(l,b,T):
    if b==l:return (T+l)//(l+1)
    return 1+(T*(l-1)-1)//(l*b)

def direct_gaps(l,a,b,lo,hi,ss):
    if ss[0]<b:return []
    intervals=[(ceildiv(T,l*a),Hcap(l,b,T)) for T in ss]
    return subtract(lo,hi,intervals)

@lru_cache(None)
def residue_table(l,b,Q,coins):
    d=Q-b;ds=[x-b for x in coins if b<x<Q]
    dist=[None]*d;dist[0]=(0,0);heap=[(0,0,0)]
    while heap:
        w,s,r=heappop(heap)
        if dist[r]!=(w,s):continue
        for x in ds:
            v=(r+x)%d;cost=(w+d-x,s+x)
            if dist[v] is None or cost<dist[v]:dist[v]=cost;heappush(heap,(*cost,v))
    return dist

@lru_cache(None)
def divisors(v):
    ds=[1];n=v;p=2
    while p*p<=n:
        if n%p==0:
            powers=[];q=1
            while n%p==0:n//=p;q*=p;powers.append(q)
            ds += [d*q for q in powers for d in ds[:]]
        p+=1
    if n>1:ds += [d*n for d in ds[:]]
    return tuple(sorted(ds))

@lru_cache(maxsize=250000)
def countcache(n,y,r):return counts(n,y,r)

@lru_cache(None)
def fullseeds(l,b):
    n=b-1;L,*_=structure(n);ss={b}|{l*i for i in range(1,b)}
    candidates=defaultdict(int)
    for j in range(1,n):
        t=l-j
        for r in divisors(t*L):
            if r>=L:break
            # y>=1 and j denominators <=n imply r<=L*(n-j)/n
            if r*n<=L*(n-j):candidates[r]|=1<<j
    for r,js in candidates.items():
        possible=0
        for y in range(1,n+1):
            # max count possible given r,y and denominators <=n
            cap=(L//y-r)*n//L
            if cap<1:break
            wanted=js&((1<<(cap+1))-1)&~possible
            if wanted:
                m=countcache(n,y,r)&wanted
                possible|=m
            if possible==js:break
        for j in bitinds(possible):
            assert (l-j)*L%r==0
            ss.add((l-j)*L//r)
    return tuple(sorted(ss))

def symbolic_q(l,a,b,lo,hi,ss,Q):
    """Certificate of all k in [lo,hi] not covered for a given Q.
    Return arithmetic progressions (start,last,step), not individual k."""
    d=Q-b;m=d//gcd(d,b);dist=residue_table(l,b,Q,ss)
    out=[]
    for r in range(m):
        k0=lo+(r-lo)%m;k1=hi-(hi-r)%m
        if k0>k1:continue
        base=b*r%d
        # Convert k=r+m*j. Compute covered j intervals.
        il=(k0-r)//m;iu=(k1-r)//m
        intervals=[]
        for T in ss[bisect_left(ss,b*k0):bisect_right(ss,k1*l*a)]:
            c=dist[(T-base)%d]
            if c is None:continue
            w,s=c
            low=max(ceildiv(T,l*a),ceildiv(Q,l*a),ceildiv(T+w,Q))
            high=(T-s)//b
            if low<=high:
                jl=ceildiv(low-r,m);ju=(high-r)//m
                if jl<=iu and ju>=il:intervals.append((max(jl,il),min(ju,iu)))
        out.extend((r+m*x,r+m*y,m) for x,y in subtract(il,iu,intervals))
    return out

def symbolic(l,a,b,lo,hi,ss):
    gaps=direct_gaps(l,a,b,lo,hi,ss)
    qs={l*(b-1)}
    for bound in (l*l,2*l*l,4*l*l,8*l*l):
        q=max((x for x in ss if x<=bound),default=b)
        if q>b:qs.add(q)
    qs=sorted(qs)
    # First Q is small; use interval coverage for potentially enormous gaps.
    aps=[]
    for L,U in gaps:
        aps+=symbolic_q(l,a,b,L,U,ss,qs[0])
    remaining_count=sum((u-v)//m+1 for v,u,m in aps)
    if remaining_count>100000:
        return aps,remaining_count,gaps
    left=[]
    for L,U,m in aps:
        for k in range(L,U+1,m):
            N=k*l*a;X=k*b;ok=False
            for Q in qs[1:]:
                if Q>N:continue
                d=Q-b;dist=residue_table(l,b,Q,ss)
                for T in ss[bisect_left(ss,X):bisect_right(ss,N)]:
                    x=T-X;c=dist[x%d]
                    if c is not None and x>=c[1] and k*d-x>=c[0]:ok=True;break
                if ok:break
            if not ok:left.append((k,k,1))
    return sorted(left),len(left),gaps

def Hvalue(k,l,b):return k*b+min(k,b*(k-1)//(l-1)+1)-b

def add_sums(ds,k,cap):
    ds=[d for d in ds if 0<d<=cap];mask=(1<<(cap+1))-1
    sums=[1]
    for _ in range(k):
        p=sums[-1];v=p
        for d in ds:v|=p<<d
        v&=mask
        if v==p:break
        sums.append(v)
    return sums

def count_mask_range(n,r,j):
    L,*_=structure(n)
    for y in range(1,n+1):
        if (L//y-r)*n<j*L:break
        if countcache(n,y,r)>>j&1:return True
    return False

@lru_cache(None)
def near_residuals(l,b,Q,N=None):
    # all pairs (t,r,L) whose harmonic mean >=Q, optionally <=N
    n=b-1;L,*_=structure(n);out=set()
    for r in range(1,l*L//Q+1):
        for y in range(1,n+1):
            m=countcache(n,y,r)
            for j in bitinds(m):
                t=l-j
                if t>0 and t*L>=Q*r and (N is None or t*L<=N*r):out.add((t,r,L))
    return tuple(sorted(out))

def pair_high(l,b,Q,N,window=300):
    # Sound, not necessarily exhaustive: all pairs with smaller high input
    # within window of Q. In narrow critical strips this covers the whole
    # interval [Q,floor(M)] of possible smaller high inputs.
    es=set()
    for t,r,L in near_residuals(l,b,Q,N):
        g=gcd(r,L);r//=g;L//=g
        for m in range(1,t):
            n=t-m
            for x in range(max(Q,m*L//r+1),min(Q+window,t*L//r,N)+1):
                den=r*x-m*L;num=n*L*x
                if num%den==0 and x<=num//den<=N:es.add((x,num//den))
    return es

@lru_cache(None)
def extra_seed(l,b,x,low,hi):
    # One forced-blue extra low denominator x, target in [1,b-1].
    # For every possible j original small inputs and m copies x, enumerate
    # all integer harmonic means T in [low,hi] by divisor tests.
    n=b-1;L,*_=structure(n);LL=lcm(L,x);c=LL//L;wx=LL//x;out=set()
    for t in range(1,l):
        # r' = t*LL/T is a divisor of t*LL, r' positive
        for rp in divisors(t*LL):
            if rp*hi<t*LL:continue
            if rp*low>t*LL:break
            T=t*LL//rp
            for m in range(1,l-t+1):
                j=l-t-m
                if j>=b-1:continue
                v=rp+m*wx
                if v%c:continue
                r=v//c
                if count_mask_range(n,r,j):out.add(T);break
    return tuple(sorted(out))

def boundary(k,l,a,b,verbose=False):
    N=k*l*a;Q=k*b;H=Hvalue(k,l,b);P=H-Q+b
    # We include only actual seeds in range. All high means lie below M_b.
    R={x for x in fullseeds(l,b) if x<=N};B=set(range(1,b))|{Q}
    if any(x<b or x>=H for x in R):return True,'initial'
    g=max(R)-Q
    if g<0:return False,'no-high-target'
    # Only track an economical domain: all low increments needed to hit
    # existing red targets, dilation partners, and high reciprocal pairs.
    # Explicit high interval is handled by a membership predicate.
    es=pair_high(l,b,Q,N)
    # Include dilation for low x up to b+g, and inverse of every seed.
    # For any useful high vertex, include its inverse dilation if integral.
    V=set(R)|B|set(range(b,b+g+1))
    for x,z in es:V.add(x);V.add(z)
    V|={l*x for x in list(V) if l*x<=N and x<Q}
    V|={x//l for x in list(V) if x%l==0}
    es|={(x,l*x) for x in V if l*x in V}
    checked=set();rounds=0
    # Keep cap bounded: only offsets <=g are needed to contradict current
    # high seeds or force low values. Higher known targets will either lie
    # in forced interval or expand cap; stop gracefully if too large.
    while True:
        rounds+=1;old=len(R),len(B)
        for x in V:
            if P<=x<=k*a:R.add(x)
            if x<b or x==Q or H<=x<=N:B.add(x)
        if R&B:return True,('forced',rounds,min(R&B))
        for x,z in es:
            if x in B:R.add(z)
            if z in B:R.add(x)
        if R&B:return True,('pair',rounds,min(R&B))
        if any(x>=H for x in R):return True,('forced-high',rounds)
        targets=[x-Q for x in R if x>=Q]
        if not targets:return False,'no-target'
        cap=max(targets)
        if cap>100000:return False,('cap',cap)
        ds=[x-b for x in R if b<x<=b+cap];sums=add_sums(ds,k,cap)
        if any(sums[-1]>>d&1 for d in targets):return True,('sum',rounds)
        # Every tracked high vertex within cap attained by known red sums is blue.
        B|={x for x in V if Q<=x<=Q+cap and sums[-1]>>(x-Q)&1}
        tar=sum(1<<d for d in set(targets))
        for x in range(b+1,b+cap+1):
            if x in R or x in B:continue
            d=x-b
            for m in range(1,min(k,cap//d)+1):
                if (sums[min(k-m,len(sums)-1)]<<(m*d))&tar:B.add(x);V.add(x);break
        if R&B:return True,('add-blue',rounds)
        # Forced blue x can yield a new high seed, or force x*l red.
        for x in sorted(B-checked):
            if b<x<Q:
                if l*x<=N:R.add(l*x);V.add(l*x);es.add((x,l*x))
                if x<=b+cap:
                    ts=extra_seed(l,b,x,Q,N)
                    R.update(ts);V.update(ts)
            checked.add(x)
        if R&B:return True,('extra',rounds,min(R&B))
        if verbose:print(' round',rounds,'R+',sorted(x for x in R if x>=Q or b<x<=b+cap),'Bsmall',sorted(x for x in B if b<x<Q),flush=True)
        if old==(len(R),len(B)):return False,('fixed',rounds,cap,sorted(x for x in B if b<x<Q),sorted(x for x in R if b<x<=b+cap),sorted(x for x in R if x>=Q))

@lru_cache(None)
def factors(n):
    out=[];p=2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0:n//=p;e+=1
            out.append((p,e))
        p=3 if p==2 else p+2
    if n>1:out.append((n,1))
    return tuple(out)

@lru_cache(None)
def arbitrary_structure(W):
    L=lcm(*W);n=max(W);gps=[]
    for p,e in sorted(factors(L),reverse=True):
        pp=p**e
        if pp*pp<=n:continue
        den=tuple(x for x in W if x%pp==0)
        d=lcm(*(x//pp for x in den));c=L//(pp*d)
        gps.append((p,pp,d,c,pow(c,-1,p),den))
    P=prod(p for p,pp,d,c,i,den in gps);D=L//P
    smooth=tuple(x for x in W if all(x%pp for p,pp,d,c,i,den in gps))
    assert all(D%x==0 for x in smooth)
    return L,P,D,gps,smooth

@lru_cache(None)
def arbitrary_prepare(W,y):
    L,P,D,gps,sm=arbitrary_structure(W)
    dp=masks_dp(D//y,[D//x for x in sm if x>y]);gdp=[]
    for p,pp,d,c,i,den in gps:
        gdp.append(masks_dp(L//y//c,[d*pp//x for x in den if x>y]))
    return dp,gdp

def arbitrary_counts(W,y,r):
    L,P,D,gps,sm=arbitrary_structure(W);T=L//y-r
    if T<0:return 0
    smooth,gdp=arbitrary_prepare(W,y);options=[]
    for (p,pp,d,c,inv,den),dp in zip(gps,gdp):
        hs=[(h,dp[h]) for h in range(T*inv%p,min(T//c,len(dp)-1)+1,p) if dp[h]]
        if not hs:return 0
        h0=hs[0][0];T-=h0*c
        if T<0:return 0
        options.append([((h-h0)*c//P,m) for h,m in hs])
    q,rem=divmod(T,P);assert rem==0
    opts=[[(w,m) for w,m in os if w<=q] for os in options]
    opts.sort(key=len);a=1;active=[]
    for os in opts:
        if len(os)==1 and os[0][0]==0:a=combine(a,os[0][1])
        else:active.append(os)
    @lru_cache(None)
    def dfs(i,z):
        if i==len(active):return smooth[z]
        v=0
        for w,m in active[i]:
            if w>z:break
            s=dfs(i+1,z-w)
            if s:v|=combine(m,s)
        return v
    return combine(a,dfs(0,q))

def arbitrary_near(l,W,Q,N):
    L,*_=arbitrary_structure(W);out=set()
    for y in W:
        if arbitrary_counts(W,y,0)>>l&1:return None
    for r in range(1,l*L//Q+1):
        for y in W:
            m=arbitrary_counts(W,y,r)
            for j in bitinds(m):
                t=l-j
                if t>0 and Q*r<=t*L<=N*r:out.add((t,F(r,L)))
    return tuple(sorted(out))

def semigaps(g):
    # all numerical-semigroup gap sets with maximum g
    # choose small positive members recursively; g must be excluded
    # brute force for small g only; caller may limit g.
    if g==0:return [()]
    def rec(h,S,G):
        if h>g:
            if g in G:yield tuple(G)
            return
        if h in S:
            yield from rec(h+1,S,G);return
        # Make h a gap.
        yield from rec(h+1,S,G+[h])
        # Or add h to semigroup, close under sums (only <=g needed).
        ns=set(S)
        for x in range(h,g+1):
            if x-h in ns:ns.add(x)
        if g not in ns:yield from rec(h+1,ns,G)
    return list(rec(1,{0},[]))

def high_search(t,rho,Q,N,G,verbose=False):
    if t<1 or rho<=0:return None,'invalid'
    M=F(t)/rho;delta=t-Q*rho
    if not Q<=M<=N:return False,'mean'
    if delta>=1:return None,('wide',delta)
    U=min(N,int(F(1)/(rho-F(t-1,Q))))
    if U-Q>100000:return None,('wide-range',U-Q)
    A=set(range(Q,U+1))-{Q+h for h in G}
    # Bound occurrence count by the exact deficit identity.
    def mult(x):return t if x==Q else min(t,int(delta/(1-F(Q,x))))
    rf=dict(factors(rho.denominator));ff={x:dict(factors(x)) for x in A};removed=0
    while True:
        mx={p:(e,[]) for p,e in rf.items()}
        for x in A:
            for p,e in ff[x].items():
                old,ls=mx.get(p,(0,[]))
                if e>old:mx[p]=(e,[x])
                elif e==old:ls.append(x);mx[p]=(e,ls)
        if any(e==rf.get(p,0)>0 and not xs for p,(e,xs) in mx.items()):return False,('denominator',removed,U-Q,len(A))
        bad={xs[0] for p,(e,xs) in mx.items() if e>rf.get(p,0) and len(xs)==1 and mult(xs[0])<p}
        if not bad:break
        A-=bad;removed+=len(bad)
    if not A or min(A)>M or max(A)<M:return False,('prime',removed,U-Q,len(A))
    if verbose:print('high',t,rho,Q,U,'remain',len(A),sorted(A)[:100],flush=True)
    # Search remaining possible multiset. Nonnegative deficits and sorted
    # denominators give rigorous min/max bounds at every recursive node.
    aa=sorted(A);ds=[1-F(Q,x) for x in aa];calls=0
    @lru_cache(None)
    def dfs(i,s,r):
        nonlocal calls
        calls+=1
        if calls>200000:raise RuntimeError('search cap')
        if s==0:return () if r==0 else None
        if i==len(aa) or s*ds[i]>r or s*ds[-1]<r:return None
        if s*ds[i]==r:return (aa[i],)*s
        if s*ds[-1]==r:return (aa[-1],)*s
        # choose next denominator with min <= r/s; all later >= it
        for j in range(i,len(aa)):
            if s*ds[j]>r:break
            if ds[j]<=r:
                q=dfs(j,s-1,r-ds[j])
                if q is not None:return (aa[j],)+q
        return None
    try:rep=dfs(0,t,delta)
    except RuntimeError:return None,('search-cap',len(A),calls)
    return rep if rep is not None else False,('dfs',removed,U-Q,len(A),calls)

def repair(k,l,b,G,verbose=False):
    assert tuple(sorted(set(G)))==G and all(h>0 for h in G)
    assert G in semigaps(max(G,default=0))
    Q=k*b;N=k*l*b-1;W=tuple(range(1,b))+tuple(b+h for h in G)
    if max(W)>=Q or Q+max(G,default=0)>N or 2*Q-b<=Q+max(G,default=0):return False,'invalid'
    states=arbitrary_near(l,W,Q,N)
    if states is None:return False,'all-small'
    if verbose:print('states',k,l,b,G,states,flush=True)
    for t,rho in states:
        res,why=high_search(t,rho,Q,N,G,verbose)
        if res is not False:return False,(t,rho,res,why)
    return True,states

def gap_upper(k,l,a,b,g,verbose=False):
 Q=k*b;N=k*l*a;H=Hvalue(k,l,b)
 assert 0<g<=k and Q+g<=N and Q+g in fullseeds(l,b)
 allG=semigaps(g);ncert=0;bad=[];covered=[]
 for G in sorted(allG,key=lambda x:(len(x),x)):
  W=tuple(range(1,b))+tuple(b+h for h in G)
  if any(set(G0)<=set(G) for G0 in covered):continue
  # Only forced high interval and exact integer harmonic means.
  states=arbitrary_near(l,W,Q,N)
  if states is None:covered.append(G);ncert+=1;continue
  Ts=sorted(int(F(t)/r) for t,r in states if (F(t)/r).denominator==1)
  T=next((x for x in Ts if x>=H or x==Q),None)
  if T is not None:
   covered.append(G);ncert+=1
   if verbose:print('direct',G,T,flush=True)
   continue
  # S small nongaps are sums of genuinely red increments. Their monoid
  # yields a red k-sum to Q+h whenever h<=k.
  ds=[h for h in range(1,g+1) if h not in G]
  lim=min(k,max(Ts,default=Q)-Q)
  sums=add_sums(ds,k,lim)[-1]
  T=next((x for x in Ts if x-Q<=lim and sums>>(x-Q)&1),None)
  if T is not None:
   # This certificate depends on G's nongaps, so not monotone in G.
   ncert+=1
   if verbose:print('sum',G,T,flush=True)
  else:bad.append(G)
 return not bad,(len(allG),ncert,bad)

def verify_row(l):
    start=time.monotonic();bb=bands(l,maxima(l));left=0;total=0;bad=[];repairs={}
    for lo,hi,a in bb:
        if hi is None:continue
        for b in range(a+1,l+1):
            total+=hi-lo+1;ss=fullseeds(l,b)
            aps,num,_=symbolic(l,a,b,lo,hi,ss)
            left+=num
            if num>100000:raise RuntimeError(('large unresolved interval',l,a,b,num))
            for L,U,m in aps:
                for k in range(L,U+1,m):
                    ok,why=boundary(k,l,a,b)
                    if ok:continue
                    N=k*l*a;Q=k*b;g=max(x for x in ss if x<=N)-Q
                    if 0<g<=20 and g<=k:
                        ok,cert=gap_upper(k,l,a,b,g)
                        if ok:
                            print('GAP UPPER',k,l,a,b,g,cert,flush=True);continue
                        for G in semigaps(g):
                            ok,cert=repair(k,l,b,G)
                            if ok:
                                assert G in semigaps(max(G))
                                repairs[k]=max(repairs.get(k,a),b)
                                print('LOWER REPAIR',k,l,b,G,cert,flush=True);break
                        if ok:continue
                    bad.append((k,l,a,b,why));print('UNRESOLVED',bad[-1],flush=True)
    bad=[x for x in bad if x[3]>repairs.get(x[0],x[2])]
    print('ROW',l,'canonical',bb,'repairs',repairs,'branches',total,'boundary',left,'unresolved',bad,'seconds',round(time.monotonic()-start,2),flush=True)
    assert not bad
    return bb,repairs

if __name__=='__main__':
    if sys.argv[1:]==['test']:check_small()
    else:
        for l in map(int,sys.argv[1:] or ['30']):verify_row(l)
