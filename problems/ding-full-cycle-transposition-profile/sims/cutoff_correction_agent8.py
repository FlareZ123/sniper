#!/usr/bin/env python3
"""Independent exact finite diagnostics for the cutoff correction theorem.

Uses literal Young diagrams/rim hooks, Pieri invariant-subset polynomials,
integer Charlier coefficients, and exact rational cycle-type distributions.
The analytic uniform estimates are in the manuscript, not inferred from tests.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from fractions import Fraction as F
from itertools import product
from math import comb, exp, factorial, log


@lru_cache(None)
def parts(n, bound=None):
    if n == 0:
        return ((),)
    if bound is None:
        bound = n
    return tuple((b,) + tail for b in range(min(n, bound), 0, -1)
                 for tail in parts(n-b, b))


@lru_cache(None)
def diagram(lam):
    return frozenset((i,j) for i,r in enumerate(lam) for j in range(r))


@lru_cache(None)
def chi(lam, sig):
    if not sig:
        return int(not lam)
    ans = 0
    D = diagram(lam)
    for mu in parts(sum(lam)-sig[0]):
        E = diagram(mu)
        if not E <= D:
            continue
        R = D-E
        if not R:
            continue
        if any((i+1,j) in R and (i,j+1) in R and (i+1,j+1) in R
               for i,j in R):
            continue
        seen = {next(iter(R))}
        todo = list(seen)
        while todo:
            i,j = todo.pop()
            for v in ((i-1,j),(i+1,j),(i,j-1),(i,j+1)):
                if v in R and v not in seen:
                    seen.add(v)
                    todo.append(v)
        if len(seen) == len(R):
            ans += (-1)**(len({i for i,j in R})-1)*chi(mu,sig[1:])
    return ans


def content(lam):
    return sum(j-i for i,j in diagram(lam))


def falling(k,j):
    if j > k:
        return 0
    out = 1
    for b in range(j):
        out *= k-b
    return out


def charlier(j,k):
    return sum((-1)**(j-b)*comb(j,b)*falling(k,b) for b in range(j+1))


def check_initial():
    ct = 0
    for k in range(1,81):
        for j in range(81):
            # Exact Bonferroni bound, with two distinct collision events
            # intersecting with probability 1/k^2 even if they share a draw.
            s = comb(j,2)
            ratio = F(falling(k,j), k**j)
            assert 1-F(s,k) <= ratio <= 1-F(s,k)+F(comb(s,2),k*k)
            e = abs(F(charlier(j,k),k**j) - (1-F(j*(j+1),2*k)))
            # Explicit bound in the manuscript (terms r=0,1,>=2).
            b = F(comb(s,2) + j*comb(max(0,j-1),2),k*k)
            if j >= 2:
                b += F(comb(j,2),k*k)*F(k+1,k)**(j-2)
            assert e <= b, (k,j,e,b)
            ct += 1
    return ct


def interlace(nu):
    return (tuple(v for v in a if v)
            for a in product(*(range((nu[i+1] if i+1<len(nu) else 0), v+1)
                                for i,v in enumerate(nu)))
            if sum(a)<sum(nu))


def stable(x, J):
    # x indexed by cycle length; compute every stable character <=J
    K = {():1}
    for j in range(1,J+1):
        inv = []
        for sig in parts(j):
            z = 1
            for i,a in Counter(sig).items():
                z *= comb(x.get(i,0),a)
            if z:
                inv.append((sig,z))
        for nu in parts(j):
            K[nu] = sum(chi(nu,sig)*z for sig,z in inv) - sum(K[a] for a in interlace(nu))
    return K


def check_content_projection():
    J=9
    # Verify both induced-character projections for every literal partition
    # through n=12, as polynomial evaluations, and for a non-realizable
    # unbounded-count grid (stable polynomials are defined there too).
    xs=[Counter(sig) for n in range(13) for sig in parts(n)]
    xs += [Counter({1:u,2:v,3:w,4:z})
           for u in range(0,21,2) for v in range(4) for w in range(3) for z in range(2)]
    f={nu:chi(nu,(1,)*j) for j in range(J+1) for nu in parts(j)}
    nproj=0
    for x in xs:
        K=stable(x,J)
        for j in range(J+1):
            assert sum(f[nu]*K[nu] for nu in parts(j)) == charlier(j,x[1])
            rhs = 0 if j<2 else j*(j-1)*(2*x[2]-1)*charlier(j-2,x[1])
            assert 2*sum(f[nu]*content(nu)*K[nu] for nu in parts(j)) == rhs
            nproj += 2
    # Literal S_n characters check the stable polynomial and content formula.
    literal=0
    for n in range(2,14):
        for sig in parts(n):
            J0=min(J,n//2)
            K=stable(Counter(sig),J0)
            for j in range(J0+1):
                for nu in parts(j):
                    lam=(n-j,)+nu
                    assert chi(lam,sig)==K[nu]
                    assert 2*content(lam)==n*(n-1)-2*j*(n-1)+j*(j-3)+2*content(nu)
                    literal += 2
    return nproj,literal


def zpart(sig):
    z=1
    for i,a in Counter(sig).items():
        z *= i**a*factorial(a)
    return z


@lru_cache(None)
def transitions(sig):
    # Integer multiplicities of all distinct-letter transpositions.
    # Cycles are individual occurrences, not only their lengths.
    d=defaultdict(int)
    for u,a in enumerate(sig):
        for v in range(u+1,len(sig)):
            b=sig[v]
            new=tuple(sorted([sig[w] for w in range(len(sig)) if w not in (u,v)]+[a+b],reverse=True))
            d[new] += a*b
        for b in range(1,a//2+1):
            new=tuple(sorted(list(sig[:u]+sig[u+1:])+[b,a-b],reverse=True))
            d[new] += a//2 if 2*b==a else a
    assert sum(d.values())==comb(sum(sig),2)
    return tuple(d.items())


def exact_tv(n,m,t):
    hist={(m,)+(1,)*(n-m):1}
    for _ in range(t):
        nxt=defaultdict(int)
        for sig,c in hist.items():
            for v,w in transitions(sig):
                nxt[v] += c*w
        hist=nxt
    den=comb(n,2)**t
    assert sum(hist.values())==den
    sign=(m-1+t)%2
    tv=F(0)
    for sig in parts(n):
        if (n-len(sig))%2==sign:
            tv += abs(F(hist.get(sig,0),den)-F(2,zpart(sig)))
        else:
            assert not hist.get(sig,0)
    return tv/2


def poisson_approx(a,k,tau):
    # Numerical display only, not a proof or a certificate of a uniform bound.
    # Truncate far beyond the few significant Poisson probabilities.
    base=corrected=0.0
    for u in range(70):
        w=exp(-1)/factorial(u)
        L=exp(-a)*(1+a)**u
        L1=L*(u/(1+a)-1)
        L2=L*((u/(1+a)-1)**2-u/(1+a)**2)
        A=-a*L1-a*a*L2/2
        for v in range(45):
            q=w*exp(-0.5)*0.5**v/factorial(v)
            S=2*a*a*(v-0.5)*L-a*a*L2-4*a*L1
            base+=q*abs(L-1)/2
            corrected+=q*abs(L-1+A/k+tau*S)/2
    return base,corrected


def run():
    print('exact initial coefficients:',check_initial())
    print('exact regular/content projections and literal stable characters:',check_content_projection())
    print('finite TV diagnostic (exact integer transition counts; decimal display):')
    for n,k in [(12,5),(12,10),(16,7),(16,14),(20,10),(20,18),(24,12),(24,22),(28,14),(28,26)]:
        for a0 in (0.7,2.1):
            t=round(n/2*log(k/a0)); a=k*exp(-2*t/n)
            tv=float(exact_tv(n,n-k,t)); base,corr=poisson_approx(a,k,t/n**2)
            print(f'n={n:2d} k={k:2d} t={t:2d} a={a:.5f} exact={tv:.8f} leading={base:.8f} corrected={corr:.8f} abs errors={abs(tv-base):.6g}/{abs(tv-corr):.6g}')
    print('PASS all exact assertions')


if __name__=='__main__':
    run()
