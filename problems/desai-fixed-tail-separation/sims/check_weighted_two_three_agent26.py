#!/usr/bin/env python3
"""Exact scalar + finite partition certificate for b=3,e=2 (Python 3.9+).
No floats, third-party packages, or prime enumeration beyond 4,305,000.
Analytic range d>=1,000,000 uses published theta bounds (see proof).
"""
from fractions import Fraction as F
from math import comb, gcd, lcm, prod, isqrt
from bisect import bisect_right
from functools import lru_cache

SCALE=1024
D0=1_000_000
Q0=F(304,1000)
QPLUS=F(305,1000)
EPS=F(1,50_000_000)
THETA_LOWER=[(1_155_901,F(1303,10**6)),(487_381,F(2,1000)),
             (89_387,F(5,1000)),(32_057,F(1,100)),(11_927,F(15,1000)),
             (7481,F(2,100)),(1427,F(5,100)),(101,F(16,100))]


def margins():
    # degree bound q < .304 for d>=1000, using the exact Markov tail.
    p=F(15,17)**250; e=F(3,2)*F(2,3)**1000
    assert p<F(1,2)
    assert Q0*(1-e/2)>F(1001,1000)/(3+Q0-F(1,1000))+p/(1-2*p)
    assert F(1001,1000)/(3+Q0-F(1,1000))<Q0
    assert F(3,2)*F(2,3)**30<F(1,10000)
    assert F(5,8)/F(199,100)/F(49,100)<F(3,4)
    # Analytic prime denominator upper bound; endpoints in units of d.
    total=F(0)
    for a in range(1,100,2):
        lo=F(4,a)
        hi=(4+QPLUS)/a if a==1 else min((4+QPLUS)/a,F(4,a-1))
        err=next(e for x,e in THETA_LOWER if lo*D0>=x)
        total+=(1+EPS)*hi-(1-err)*lo
    total+=(1+EPS)*(4+QPLUS)/101
    assert total<F(81,100)
    # Prime-power contribution <= (1+EPS)(2240+172+23*48)/10^6 < .004.
    assert 2240**2>5*D0 and 172**3>5*D0 and 48**4>5*D0
    assert 2**23>5*D0
    assert (1+EPS)*F(2240+172+23*48,D0)<F(4,1000)
    # log(2d), log(3d) < .0001d for d>=D0.
    from math import factorial
    assert sum((F(16**i,factorial(i)) for i in range(40)),F(0))>3*D0
    assert F(16,D0)<F(1,10000)
    assert F(814,1000)+Q0**2/8+F(1,10000)<F(826,1000)
    assert 3*(1-F(1303,10**6))-(1+EPS)*(2+Q0/2+F(1,D0))-F(1,10000)>F(843,1000)
    # log 2 > 2/3 by atanh(1/3) series, first term strict.
    print('PASS analytic rational margins')


def bounds(d):
    n=4*d;E=F(3,2)*F(2,3)**d
    mu=F(2*d,n+2); v=F(4*(d+1)*(3*d+1),(n+2)**2*(n+3))
    gamma=F(1,2)-3*v/(8*(mu-F(1,3)))
    P=F(d*(d+1),3*d*(3*d-1))
    assert gamma>0 and E<F(1,2)
    C=((n+1)*P/(2-E)-1)/gamma
    if C<=24:return int(C),0
    # Markov + Chebyshev, choose smaller certified unconditioned tail bound.
    p=min(v/(mu-F(1,3))**2,F(15,17)**(d//4))
    if p<F(1,2):delta=p/(1-p)
    else:delta=v/(mu-F(1,3))**2/(1-v/mu**2)
    K=int(C)-1;K-=K%2
    if delta<1:
        K=min(K,int(F(d+1,3)/(1-E/2)/(1-delta)));K-=K%2
        # Stronger upper bound is monotone: left increases, right decreases.
        def possible(k):
            return k*(1-E/2)<=d*(F(d+1,3*d+k-1)+delta/(1-delta))
        lo,hi=0,K//2
        while lo<hi:
            mid=(lo+hi+1)//2
            if possible(2*mid):lo=mid
            else:hi=mid-1
        K=2*lo
    return int(C),K


def central_D(d,k):
    a=b=D=1
    for j in range(1,k//2+1):
        a*=2*j-1;b*=4*d+2*j+1
        g=gcd(a,b);a//=g;b//=g;D=lcm(D,b)
    return D


def moment(N,h,k):
    m=[F(1),F(N-2*h,N+2)]
    for j in range(1,k):m.append(((N-2*h)*m[-1]+j*m[-2])/(N+2+j))
    return m[:k+1]


def exact_div(d,C,K):
    n=4*d; A=d*(d+1);B=3*d*(3*d-1)
    U=moment(n,d,K);V=moment(n-1,d+1,K+1);Z=moment(n,2*d,K)
    R=F(3*B*comb(n,d),2*comb(n,2*d)); sig=(-1)**(d+1)
    L=D2=1;unresolved=[]
    coef=[]
    for k in range(0,K+1,2):
        ell=A*(n+1)*V[k+1]-2*B*(k+1)*U[k]
        z=(k+1)*Z[k]
        L=lcm(L,ell.denominator);D2=lcm(D2,z.denominator)
        Q=(L*R/D2).denominator
        up=F(2*(C+1)*2**k*D2*comb(2*d+k,k),comb(4*d+k+1,k))
        coef.append(ell-sig*R*z)
        if Q<=up:unresolved.append(k)
    return unresolved,coef


def convolution(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:out[i+j]+=x*y
    return tuple(out)


@lru_cache(None)
def factor(a):
    # l=a+1, 2^a F_l = sum_{j≡a mod 2} binom(a+1,j)y^j.
    return tuple(comb(a+1,j) if (a-j)%2==0 else 0 for j in range(a+1))


def tails(k,C):
    """All unordered partitions of degree k with tail mass in [25,C]."""
    def rec(rem,minimum,count,pol):
        if rem==0:
            if 25<=k+count<=C:yield pol
            return
        if k+count>=C:return
        for a in range(minimum,rem+1):
            yield from rec(rem-a,a,count+1,convolution(pol,factor(a)))
    yield from rec(k,1,0,(1,))


def sieve(n):
    mark=bytearray(b'\x01')*(n+1);mark[0:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if mark[p]:mark[p*p:n+1:p]=b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if mark[p]]


# Strict fixed-point log2 intervals; integers only.
MANT=[(p**SCALE).bit_length()-1 for p in range(1024,2049)]
def log2bounds(p):
    sh=p.bit_length()-11
    if sh<0:
        m=p<<(-sh);i=MANT[m-1024]+sh*SCALE
        return i,i+1
    m=p>>sh
    return MANT[m-1024]+sh*SCALE, MANT[m+1-1024]+sh*SCALE+1


def prefix(items):
    # items=(value, prime); prime powers carry weight log(prime).
    vals=[];lo=[0];hi=[0]
    for x,p in items:
        l,h=log2bounds(p)
        vals.append(x);lo.append(lo[-1]+l);hi.append(hi[-1]+h)
    return vals,lo,hi


def interval_sum(data,left,right,upper):
    if right<=left:return 0
    vals,lo,hi=data;pr=hi if upper else lo
    return pr[bisect_right(vals,right)]-pr[bisect_right(vals,left)]


def block_bound(a,b,theta,psi):
    # Every d in [a,b] has k<=.304d, C+1<=d.
    K=304*b//1000;K-=K%2
    x=4*b+K+1
    lowQ=interval_sum(theta,2*b+K//2+1,3*a,False)
    upD=0
    for j in range(1,100,2):
        lo=4*a//j
        hi=x//j if j==1 else min(x//j,4*b//(j-1))
        upD+=interval_sum(psi,lo,hi,True)
    upD+=interval_sum(psi,0,x//101,True)
    # Subtract at most one exceptional prime 3d-1; log_2(2(C+1));
    # and 2^k E_c[u^k] <= exp(k(k-1)/(8d)).
    upper=upD+log2bounds(3*b)[1]+log2bounds(2*b)[1]
    upper+=(SCALE*3*K*K+16*a-1)//(16*a)
    return lowQ>upper


def prime_test(d,C,k,primes):
    D=central_D(d,k)
    Q=prod(p for p in primes[bisect_right(primes,2*d+k//2+1):bisect_right(primes,3*d)] if p!=3*d-1)
    num=2*(C+1)*2**k*D*comb(2*d+k,k)
    den=comb(4*d+k+1,k)
    return Q*den>num


def main():
    margins()
    M=4_305_000
    primes=sieve(M)
    theta=prefix((p,p) for p in primes)
    powers=[]
    for p in primes:
        if p==2:continue
        x=p
        while x<=M:
            powers.append((x,p));x*=p
    powers.sort()
    psi=prefix(powers)
    counts=dict(small_mass=0,prime=0,exact_div=0,tail_d=0,tail_degree=0,tail_profiles=0,
                blocks=0,block_d=0,block_fallback=0)
    for d in range(3,1000):
        C,k=bounds(d)
        if C<=24:counts['small_mass']+=1;continue
        if prime_test(d,C,k,primes):counts['prime']+=1;continue
        unresolved,coef=exact_div(d,C,k)
        if not unresolved:counts['exact_div']+=1;continue
        counts['tail_d']+=1
        D=lcm(*(x.denominator for x in coef));ints=[int(D*x) for x in coef]
        for j in unresolved:
            counts['tail_degree']+=1
            for pol in tails(j,C):
                # k even => tail polynomial even; no odd powers.
                assert all(x==0 for x in pol[1::2])
                z=sum(x*y for x,y in zip(pol[::2],ints))
                assert z!=0,(d,C,k,j,pol)
                counts['tail_profiles']+=1
    assert counts['small_mass']+counts['prime']+counts['exact_div']+counts['tail_d']==997
    # Recursive interval covering of 1000<=d<D0; no missed gaps.
    todo=[(1000,D0-1)]
    while todo:
        a,b=todo.pop()
        if block_bound(a,b,theta,psi):
            counts['blocks']+=1;counts['block_d']+=b-a+1
        elif a<b:
            m=(a+b)//2;todo.append((a,m));todo.append((m+1,b))
        else:
            K=304*a//1000;K-=K%2
            assert prime_test(a,a-1,K,primes),(a,K)
            counts['block_fallback']+=1
    assert counts['block_d']+counts['block_fallback']==D0-1000
    print('PASS',counts,'sieve primes',len(primes),'odd powers',len(powers))

if __name__=='__main__':main()
