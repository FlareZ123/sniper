#!/usr/bin/env python3
"""Exact diagnostics for the log-free universal nowhere-zero-star proof.
No external libraries.  Tests are diagnostic, not hypotheses of the theorem.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import gcd, prod

@lru_cache(None)
def partitions(n, cap=None):
    if n == 0:
        return ((),)
    if cap is None:
        cap = n
    return tuple((a,) + tail for a in range(min(n, cap), 0, -1)
                 for tail in partitions(n-a, a))

@lru_cache(None)
def factor(n):
    result = []
    p = 2
    while p*p <= n:
        a = 0
        while n % p == 0:
            a += 1
            n //= p
        if a:
            result.append((p, a))
        p += 1 if p == 2 else 2
    if n > 1:
        result.append((n, 1))
    return tuple(result)

@lru_cache(None)
def divisors(n):
    return tuple(sorted(prod(p**i for (p,a),i in zip(factor(n), js))
                 for js in product(*(range(a+1) for p,a in factor(n)))))

@lru_cache(None)
def vp(n, p):
    i = 0
    while n % p == 0:
        i += 1
        n //= p
    return i

@lru_cache(None)
def exact_primary(p, part):
    """Counts of elements of exact orders 1,p,...,p^n."""
    n = sum(part)
    t = [p**sum(min(i,x) for x in part) for i in range(n+1)]
    return (1,) + tuple(t[i]-t[i-1] for i in range(1,n+1))

@lru_cache(None)
def primary_spectrum(p, part, v):
    """Local coefficient multiplied by p^n, hence an integer."""
    n = sum(part)
    return sum(a*p**(n-i) for i,a in enumerate(exact_primary(p,part))
               if n-i <= v)


def global_spectrum(h, fs, typ):
    # Deliberately compute the exact-order sum independently of the
    # product of local spectra used in the proof.
    ae = {}
    for ds in product(*(range(n+1) for p,n in fs)):
        e = prod(p**i for (p,n),i in zip(fs,ds))
        ae[e] = prod(exact_primary(p,part)[i]
                     for (p,n),part,i in zip(fs,typ,ds))
    assert sum(ae.values()) == h
    spec = [0]*h
    for e,a in ae.items():
        for j in range(0,h,h//e):
            spec[j] += (h//e)*a
    return spec


def stats(h, fs, typ):
    D = prod(p**(n-part[0]) for (p,n),part in zip(fs,typ))
    penalty = prod(2*(n-part[0])+1 for (p,n),part in zip(fs,typ))
    cyc = prod(p**(n-1)*(p+n*(p-1)) for p,n in fs)
    spec = global_spectrum(h,fs,typ)
    mu = spec[0]
    rad = prod(p for p,n in fs)
    assert penalty**2 <= 576*D
    assert D*cyc <= penalty*mu
    assert mu <= D*cyc
    assert D*cyc*cyc <= 576*mu*mu
    for j,S in enumerate(spec):
        v = tuple(n if j==0 else min(n,vp(j,p)) for p,n in fs)
        loc = prod(primary_spectrum(p,part,i) for (p,n),part,i in zip(fs,typ,v))
        assert S==loc
        assert (S>0)==(j%D==0)
        assert rad*S%h==0
        if j:
            assert S<=h*sum(divisors(j))
    return D, spec


def check_pair(h,fs,P,Q,statsP,statsQ):
    Dp,sp=statsP;Dq,sq=statsQ
    diff=[i for i,(a,b) in enumerate(zip(P,Q)) if a!=b]
    common=[i for i in range(len(fs)) if i not in diff]
    rad=prod(fs[i][0] for i in diff)
    dp=prod(fs[i][0]**(fs[i][1]-P[i][0]) for i in diff)
    dq=prod(fs[i][0]**(fs[i][1]-Q[i][0]) for i in diff)
    delta=min(dp,dq)
    assert rad<=dp*dq
    if delta==1:
        # One group is cyclic in every differing primary component.
        assert all(len(P[i])==1 for i in diff) or all(len(Q[i])==1 for i in diff)
        return False
    if max(sp[0],sq[0])>2*min(sp[0],sq[0]):
        return False
    assert max(dp,dq)<=2304*delta**2
    assert rad<=2304*delta**3
    if sp[0]!=sq[0]:
        return False
    j0=next(j for j in range(1,h) if sp[j]!=sq[j])
    assert delta<=j0<h/2
    c0=prod(primary_spectrum(fs[i][0],P[i],min(fs[i][1],vp(j0,fs[i][0]))) for i in common)
    assert c0>0
    # Since both groups have the same common primary factors, the
    # rational ratio in the proof is this integer cross-product.
    for j in range(j0+1,(h+1)//2):
        cj=prod(primary_spectrum(fs[i][0],P[i],min(fs[i][1],vp(j,fs[i][0]))) for i in common)
        assert cj<=j*j*c0
        assert abs(sp[j]-sq[j])<=rad*j*j*sum(divisors(j))*abs(sp[j0]-sq[j0])
    return True


def exact_signature(h, fs, typ, weights):
    return sum(w*prod(p**sum(min(vp(d,p),x) for x in part)
                        for (p,n),part in zip(fs,typ))
               for d,w in enumerate(weights) if d)


def exact_star(h,fs,types):
    # Aggregate ordinary exact binomial coefficients by d=k-1 mod h.
    m=h*h+1
    w=[0]*h
    c=1
    for k in range(1,m+1):
        c=c*(m-k+1)//k
        w[(k-1)%h]+=c
    seen=set()
    for T in types:
        # The d=0 terms are group-independent and are omitted.
        s=exact_signature(h,fs,T,w)
        assert s not in seen,(h,T)
        seen.add(s)
    return len(seen)


def main():
    types_count=0; freqs=0; pairs=0; equal=0; exact_count=0
    for h in range(2,513):
        fs=factor(h)
        if max(n for p,n in fs)<2:
            continue
        typs=list(product(*(partitions(n) for p,n in fs)))
        stat=[stats(h,fs,T) for T in typs]
        types_count+=len(typs);freqs+=h*len(typs)
        for i,j in combinations(range(len(typs)),2):
            equal+=check_pair(h,fs,typs[i],typs[j],stat[i],stat[j])
            pairs+=1
        if h<=128:
            exact_count+=exact_star(h,fs,typs)
    print('PASS types',types_count,'frequency checks',freqs,
          'pairs',pairs,'equal mean incomparable pairs',equal,
          'literal exact h^2+1 star signatures',exact_count)

if __name__=='__main__':
    main()
