#!/usr/bin/env python3
"""Exact diagnostics for Agent40 robust core-orbit and odd-block constructions.

No random claims are used by the theorem. The tests use deterministic seeds,
integer dot products, exact rational membership moments, and complete orbit
counts by dynamic programming (also independently checked by enumeration).
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product, permutations
from math import comb, prod, factorial, isqrt
import random


def dot(a, x):
    return sum(u*v for u,v in zip(a,x))


def even_rows(rng, n, k):
    rows = []
    while len(rows) < k:
        a = [rng.choice((-1,1)) for _ in range(n-1)]
        a.append(prod(a))
        # avoid duplicate classes
        if a not in rows and [-v for v in a] not in rows:
            rows.append(a)
    return rows


def blocks(sizes):
    out = []
    start = 0
    for s in sizes:
        out.append(list(range(start,start+s)))
        start += s
    return out


def orbit_points(sizes, minorities):
    n = sum(sizes)
    groups = blocks(sizes)
    choices = [list(combinations(g,k)) for g,k in zip(groups, minorities)]
    for a in product(*choices):
        x = [1]*n
        for subset in a:
            for i in subset:
                x[i] = -1
        yield x


def degree_bound(q, l):
    return 2**max(0,q-l)


def actual_orbit_count(sizes, negcounts, rows):
    """Count assignments with all listed raw row dots nonzero, exactly."""
    # DP over groups and signed-dot vectors; count repeated column choices.
    d = len(rows)
    full = Counter({(0,)*d:1})
    for g,k in zip(blocks(sizes),negcounts):
        dp = [Counter() for _ in range(k+1)]
        dp[0][(0,)*d] = 1
        for i in g:
            col = tuple(a[i] for a in rows)
            nxt = [Counter() for _ in range(k+1)]
            for t in range(k+1):
                for v,c in dp[t].items():
                    nxt[t][tuple(u+w for u,w in zip(v,col))] += c
                    if t<k:
                        nxt[t+1][tuple(u-w for u,w in zip(v,col))] += c
            dp=nxt
        full = Counter({}) if not dp[k] else convolve(full, dp[k])
    assert sum(full.values())==prod(comb(s,k) for s,k in zip(sizes,negcounts))
    return sum(c for v,c in full.items() if all(v))


def convolve(a,b):
    out=Counter()
    for x,c in a.items():
        for y,d in b.items():
            out[tuple(u+v for u,v in zip(x,y))]+=c*d
    return out


def check_multislices(rng):
    cases = moments = dps = pair_subcubes = 0
    for _ in range(220):
        sizes=[rng.randint(2,5) for _ in range(rng.randint(1,4))]
        if sum(sizes)>16: continue
        qj=[rng.randint(0,s//2) for s in sizes]
        q=sum(qj);n=sum(sizes);groups=blocks(sizes)
        witness=[1]*n
        for g,k in zip(groups,qj):
            for i in g[:k]:witness[i]=-1
        l=rng.randint(0, min(5,q+2));rows=[];offset=[]
        for _ in range(l):
            a=[rng.choice((-2,-1,0,1,2)) for _ in range(n)]
            c=rng.randint(-3,3)
            if dot(a,witness)+c==0:c+=1
            rows.append(a);offset.append(c)
        S=[];mass=Fraction(0);mass2=Fraction(0)
        for x in orbit_points(sizes,qj):
            ts=[sum(x[i]!=witness[i] for i in g)//2 for g in groups]
            prob=Fraction(1,prod(comb(s-k,t) for s,k,t in zip(sizes,qj,ts)))
            mass2+=prob*prob
            if all(dot(a,x)+c for a,c in zip(rows,offset)):
                S.append(x);mass+=prob
        M=degree_bound(q,l)
        exact=prod(sum((Fraction(comb(k,t),comb(s-k,t)) for t in range(k+1)),Fraction(0)) for s,k in zip(sizes,qj))
        assert mass2==exact<=prod(k+1 for k in qj)
        assert mass>=M
        assert len(S)*mass2>=M*M
        assert len(S)*prod(k+1 for k in qj)>=M*M
        cases+=1; moments+=2
        # Sample and directly enumerate pairing subcubes around witness.
        for _ in range(3):
            pairs=[]
            for g,k in zip(groups,qj):
                pairs.extend(zip(g[:k],rng.sample(g[k:],k)))
            ns=0
            for bits in product((0,1),repeat=q):
                x=witness.copy()
                for (i,j),b in zip(pairs,bits):
                    if b:x[i],x[j]=x[j],x[i]
                ns+=all(dot(a,x)+c for a,c in zip(rows,offset))
            assert ns>=M;pair_subcubes+=1
        if all(c==0 for c in offset):
            assert actual_orbit_count(sizes,qj,rows)==len(S);dps+=1
        # Cross-check the dot-count DP with independently enumerated homogeneous products.
        hom=[rng.choice((-1,1)) for _ in range(n)]
        assert actual_orbit_count(sizes,qj,[hom])==sum(dot(hom,x)!=0 for x in orbit_points(sizes,qj));dps+=1
    return cases,moments,pair_subcubes,dps


def grouped_core(rng,sizes,b):
    n=sum(sizes);gs=blocks(sizes);out=[]
    # Ensure an even row on the physical coordinates; fold duplicate classes.
    for a in product((-1,1),repeat=len(sizes)):
        if a[0]!=1:continue
        row=[a[j] for j,g in enumerate(gs) for _ in g]
        if prod(row)==1:out.append(row)
    rng.shuffle(out)
    return out[:b]


def odd_block_witness(sizes,core,exception,p,residues):
    """Construct an even witness with prescribed good core residues mod odd p.

    Use a leftover r_j congruent to N_j mod p; if needed retain one extra
    block to make residue feasible. For the mod-3 no-singleton theorem,
    r_j is specifically 2,3,4 (or 1 for a singleton).
    """
    groups=blocks(sizes);n=sum(sizes);ell=len(exception)
    x=[0]*n;triples=[];left=[]
    for j,g in enumerate(groups):
        r=sizes[j]%p
        if p==3:
            if sizes[j]==1:r=1
            else:r={0:3,1:4,2:2}[r]
        else:
            # Keep the least feasible leftover of the correct residue class.
            while r<=sizes[j] and not any((r-2*k)%p==residues[j]%p for k in range(r+1)):
                r+=p
        assert r<=len(g) and (len(g)-r)%p==0
        k=next(k for k in range(r+1) if (r-2*k)%p==residues[j]%p)
        for t,i in enumerate(g[:r]):x[i]=(-1 if t<k else 1)
        left.append(r)
        for t in range(r,len(g),p):triples.append((j,g[t:t+p]))
    if len(triples)<2*ell+1:return None
    assert all(sum(a[g[0]]*residues[j] for j,g in enumerate(groups))%p for a in core)
    free=triples[:2*ell+1];fixed=triples[2*ell+1:]
    counts=Counter()
    A=[sum(x[i] for i in g[:r]) for g,r in zip(groups,left)]
    first=[-1 if a>0 else 1 for a in A]
    for j,g in fixed:
        sign=first[j]*(-1)**counts[j];counts[j]+=1
        for i in g:x[i]=sign
    good=[];odd=0
    for signs in product((-1,1),repeat=len(free)):
        z=x.copy()
        for (_,g),s in zip(free,signs):
            for i in g:z[i]=s
        assert all(z)
        assert all(dot(a,z)%p for a in core)
        if prod(z)==-1:
            assert all(dot(a,z)%4==2 for a in exception);odd+=1
        elif all(dot(a,z) for a in exception):good.append(z)
    assert odd==2**(len(free)-1) and good
    z=good[0];imb=sum(abs(sum(z[i] for i in g)) for g in groups)
    assert imb<=sum(max(abs(a),p) for a in A)+p*len(free)
    return z,imb,left


def check_block_construction(rng):
    cases=singleton=oddprime=counts=0;min_surplus=None
    # Big enough to leave several free triples; n divisible by four.
    for sizes in ([5,7,8,4],[9,9,6,8],[6,10,12,8],[12,12,12,12],[5,11,15,9],
                  [7,7,7,7],[9,15,8,4],[1,1,9,9,12],[1,3,12,16]):
        n=sum(sizes);assert n%4==0
        groups=blocks(sizes)
        for _ in range(12):
            core=grouped_core(rng,sizes,min(8,n//2-1))
            # Find a feasible residue vector; no-singleton use single reserve.
            if min(sizes)>=2:
                res=[0]*len(sizes);res[rng.randrange(len(sizes))]=1
            else:
                res=None
                for v in product(range(3),repeat=len(sizes)):
                    if any(s==1 and x==0 for s,x in zip(sizes,v)):continue
                    if all(sum(a[g[0]]*v[j] for j,g in enumerate(groups))%3 for a in core):
                        res=list(v);break
                if res is None:continue
                singleton+=1
            exc=even_rows(rng,n,rng.randint(0,3))
            z=odd_block_witness(sizes,core,exc,3,res)
            if z is None:continue
            x,imb,left=z
            assert prod(x)==1 and all(dot(a,x) for a in core+exc)
            neg=[sum(x[i]==-1 for i in g) for g in groups]
            qj=[min(k,s-k) for s,k in zip(sizes,neg)];q=sum(qj)
            assert 2*q==n-imb
            Z=actual_orbit_count(sizes,neg,exc)
            bound=Fraction(degree_bound(q,len(exc))**2,prod(sum((Fraction(comb(k,t),comb(s-k,t)) for t in range(k+1)),Fraction(0)) for s,k in zip(sizes,qj)))
            assert Z>=bound
            assert Z*prod(k+1 for k in qj)>=degree_bound(q,len(exc))**2
            counts+=1;cases+=1
            ratio=Fraction(Z,bound)
            min_surplus=ratio if min_surplus is None else min(min_surplus,ratio)
    for p,sizes in [(5,[15,13,16,16]),(7,[21,21,14,16]),(9,[18,18,18,18])]:
        n=sum(sizes);assert n%4==0
        core=grouped_core(rng,sizes,6);res=[1]+[0]*(len(sizes)-1)
        for ell in (0,1,2):
            exc=even_rows(rng,n,ell);z=odd_block_witness(sizes,core,exc,p,res)
            if z is not None:oddprime+=1
    return cases,singleton,oddprime,counts,float(min_surplus)


def check_shell_orbit(rng):
    # Deterministic paired sign tests: actual dot tails are bounded by
    # minority flips plus the (absolute) group sums.
    cases=0
    for _ in range(300):
        sizes=[rng.randint(1,8) for _ in range(rng.randint(1,5))]
        if sum(sizes)>18:continue
        n=sum(sizes);gs=blocks(sizes)
        neg=[rng.randrange(s+1) for s in sizes]
        y=[]
        for s in sizes:
            group=[1]*(s-s//2)+[-1]*(s//2);rng.shuffle(group);y+=group
        q=sum(min(k,s-k) for k,s in zip(neg,sizes))
        for u in orbit_points(sizes,neg):
            assert abs(dot(u,y))<=sum(abs(sum(y[i] for i in g)) for g in gs)+2*q
            cases+=1
    return cases



def K(d,N,j):
    return sum((-1)**i*comb(d,i)*comb(N-d,j-i)
               for i in range(max(0,j-(N-d)),min(d,j)+1))


def check_affine_kernel(rng):
    formulas=bands=interpolations=0
    for ell in range(1,80):
        N=2*ell+2
        for r in range(ell+1):
            s=ell-r;d=2*r+1
            kern=sum(K(d,N,j) for j in range(ell+1))
            rhs=(2*s+1)*(-1)**r*Fraction(factorial(2*r)*factorial(2*s),factorial(r)*factorial(s)*factorial(ell))
            assert (ell+1)*kern==rhs;formulas+=1
            for p in range((ell+1)//2+1,ell):
                if p%2==0 or any(p%i==0 for i in range(2,isqrt(p)+1)):continue
                if abs(N-2*d)<=2*(ell-p):
                    assert kern%p==0;bands+=1
                else:
                    assert min(d,N-d)<=p
    for ell in range(1,5):
        N=2*ell+2
        points=list(product((-1,1),repeat=N))
        for _ in range(10):
            rows=[[rng.randint(-5,5) for i in range(N)] for j in range(ell)]
            c=[rng.randint(-7,7) for j in range(ell)]
            F={x:prod(dot(a,x)+v for a,v in zip(rows,c)) for x in points}
            x0=next(x for x in points if prod(x)==-1 and F[x]!=0)
            # Arbitrary affine integer forms; Fourier interpolation on opposite parity.
            rhs=sum(F[x]*sum(K(sum(u!=v for u,v in zip(x,x0)),N,j) for j in range(ell+1))
                    for x in points if prod(x)==1)
            assert rhs==2**(N-1)*F[x0];interpolations+=1
    return formulas,bands,interpolations

if __name__=='__main__':
    rng=random.Random(401517)
    print('multislices, exact moments, pairing subcubes, independent DP checks:',check_multislices(rng),flush=True)
    print('odd-block witnesses, singleton residue cases, odd-modulus cases, exact orbit counts, minimum ratio:',check_block_construction(rng),flush=True)
    print('balanced group orbit-dot inequalities:',check_shell_orbit(rng),flush=True)
    print('affine kernel identities, prime central-band divisibilities, arbitrary affine interpolations:',check_affine_kernel(rng),flush=True)
