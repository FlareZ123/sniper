"""Exact diagnostics for A24 density-sensitive stock and asymmetric headers.

No numerical probabilities are used. Scalar feasibility of random source
profiles follows from disjoint first-b headers (or a conservative rational
sum of monomial maxima). At demand ranks exact Pascal counts certify all
other ranks by the ordinary prefix selection induction.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import comb
from random import Random


def choose(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def stock(profile, base=None):
    """Check every occupied output type: (length, b-rank) -> multiplicity."""
    if base is None:
        base = choose
    prev = []
    for (k, b), m in sorted(profile.items()):
        if m == 0:
            continue
        assert 0 <= b <= k and m >= 0
        cap = base(k, b)
        for l, c, u in prev:
            cap -= u * choose(k-l, b-c)
        assert m <= cap, (k, b, m, cap)
        prev.append((k, b, m))
    return True


def weight(profile):
    out = Counter()
    for (k,b),m in profile.items():
        out[k] += m * (1 << (k-b))
    return +out


def densities(profile, t):
    rho = defaultdict(F)
    for (k,b),m in profile.items():
        rho[b] = max(rho[b], F(m, choose(k,b)))
    buckets = defaultdict(F)
    for b,x in rho.items():
        buckets[(b+t).bit_length()-1] += x
    return rho, buckets


def ceil_log2(x):
    return (x-1).bit_length()


def constant(G,M):
    Q = 64*G*M
    return 1+4*Q*(ceil_log2(2*Q)+ceil_log2(G)+3)


def small_bias_cert(profile):
    """Very conservative certificate for a profile without pure-a."""
    assert all(b>=1 for k,b in profile)
    return sum((F(b,k)**b*m for (k,b),m in profile.items()), F(0)) <= 1


def shift(profile,t,G=1):
    return Counter({(k,b+t):m*G*(1<<t) for (k,b),m in profile.items()})


def asym_header(profile,L,r,t):
    """Construct rank histograms for the three regions, check exact capacities.

    This is also a diagnostic below the analytic rare-rank threshold: actual
    stock inequalities are checked, not inferred from a failed hypothesis.
    """
    n = sum(profile.values())
    h = max(1,ceil_log2(n))
    H = L//2
    c = H-r-1
    assert L>=16*(h+t+2) and t<=r<=h+t
    assert comb(H,r+1)>=n*(1<<t)
    assert all(k>=L for k,b in profile)
    low, rare, balanced = Counter(), Counter(), Counter()
    for (k,b),m in profile.items():
        if k-b<c+t:
            low[k,b]=m
        elif b+t<=r:
            rare[k,b+t] += m*(1<<t)
        else:
            balanced[k,b+t] += m*(1<<t)
    # Low profile binary digits in a-rank. At length k the reserved headers
    # have at most r+1 b's; every other length-H prefix is allowed.
    lowdigits=Counter()
    for k,W in weight(low).items():
        j=0
        while W:
            if W&1:
                assert j<=c+t-1+h<k
                lowdigits[k,k-j]+=1
            j+=1
            W >>= 1
    def complement(k,b):
        assert k>=H
        return sum(choose(H,j)*choose(k-H,b-j) for j in range(r+2,H+1))
    stock(lowdigits, complement)
    stock(rare)
    assert all(b<=r for k,b in rare)
    # Each balanced leaf gets its own header at (H,r+1), extending to type.
    assert sum(balanced.values())<=choose(H,r+1)
    assert all(b>=r+1 and k-b>=c for k,b in balanced)
    total=lowdigits+rare+balanced
    stock(total)
    assert weight(total)==weight(profile)
    assert sum(total.values())<=n*(1<<t)
    assert all(b>=1 for k,b in total)
    return sum(total.values()), len(lowdigits), len(rare), len(balanced)


def checks():
    rng=Random(2402)
    identity=ratio=constant_tests=shifted=header=cover_tests=0
    for N in range(1,62):
        for r in range(N+1):
            for b in range(r+1):
                assert sum(choose(k,b)*choose(N-k,r-b) for k in range(N+1))==choose(N+1,r+1)
                identity+=1
        for R in range(1,N):
            for t in range(1,min(6,R)+1):
                # (3): integer cross multiplication, no probabilities.
                assert choose(N+1,R-t+1)*(N-R)**t<=choose(N,R)*N*R**(t-1)
                ratio+=1
    for G in range(1,8):
        for M in range(1,8):
            Q=64*G*M
            q=F(1,Q); p=1-q
            for t in range(2,9):
                assert 14*G*(2*q/p)**t+3*M*G*(1<<t)*q**(t-1)/p**t < F(1,4)
                constant_tests+=1
            assert 28*G*q/p+6*G*F(1,64*G)/p<F(1)
    for _ in range(1200):
        N=rng.randint(10,55); R=rng.randint(2,N//2); t=rng.randint(1,min(4,R)); G=rng.randint(1,3)
        q=F(R,N); p=1-q
        xs={k:F(rng.randrange(5),10) for k in range(1,N+1)}
        ys={b:F(rng.randrange(5),10) for b in range(R-t+1) if R<4*(b+t)}
        num=0
        for k,x in xs.items():
            for b,y in ys.items():
                if b+t>k: continue
                m=int((x+y)*choose(k,b))
                num+=m*choose(N-k,R-b-t)
        lhs=F(G*(1<<t)*num,choose(N,R))
        rhs=G*(1<<t)*((q/p)**t*sum(xs.values())+q**(t-1)/p**t*sum(ys.values()))
        assert lhs<=rhs
        cover_tests+=1
    # Genuine scalar feasibility, nonuniform lengths and ranks. For every
    # sample, the conservative bound sum m*(b/k)^b is <=1. Occupied b-ranks
    # are sparse in dyadic bins. Integer stock tests at demand ranks suffice.
    for _ in range(180):
        t=rng.randint(2,4); G=rng.randint(1,3); M=rng.randint(1,2)
        C=constant(G,M)
        prof=Counter()
        for e in range(1,rng.randint(2,6)):
            for d in rng.sample(range(1<<e,1<<(e+1)),min(M,1<<e)):
                if d<=t: continue
                b=d-t
                for _ in range(rng.randint(1,3)):
                    k=C*d+rng.randint(0,40)
                    prof[k,b]+=rng.randint(1,8)
        if not prof: continue
        assert small_bias_cert(prof)
        _, buckets=densities(prof,t)
        assert max(buckets.values())<=M
        out=shift(prof,t,G)
        assert stock(out)
        # Amplified weight, exact output count.
        assert weight(out)==Counter({k:G*v for k,v in weight(prof).items()})
        assert sum(out.values())==G*(1<<t)*sum(prof.values())
        shifted+=1
    # Pure-a source case: disjoint first-b headers for all mixed source words,
    # each ending before the minimum occupied length; pure a^L is also free.
    for _ in range(36):
        t=2; G=1; M=2; C=constant(G,M)
        prof=Counter({(C*(t+2),0):1})
        for b in (1,3,7):
            k=max(C*(b+t),C*(t+2))
            prof[k,b]+=rng.randint(1,5)
        assert sum(prof.values())<min(k for k,b in prof)
        _,buckets=densities(prof,t); assert max(buckets.values())<=M
        assert stock(shift(prof,t,G))
        shifted+=1
    # Asymmetric header diagnostics: sample all three lanes with small
    # literal counts. Exact stock is checked even below the conservative
    # analytic shift bound. Low words (except possible pure-b) get first-a
    # or mixed source headers; choose common length for a-bias feasibility.
    for _ in range(500):
        n=rng.randint(1,55); t=rng.randint(1,4)
        h=max(1,ceil_log2(n)); L=16*(h+t+2)+rng.randint(0,40)
        H=L//2; r=t
        while choose(H,r+1)<n*(1<<t): r+=1
        assert r<=h+t
        c=H-r-1
        prof=Counter()
        for _ in range(n):
            lane=rng.randrange(3)
            if lane==0:
                a=rng.randint(0,c+t-1)
                b=L-a
            elif lane==1:
                b=rng.randint(0,r-t)
            else:
                b=rng.randint(max(0,r+1-t),L-c-t)
            if b in (0,L) and prof[L,b]:
                b=1 if b==0 else L-1
            prof[L,b]+=1
        assert all(m<=choose(k,b) for (k,b),m in prof.items())
        asym_header(prof,L,r,t)
        header+=1
    # Low-lane saturation with pure-b and one-a demands at multiple levels.
    # All words use first-a headers b^j a, j<L, and one pure-b marker b^L.
    for L0 in range(8,28):
        # Need minimum length >=16(h+t+2); choose much longer words.
        n=L0+1; t=1; h=max(1,ceil_log2(n)); L=16*(h+t+2); r=t
        while choose(L//2,r+1)<n*(1<<t):r+=1
        prof=Counter({(L,L):1})
        for j in range(L0):
            prof[L+j, L+j-1]+=1
        asym_header(prof,L,r,t)
        header+=1
    print('PASS',identity,'one-rank identities;',ratio,'exact ratios;',constant_tests,
          'constant bounds;',cover_tests,'mixed-cover bounds;',shifted,'full-threshold shifted profiles;',header,'asymmetric header profiles')

if __name__=='__main__': checks()
