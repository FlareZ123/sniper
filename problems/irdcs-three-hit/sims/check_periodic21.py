#!/usr/bin/env python3
"""Independent exact tests for arbitrary-K parity-cube IRDCS absorption.

All coordinates are integers/Fractions; huge n is deliberate because the
existential constants in the proof are very small. No global existence claim
is inferred from these local trade tests. Run with Python 3 (stdlib only).
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from random import Random
from math import floor, ceil

N = 10**120
rng = Random(2105244)
checks = Counter()


def nearest(x, q=1, b=0):
    return b + q * floor((F(x) - b)/q + F(1,2))


def coords(a,d,n):
    assert 1 <= a <= d and d > 1 and a <= n
    return tuple(range(a,n+1,d))


def check_rows(rows,n,K,H,q,b):
    ds=set(); ps=set()
    for a,d in rows:
        pts=coords(a,d,n)
        assert K <= len(pts) <= H
        assert d % q == b % q and d not in ds
        assert not ps.intersection(pts)
        assert pts[-1]+d>n and a-d<=0
        ps.update(pts); ds.add(d)
        checks['full_rows']+=1
    return ps,ds


def params(K,H):
    B=2*H+3
    D=H*sum(B**i for i in range(H))+1
    ce=F(1, 1000*(H+2)**2*D)
    eta=ce/4
    return B,D,ce,eta


def cube(n,x,k,j0,I,sgn,d,h,B):
    out=[[],[]]
    for bits in product((0,1), repeat=len(I)):
        s=sum(bits)%2
        v=sum(z*sgn(i)*B**i*h for i,z in zip(I,bits))
        a=x-j0*d-sum(z*i*sgn(i)*B**i*h for i,z in zip(I,bits))
        out[s].append((a,d+v))
    return out


def endpoint(n,x,K,H,q,b,offset=0):
    B,D,ce,eta=params(K,H)
    mirror=x<=eta*n
    y=n+1-x if mirror else x
    assert y >= (1-eta)*n
    dstar=nearest(F(y,1)/F(2*K+1,2),q,b)
    hs=nearest(ce*n,q,0)
    h=ceil(ce*n/q)*q+offset*q
    assert ce*n<=h<=2*ce*n
    d0=dstar+D*(h-hs)
    even,odd=cube(n,y,K,K,range(K),lambda i:1,d0,h,B)
    if mirror:
        def reflect(rows):
            return [(n+1-coords(a,d,n)[-1],d) for a,d in rows]
        even,odd=reflect(even),reflect(odd)
    e,ed=check_rows(even,n,K,H,q,b)
    o,od=check_rows(odd,n,K,H,q,b)
    assert not ed&od and e==o|{x} and x not in o
    checks['endpoint_cubes']+=1
    return odd,even


def template(n,x,K,H):
    """Find one rational strict phase, and quantitatively conservative c_i."""
    B,D,ce,eta=params(K,H)
    z=F(x,n)
    assert eta<z<1-eta
    candidates=[F(1,K+1)+F(i,8*H+9)*(F(1,K)-F(1,K+1))
                for i in range(1,8*H+9)]
    best=None
    for t in candidates:
        j=floor(z/t); u=z-j*t
        k=floor((1-u)/t)+1
        margin=min(u,t-u,1-u-(k-1)*t,u+k*t-1,t)
        if k not in (K,K+1) or margin<=0: continue
        ci=min(margin/(100*(H+2)*D),eta/(100*(H+2)*D))
        if best is None or ci>best[-1]:best=(t,k,j,ci)
    assert best is not None
    return best


def interior(n,x,K,H,q,b,offset=0,templ=None):
    B,D,ce,eta=params(K,H)
    t,k,j0,ci=templ or template(n,x,K,H)
    dstar=nearest(t*n,q,b); hs=nearest(ci*n,q,0)
    h=ceil(ci*n/q)*q+offset*q
    assert ci*n<=h<=2*ci*n
    d0=dstar+D*(h-hs)
    even,odd=cube(n,x,k,j0,[i for i in range(k) if i!=j0],lambda i:1 if i>j0 else -1,d0,h,B)
    e,ed=check_rows(even,n,K,H,q,b)
    o,od=check_rows(odd,n,K,H,q,b)
    assert not ed&od and x in e and x not in o
    C=e&o; E=e-C-{x}; O=o-C
    assert len(E)==2**(k-2)-1 and len(O)==2**(k-2)
    assert all(x-eta*n/4<=z<=x-ci*n for z in E|O)
    checks['interior_cubes']+=1
    return odd,even,C,O,E


def check_affine_family(n,x,K,H,q,b,which,templ=None):
    """Compare distinct h for every row and hit index, including reflection."""
    get=(lambda i:endpoint(n,x,K,H,q,b,i)) if which=='endpoint' else (lambda i:interior(n,x,K,H,q,b,i,templ)[:2])
    a,b0=get(0),get(1)
    for s in (0,1):
        for (u,d),(v,f) in zip(a[s],b0[s]):
            assert d!=f
            P,Q=coords(u,d,n),coords(v,f,n)
            assert len(P)==len(Q)
            for p,z in zip(P,Q):
                assert p!=z or p==x==z
                checks['affine_positions']+=1


def one_level(K,H,q,b):
    # Choose x immediately above the left endpoint band. Then all nonempty
    # unpaired hits fall inside that band, so the real endpoint cubes suffice.
    _,_,_,eta=params(K,H)
    x=floor(eta*N)+1
    tm=template(N,x,K,H)
    L,R,C,O,E=interior(N,x,K,H,q,b,templ=tm)
    P=C|O|E|{x}; M={d for a,d in L+R}
    for z in sorted(O|E):
        assert 1<=z<=eta*N
        for h in range(100000):
            l,r=endpoint(N,z,K,H,q,b,h)
            a,_=check_rows(l,N,K,H,q,b)
            mods={d for _,d in l+r}
            if not (a&P or mods&M):break
        else: raise AssertionError('greedy bound unexpectedly exhausted')
        P|=a; M|=mods
        if z in E: L+=r; R+=l
        else: L+=l; R+=r
    lp,ld=check_rows(L,N,K,H,q,b); rp,rd=check_rows(R,N,K,H,q,b)
    assert lp==P-{x} and rp==P and not ld&rd
    checks['recursive_compositions']+=1


def harmonic_capacity(K,H):
    return sum((F(1,j) for j in range(K-1,H)),F(1,H+1))


def capacity_finite(n,K,H,q,B):
    # Direct length enumeration: count the best full row with each modulus.
    direct=0
    for d in range(2,n+1):
        if d%q not in B:continue
        kmax=ceil(F(n,d)); kmin=n//d
        possible=[k for k in (kmin,kmax) if K<=k<=H]
        direct+=max(possible,default=0)
    def cnt(j):
        return sum(d%q in B for d in range(2,n+1)
                   if (H+1)*d>n and (j-1)*d<n)
    by_layers=K*cnt(K)+sum(cnt(j) for j in range(K+1,H+1))
    assert direct==by_layers
    cap=harmonic_capacity(K,H)*F(len(B),q)*n
    assert direct<=cap+H*len(B)
    checks['capacity_cases']+=1


def main():
    for K in range(3,9):
        H=K+1+(K%2)
        _,_,_,eta=params(K,H)
        for q in (1,2,5):
            b=rng.randrange(q)
            for x in (1,floor(eta*N/2),floor(eta*N),N-ceil(eta*N/2),N):
                check_affine_family(N,x,K,H,q,b,'endpoint')
            for f in (2*eta,F(1,13),F(1,4),F(1,2),F(5,6),1-2*eta):
                x=floor(f*N)
                tm=template(N,x,K,H)
                check_affine_family(N,x,K,H,q,b,'interior',tm)
    for K in range(3,7):one_level(K,K+1,5,2)
    for _ in range(1500):
        n=rng.randrange(2,500); K=rng.randrange(3,12); H=rng.randrange(K,25)
        q=rng.randrange(1,11); B={i for i in range(q) if rng.getrandbits(1)} or {0}
        capacity_finite(n,K,H,q,B)
    print(dict(sorted(checks.items())))
    print('PASS: independent integer parity cubes, recursive compositions, affine slopes and periodic capacity')

if __name__=='__main__':main()
