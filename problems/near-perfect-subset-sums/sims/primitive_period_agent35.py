#!/usr/bin/env python3
"""Exact diagnostic for odd exceptional projective Laplacian periods.
No external libraries; integer modular arithmetic, exact binomial valuations.
"""
from math import comb, isqrt, prod
import argparse

def sieve(n):
    z = bytearray(b'\x01')*(n+1)
    z[:2] = b'\0\0'
    for i in range(2,isqrt(n)+1):
        if z[i]: z[i*i:n+1:i] = b'\0'*((n-i*i)//i+1)
    return [i for i in range(2,n+1) if z[i]], z

def factor(n, primes):
    out = []
    for q in primes:
        if q*q > n: break
        if n%q == 0:
            h=0
            while n%q==0: n//=q; h+=1
            out.append((q,h))
    if n>1: out.append((n,1))
    return out

def vp(n,q):
    z=0
    while n%q==0: n//=q; z+=1
    return z

def vbin(m,r,q):
    z=0; a=m; b=r; c=m-r
    while a:
        a//=q; b//=q; c//=q
        z+=a-b-c
    return z

def sqrtmod(a,p):
    """Tonelli-Shanks, returning None for nonsquares."""
    a%=p
    if a==0: return 0
    if pow(a,(p-1)//2,p)!=1: return None
    if p%4==3: return pow(a,(p+1)//4,p)
    q=p-1; s=0
    while q%2==0: q//=2; s+=1
    z=2
    while pow(z,(p-1)//2,p)!=p-1: z+=1
    c=pow(z,q,p); x=pow(a,(q+1)//2,p); t=pow(a,q,p); m=s
    while t!=1:
        i=1; u=t*t%p
        while u!=1: u=u*u%p; i+=1
        assert i<m
        b=pow(c,1<<(m-i-1),p)
        x=x*b%p; t=t*b*b%p; c=b*b%p; m=i
    assert x*x%p==a
    return x

def projective_order(x,p,fac):
    d=(p-1)//2
    for q,_ in fac:
        while d%q==0 and pow(x,d//q,p) in (1,p-1): d//=q
    return d

def profiles(p,primes):
    """Every exceptional (s,d,t), using exact linear/quadratic roots."""
    n=(p-1)//2
    fac=factor(n,primes)
    cand={2*pow(3,-1,p)%p,4*pow(3,-1,p)%p}
    w=sqrtmod(-7,p)
    if w is not None:
        for k in (3,5):
            for z in (w,-w): cand.add((k+z)*pow(4,-1,p)%p)
    for s in sorted(cand):
        if not 2<s<p: continue
        u=s*pow(s-1,-1,p)%p; v=(s-2)*pow(s-1,-1,p)%p
        assert (u+v)%p==2
        for x,y in ((u,v),(v,u)):
            if y in (x*x%p,-x*x%p):
                d=projective_order(x,p,fac)
                if d%2==1:
                    assert d>=5 and n%d==0
                    assert projective_order(y,p,fac)==d
                    R=min(s,p+2-s)
                    assert p<=2*R*R
                    yield s,d,n//d
                    break

def sigma_mod(e,qpow):
    # 3*sigma_e=1-(-2)^e; reduce modulo 3*qpow before exact division.
    a=(1-pow(-2,e,3*qpow))%(3*qpow)
    assert a%3==0
    return a//3

def period(q,a,d,fac):
    mu=0
    for j in range(1,a+1):
        if sigma_mod(d,q**j)==0: mu=j
        else: break
    if mu==0: return 1,0
    e=d
    for l,_ in fac:
        while e%l==0 and sigma_mod(e//l,q**mu)==0: e//=l
    assert sigma_mod(e,q**mu)==0
    assert d%e==0
    assert all(sigma_mod(e//l,q**mu)!=0 for l,_ in fac if e%l==0)
    if q==3: assert e==3**mu and mu==min(a,vp(d,3))
    elif d%q!=0 and e==d:
        assert (q-1)%(2*d)==0
    return e,mu

def exact_pack(p,c,b,s,d,t,primes):
    m=c*p+2; r=b*p+s; R=min(r,m-r); lam=comb(c-1,b)
    fac=factor(d,primes); ell=[q for q,_ in fac]
    B=1; Bt=1; bad=[]; period_checks=0
    for q in primes:
        if q>m: break
        a=vbin(m,r,q)-(q==p)
        assert a>=0
        if a==0: continue
        assert q**a<=m
        e,mu=period(q,a,d,fac); period_checks+=1
        if lam%q==0 or mu: Bt*=q**a
        if lam%q==0 or e==d: B*=q**a
        if e==d:
            bad.append(q)
            if d%q!=0:
                assert (q-1)%(2*d)==0
                # A prime factor of a binomial divides a numerator term.
                h=m//q; j=m-h*q
                assert 0<=j<R
                assert (h+j-c-2)%(2*d)==0
                L=(h+j-c-2)//(2*d)
                assert c*t-L>0 and (c*t-L)%h==0
                assert q==1+2*d*((c*t-L)//h)
                if c==1 and d>R:
                    assert h+j==3 and h in (1,2,3)
                    assert q!=p
    # Balanced counts maximize the product of binomial coefficients for a
    # fixed total; exact integer comparison (no float / log rounding).
    W=min(R//(2*c),t*(d//2)); a,z=divmod(W,t)
    C=comb(d,a)**(t-z)*comb(d,a+1)**z
    L0=t*(d//prod(ell))*prod(q//2 for q in ell)
    L=min(L0,R//(c*(1<<len(ell))))
    direct=C>Bt; boxed=(1<<L)>B
    if c==1 and t==1:
        pure3=(d==3**vp(d,3))
        if pure3:
            k=vp(d,3)
            assert all(q==3 for q in bad)
            assert R>=2*(k+1) and d//3>=k+1
            assert B<=d
            assert 3**(k+1)>B
        else:
            assert not bad and B==1
            assert R>=1<<len(ell) and L>=1 and boxed
    return direct,boxed,period_checks,len(bad)

def check_small_periods(primes):
    checks=0
    for d in range(5,102,2):
        fac=factor(d,primes)
        for q in primes:
            if q>101: break
            for a in range(1,5):
                e,mu=period(q,a,d,fac)
                S=sum((-2)**i for i in range(d))
                assert mu==min(a,vp(S,q))
                qq=q**mu
                assert e==next(i for i in range(1,d+1) if sum((-2)**j for j in range(i))%qq==0)
                P=[sum((-2)**j for j in range(i))%qq for i in range(d)]
                assert all(P[i]==P[(i+e)%d] for i in range(d))
                if e<d:
                    assert any((d//l)%e==0 for l,_ in fac)
                checks+=1
    return checks

def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--pmax',type=int,default=3000); ap.add_argument('--cmax',type=int,default=4)
    opt=ap.parse_args(); primes,_=sieve(max(200,opt.cmax*opt.pmax+2))
    checks=check_small_periods(primes)
    counts=[0]*7; residual=[]
    for p in primes:
        if p<11: continue
        if p>opt.pmax: break
        for s,d,t in profiles(p,primes):
            counts[0]+=1
            if t==1: counts[1]+=1
            for c in range(1,min(opt.cmax,p-1)+1):
                for b in range(c):
                    # Symmetric radii counted once: the other profile is
                    # produced by s -> p+2-s, b -> c-1-b.
                    if 2*(b*p+s)>c*p+2: continue
                    direct,boxed,periods,bad=exact_pack(p,c,b,s,d,t,primes)
                    counts[2]+=1; counts[3]+=periods; counts[4]+=bad
                    if direct: counts[5]+=1
                    if boxed: counts[6]+=1
                    if not (direct or boxed): residual.append((p,c,b,s,d,t))
    print('small-period exact checks',checks)
    print('profiles,t=1 profiles,parameter cases,primary periods,bad-period primes,direct passes,box passes',counts)
    print('residual cases',len(residual),residual[:30])
    print('PASS: all recurrence, period, numerator, and t=1 c=1 theorem checks')

if __name__=='__main__': main()
