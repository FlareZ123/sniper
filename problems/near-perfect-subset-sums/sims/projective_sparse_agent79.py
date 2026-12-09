#!/usr/bin/env python3
"""Independent incidence replay and sparse exceptional-period diagnostic.
No finite range is used in the unbounded theorem."""
from math import comb, gcd, isqrt, prod
import argparse


def primes_up_to(n):
    a = bytearray(b'\x01')*(n+1); a[:2] = b'\x00\x00'
    for q in range(2,isqrt(n)+1):
        if a[q]: a[q*q:n+1:q] = b'\x00'*((n-q*q)//q+1)
    return [q for q in range(2,n+1) if a[q]]


def vp(a,q):
    v=0
    while a%q==0:
        a//=q; v+=1
    return v


def valuation(m,r,q):
    v=0; power=q
    while power<=m:
        v+=m//power-r//power-(m-r)//power
        power*=q
    return v


def factors(a,ps):
    out=[]
    for q in ps:
        if q*q>a: break
        if a%q==0:
            h=vp(a,q); out.append((q,h)); a//=q**h
    if a>1: out.append((a,1))
    return out


def support_factors(a,ps):
    # Here a may be huge; its primes are known to be <= ps[-1].
    out=[]
    for q in ps:
        if a==1: break
        if a%q==0:
            h=vp(a,q); out.append((q,h)); a//=q**h
    assert a==1
    return out


def through_dp(p,c,x):
    labels=[j for j in range(p) for _ in range(c)]+[0,0]
    labels.remove(x)
    dp=[[0]*p for _ in range(len(labels)+1)]; dp[0][0]=1
    for n,z in enumerate(labels,1):
        for k in range(n,0,-1):
            prev=dp[k-1]; row=dp[k]
            for y in range(p): row[(y+z)%p]+=prev[y]
    return dp


def incidence(ps):
    checked=0
    for p in (q for q in ps if 5<=q<=23):
        for c in range(1,4):
            m=c*p+2
            for x in range(p):
                dp=through_dp(p,c,x)
                for r in range(1,m):
                    b,s=divmod(r,p)
                    if not (b<c and 2<s<p): continue
                    base,rem=divmod(comb(m-1,r-1),p); assert rem==0
                    lam=comb(c-1,b)*(-1)**(r-1+b)
                    for y in range(p):
                        target=base+lam*(int(y==s*x%p)-2*int(y==(s-1)*x%p)+int(y==(s-2)*x%p))
                        assert dp[r-1][(y-x)%p]==target
                        checked+=1
    return checked


def projective_order(u,p,ps):
    d=(p-1)//2
    for q,_ in factors(d,ps):
        while d%q==0 and pow(u,d//q,p) in (1,p-1): d//=q
    assert pow(u,d,p) in (1,p-1)
    return d


def exceptional_profiles(p,ps):
    # No enumeration of arbitrary step pairs: solve the actual exceptional ratio.
    candidates={p-2}|{u for u in range(2,p) if (u*u-u+2)%p==0}
    out=set()
    for u in candidates:
        if u in (0,1,2): continue
        v=(2-u)%p
        assert v in (u*u%p,-u*u%p)
        d=projective_order(u,p,ps)
        if d%2==0 or d==1: continue
        assert d>=5
        s=u*pow(u-1,-1,p)%p
        for ss in (s,p+2-s):
            assert 2<ss<p
            R=min(ss,p+2-ss); assert 2*R*R>p
            out.add((ss,d))
    return sorted(out)


def mask_and_boxes(d,t,fs):
    if len(fs)==1 and fs[0][0]==3:
        h=d//3; assert h>=3
        shifts=[h,1]; B=t*(h//2)
    else:
        shifts=[d//q for q,_ in fs]
        rad=prod(q for q,_ in fs)
        B=t*(d//rad)*prod(q//2 for q,_ in fs)
    z={0:1}
    for h in shifts:
        nz={}
        for i,v in z.items():
            for j,u in ((i,-v),((i+h)%d,v)):
                assert j not in nz
                nz[j]=u
        z=nz
    assert sum(z.values())==0 and all(abs(v)==1 for v in z.values())
    assert B*len(z)<=d*t
    return z,B


def period_data(p,c,r,d,ps):
    m=c*p+2; R=min(r,m-r); t=(p-1)//(2*d)
    tau=(2**d+1)//3
    N=comb(m,r)//p; assert comb(m,r)%p==0
    B=gcd(tau,N); qs=support_factors(B,ps)
    fs=factors(d,ps); z,nbox=mask_and_boxes(d,t,fs)
    full=[]; primitive=0; imprimitive=0
    for q,a in qs:
        mod=q**a; assert pow(-2,d,mod)==1
        if q!=3 and all(pow(-2,d//ell,mod)!=1 for ell,_ in fs):
            full.append((q,valuation(m,r,q)))
            assert q**valuation(m,r,q)<=m
            if all(pow(-2,d//ell,q)!=1 for ell,_ in fs):
                primitive+=1; assert (q-1)%(2*d)==0
                j=(q-1)//(2*d); k=m//q
                assert m-R<k*q<=m
                assert 0<=2*d*(c*t-j*k)+c+2-k<R
            else:
                imprimitive+=1; assert q==fs[-1][0]
        if q==3: assert a<=next((h for ell,h in fs if ell==3),0)
    assert imprimitive<=1
    M=prod(q**a for q,a in full)
    for h in {0,1,d//2,d-1}:
        out=sum(v*((1-pow(-2,(i+h)%d,3*B))//3) for i,v in z.items())
        assert (M*out)%B==0
    if c==1 and t==1:
        assert M==1 and len(z)<=R
    lam=comb(c-1,r//p)
    lamqs={q for q,_ in factors(lam,ps)}
    qfull={q for q,_ in full}|lamqs
    Bfull=prod(q**valuation(m,r,q) for q in qfull)
    Balt=prod(q**valuation(m,r,q) for q in {q for q,_ in qs}|lamqs)
    W=min(t*(d//2),R//(2*c)); k,h=divmod(W,t)
    direct=comb(d,k)**(t-h)*comb(d,k+1)**h>Balt
    w=c*len(z)
    binary=2**min(nbox,R//w)>Bfull
    j=min(nbox//2,R//(2*w)); signed=comb(nbox,j)>Bfull
    return direct,binary,signed,t,primitive,imprimitive,len(z),nbox


def run(limit,cmax):
    ps=primes_up_to(cmax*limit+2)
    inc=incidence(ps)
    total=single=multi=direct=binary=signed=anypass=0; residual=[]; maxfull=0
    for p in (q for q in ps if 11<=q<=limit):
        for s,d in exceptional_profiles(p,ps):
            for c in range(1,cmax+1):
                for b in sorted({0,c-1,c//2}):
                    r=b*p+s
                    a,bb,cc,t,pr,im,w,B=period_data(p,c,r,d,ps)
                    total+=1; single+=t==1; multi+=t>1
                    direct+=a; binary+=bb; signed+=cc; anypass+=a or bb or cc
                    maxfull=max(maxfull,pr+im)
                    if not(a or bb or cc): residual.append((p,c,r,d,t,w,B))
    print('literal incidence entries',inc)
    print('exceptional profiles',total,'single',single,'multiple',multi,'max_full_primes',maxfull)
    print('direct',direct,'binary sparse',binary,'signed sparse',signed,'union',anypass,'residuals',len(residual))
    print('first residuals',residual[:20])

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--limit',type=int,default=3000); ap.add_argument('--cycles',type=int,default=3)
    a=ap.parse_args(); run(a.limit,a.cycles)
