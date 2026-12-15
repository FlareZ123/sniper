"""Exact tests of explicit local residue formulas for every prime of an order.
Uses reduced primitive quadratic forms and exact norm rows, no class-field software.
"""
from functools import lru_cache
from math import gcd,isqrt
from collections import Counter


def factor(n):
    out={}; p=2
    while p*p<=n:
        while n%p==0:
            out[p]=out.get(p,0)+1; n//=p
        p=3 if p==2 else p+2
    if n>1: out[n]=out.get(n,0)+1
    return out


def leg(a,p):
    x=pow(a%p,(p-1)//2,p)
    assert x in (1,p-1),(a,p)
    return 1 if x==1 else -1


def star(p): return p if p%4==1 else -p


def two_part(n): return n & -n


@lru_cache(None)
def class_number(m):
    h=0
    for a in range(1,isqrt(m//3)+1):
        for b in range(-a+1,a+1):
            v=b*b+m
            if v%(4*a): continue
            c=v//(4*a)
            if c<a or (a==c and b<0) or gcd(gcd(a,b),c)!=1: continue
            h+=1
    return h


def reduced_a(a,b,m):
    while True:
        b=(b+a-1)%(2*a)-a+1
        assert (b*b+m)%(4*a)==0
        c=(b*b+m)//(4*a)
        if a<=c: return a
        a,b=c,-b


def principal_power(m,p,k):
    """Reduced form of a power of one of the split prime ideals."""
    if p==2:
        # Lift the root 1 mod 4 of -m from modulus 8 to 2^(k+2).
        b=1
        for i in range(3,k+2):
            if (b*b+m)%(1<<(i+1)): b+=1<<(i-1)
        a=1<<k
    else:
        b=next(i for i in range(1,p) if (i*i+m)%p==0)
        a=p
        while a<p**k:
            b-=a*((b*b+m)//a*pow(2*b,-1,p)%p)
            a*=p
            b%=a
        if b%2==0: b+=a
    assert (b*b+m)%(4*a)==0
    return reduced_a(a,b,m)==1


@lru_cache(None)
def order_2part(m,p):
    h=class_number(m); d=h//two_part(h); f=1
    while not principal_power(m,p,d*f):
        f*=2
        assert h%(d*f)==0,(m,p,h,f)
    return f


def local_bits(m):
    fs=factor(m); D=1
    for p,k in fs.items():
        assert p%8 in (1,7)
        if k%2: D*=p
    H=class_number(m); r=1<<(len(fs)-1)
    assert H%r==0
    R=E=0; cases=Counter()
    for p,k in fs.items():
        others=[q for q in fs if q!=p]
        if k%2:
            z=leg(-D//p,p)
            if len(fs)==1:
                assert p%8==7
                R-= (H-1)//2
                cases['fundamental-prime-power']+=1
                continue
            F0=r if all(q%4==1 for q in others) else 0
            F1=r if all(leg(star(q),p)==(1 if q%4==1 else -1) for q in others) else 0
            assert F1%2==0 and (H-F0-F1)%4==0,(m,p,H,F0,F1)
            if p%8==7: R-=z*F1//2
            else: E+=(H-F0-F1)//4+(F1//2)*(z==1)
            cases['fundamental-composite']+=1
        else:
            s=leg(-D,p); e=two_part(p-s)
            assert H%e==0
            if s==1:
                f=order_2part(m//p**k,p)
                assert H%(e*f)==0,(m,p,H,e,f)
                eps=int(f%2==0) ^ int(f==1 and p%8==7)
                if p%8==7: R+=H//(e*f)*(f-2*eps)
                else: E+=H//(e*f)*eps
                cases['conductor-split-f'+str(f)]+=1
            else:
                assert len(fs)>=2
                F=r//2 if all(leg(star(q),p)==(1 if q%4==1 else -1) for q in others) else 0
                assert (H//e-F)%2==0,(m,p,H,e,F)
                if p%8==7: R+=F
                else: E+=(H//e-F)//2
                cases['conductor-inert']+=1
    return R%4,E%2,cases


def simplified_bits(m):
    """Low-genus table uses only H modulo 8 and pairwise Legendre signs."""
    fs=factor(m); w=len(fs); H=class_number(m); r=1<<(w-1)
    if w>=4: return 0,0
    D=1
    for p,k in fs.items():
        if k%2: D*=p
    R=E=0
    for p,k in fs.items():
        others=[q for q in fs if q!=p]
        if w==1:
            R-= (H-1)//2; continue
        F0=r if all(q%4==1 for q in others) else 0
        F1=r if all(leg(star(q),p)==(1 if q%4==1 else -1) for q in others) else 0
        if k%2:
            z=leg(-D//p,p)
            if p%8==7: R-=z*F1//2
            else: E+=(H-F0-F1)//4+(F1//2)*(z==1)
        elif leg(-D,p)==-1:
            F=F1//2
            if p%8==7: R+=F
            else: E+=(H//2-F)//2
        else:
            L=any(leg(star(q),p)==-1 for q in others)
            if w==2:
                if p%8==7: R-=H//2
            else:
                if p%8==7: R+=2*(L ^ (H%8==4))
                else: E+=L
    return R%4,E%2


def check(m):
    H=class_number(m); r=1<<(len(factor(m))-1)
    R,E,cases=local_bits(m)
    assert (R,E)==simplified_bits(m),(m,R,E,simplified_bits(m))
    assert (H-r)//2%4==(-R+2*E)%4,(m,H,r,R,E,cases)
    return cases


def main():
    cases=Counter(); n=0
    # Every order below the bound whose prime-over-2 class has odd order.
    for m in range(7,16000,8):
        if any(p%8 not in (1,7) for p in factor(m)): continue
        if order_2part(m,2)!=1: continue
        cases+=check(m); n+=1
    # Independent norm row generation, including larger conductor powers.
    rows=set()
    for t in range(1,16,2):
        N=1<<(t+2)
        for u in range(1,isqrt(N)+1,2):
            x=N-u*u
            ds=[1]
            for p,k in factor(x).items():
                ds=[a*p**j for a in ds for j in range(k//2+1)]
            rows.update(x//a**2 for a in ds if x//a**2<=80000)
    for m in sorted(rows):
        assert order_2part(m,2)==1,m
        cases+=check(m); n+=1
    # Split conductor primes with Frobenius 2-primary order 2 or 4.
    for m in (114359,2700383,921599,1612079):
        assert order_2part(m,2)==1,m
        cases+=check(m); n+=1
    print('PASS',n,'individual-order signature checks;',len(rows),'distinct norm-row discriminants; local cases',dict(sorted(cases.items())))

if __name__=='__main__': main()
