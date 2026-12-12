#!/usr/bin/env python3
"""Exact scalar certificate for the exponent-dividing-49 BGGH theorem.
Python standard library only. Run with assertions enabled.
All inequalities use integers or fractions; no floating-point arithmetic.
"""
from fractions import Fraction as R
from functools import lru_cache
from math import isqrt, factorial, gcd
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

p=7
S=10**8
V=10**36
INF=10**30

def F(m): return 1+(m+1)**2//4

def Q(c,L):
    q,s=divmod(max(0,c),L)
    return 1+(L-s)*(F(q)-1)+s*(F(q+1)-1)

def amax(M,N,m):
    T=min(N-1,(F(m)-1)//(M//N))
    assert T>=1
    return isqrt(4*T-1)-1

def powers(M):
    N=7
    while N<M:
        yield N
        N*=7

def rows():
    for D in range(3,10):
        M=7**D
        # This interval contains all m with 2F(m)>M and F(m-1)<M.
        for m in range(isqrt(2*M)-3,2*isqrt(M)+3):
            if 2*F(m)>M and F(m-1)<M:
                yield D,M,m

def impossible(M,N,m,c,L):
    return N*Q(c,L)>=min(M,F(m))

def line_cap(a): return (4,4,3,2)[a]

def other_lift(M,m,loss):
    return all(impossible(M,N,m,m-amax(M,N,m)-loss,N)
               for N in powers(M) if N>=49)

def profiles(m,a):
    for n4 in range((m-a)//4+1) if line_cap(a)>=4 else range(1):
        for n3 in range((m-a-4*n4)//3+1) if line_cap(a)>=3 else range(1):
            for n2 in range((m-a-4*n4-3*n3)//2+1):
                n1=m-a-4*n4-3*n3-2*n2
                yield (n1,n2,n3,n4)

def choices(counts,needed):
    """Select full bins, retaining the interval of valid cardinalities.
    k4 uses cardinality 1..3, l4 uses cardinality 2, k3 uses 1..2,
    k2 uses 1. This covers enough choices for the verified conclusion.
    """
    n1,n2,n3,n4=counts
    for k4 in range(min(n4,needed)+1):
        for l4 in range(min(n4-k4,needed)+1):
            for k3 in range(min(n3,needed)+1):
                k2=max(0,needed-3*k4-4*l4-2*k3)
                if k2>n2: continue
                loss=2*(k4+2*l4+k3+k2)
                L=4 if n4>k4+l4 else 3 if n3>k3 else 2 if n2>k2 or k4 else 1
                yield loss,L

def structural():
    counts=Counter(); small=0
    for D,M,m in rows():
        counts[D]+=1
        for a in range(amax(M,7,m)+1):
            # Five-point bin; include all origin sums, retain its interval.
            loss=4 if a<=1 else 2
            assert impossible(M,7,m,m-a-loss,7) and other_lift(M,m,loss),(D,m,a,1)
            # Refine origin-aware cap using the established universal cap 4.
            n=line_cap(a)+1
            k=next(i for i in range(1,n//2+1) if i*(n-i)>=7-F(a))
            assert impossible(M,7,m,m-a-2*k,4) and other_lift(M,m,2*k),(D,m,a,2)
            # Full-line extraction using total restricted-sum weight.
            loss=2*(7-F(a))
            if impossible(M,7,m,m-a-loss,line_cap(a)) and other_lift(M,m,loss):
                continue
            assert D==3,(D,m,a,3)
            for cnt in profiles(m,a):
                w=a*a//4+sum(cnt[n-1]*(n*n//4) for n in range(2,5))
                if w<6: continue
                small+=1
                assert any(impossible(M,7,m,m-a-b,L) and other_lift(M,m,b)
                           for b,L in choices(cnt,7-F(a))),(D,m,a,cnt)
    # Rank cutoff uses m>=4 sqrt(M)/3 for M>=343 and pi^2>9.
    # For D>=10, 3*7^(D/2)/49^2 > 2D (base 21>20; sqrt(7)>2).
    assert 3*7**5>20*49**2
    print('structural rows by D:',sorted(counts.items()),'small fallback profiles:',small,flush=True)

# Rational lower bound on pi via Machin's identity and alternating series.
def arctan_poly(q,n):
    return sum((R((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)),R(0))
PI0=R(314159,100000)
assert 16*arctan_poly(5,6)-4*arctan_poly(239,3)>PI0

@lru_cache(None)
def single_cost(r):
    out=[]; B=10**16
    for j in range(r):
        x=PI0*min(j,r-j)/r
        # Even truncation of alternating cos series is an upper bound.
        y=sum(((-1)**k*x**(2*k)/factorial(2*k) for k in range(7)),R(0))
        assert 0<y<=1
        # -2 log y = 4 sum_{k>=0} z^(2k+1)/(2k+1), z=(1-y)/(1+y).
        z=int(B*(1-y)/(1+y)); power=z; total=0
        for k in range(150):
            total+=power//(2*k+1)
            power=power*z*z//(B*B)
        out.append(4*total*S//B)
    return tuple(out)

@lru_cache(None)
def costs(r,t=0):
    c=single_cost(r)
    return tuple(c[j]+(c[(t*j)%r] if t else 0) for j in range(r))

@lru_cache(None)
def sorted_nonzero(r,t=0): return tuple(sorted(costs(r,t)[1:]))

@lru_cache(None)
def sorted_prefix(r,t=0):
    s=sorted(costs(r,t)); a=b=0; pref=[]
    for k,x in enumerate(s,1):
        a+=x;b+=x*x
        pref.append((k,x,a,b,s[k] if k<r else INF))
    return tuple(pref)

@lru_cache(None)
def exp_upper(num,den=S):
    """Integer upper bound V*exp(-num/den)."""
    q=min(num*10000//den,1000000)
    assert q>=0
    D=10000*2**16
    z=(V*(2*D*D-2*q*D+q*q)+2*D*D-1)//(2*D*D)
    for _ in range(16): z=(z*z+V-1)//V
    return z

def pack_floor(r,t,C,m,a):
    # At most 5 elements in excess of C per residue, in total.
    n0=min(a,C+5,m); extras=5-max(0,n0-C); rem=m-n0
    b=min(extras,rem); s=sorted_nonzero(r,t)
    q,x=divmod(rem-b,C)
    if q>len(s) or (q==len(s) and x): return INF
    return b*s[0]+C*sum(s[:q])+(x*s[q] if x else 0)

def cauchy_floor(r,t,m,A):
    # sum n_j^2 <= A. Test the exact integer weight U around the
    # stationary point on each active interval, and its endpoints.
    if A*r<m*m: return INF
    best=0
    for k,x,s,t2,y in sorted_prefix(r,t):
        if A*k>m*m:
            root=isqrt(m*m*(k*t2-s*s)//(A*k-m*m))
            U=(s+root)//k
            for u in (U,U+1):
                if x<=u<=y:
                    best=max(best,m*u-isqrt(A*(k*u*u-2*s*u+t2)))
        best=max(best,m*x-isqrt(A*(k*x*x-2*s*x+t2)))
    return best

@lru_cache(None)
def partitions(n,h):
    if n==0: return ((),)
    if h==0: return ()
    return tuple((h,)*k+v for k in range(n//h+1) for v in partitions(n-h*k,h-1))

def profile_contradiction(M,m,r,a,profile):
    """H=C49, unique line L, outside representatives count m-a-5."""
    n=m-a-5; T=min(F(m),M)
    bp=[sum(x>=l for x in profile) for l in range(1,8)]
    q=1+sum(F(x)-1 for x in bp)
    g=0
    if r==49: a2=amax(M,M//7,m)
    def test(k):
        h=min(49,F(a)+g,7*min(7,1+max(0,a-3)+g))
        if r==7: z=min(7,n-2*k+1)
        else: z=min(49,q,7*(max(0,m-a2-5-2*k)+1))
        return h*z>=T
    if test(0): return True
    for k,x in enumerate(profile,1):
        if x<2: break
        g+=x-1
        for l in (x-2,x-1):
            q-=F(bp[l])-F(bp[l]-1);bp[l]-=1
        if test(k): return True
    return False

def cutoff49(M,m):
    d=min(F(m)-1,M-1)
    return next(k*S for k in range(1,17) if exp_upper(k*S)*(M-1)**2<V or
                exp_upper(k*S)*d*(M-1)<V*(M-d))

CYCLIC49={}

def cyclic_certificate():
    # The helper enumerates all rank-two low-cost profiles exactly.
    # Compile from the source beside this script; no downloaded binary.
    source=Path(__file__).with_name('exponent49_cyclic_agent4.cpp')
    s=sorted_nonzero(49); data=[]
    for m in range(69,98):
        cutoff=cutoff49(2401,m)
        data.append(' '.join(map(str,(m,amax(2401,49,m),amax(2401,343,m),cutoff,*s))))
    with TemporaryDirectory() as td:
        exe=Path(td)/'cyclic49'
        subprocess.run(['g++','-std=c++17','-O3','-Wall','-Wextra','-Werror',str(source),'-o',str(exe)],check=True)
        res=subprocess.run([str(exe)],input='\n'.join(data)+'\n',text=True,stdout=subprocess.PIPE,check=True)
    lines=res.stdout.splitlines(); assert len(lines)==30
    seen=[];total=0
    for line in lines[:-1]:
        m,n=map(int,line.split()); assert n>0
        seen.append(m);total+=n
    assert seen==list(range(69,98)) and lines[-1]==f'PASS 29 {total}'
    CYCLIC49.update({m:cutoff49(2401,m)+1 for m in seen})
    print('cyclic-kernel rank-two profiles:',total,'rows:',len(seen),'survivors: 0',flush=True)

@lru_cache(None)
def cyclic49_floor(M,m,r,t):
    assert M//r==49 and r in (7,49)
    if r==49:
        assert M==2401 and t==0
        return CYCLIC49[m]
    # For D=3 (r=7), full finite profile minimization.
    s=sorted_nonzero(r,t);best=INF
    for a in range(amax(M,49,m)+1):
        n=m-a-5
        for pr in partitions(n,7):
            if len(pr)>r-1: continue
            cost=sum(x*y for x,y in zip(pr,s))+5*s[0]
            if cost>=best: continue
            if profile_contradiction(M,m,r,a,pr):continue
            best=cost
    return best

def floor_cost(M,m,r,h,t=0):
    C=M//(r*7); a=amax(M,M//r,m)
    A=(M//(r*h))*(m+14*(h-1)//6)
    L=max(pack_floor(r,t,C,m,a),cauchy_floor(r,t,m,A))
    if M//r==49 and h==7 and (r==7 or t==0):
        L=max(L,cyclic49_floor(M,m,r,t))
    return L

@lru_cache(None)
def char_types(D,u):
    M=7**D; K=7**(D-u)
    return tuple((r,h,c) for r,h,c in [(7,K,(7**u-1)//6),
        (7,K//7,(K-7**u)//6),(49,K//7,(M-K)//42)] if c)

def orbit(M,m,r,h,L):
    units=[t for t in range(1,(r+1)//2) if gcd(t,r)==1]
    P=[max(2*L,floor_cost(M,m,r,h,t)) for t in units]
    return max(2*sum(exp_upper(max(x,2*y-x),2*S) for y in P)
               for x in [2*L]+[y for y in P if y>=2*L])

def fourier():
    stats=Counter();byD=Counter()
    for D,M,m in rows():
        d=min(F(m)-1,M-1)
        for u in range(1,D//2+1):
            byD[D]+=1
            types=char_types(D,u)
            assert sum(c*(r-r//7) for r,h,c in types)==M-1
            Ls=[floor_cost(M,m,r,h) for r,h,c in types]
            # Inversion or Parseval supplies a necessary maximum coefficient.
            if all(exp_upper(L)*(M-1)**2<V or
                   exp_upper(L)*d*(M-1)<V*(M-d) for L in Ls):
                stats['maximum']+=1;continue
            if sum(c*(r-r//7)*exp_upper(L) for (r,h,c),L in zip(types,Ls))*d<V*(M-d):
                stats['mass']+=1;continue
            U=sum(c*orbit(M,m,r,h,L) for (r,h,c),L in zip(types,Ls))
            assert U*d<V*(M-d),('Fourier residual',D,u,m,Ls,U*d,V*(M-d))
            stats['orbit']+=1
    print('Fourier rows by D:',sorted(byD.items()),'methods:',dict(stats),flush=True)

if __name__=='__main__':
    structural()
    cyclic_certificate()
    fourier()
    print('PASS: no exponent-49 residual rows')
