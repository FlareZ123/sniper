#!/usr/bin/env python3
"""Finite diagnostics for the nonperiodic dense-modulus theorem.

Exact cube counts, sampling-denominator estimates, full integer trades and
extremal-density capacity counts. Optional numerical Gram checks are clearly
separate. No numerical experiment substitutes for the analytic frame lemma.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from math import gcd, ceil, floor
from random import Random
import hashlib

rng=Random(2105261)
counts=Counter()


def cubes(mask,m,l):
    if l==0:return mask.bit_count()
    allmask=(1<<m)-1
    return sum(cubes(mask & (((mask>>h)|(mask<<(m-h)))&allmask),m,l-1)
               for h in range(m))


def check_cubes():
    for m in range(2,10):
        for mask in range(1<<m):
            prev=mask.bit_count()
            for l in range(1,4):
                cc=cubes(mask,m,l)
                assert cc*m**(l-1)>=prev**2
                assert cc*m**(2**l-l-1)>=mask.bit_count()**(2**l)
                prev=cc;counts['exact_cube_bounds']+=1


def sampling_interval(n,K,H,D,C,eps,a):
    # Circle interval centered via an unwrapped inner half interval.
    a=F(a); width=F(C,2*n); b=a+width
    beta=F(len(D),n)
    assert C>=4*H and C>=F(32*H,K)/beta
    assert eps<=beta*K/(64*H)
    pairs=0; low=0; hi=set()
    for d in D:
        for z in range(ceil(a*d),ceil(b*d)):
            pairs+=1
            g=gcd(z,d);m=d//g
            if m<=eps*n:low+=1
            else:hi.add(((z//g)%m,m))
    assert pairs>=beta*C*n/(4*H)
    assert low<=F(2*n,K)+4*C*eps*n/K
    assert low<=beta*C*n/(8*H)
    assert len(hi)>=beta*C*eps*K*n/(8*H)
    counts['sampling_intervals']+=1
    counts['sampling_pairs']+=pairs


def check_sampling():
    K,H=3,12
    for n in (4000,8000,16000):
        band=list(range(ceil(F(n,H)),floor(F(n,K))+1))
        for D in (band, [d for d in band if d%6 in (1,2,4)],
                  [d for d in band if rng.randrange(3)!=0],
                  [d for d in band if d< F(4*n,25) or d>F(7*n,25)]):
            beta=F(len(D),n)
            C=ceil(max(4*H,F(32*H,K)/beta))
            eps=beta*K/(64*H)
            assert C<n
            for a in (F(0),F(1,3),F(7,11),F(rng.randrange(n),n),1-F(C,4*n)):
                sampling_interval(n,K,H,D,C,eps,a)


def allowed(d,lo,hi):
    # Irregular finite set: remove a central interval, then hash-thin 1%.
    # This is not used as evidence for density of an infinite set.
    z=F(d-lo,hi-lo)
    return lo<=d<=hi and not F(4,9)<z<F(5,9) and int.from_bytes(hashlib.sha256(str(d).encode()).digest()[:2],'big')%100!=0


def get_cube(n,lo,hi,I,signs):
    l=len(I); span=hi-lo
    for _ in range(100000):
        # Construct a signed cube in a small corner, then test actual irregular set.
        hs=[rng.randrange(span//(20*l),span//(8*l))*signs[i] for i in I]
        d0=rng.randrange(lo+span//5,lo+span//3)
        vertices=[d0+sum(h for h,z in zip(hs,bits) if z) for bits in product((0,1),repeat=l)]
        if len(set(vertices))!=2**l or not all(allowed(d,lo,hi) for d in vertices):continue
        # All actual same-layer nontrivial collisions are ruled out directly.
        for j in range(max(I)+2):
            vals={}
            for bits in product((0,1),repeat=l):
                v=sum((j-i)*h for i,h,z in zip(I,hs,bits) if z)
                if v in vals:
                    old=vals[v]
                    if [i for i,a,b in zip(I,old,bits) if a!=b]!=[j]:break
                vals[v]=bits
            else:continue
            break
        else:return d0,hs
    raise AssertionError('no diagnostic cube found')


def full_rows(n,x,k,j0,I,d0,hs,H):
    states=[[],[]]
    for bits in product((0,1),repeat=len(I)):
        d=d0+sum(h for h,z in zip(hs,bits) if z)
        a=x-j0*d0-sum(i*h for i,h,z in zip(I,hs,bits) if z)
        assert 1<=a<=d and d>1
        P=set(range(a,n+1,d)); ell=len(P)
        assert k<=ell<=min(k+1,H)
        states[sum(bits)%2].append((d,P))
        counts['nonperiodic_full_rows']+=1
    def collect(L):
        S=set();D=set()
        for d,P in L:
            assert not P&S and d not in D
            S|=P;D.add(d)
        return S,D
    E,ed=collect(states[0]);O,od=collect(states[1]);assert not ed&od
    return E,O


def check_trades():
    n=10**100
    for k in range(3,8):
        H=k+2
        for _ in range(8):
            # Endpoint, choose step near 1/(k+1/2), but not a periodic grid.
            t=F(2,2*k+1); span=n//(10000*H**3)
            lo=floor(t*n);hi=lo+span
            I=list(range(k));sgn={i:1 for i in I}
            d0,hs=get_cube(n,lo,hi,I,sgn)
            x=n-min(hs)//2
            E,O=full_rows(n,x,k,k,I,d0,hs,H)
            assert E==O|{x} and x not in O
            counts['nonperiodic_endpoint_cubes']+=1
            # Interior target from a strict phase of a k-hit full row.
            # Pick u halfway in the strict k-hit phase for t.
            u=(1-k*t+t)/2;j0=rng.randrange(k)
            x=floor((u+j0*t)*n)
            I=[i for i in range(k) if i!=j0];sgn={i:(1 if i>j0 else -1) for i in I}
            d0,hs=get_cube(n,lo,hi,I,sgn)
            E,O=full_rows(n,x,k,j0,I,d0,hs,H)
            C=E&O;Ee=E-C-{x};Oo=O-C
            assert x in E and x not in O
            assert len(Ee)==2**(k-2)-1 and len(Oo)==2**(k-2)
            assert all(1<=z<x for z in Ee|Oo)
            counts['nonperiodic_interior_cubes']+=1


def cap_limit(K,H,delta,u):
    low=u/(delta*(H+1))
    return delta*(K*max(F(0),F(1,K-1)-low)+
                  sum((max(F(0),F(1,j-1)-low) for j in range(K+1,H+1)),F(0)))


def cap_exact(n,K,H,delta,u,prior_deficit=0):
    L=n//(H+1); U=(n-1)//(K-1)
    AL=floor(u*L)-prior_deficit
    assert AL>=floor(delta*L) or delta==u
    def A(t):return max(AL,floor(delta*t))
    def cnt(j):return A((n-1)//(j-1))-AL
    return K*cnt(K)+sum(cnt(j) for j in range(K+1,H+1))


def check_density():
    for _ in range(3000):
        q=rng.randrange(1,30);a=rng.randrange(1,q+1);b=rng.randrange(a,q+1)
        delta,u=F(a,q),F(b,q)
        K=rng.randrange(3,80);H=rng.randrange(K,10*K+1)
        n=10**18+rng.randrange(10**8)
        z=cap_exact(n,K,H,delta,u)
        lim=cap_limit(K,H,delta,u)
        assert abs(z-n*lim)<=3*H
        counts['density_capacity_cases']+=1


def main():
    check_cubes();check_sampling();check_trades();check_density()
    print(dict(sorted(counts.items())))
    print('PASS: exact cube counting, rational-grid samples, nonperiodic integer trades, extremal capacity')


if __name__=='__main__':main()
