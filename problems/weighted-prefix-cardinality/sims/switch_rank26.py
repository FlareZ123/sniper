#!/usr/bin/env python3
"""Exact diagnostics for A26's bounded-rank reset/switch theorem.

Uses integer stocks by B, exact rational mass, run-length encoded ordered
unit bundles, and literal Sardinas-Patterson on the small fixtures. The
large fixtures are certified Parikh-prefix histograms, not arbitrary scalar
profiles. Empirical constants are deliberately used in the replay so that
resets are exercised; the manuscript proves source-independent constants.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb
import random

P, Q = F(2, 3), F(1, 3)


def clean(a):
    a = list(a)
    while a and not a[-1]:
        a.pop()
    return a


def mass(a):
    return sum((F(v, 1 << j) for j, v in enumerate(a)), F(0))


def tails(a):
    t = F(0)
    out = [F(0)] * (len(a) + 1)
    for j in range(len(a) - 1, -1, -1):
        t += F(a[j], 1 << j)
        out[j] = t
    return out


def at(a, i):
    return a[i] if 0 <= i < len(a) else 0


def expand(a):
    return clean([at(a, j) + at(a, j - 1) for j in range(len(a) + 1)])


def subtract(a, b):
    c = [at(a, j) - at(b, j) for j in range(max(len(a), len(b)))]
    assert min(c, default=0) >= 0, (a, b)
    return clean(c)


def addvec(a, b):
    return tuple(x + y for x, y in zip(a, b))


def unit_groups(a, d=2):
    """Ordered complete unit bundles, each worth 2^-d, as (count,vector).

    At every denomination, carries from smaller coins precede native coins;
    pair consecutive groups, leaving the last unpaired group unused. For
    every b>=d the first floor(2^d * tail_mass(b)) unit bundles consist
    entirely of native coins of rank >=b. No actual coin is reused.
    """
    n = max(len(a), d + 1)
    carry = []
    for j in range(n - 1, d - 1, -1):
        groups = carry[:]
        if at(a, j):
            v = tuple(int(i == j) for i in range(n))
            groups.append((a[j], v))
        if j == d:
            return groups
        carry, pending = [], None
        for count, v in groups:
            if pending is not None:
                carry.append((1, addvec(pending, v)))
                count -= 1
                pending = None
            if count // 2:
                carry.append((count // 2, tuple(2*x for x in v)))
            if count % 2:
                pending = v
    raise AssertionError('missing unit rank')


def choose_groups(groups, z, n):
    out = [0] * n
    for count, v in groups:
        t = min(count, z)
        for j, x in enumerate(v):
            out[j] += t*x
        z -= t
        if not z:
            break
    assert z == 0
    return out


def payment(a, w, T=6, odd_marker=False):
    """Pay integer w in rank-two units; optional literal bbb first.

    Input is expanded free stock. `high` means all selected ordinary coins
    have B>=T. A reset is allowed only after a non-high payment.
    """
    a = clean(a)
    original = a[:]
    n = max(len(a), 4)
    a += [0] * (n - len(a))
    sel = [0] * n
    if odd_marker:
        assert a[3] == 1
        a[3] -= 1
        sel[3] = 1
    groups = unit_groups(a)
    U = sum(c for c, _ in groups)
    H = int(4 * at(tails(a), T))
    assert U == int(4 * at(tails(a), 2))
    high = H >= w
    if high:
        z = w
    else:
        if a[0] and w >= 4:
            sel[0] = 1
            w -= 4
        z = min(w, U)
        if (w-z) % 2:
            z -= 1
        assert z >= 0 and (w-z)//2 <= a[1], (original, w, U, z)
        sel[1] = (w-z)//2
    for j, v in enumerate(choose_groups(groups, z, n)):
        sel[j] += v
    if high:
        assert all(not x for x in sel[:T]) or odd_marker
    free = subtract(original, sel)
    if at(free, 0) and at(original, 1) >= 2:
        assert at(free, 1) >= 1
    # Comparison to unconstrained fractional high-first, in normalized mass.
    paid = mass(sel)
    pre, post = tails(original), tails(free)
    for j in range(len(pre)):
        assert at(post, j) <= max(F(0), pre[j]-paid) + 2, (original, sel, j)
    if not high and not odd_marker:
        assert at(pre, T) < paid and at(post, T) <= 2
    return free, clean(sel), high


def sp(words):
    words = sorted(set(words))
    cur = {v[len(u):] for u in words for v in words
           if u != v and v.startswith(u)}
    seen = set()
    while cur:
        if '' in cur or any(r in words for r in cur):
            return False
        todo = cur-seen
        if not todo:
            return True
        seen |= todo
        cur = {r[len(w):] for r in todo for w in words if r.startswith(w)}
        cur |= {w[len(r):] for r in todo for w in words if w.startswith(r)}
    return True


def hist(words):
    return Counter((len(w), w.count('b')) for w in words)


def profile(h):
    K = max((k for k,b in h), default=0)
    W = [0] * (K+1)
    for (k,b), n in h.items():
        W[k] += n * (1 << (k-b))
    r, den = 1, 1
    delta = [F(1)]
    for k in range(1, K+1):
        r = 3*r-W[k]
        den *= 3
        assert r >= 0
        delta.append(F(r, den))
    return W, delta


def diag(h):
    K = max((k for k,b in h), default=0)
    a = [0]*(K+1)
    a[0] = 1
    for (k,b), n in h.items():
        for j in range(b+1):
            a[k-b+j] -= n*(-1)**j*comb(b,j)
    return a


def baseline(h):
    """A59 rank-two reflection and A52 exceptional bbb reflection."""
    K = max((k for k,b in h), default=0)
    m = next((k for (k,b), n in h.items() if k == b and n), 0)
    assert m <= 3
    e = next((i for i,c in enumerate(diag(h)) if c), None)
    keep = Counter({(k,b): n for (k,b),n in h.items() if b == 0 or k == b})
    if m == 0:
        # Absolute-gap case; retaining just a pure-a word is sufficient.
        assert e == 0
        return keep, e
    r1 = r2 = 0
    pure_a = next((k for (k,b),n in h.items() if b == 0 and n), None)
    for s in range(K+1):
        u = int(pure_a is None or s < pure_a)
        a, b = h[s+1,1], h[s+2,2]
        c = max(0, a-r1-u)
        r1 += u-a+c
        d = max(0, b-r1-r2)
        r2 += r1-b+d
        if a-c:
            keep[s+1,1] = a-c
        if b-d:
            keep[s+2,2] = b-d
        if e is None or s < e:
            assert c+d == 0, (h, s, e)
    assert all(n <= h[key] for key,n in keep.items())
    return keep, e


def layer(h, k):
    return clean([h[k,b] for b in range(min(k,3)+1)])


def literal_prefix_hist(e, tail, marker=1, drop=1, end_axes=True):
    """Large, exact prefix source with an e-level defect, no literal listing.

    All rank-two exits are paid through A<e, then one or more missing exits
    create the small absolute gap. At the final layer we optionally close
    all low-rank paths. A rank-three literal marker is also supported.
    """
    h, free = Counter(), [1]
    K = e+tail+2
    for k in range(1, K+1):
        a = expand(free)
        sel = [0]*len(a)
        if k == marker:
            sel[marker] = 1
        if k != 2 or marker != 3:
            # pay all rank-two arrivals except the reserved bbb ancestor
            if len(a)>2:
                sel[2] = a[2] - int(k == e+2)*min(drop,a[2])
                if k == 2 and marker == 2:
                    assert sel[2] == 1
        if k == K and end_axes:
            for b in (0,1):
                if b < len(a):
                    sel[b] = a[b]
        for b,n in enumerate(sel):
            if n:
                h[k,b] += n
        free = subtract(a,sel)
    # Nonnegative literal prefix inventory proves this histogram realizable.
    return h


def local_constant(delta, K, s0):
    """Actual finite-profile constant in the proved uniform local bound."""
    D = delta[-1]
    C = F(1)
    for s in range(min(s0,K), K+1):
        for t in range(s,K+1):
            if delta[s]:
                ratio = (delta[t]-D)/(delta[s]*P**(t-s)*(t-s+1)**2)
                C = max(C, ratio)
    return (C.numerator+C.denominator-1)//C.denominator


def switch(h, stress=False):
    W, ds = profile(h)
    K, D = len(W)-1, ds[-1]
    keep,e = baseline(h)
    _, bd = profile(keep)
    base_gap = bd[-1]
    if not D:
        assert e is None and keep == h
        free=[1]
        for k in range(1,K+1):
            free=subtract(expand(free),layer(h,k))
        assert not free
        return (0,0,0,0,3)
    assert e is not None and 0 <= e <= K and diag(h)[e] > 0
    G = D/P**e
    L = 3
    while 4*P**L > G/4:
        L += 1
    C_H = base_gap/D + 4/G
    M = 2*(C_H+1)
    T = max(6,L+3)
    r = T-3
    C_L = local_constant(ds,K,e+L)
    J = r
    while F(comb(J,r),2**(r+1)) < 2*C_L*(J+1)**2:
        J += 1
    # Delta_k constant after K, source and baseline histograms are zero.
    delta = lambda k: ds[min(k,K)]
    free, bf = [1], [1]
    for k in range(1,e+1):
        sel = layer(h,k)
        assert sel == layer(keep,k)
        free = subtract(expand(free),sel)
        bf = free[:]
    assert len(free) <= 3
    discarded, err = F(0), F(0)
    count, maxrank = sum(n for (k,b),n in h.items() if k<=e), 3
    resets = run = maxrun = 0
    origin, k = e+L, e
    def step(k, stock, disc=False):
        a = expand(stock)
        w = at(W,k)
        if k == 1:
            sel = layer(h,k)
            return subtract(a,sel), sel, False
        odd = bool(h[k,3])
        if k == 3 and odd and stock == [1,0,1]:
            # A106's exceptional exact head aa,bb: pay bbb,bba,
            # and aaa only if the pure-a source word is at this layer.
            sel = layer(h,k)
            assert at(sel,1) == 0 and at(sel,2) == at(sel,3) == 1
            free = subtract(a,sel)
            assert at(free,1) == 1
            return free,sel,False
        assert (w-int(odd)) % (1 << (k-2)) == 0
        units = (w-int(odd)) >> (k-2)
        if stock == [1]:
            assert units in (0,2,4,6) and not odd
        return payment(a,units,T,odd)
    while True:
        k += 1
        free,sel,high = step(k,free)
        bf = subtract(expand(bf),layer(keep,k))
        count += sum(sel)
        maxrank = max(maxrank,len(sel)-1)
        assert mass(sel)*P**k == F(at(W,k),3**k)
        err += 2*P**k
        if k > e+L:
            if not high:
                loss = at(tails(free),T)*P**k
                assert loss <= 2*P**k
                discarded += loss
                free = clean(free[:T])
                resets += 1
                origin,run = k,0
            else:
                run += 1
                maxrun = max(maxrun,run)
        assert discarded <= D/4
        assert mass(free)*P**k == delta(k)-discarded
        assert mass(bf)*P**k >= base_gap
        for b in range(len(free)+1):
            assert at(tails(free),b)*P**k <= at(tails(bf),b)*P**k+err
        assert at(tails(free),3)*P**k <= base_gap+err
        assert len(free)-1 <= max(L+2,T-1)+J
        if k < e+L:
            continue
        if k == e+L:
            origin,run = k,0
        if run >= J:
            z = C_L*delta(origin)*P**J*(J+1)**2
            assert mass(free)*P**k >= 2*z
            assert delta(k) <= D+z and delta(k) <= 2*D
        if delta(k) <= M*D:
            break
        assert run < J
        if not run:
            assert (mass(free)-at(tails(free),3))*P**k >= delta(k)/2
    # Finish from a constant-relative-gap forest: exact early payments,
    # same-rank reserve, disjoint terminal-b tags, and separate marker lane.
    cutoff = k
    gap = D-discarded
    S = mass(free)*P**k
    assert gap >= F(3,4)*D and gap/S >= F(3,4)/M
    l = 1
    B0 = len(free)-1
    while P**(cutoff+l) > gap/(64*(B0+l+1)):
        l += 1
    for k in range(cutoff+1,cutoff+l+1):
        free,sel,_ = step(k,free)
        count += sum(sel)
        maxrank = max(maxrank,len(sel)-1)
    b = max(range(len(free)),key=lambda b:F(free[b],1<<b))
    coin = P**k/(1<<b)
    reserve = min(free[b]//2,int(gap/(8*coin)))
    assert reserve >= 1 and b > 0 and free[b] > reserve
    free[b] -= reserve
    rho = reserve*coin
    assert rho <= gap/8
    start = k
    rank = b+5 # reserve b-child, then four new b's ending in b
    last_bad = start
    for k in range(start+1,K+1):
        need = sum(n*(1<<(rank-j)) for (t,j),n in h.items() if t==k)
        capacity = reserve*comb(k-start-2,3) if k-start-2>=3 else 0
        if need>capacity:
            last_bad = k
    for k in range(start+1,last_bad+1):
        free,sel,_ = step(k,free)
        count += sum(sel)
        maxrank = max(maxrank,len(sel)-1)
    for k in range(last_bad+1,K+1):
        need = sum(n*(1<<(rank-j)) for (t,j),n in h.items() if t==k)
        if need:
            assert need <= reserve*comb(k-start-2,3)
            assert need * (1<<(k-rank)) == W[k]
            count += need
            maxrank = max(maxrank,rank)
    N = max(K+1,start+2+(1<<(b+2)))
    assert N-start-2 >= 1<<(b+2) # separate aa? a-child then two b's
    assert maxrank <= max(L+2,T-1+J)+l+max(last_bad-start,5)
    return resets,maxrun,cutoff-e,count,maxrank


def relative_stress(R, K, T=12):
    """Symbolic prefix head: b and all rank-two exits through A<R+1.

    At absolute e=R+1 it leaves one pure-a and R rank-one roots.
    No absolute-depth loop or huge literal dictionary is needed. The later
    prefix counts are generated by actual nonnegative stock selections.
    """
    initial = [1,R]
    h, base = {}, initial[:]
    ds = [mass(base)]
    for t in range(1,K+1):
        a = expand(base)
        sel = [0]*len(a)
        sel[2] = a[2] - int(t == 2)
        if t == K:
            sel[0],sel[1] = a[0],a[1]
        h[t] = sel
        base = subtract(a,sel)
        ds.append(mass(base)*P**t)
    D = ds[-1]
    assert D > 0
    L = 3
    while 4*P**L > D/4:
        L += 1
    M = 2*(2+4/D)
    T = max(T,L+3)
    r = T-3
    C_L = local_constant(ds,K,L)
    J = r
    while F(comb(J,r),2**(r+1)) < 2*C_L*(J+1)**2:
        J += 1
    free,bf = initial[:],initial[:]
    discarded,err = F(0),F(0)
    resets=run=maxrun=0
    origin=L
    for t in range(1,K+1):
        w=int(4*mass(h[t]))
        free,sel,high=payment(expand(free),w,T)
        bf=subtract(expand(bf),h[t])
        assert 4*mass(sel)==w
        err += 2*P**t
        if t>L:
            if not high:
                loss=at(tails(free),T)*P**t
                assert loss <= 2*P**t
                discarded+=loss
                free=clean(free[:T])
                resets+=1
                run,origin=0,t
            else:
                run+=1
                maxrun=max(maxrun,run)
        assert discarded <= D/4
        assert mass(free)*P**t == ds[t]-discarded
        assert at(tails(free),3)*P**t <= D+err
        for b in range(len(free)+1):
            assert at(tails(free),b)*P**t <= at(tails(bf),b)*P**t+err
        if t < L:
            continue
        if run >= J:
            Z=C_L*ds[origin]*P**J*(J+1)**2
            assert mass(free)*P**t >= 2*Z and ds[t] <= D+Z and ds[t]<=2*D
        if ds[t] <= M*D:
            assert resets>0, (R,K,L,t)
            print('symbolic prefix roots',R,'gap',D,'reset count',resets,
                  'max high-only run',maxrun,'switch',t,'rank',len(free)-1)
            return resets,maxrun
        assert run<J
        if not run:
            assert (mass(free)-at(tails(free),3))*P**t>=ds[t]/2
    raise AssertionError('no switch')


def main():
    bundles=0
    for counts in product(range(3),repeat=5):
        a=[0,0]+list(counts)
        groups=unit_groups(a)
        U=sum(c for c,_ in groups)
        assert U == int(4*mass(a))
        for z in range(U+1):
            sel=choose_groups(groups,z,len(a))
            subtract(a,sel)
            assert 4*mass(sel)==z
            for b in range(2,len(a)):
                assert 4*at(tails(sel),b) >= min(z,int(4*at(tails(a),b)))
            bundles+=1
    rng=random.Random(2620261215)
    payments=high_payments=0
    for _ in range(3000):
        s=[rng.randrange(2),rng.randrange(1,12)]+[rng.randrange(8) for j in range(rng.randrange(1,10))]
        if not s[0] and rng.randrange(3)==0:
            s[1]=0
        s=clean(s)
        if not s:
            continue
        a=expand(s)
        w=rng.randrange(int(4*mass(a))+1)
        f,x,high=payment(a,w,rng.randrange(3,10))
        assert 4*mass(x)==w
        payments+=1
        high_payments+=int(high)
    pool=[''.join(w) for k in range(1,8) for w in product('ab',repeat=k)
          if w.count('b')<=2 or w==tuple('bbb')]
    literal=0
    totals=[0,0,0,0,0]
    for _ in range(700):
        C=rng.sample(pool,rng.randrange(1,11))
        if sp(C):
            r=switch(hist(C))
            literal+=1
            totals[0]+=r[0]; totals[1]=max(totals[1],r[1]); totals[4]=max(totals[4],r[4])
    # A106 exceptional initial head: exact UD witness, not a random draw.
    exceptional = ['ab','ba','bbb','abb']
    assert sp(exceptional)
    witness = hist(exceptional)
    assert baseline(witness)[1] == 2
    r=switch(witness)
    print('exceptional aa,bb head PASS',r)
    # Complete and near-complete prefix sources, including exceptional bbb.
    large=0
    for e in (3,12,100,1000):
        for m in (1,2,3):
            h=literal_prefix_hist(e,45,marker=m,drop=1)
            r=switch(h,stress=True)
            large+=1
            totals[0]+=r[0]; totals[1]=max(totals[1],r[1]); totals[4]=max(totals[4],r[4])
            print('prefix',e,m,'source',sum(h.values()),'resets/run/switch/count/rank',r)
    for R in (10**8,10**12,10**18):
        a,b=relative_stress(R,120)
        totals[0]+=a; totals[1]=max(totals[1],b)
    print('PASS',bundles,'ordered bundle targets;',payments,'payments (',high_payments,'high-only );',literal,'literal UD;',large,'large prefix;',totals[0],'resets; max high run',totals[1],'; max observed rank',totals[4])

if __name__=='__main__':
    main()
