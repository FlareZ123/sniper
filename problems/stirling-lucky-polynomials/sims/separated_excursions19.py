#!/usr/bin/env python3
"""Exact diagnostics for separated lucky mountain excursions (Python stdlib).
The interval recurrence and literal binary DP are independently implemented.
This is not an exhaustive check of all n or the analytic asymptotic proof.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import factorial, prod, comb
from itertools import product
import argparse


def rise2(a, u):
    return prod(a+2*j for j in range(u))


def rise(a, u):
    return prod(a+j for j in range(u))


@lru_cache(None)
def prefix(bins, u, d):
    """Literal prefix path count with u internal births and d external deletions."""
    if u<0 or d<0: return 0
    if u==d==0: return 1
    if not any(bins): return 0
    i=next(i for i,h in enumerate(bins) if h)
    a=list(bins); a[i]-=1
    ans=prefix(tuple(a),u,d-1) if d else 0
    if u:
        for j in range(i,len(bins)):
            c=a.copy(); c[j]+=2
            ans+=(bins[j]+int(i!=j))*prefix(tuple(c),u-1,d)
    return ans



@lru_cache(None)
def prefix_vector(bins, births, d):
    """Literal weighted paths for specified target counts (even if unfinished)."""
    if d<0: return 0
    if not any(births) and d==0: return 1
    if not any(bins): return 0
    i=next(i for i,h in enumerate(bins) if h)
    a=list(bins); a[i]-=1
    ans=prefix_vector(tuple(a),births,d-1) if d else 0
    for j in range(i,len(bins)):
        if births[j]==0: continue
        c=a.copy(); c[j]+=2
        v=list(births); v[j]-=1
        ans+=(bins[j]+int(i!=j))*prefix_vector(tuple(c),tuple(v),d)
    return ans


def general_complete(h,u):
    ans=Fraction(1); M=0
    for a,v in zip(h,u):
        ans*=Fraction(rise2(a+1,v)*rise2(2*M+a,v),2**v*factorial(v))
        M+=a+v
    return ans


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0


@lru_cache(None)
def avoid(N,a,h):
    if not 0<=h<=N or a<0: return 0
    return sum((-1)**j*C(h,2*j)*rise2(1,j)*C(N-2*j,2*a-2*j)*rise2(1,a-j)
               for j in range(min(a,h//2)+1))


@lru_cache(None)
def general_tail(h,u,L):
    """Complete arbitrary initial vector excursion with >=L terminal deletions."""
    if L<=0: return general_complete(h,u)
    if not h or L>sum(h)+sum(u): return 0
    a,v=h[-1],u[-1]; hp,up=h[:-1],u[:-1]
    M=sum(hp)+sum(up); phase=a+2*v
    if not phase: return general_tail(hp,up,L)
    if L<=phase:
        return general_complete(hp,up)*sum(C(M,b)*rise2(a+1,b)*avoid(phase-1,v-b,L-1)
                                           for b in range(min(M,v)+1))
    r=L-phase
    return general_tail(hp,up,r)*C(M-r,v)*rise2(a+1,v)


def verify_general(zmax=3,hmax=3,umax=3):
    tests=0
    for z in range(1,zmax+1):
        for h in product(range(hmax+1),repeat=z):
            if sum(h)>5: continue
            for u in product(range(umax+1),repeat=z):
                if sum(u)>5: continue
                full=prefix_vector(h,u,sum(h)+sum(u))
                assert full==general_complete(h,u),(h,u,full,general_complete(h,u))
                for L in range(1,sum(h)+sum(u)+1):
                    # Truncate L terminal Ds. If remaining mass is zero before
                    # the cutoff, the literal continuation is impossible.
                    d=sum(h)+sum(u)-L
                    part=prefix_vector(h,u,d)
                    assert part==general_tail(h,u,L),(h,u,L,part,general_tail(h,u,L))
                    tests+=1
    return tests

def event_weight(t,u):
    m=t-1
    return sum((Fraction(rise2(z,u),m*rise2(m+2,u)) for z in range(1,m+1)),Fraction(0))


def separated(N,K):
    """Normalized counts M[n][r], S[n][r] with r additional A steps."""
    M=[[Fraction(0)]*(K+1) for _ in range(N+1)]
    M[1][0]=Fraction(1)
    for n in range(2,N+1):
        M[n]=M[n-1].copy()
        for r in range(1,K+1):
            M[n][r]+=M[n-1][r-1]/(n-1)  # boundary A
        for t in range(2,n):
            if (n-t)%2==0: continue
            u=(n-t-1)//2
            w=event_weight(t,u)
            for r in range(1,K+1): M[n][r]+=M[t-1][r-1]*w
    S=[row.copy() for row in M]
    for n in range(2,N+1):
        for t in range(2,n+1):
            m=t-1; s=n-t
            w=Fraction(sum(prefix((1,)+(0,)*(z-1),s-d,d)*rise2(t,d)
                           for z in range(1,t) for d in range(s//2+1)),rise(m,s+1))
            for r in range(1,K+1): S[n][r]+=M[t-1][r-1]*w
    return M,S


def literal(N,K):
    """Literal insertion histories, allowing A only at mountain states."""
    dp={('',0):1}
    M=[None]; S=[None]
    for n in range(1,N+1):
        nxt=defaultdict(int)
        for (w,k),v in dp.items():
            mountain=w=='0'*(n-1)+'1'*(n-1)
            for g in range(2*n-1):
                b=w[:g]+'11'+w[g:]; i=b.index('1'); a=int(i==g)
                if a and not mountain or k+a>K+1: continue
                b=b[:i]+'0'+b[i+1:]
                nxt[b,k+a]+=v
        dp=nxt; den=factorial(n-1)
        M.append([Fraction(dp.get(('0'*n+'1'*n,r+1),0),den) for r in range(K+1)])
        S.append([Fraction(sum(v for (w,k),v in dp.items() if k==r+1),den) for r in range(K+1)])
    return M,S


def verify_local(mmax,umax):
    tests=0
    for m in range(1,mmax+1):
        for u in range(umax+1):
            w=event_weight(m+1,u)
            assert w<=Fraction(1,u+1)
            for delta in range(m):
                num=sum(rise2(z,u)*rise2(m+1+delta,u+1) for z in range(1,m-delta+1))
                assert Fraction(num,rise(m,2*u+2))<=2*w
                for d in range(u+1):
                    for z in range(1,m-delta+1):
                        assert rise2(z,u)*rise2(m+1+delta,d)<=rise2(z+delta,u)*rise2(m+1,d)
                        tests+=1
    return tests


def verify_conflict(M,N,K):
    checks=0
    for n in range(2,N+1):
        events=[(t,t,Fraction(1,t-1)) for t in range(2,n+1)]
        events += [(t,t+2*u+1,event_weight(t,u)) for t in range(2,n) for u in range((n-t+1)//2)]
        W=sum(w for t,e,w in events)
        Q=sum((e-t+1)*w for t,e,w in events)
        D=max(sum(w for t,e,w in events if t==s) for s in range(2,n+1))
        assert W==M[n][1]
        for r in range(2,K+1):
            lost=W**r/factorial(r)-M[n][r]
            assert 0<=lost<=Fraction(r*(r-1),2)*2*D*Q*W**(r-2)/factorial(r)
            checks+=1
    return checks


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--n',type=int,default=10); ap.add_argument('--k',type=int,default=5)
    ap.add_argument('--local-m',type=int,default=30); ap.add_argument('--local-u',type=int,default=20); args=ap.parse_args()
    M,S=separated(args.n,args.k); ML,SL=literal(args.n,args.k)
    assert M[1:]==ML[1:] and S[1:]==SL[1:]
    print('literal vs interval complete and unfinished coefficient checks',2*args.n*(args.k+1))
    print('arbitrary-state scalar product checks',verify_local(args.local_m,args.local_u))
    print('arbitrary initial vector tail checks',verify_general())
    print('conflict bound checks',verify_conflict(M,args.n,args.k))
    n=args.n; f=factorial(n-1)
    print('n',n,'mountain separated',[int(f*v) for v in M[n]])
    print('n',n,'all separated',[int(f*v) for v in S[n]])
    print('PASS exact separated excursion identity and bounds')
if __name__=='__main__': main()
