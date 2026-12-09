#!/usr/bin/env python3
"""Deterministic, topology-independent necessary-profile census for forest zeta 5.3.

Inputs are positive integral masses; L >= 4 undirected leaves of a pruned sink core.
Uses the A32 base cyclotomic valuation bound and the A75 isolated-leaf theorem
(including the Q=p^(f/g) primitive and internal-vertex refinements).
No probabilistic primality test, floating point, tree enumeration, or external modules.
"""
from fractions import Fraction
from functools import lru_cache
from math import gcd, lcm, isqrt
from bisect import bisect_right
import argparse
import time

PRIMES = []
LIMIT = 1

def prime_table(limit):
    global PRIMES, LIMIT
    if limit <= LIMIT: return
    b = bytearray(b'\x01')*(limit+1); b[0:2] = b'\x00\x00'
    for i in range(2, isqrt(limit)+1):
        if b[i]: b[i*i::i] = b'\x00'*((limit-i*i)//i+1)
    PRIMES = [i for i in range(2,limit+1) if b[i]]
    LIMIT = limit

def primes_to(n):
    prime_table(n)
    return PRIMES[:bisect_right(PRIMES,n)]

@lru_cache(None)
def factor(n):
    assert n >= 1
    if n == 1: return ()
    prime_table(isqrt(n))
    r=[]
    for p in PRIMES:
        if p*p > n: break
        if n%p == 0:
            u=0
            while n%p == 0: n//=p; u+=1
            r.append((p,u))
    if n>1: r.append((n,1))
    return tuple(r)

@lru_cache(None)
def divs(n):
    d=[1]
    for p,u in factor(n): d=[x*p**j for x in d for j in range(u+1)]
    return tuple(sorted(d))

@lru_cache(None)
def phi(n):
    a=n
    for p,u in factor(n): a=a//p*(p-1)
    return a

@lru_cache(None)
def mu(n):
    fs=factor(n)
    return 0 if any(u>1 for p,u in fs) else (-1)**len(fs)

@lru_cache(None)
def cyclo(p,n):
    """Integer value Phi_n(p), Mobius product, no polynomial expansion."""
    num=den=1
    for d in divs(n):
        u=mu(n//d)
        if u>0: num*=p**d-1
        elif u<0: den*=p**d-1
    assert num%den==0
    return num//den

def vp(n,p):
    assert n>0
    e=0
    while n%p==0: n//=p; e+=1
    return e

def ceilq(x): return -(-x.numerator//x.denominator)

def iroot(n,k):
    """Floor of the positive kth root, by exact comparisons."""
    if n<1:return 0
    lo,hi=0,1<<((n.bit_length()+k-1)//k)
    while hi-lo>1:
        m=(lo+hi)//2
        if m**k<=n:lo=m
        else:hi=m
    return hi if hi**k<=n else lo

@lru_cache(None)
def primitive_part(Q,t):
    """All primitive prime powers in Q^t-1 (t>=3).
    Nonprimitive prime divisors of Phi_t(Q) divide t.
    """
    x=cyclo(Q,t)
    for ell,_ in factor(t):
        while x%ell==0: x//=ell
    return x

@lru_cache(None)
def order(Q,ell):
    """ell is prime. Exact multiplicative order by prime divisors of ell-1."""
    if Q%ell==0:return 0
    t=ell-1
    for p,u in factor(t):
        for _ in range(u):
            if pow(Q,t//p,ell)!=1:break
            t//=p
    assert pow(Q,t,ell)==1
    return t

# D is a common necessary divisor of M. Need is an independent lower bound on M.
def base_profiles(N,nmin=2,nmax=None):
    # A32: p^(n phi(f)) < 4Mn, n < 2 log_2(4M), phi(f)>=sqrt(f/2).
    hi=2*(4*N).bit_length()
    if nmax is not None:hi=min(hi,nmax)
    # Only numbers <= N*hi are factored, apart from tiny t, f, and prime-1.
    prime_table(isqrt(N*max(hi,8))+1)
    for n in range(nmin,hi+1):
        cap=4*N*n
        if 2**n>=cap: continue
        fmax=2*((cap.bit_length()+n-1)//n)**2
        for f in range(1,fmax+1):
            exp=n*phi(f)
            if 2**exp>=cap: continue
            for p in primes_to(iroot(cap-1,exp)):
                for g in divs(f):
                    if g>N:continue
                    Q=p**(f//g); ks=divs(n)
                    deg=sum(phi(g*k) for k in ks)
                    if Q**deg>=cap:continue
                    vals={k:cyclo(Q,g*k) for k in ks}
                    prod=1
                    for x in vals.values():prod*=x
                    if prod>N*n:continue
                    D=lcm(g,prod//gcd(prod,n))
                    for k,val in vals.items():
                        for ell,_ in factor(val):
                            h,b=vp(g,ell),vp(k,ell)
                            if h+b==0:
                                B=Fraction(vp(Q**(g*k)-1,ell))
                            elif ell==2 and h+b==1:
                                B=Fraction(vp(Q+1,2))
                            else:
                                B=Fraction(1,phi(ell**(h+b)))
                            u=max(1,ceilq(ell**b*B+Fraction(1,ell-1)))
                            D=lcm(D,ell**u)
                            if D>N:break
                        if D>N:break
                    need=max(p**exp//(4*n)+1,Q**deg//(4*n)+1)
                    if D<=N and gcd(D,f)==g:
                        yield p,f,n,g,D,need

def first_multiple(D,need,f,g,N):
    if gcd(D,f)!=g:return None
    k=max(1,(need+D-1)//D)
    while D*k<=N and gcd(k,f//g)>1:k+=1
    return D*k if D*k<=N else None

def internal_need(r,ell,V):
    return 1+ceilq(Fraction((r+1)*(ell**(r*V)-1),r))

# row = (least M, p,f,n,g,L, S/M, t,v, modulus, lower bound M,
#        ((primitive prime, valuation),...), lower bound I)
def parametric_profiles(N,nmin=2,nmax=None,minL=4,maxL=None):
    assert minL>=4
    rows=[]; basecount=0
    for p,f,n,g,D,base_need in base_profiles(N,nmin,nmax):
        basecount+=1
        r=n-1; Q=p**(f//g); Bmin=r*(minL-1)-1
        # All isolated-order primitive primes have order t>gn and are coprime to D.
        Pmax=iroot(N//D,n)
        tmin=max(2*Bmin,g*Bmin)
        if Pmax<=tmin+1:continue
        orders={}
        for ell in primes_to(Pmax):
            if ell<=tmin+1:continue
            t=order(Q,ell)
            if t>tmin:orders.setdefault(t,[]).append(ell)
        for t,pl in orders.items():
            pp=primitive_part(Q,t)
            D1=D; witness=[]; Ireq=1
            for ell in pl:
                assert pp%ell==0 and D%ell!=0
                V=vp(pp,ell); pp//=ell**V
                D1*=ell**(r*V+1); witness.append((ell,V))
                Ireq=max(Ireq,internal_need(r,ell,V))
                if D1>N:break
            # pp>1: some further primitive prime is outside the permitted range.
            if pp!=1 or D1>N or not witness:continue
            for v in range(1,(t-1)//(g*Bmin)+1):
                if gcd(t,v)!=1 or t%(g*v)==0:continue
                B=t//(g*v)
                if B<Bmin or (B+1)%r or 2*B>=t:continue
                L=(B+1)//r+1
                if maxL is not None and L>maxL:continue
                sig=Fraction(t,g*v)-B
                assert 0<sig<1 and t>g*n
                D0=lcm(D1,g*v)
                if D0>N:continue
                need=max(base_need,ceilq(L/sig),ceilq(Ireq/(1-sig)))
                M0=first_multiple(D0,need,f,g,N)
                if M0 is None:continue
                rows.append((M0,p,f,n,g,L,sig,t,v,D0,need,tuple(witness),Ireq))
    rows.sort()
    return basecount,rows

def expand(rows,N):
    """Materialize all surviving (p,f,n,M,L,S,t,v) profiles, only for tests."""
    ans=set()
    for M0,p,f,n,g,L,sig,t,v,D,need,w,Ireq in rows:
        for M in range(M0,N+1,D):
            if gcd(M,f)!=g:continue
            S=sig*M
            assert S.denominator==1
            ans.add((p,f,n,M,L,int(S),t,v))
    return ans

def brute(N):
    """Independent direct mass/leaf-sum loop for a small interval.
    Shared base necessary profiles only; isolated t,v are computed from M,L,S.
    """
    ans=set(); loops=0
    for p,f,n,g,D,base_need in base_profiles(N):
        r=n-1; Q=p**(f//g)
        for M in range(D,N+1,D):
            if M<base_need or gcd(M,f)!=g:continue
            fm=dict(factor(M)); elig=[ell for ell,u in fm.items() if u>=n]
            if not elig:continue
            top=max(elig); m=M//g
            for L in range(4,M):
                B=r*(L-1)-1
                if 2*B>=top-1:break
                for S in range(L,M):
                    loops+=1
                    K=B*M+S; h=gcd(K,m); t=K//h; v=m//h
                    if t>=top or t<=2*B:continue
                    pp=primitive_part(Q,t)
                    if pp==1:continue
                    need=1
                    for ell in elig:
                        if pp%ell==0:
                            V=vp(pp,ell);pp//=ell**V
                            if fm[ell]<r*V+1 or S%(ell**fm[ell]):pp=-1;break
                            need=max(need,internal_need(r,ell,V))
                    if pp==1 and M-S>=need:
                        ans.add((p,f,n,M,L,S,t,v))
    return ans,loops

def show(N,nmin=2,nmax=None,minL=4,maxL=None):
    st=time.monotonic(); b,x=parametric_profiles(N,nmin,nmax,minL,maxL)
    print('BOUND',N,'rank',nmin,nmax,'leaves',minL,maxL,'bases',b,
          'families',len(x),'seconds',round(time.monotonic()-st,3),flush=True)
    for row in x[:25]:print(row)
    return x

def certificates():
    N=3000
    b,x=parametric_profiles(N); direct,loops=brute(N)
    assert expand(x,N)==direct
    print('DIRECT CROSSCHECK PASS',N,'base profiles',b,'raw loops',loops,
          'surviving exact mass profiles',len(direct))
    x=show(1088); assert not x
    x=show(1089); assert len(x)==1 and x[0][:9]==(1089,2,1,2,1,5,Fraction(1,3),10,3)
    x=show(61973117,3); assert not x
    x=show(61973118,3); assert len(x)==1 and x[0][:9]==(61973118,2,2,3,2,5,Fraction(1,2),15,1)
    print('CERTIFICATES PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('N',type=int,nargs='?',default=61973118)
    p.add_argument('--min-rank',type=int,default=3);p.add_argument('--max-rank',type=int)
    p.add_argument('--min-leaves',type=int,default=4);p.add_argument('--max-leaves',type=int)
    p.add_argument('--certificates',action='store_true');a=p.parse_args()
    if a.certificates:certificates()
    else:show(a.N,a.min_rank,a.max_rank,a.min_leaves,a.max_leaves)
