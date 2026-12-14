"""Exact diagnostics of the quantile / three-lane proof; A23 is an external input.

No numerical Gaussian/Chernoff approximations or literal-tree enumeration.
The high lane tests its transformed literal caps and exact weight rescaling,
not the subsequent independent high-bias packing theorem.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import comb, isqrt
from random import Random

P = F(2, 3)


def clog2(x):
    z = 0
    while 2**z < x:
        z += 1
    return z


def ceil(x):
    return -(-x.numerator // x.denominator)


def advance(stock, gap=1):
    if not gap:
        return stock[:]
    result = [0] * (len(stock) + gap)
    for i, a in enumerate(stock):
        if a:
            for j in range(gap + 1):
                result[i+j] += a * comb(gap, j)
    return result


def pop(w):
    return w.bit_count()


def greedy(stock, demand):
    assert demand % 2 == 0
    out = stock[:]
    chosen = [0] * len(stock)
    for r in range(len(stock) - 1, 0, -1):
        t = min(out[r], demand >> r)
        chosen[r] = t
        out[r] -= t
        demand -= t << r
    assert demand == 0 and out[0] == 1
    m = max(i for i, a in enumerate(out) if a)
    assert all(out[:m+1])
    return out, chosen


def mass(stock):
    return sum(a << r for r, a in enumerate(stock))


def quantile(j, e):
    z = isqrt(9*j*e)
    if z*z != 9*j*e:
        z += 1
    return (2*j-z)//3


def rank_full_greedy(stock, W):
    # Used only for profiles with a separately proved full-rank reserve.
    if len(stock) <= 3:
        return greedy(stock, W)
    # If two a/b mixed nodes spent at depth 2, the stock at depth 3
    # can be exactly one of each rank; zero demand in that case.
    assert all(stock)
    out = [x-1 for x in stock]
    chosen = [0]*len(stock)
    for r in range(len(stock)-1, 0, -1):
        t = min(out[r], W >> r)
        chosen[r] = t
        out[r] -= t
        W -= t << r
    assert W == 0
    return [x+1 for x in out], chosen


def check(profile, eta=F(1,12), literal=False):
    # profile = {(k,A): multiplicity}; arbitrary all-even positive-slack.
    n = sum(profile.values())
    assert n > 0
    assert all(1 <= a <= k and 0 < m <= comb(k,a) for (k,a),m in profile.items())
    delta = 1-sum(F(m*2**a,3**k) for (k,a),m in profile.items())
    assert delta > 0
    e = clog2(8/delta)
    H = 2*e
    h = max(1,clog2(n))
    K = max(k for k,a in profile)
    assert P**H <= delta/8
    stock = [1]
    hist = defaultdict(list)
    for (k,a),m in profile.items():
        hist[k].append((a,m))
    steps = count = 0
    for j in range(1,min(K,H)+1):
        W = sum(m<<a for a,m in hist[j])
        stock = advance(stock)
        stock, choice = (rank_full_greedy if literal else greedy)(stock,W)
        assert mass(stock) == 3**j - sum(m*2**a*3**(j-k) for (k,a),m in profile.items() if k<=j)
        assert sum(choice) <= sum(m for _,m in hist[j])*2**j
        count += sum(choice)
        steps += 1
    t = max(i for i,x in enumerate(stock) if x)
    if literal:
        assert t == min(K,H)
    d = min(K,H)-t
    if K <= H:
        return steps, 0, 0, count, d
    stock[t] -= 1
    assert stock[0] and mass(stock) >= 1
    h2 = h+d
    A0 = H+h2
    ell, Bv = H+3,d+2
    s = (ell+Bv)*ceil(1/eta)
    shift = Bv+s
    # Theorem uses an additional K_0(eta/2) cutoff from A23.
    # Its exact value is unnecessary in a test of the cap/rescaling lemma.
    K_hi = ceil(4*(ell+s)/eta)
    # If no high term at all, this cutoff is unnecessary.
    have_high = any(F(a,k)>P+eta for k,a in profile)
    L = max(32*(h+H+e+2), K_hi if have_high else 0)
    middle = high = 0
    outside = defaultdict(list)
    for (k,a),m in profile.items():
        if k <= H:
            continue
        if F(a,k)>P+eta and k>=K_hi:
            b = k-a
            aa, bb = a-ell-s, b+s
            assert aa+bb == k-ell and F(aa,k-ell)>=P+eta/2
            assert (m<<shift) <= comb(k-ell,bb)
            assert (H-d+1)+shift+aa == a
            high += m<<shift
        elif k>L and a>=A0:
            assert F(a,k)<=P+eta
            assert k-a >= h2+3
            assert (H-d+h2)+(a-H-h2) == a-d
            assert d+3+h2 + (k-a-h2-3) == k-a+d
            middle += m<<d
        else:
            outside[k].append((a,m))
    assert middle<=2**h2
    prior = H
    for j,terms in sorted(outside.items()):
        stock = advance(stock,j-prior)
        prior = j
        W = sum(m<<a for a,m in terms)
        stock, choice = greedy(stock,W)
        assert F(mass(stock),3**j)>=7*delta/8
        r = quantile(j,e)
        if r>=0:
            assert 0<=r<j
            # Exact lower binomial mass at the integer quantile.
            assert F(sum(comb(j,i)*2**i for i in range(r+1)),3**j)<=delta/8
            assert any(stock[r+1:])
            assert all(choice[i] == ((W>>i)&1) for i in range(r+1))
            assert sum(choice[:r+1])<=pop(W)<=sum(m for a,m in terms)
            assert sum(choice[r+1:])*(2**(r+1))<=W
        if j>L:
            assert r >= A0+h
            assert all(a<A0 for a,m in terms)
            assert sum(choice)==pop(W)
        count += sum(choice)
        steps += 1
    return steps,middle,high,count,d


def cap_test(rng):
    c=0
    for eta in [F(1,12),F(1,20),F(1,32),F(1,48)]:
        for _ in range(40):
            H=rng.randrange(2,13,2); d=rng.randrange(H+1)
            ell=H+3; Bv=d+2; s=(ell+Bv)*ceil(1/eta); t=Bv+s
            k=ceil(4*(ell+s)/eta)+rng.randrange(100)
            # Include near-pure ranks (including B=0) and boundary ranks.
            bmax=int((1-P-eta)*k)
            b=rng.choice([0,1,bmax,max(0,bmax-1),rng.randrange(bmax+1)])
            a=k-b
            assert F(a-ell-s,k-ell)>=P+eta/2
            assert comb(k-ell,b+s)>=(comb(k,b)<<t)
            assert H-d+1+t+a-ell-s==a
            c+=1
    return c


def run():
    rng=Random(3314203)
    rows=[0,0,0,0,0]
    for _ in range(100):
        # Dense short and critical profiles, plus arbitrarily long sparse ranks.
        prof={}
        slack=F(rng.randrange(1,10),10)
        for j in sorted(set([rng.randrange(2,100) for _ in range(20)] +
                            [rng.randrange(400,800) for _ in range(4)])):
            for a in set([rng.randrange(1,j+1),max(1,2*j//3),rng.randrange(1,min(15,j)+1)]):
                # Dyadic multiplicities keep literal caps but include dense short layers.
                m=min(comb(j,a),rng.randrange(1,1000),int(slack*3**j/(4*2**a)))
                if m:
                    prof[j,a]=m
                    slack-=F(m*2**a,3**j)
        if prof:
            x=check(prof)
            rows=[a+b for a,b in zip(rows,x)]
    # No high-density exception: this explicitly exercises the long middle
    # lane and the low-rank binary-digit lane beyond L.
    for _ in range(25):
        prof={(2,1):1, (4,2):rng.randrange(1,4)}
        for k in sorted(set(rng.randrange(700,1000) for _ in range(4))):
            for a in [rng.randrange(1,12),2*k//3]:
                prof[k,a]=rng.randrange(1,128)
        x=check(prof)
        assert x[1]>0
        rows=[a+b for a,b in zip(rows,x)]
    # All slope-2:1 test families drawn from first-return prefix-free atoms.
    # At every selected cutoff the literal rank-full theorem applies.
    for _ in range(40):
        prof={}
        for k in range(3,30,3):
            # Strictly positive bridges with a first return at length k.
            # A sparse subset of primitive returns, each word of type (2k/3,k/3).
            m=rng.randrange(1,3)
            if k==3:m=min(m,2)
            prof[k,2*k//3]=m
        x=check(prof,literal=True)
        rows=[a+b for a,b in zip(rows,x)]
    print('exact profile/depth tests:',rows[0], 'middle copies:',rows[1], 'high copies:',rows[2], 'outside leaves:',rows[3])
    print('high transformation exact-cap tests:',cap_test(rng))
    # Marker arithmetic, including d=0 and the smallest allowed length.
    for d in range(20):
        N=d+max(2,2**(d+1)-2)+1
        assert 2**(N-d)+(2**(d+1)-2)*2**(N-d-1)==2**N
    print('marker mass checks: 20; all diagnostics PASS')

if __name__=='__main__':
    run()
