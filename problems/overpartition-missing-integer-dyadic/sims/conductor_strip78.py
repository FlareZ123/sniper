#!/usr/bin/env python3
"""Exact checks of the all-field conductor-stripping identity.
No external dependencies.  Default checks full order universes t=8,16,
including independent reduced positive definite form counts for every order.
Optional t=24 is much more expensive and not needed for the proof.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import gcd, isqrt
import sys


def v2(n):
    assert n>0
    return (n & -n).bit_length()-1


def vp(n,p):
    assert n!=0
    n=abs(n); e=0
    while n%p==0: n//=p; e+=1
    return e


@lru_cache(None)
def factor(n):
    assert n>0
    out=[]; p=3
    assert n%2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0: n//=p; e+=1
            out.append((p,e))
        p+=2
    if n>1: out.append((n,1))
    return tuple(out)


def jacobi(a,n):
    assert n>0 and n%2
    a%=n; z=1
    while a:
        while a%2==0:
            a//=2
            if n%8 in (3,5): z=-z
        a,n=n,a
        if a%4==n%4==3: z=-z
        a%=n
    return z if n==1 else 0


@lru_cache(None)
def order_pairs(t):
    """All discriminants m and their unique positive norm coordinates."""
    N=1<<(t+2); out={}
    for u in range(1,isqrt(N-1)+1,2):
        M=N-u*u
        fs=factor(M)
        for es in product(*(range(e//2+1) for p,e in fs)):
            v=1
            for (p,e),a in zip(fs,es): v*=p**a
            m=M//(v*v)
            assert m%8==7 and m not in out
            out[m]=(u,v)
    return out


@lru_cache(None)
def class_number(m):
    """Primitive reduced forms [a,b,c] of discriminant -m (m=7 mod 8)."""
    total=0
    for a in range(1,isqrt(m//3)+1):
        # For b>0, the negative-b form is also reduced except on a boundary.
        for b in range(1,a+1,2):
            c,rem=divmod(m+b*b,4*a)
            if rem or c<a or gcd(gcd(a,b),c)!=1: continue
            total+=1 if b==a or c==a else 2
    return total


def field_part(m):
    d=1; f=1
    for p,e in factor(m):
        if e%2: d*=p
        f*=p**(e//2)
    return d,f


def ring_class(d,f):
    out=class_number(d)
    for q,e in factor(f):
        out*=q**(e-1)*(q-jacobi(-d,q))
    return out


def trace_pair(u,v,d,n):
    # (A+B sqrt(-d))/2, exact integer coefficients.
    a,b=2,0
    for _ in range(n):
        na=a*u-d*b*v; nb=a*v+b*u
        assert na%2==nb%2==0
        a,b=na//2,nb//2
    return a,b


def minimal_order(d,t):
    return next(h for h in range(1,t+1) if t%h==0 and d in order_pairs(h))


def conductor_bit(d,h,n,u,v):
    k=v2(n)
    a,b=trace_pair(u,v,d,n)
    ram=1; rampar=1; bstar=abs(b)
    for p,e in factor(d):
        ep=vp(b,p)
        ram*=sum(p**a for a in range(ep+1)); rampar*=ep+1
        bstar//=p**ep
    assert ram%2==rampar%2
    if k:
        a0,b0=trace_pair(u,v,d,n//2)
        assert abs(b)==abs(a0*b0) and gcd(abs(a0),abs(b0))==1 and gcd(abs(a0),d)==1
        mod=1<<(k+1)
        assert a0%mod in (1,mod-1)
        z=a0 if a0%mod==1 else -a0
        bit=((z-1)//mod)%2
        # Independent factor-by-factor evaluation; q may be inert or split.
        bits=0
        for q,e in factor(abs(a0)):
            w=q-jacobi(-d,q)
            assert v2(w)>=k+1
            bits+=e*(v2(w)==k+1)
        assert bit==bits%2
    else:
        J=jacobi(d,bstar); assert J in (-1,1)
        bit=(1-J)//2
        assert bit==sum(e*(v2(q-jacobi(-d,q))==1) for q,e in factor(bstar))%2
    return ram,bit


def check(t):
    s=v2(t); assert s>=3
    allp=order_pairs(t); old=order_pairs(t//2); births=allp.keys()-old.keys()
    fs=sorted(d for d in allp if field_part(d)==(d,1))
    # Fundamental data and direct all-order class-number check.
    data={}
    for d in fs:
        h=minimal_order(d,t); H=class_number(d); assert H%h==0
        u,v=order_pairs(h)[d]; n=t//h
        a,b=trace_pair(u,v,d,n)
        assert (abs(a),abs(b))==allp[d]
        ram,bit=0,0
        r=v2(H//h)
        if r==0 or v2(h)==s:
            # bit is only used for r=0, but ramified-only data are needed for all.
            if r==0: ram,bit=conductor_bit(d,h,n,u,v)
            else:
                ram=1
                for p,e in factor(d): ram*=sum(p**i for i in range(vp(b,p)+1))
        data[d]=(h,H,r,ram,bit)
    # Check every birth individually against the proven valuation bound and
    # compare the aggregate prediction separately in every squarefree field.
    direct=Counter(); ramdirect=Counter(); nondirect=Counter(); types=Counter()
    layer=Counter(); unweighted_principal=Counter(); level7=Counter(); prime_conductor=0
    for m in births:
        d,f=field_part(m); h,H,r,ram,bit=data[d]; k=s-v2(h)
        hm=minimal_order(m,t); assert v2(hm)==s
        C=class_number(m); assert C==ring_class(d,f) and C%hm==0
        direct[d]+=C
        j=sum(1 for q,e in factor(f) if d%q)
        nu=v2(C)-s
        if j:
            assert nu>=r+j
            nondirect[d]+=C
            if nu==1: assert j==1 and r==0
        else:
            assert k==0 and nu==r
            ramdirect[d]+=C
        types[(j, min(nu,2))]+=1
        ps=[p for p,e in factor(m)]
        principal=all(p%8 in (1,7) for p in ps)
        if nu==1:
            assert len(ps)==2 and principal or len(ps)==3 and not principal
            layer['P' if principal else 'N']+=1
            if len(factor(d))==1 and j==1:
                prime_conductor+=1
            if s>=4 and m%7==0 and allp[m][1]%7 and d!=7:
                typ='P' if principal else ('Nram' if d%7==0 else 'N7')
                level7[typ]+=1
        if len(ps)==2 and principal: unweighted_principal['P']+=1
    modulus=1<<(s+2)
    total=0; strip=0; R0=0; rP=rN=uP=uN=0
    for d,(h,H,r,ram,bit) in data.items():
        z=H*ram if v2(h)==s else 0
        assert ramdirect[d]==z
        z2=(1<<(s+1))*(ram%2)*bit if r==0 else 0
        assert (nondirect[d]-z2)%modulus==0
        assert (direct[d]-z-z2)%modulus==0
        total+=z+z2; strip+=z2
        if v2(h)==s and r==0: R0+=z>>s
        if v2(h)==s and r==1:
            p=all(q%8 in (1,7) for q,e in factor(d))
            if p: rP+=ram%2
            else: rN+=ram%2
        if r==0:
            if len(factor(d))==1: uP+=(ram%2)*bit
            else: uN+=(ram%2)*bit
    expected=(1<<t)-(1<<(t//2))
    assert sum(direct.values())==expected
    assert (total-expected)%modulus==0
    assert layer['P']%2==(rP+uP)%2
    assert layer['N']%2==(rN+uN)%2
    assert R0%2==0
    assert (R0//2+layer['P']+layer['N']-(expected>>(s+1)))%2==0
    if s>=4:
        primebit=0; predicted7=Counter()
        for d,(h,H,r,ram,bit) in data.items():
            k=s-v2(h); n=t//h; u,v=order_pairs(h)[d]
            a,b=trace_pair(u,v,d,n); ps=[p for p,e in factor(d)]
            if len(ps)==1:
                assert h%2 and r==0
                beta=1 if d==7 else ((u*u-1)//8)%2
                assert bit==beta
                assert vp(b,d)==vp(v,d)+vp(n,d)
                primebit+=beta*(vp(b,d)+1)
            if d%7==0 and d!=7 and k==0 and r==1:
                choices=1
                for p in ps:
                    if p!=7: choices*=vp(b,p)+1
                if len(ps)==2:
                    assert all(p%8 in (1,7) for p in ps)
                    predicted7['P']+=choices
                elif len(ps)==3 and not all(p%8 in (1,7) for p in ps):
                    predicted7['Nram']+=choices
            if d%7 and len(ps)==2 and r==0:
                delta=jacobi(-d,7)
                ok=(delta==1 and k==0 and b%7==0)
                if delta==-1 and k==2:
                    ok=(trace_pair(u,v,d,n//2)[0]%7==0)
                if ok:
                    choices=1
                    for p in ps: choices*=vp(b,p)+1
                    predicted7['N7']+=choices
        assert prime_conductor%2==primebit%2
        for key in ('P','Nram','N7'): assert level7[key]==predicted7[key]
        assert (level7['P']-level7['Nram']-level7['N7'])%2==0
        print('  prime-conductor min count',prime_conductor,'level-seven remaining min',dict(level7),'PASS')
    print(f't={t} s={s} fields={len(fs)} births={len(births)} class_sum={expected} strip_mod={strip%modulus} R0_mod4={R0%4} min_layer={dict(layer)} principal_total={unweighted_principal["P"]} types={dict(sorted(types.items()))} PASS')

if __name__=='__main__':
    for t in (map(int,sys.argv[1:]) if len(sys.argv)>1 else (8,16)): check(t)
