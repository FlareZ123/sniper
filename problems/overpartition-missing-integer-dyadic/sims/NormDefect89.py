#!/usr/bin/env python3
"""Finite diagnostics for the norm-order defect (not a proof of periodicity)."""
from collections import defaultdict
from functools import lru_cache
from math import isqrt, prod


def vp(n, p):
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


@lru_cache(maxsize=200000)
def factor(n):
    fs = []
    p = 2
    while p*p <= n:
        if n % p == 0:
            e = vp(n, p)
            fs.append((p, e))
            n //= p**e
        p += 1 if p == 2 else 2
    if n > 1:
        fs.append((n, 1))
    return tuple(fs)


def sf(n):
    fs = factor(n)
    return prod(p for p, e in fs if e % 2), prod(p**(e//2) for p, e in fs)


def tau(n):
    return prod(e+1 for p, e in factor(n))


def eps(n):
    return sum(e for p,e in factor(n)) % 2


def eta(n):
    return sum(e*(e+1)//2 for p,e in factor(n)) % 2


def local(d, u, v):
    ps = [p for p, _ in factor(d)]
    es = [vp(v,p) for p in ps]
    a = prod(e+1 for e in es)
    b = (-1)**((sum(e for p,e in factor(v))-sum(es))%2)
    return ps, es, a, b


@lru_cache(maxsize=None)
def norms(t):
    """All squarefree parts of positive odd representations at t."""
    N = 1 << (t+2)
    ret = {}
    for u in range(1, isqrt(N-1)+1, 2):
        d,v = sf(N-u*u)
        assert d%8 == 7 and d not in ret
        ret[d] = u,v
    return ret


def check_defect(t):
    old = norms(t)
    # At exponent 2t, use coprime odd factors of the difference of squares.
    X = 1 << (t+1)
    total = sum(tau(d*v*v) for d,(u,v) in old.items())
    new_total = 0
    defect = 0
    for d,(u,v) in old.items():
        ps, es, a, b = local(d,u,v)
        if len(ps)==1:
            defect += a*b*(-eps(u)+2*eta(u))
        elif len(ps)==2:
            defect += 2*int(all(e%2==0 for e in es))*eps(u)
    seen=set()
    for x in range(1,X,2):
        y = 2*X-x
        d1,v1 = sf(x)
        d2,v2 = sf(y)
        d,u,v=d1*d2,(y-x)//2,v1*v2
        assert d not in seen and d%8==7
        seen.add(d)
        new_total += tau(x)*tau(y)
        if d in old:
            ou,ov=old[d]
            assert min(d1,d2)==1 and (u,v)==(abs(ou*ou-d*ov*ov)//2,ou*ov)
        else:
            assert d1>1 and d2>1
            ps,es,a,b=local(d,u,v)
            assert len(ps)>=2
            if len(ps)==2:
                defect += a*b
            elif len(ps)==3:
                defect += 2*int(all(e%2==0 for e in es))
    assert (new_total-total)%16 == (4*defect)%16
    return (new_total-total)//4%4


def check_multiplier():
    mins={}
    count=0
    table={}
    for t in range(1,21):
        for d,(u,v) in norms(t).items():
            h,U,V=mins.setdefault(d,(t,u,v))
            assert t%h==0
            k=t//h
            for p,_ in factor(d):
                e=vp(V,p)
                j=vp(k,p)
                if p==3 and e==0 and j>0:
                    c=vp(abs(U*U-(d//3)*V*V),3)+1
                    expected=c+j-1
                else:
                    expected=e+j
                assert vp(v,p)==expected, (d,h,t,p,e,j,expected,v)
                count+=1
            if len(factor(d))==3:
                table[t,d]=int(all(vp(v,p)%2==0 for p,_ in factor(d)))
    def T(s,m):
        return sum(v for (t,d),v in table.items() if t==2**s*m)%2
    def divs(n):
        return [i for i in range(1,n+1) if n%i==0]
    def mu(n):
        fs=factor(n)
        return 0 if any(e>1 for p,e in fs) else (-1)**len(fs)
    transforms=0
    for s in range(1,5):
        for m in range(1,20//2**s+1,2):
            lhs=sum(mu(m//b)*(T(s,b)-T(s-1,b)) for b in divs(m))%2
            rhs=0
            for d,(h,U,V) in mins.items():
                if len(factor(d))!=3 or vp(h,2)!=s: continue
                o=h//2**s
                if m%o: continue
                k=m//o
                if any(d%p for p,e in factor(k)): continue
                g=1
                for p,e0 in factor(d):
                    e=vp(V,p); j=vp(k,p)
                    if j==0:
                        g*=int(e%2==0)
                    elif p==3 and e==0 and j==1:
                        c=1+vp(abs(U*U-(d//3)*V*V),3)
                        g*=c%2
                rhs+=g
            assert lhs==rhs%2
            transforms+=1
    print('Ramified multiplier checks:',count,'; Mobius transforms:',transforms)


if __name__=='__main__':
    for t in range(1,15):
        print(t,check_defect(t))
    check_multiplier()
    print('All diagnostics passed.')
