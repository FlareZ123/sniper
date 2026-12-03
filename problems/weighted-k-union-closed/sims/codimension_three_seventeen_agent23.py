"""Exact certificate: sharp codimension-three threshold at n=17,...,21.
Run with Python 3 (standard library only). All comparisons are exact.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
from itertools import product
H=4


def rank_condition(n, r):
    d = n - H
    return (n - r) * comb(n - 1, r - 1) * H ** (r - 1) * d ** (n - r) >= sum((comb(n - 1, j) * H ** j * d ** (n - 1 - j) for j in range(r, n)))

def powers(n):
    return [H ** i * (n - H) ** (n - i) for i in range(n + 1)]

def max_closure_three(n):
    d = n - H
    p = powers(n)
    count = 0
    exceptions = []
    for c1 in range(n + 1):
        for c2 in range((n - c1) // 2 + 1):
            for c3 in range((n - c1 - 2 * c2) // 3 + 1):
                m = c1 + 2 * c2 + 3 * c3
                if not m:
                    continue
                rho = H * m
                S = [0, 0, 0]
                for i in range(c1 + 1):
                    for j in range(c2 + 1):
                        for k in range(c3 + 1):
                            r = i + 2 * j + 3 * k
                            S[2 if i else 1 if j else 0] += comb(c1, i) * comb(c2, j) * comb(c3, k) * H ** r * d ** (m - r) * max(0, n * r - rho)
                for s in range(n - m + 1):
                    for b in range((n - m - s) // 2 + 1):
                        for ell in range(n - m - s - 2 * b + 1):
                            if not s and ell:
                                continue
                            lower = s + ell + 2 * b
                            if c1 and lower < 2 or (c2 and (not s)):
                                continue
                            if s:
                                W0 = n ** (s - 1) * (d ** (ell + 1) + H * n ** ell) * (d * d + H * H) ** b
                                W1 = H * n ** (s + ell - 1) * (d * d + H * H) ** b
                            else:
                                W0 = (d * d + H * H) ** b
                                W1 = 0
                            W2 = 0
                            if s and s + ell >= 2:
                                W2 = H * H * n ** (s + ell - 2) * (d * d + H * H) ** b
                            if b:
                                W2 = max(W2, H * H * (W0 // (d * d + H * H)))
                            pos = sum((x * y for x, y in zip(S, (W0, W1, W2)))) * d ** (n - lower - m)
                            neg = rho * (p[0] + s * p[1] + (ell + b) * p[2]) + sum((c * max(0, rho - n * g) * p[3] for g, c in enumerate((0, c1, c2, c3)) if g))
                            count += 1
                            if pos > neg:
                                exceptions.append((s, ell, b, c1, c2, c3, F(pos, neg)))
    return (count, exceptions)

def convolution(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out

def outside_counts(s, ell, b):
    if s:
        a = convolution([1] + [comb(ell, i) for i in range(ell + 1)], [comb(s - 1, i) for i in range(s)])
    else:
        assert not ell
        a = [1]
    tw = [0] * (2 * b + 1)
    for v in range(b + 1):
        tw[2 * v] = comb(b, v)
    return convolution(a, tw)

@lru_cache(None)
def envelope(n, u, base, h, A, B, mandatory):
    p = powers(n)
    g = [A + B * t for t in range(u + 1)]
    full = sum((comb(u, t) * p[base + t] * g[t] for t in range(u + 1)))
    simple = sum((comb(u, t) * p[base + t] * (g[t] if t < mandatory else max(0, g[t])) for t in range(u + 1)))
    if h < mandatory:
        return simple
    high = sum((comb(u, t) * p[base + t] * max(0, -g[t]) for t in range(max(h + 1, mandatory), u + 1)))
    if mandatory <= u <= h:
        high += p[base + u] * max(0, -g[u])
    stop = min(h, u - 1)
    while stop >= mandatory and g[stop] >= 0:
        stop -= 1
    if stop < mandatory:
        return min(simple, full + high)
    coeff = [comb(u - 1, t) * p[base + t] * (-g[t] if t <= h else min(0, -g[t])) for t in range(mandatory, u)]
    caps = [F(u, u - t) for t in range(mandatory, stop + 1)]
    tail = sum(coeff[len(caps):])
    best = F(0)
    for x in caps:
        best = max(best, sum((min(x, v) * w for v, w in zip(caps, coeff))) + x * tail)
    return min(simple, full + high + best)

@lru_cache(None)
def partitions(total, length, cap):
    if total < 0 or total > length * cap:
        return ()
    if length == 0:
        return ((),) if total == 0 else ()
    if total == 0:
        return ((0,) * length,)
    out = []
    for x in range(min(total, cap), (total + length - 1) // length - 1, -1):
        for rem in partitions(total - x, length - 1, x):
            out.append((x,) + rem)
    return tuple(out)

@lru_cache(None)
def fiber(n, s, m, j, r, a, b, mandatory):
    """Scaled upper bound for fixed missing-coordinate subset with j members,
 r forced sinks, and low-rank closure on the remaining u=s-r sinks."""
    p = powers(n)
    u = s - r
    g = [b * (n * j - H * m) + a * (n * (r + t) - H * s) for t in range(u + 1)]
    full = sum((comb(u, t) * p[j + r + t] * g[t] for t in range(u + 1)))
    simple = sum((comb(u, t) * p[j + r + t] * (g[t] if t < mandatory else max(0, g[t])) for t in range(u + 1)))
    h = 3 - j
    if h < mandatory:
        return simple
    high = sum((comb(u, t) * p[j + r + t] * max(0, -g[t]) for t in range(max(h + 1, mandatory), u + 1)))
    if mandatory <= u <= h:
        high += p[j + r + u] * max(0, -g[u])
    stop = min(h, u - 1)
    while stop >= mandatory and g[stop] >= 0:
        stop -= 1
    if stop < mandatory:
        return min(simple, full + high)
    coeff = [comb(u - 1, t) * p[j + r + t] * (-g[t] if t <= h else min(0, -g[t])) for t in range(mandatory, u)]
    caps = [F(u, u - t) for t in range(mandatory, stop + 1)]
    tail = sum(coeff[len(caps):])
    best = F(0)
    for x in caps:
        best = max(best, sum((min(x, v) * w for v, w in zip(caps, coeff))) + x * tail)
    return min(simple, full + high + best)

@lru_cache(None)
def small_counts(stars, tw):
    arr = {(0, 0): 1}
    for a in stars:
        if not a:
            continue
        new = dict(arr)
        for (j, r), v in arr.items():
            for h in range(1, a + 1):
                key = (j + h, r + 1)
                new[key] = new.get(key, 0) + v * comb(a, h)
        arr = new
    out = {}
    for (j, r), v in arr.items():
        for k in range(tw + 1):
            key = (j + 2 * k, r)
            out[key] = out.get(key, 0) + v * comb(tw, k)
    return tuple(((j, r, v) for (j, r), v in out.items()))

def small_score(n, stars, tw, a, b):
    s = len(stars)
    ell = sum(stars)
    m = ell + 2 * tw
    out = 0
    for j, r, v in small_counts(stars, tw):
        mandatory = 2 if j == 0 else 1 if (j, r) in ((1, 1), (2, 0)) else 0
        out += v * fiber(n, s, m, j, r, a, b, mandatory)
    return out

def small_check(n, cap, a, b):
    p = powers(n)
    count = 0
    bad = []
    worst = F(0)
    for s in range(n + 1):
        for tw in range((n - s) // 2 + 1):
            for ell in range(min(n - s - 2 * tw, s * cap) + 1):
                if not ell + 2 * tw:
                    continue
                for stars in partitions(ell, s, cap):
                    x = small_score(n, stars, tw, a, b)
                    count += 1
                    if x > 0:
                        bad.append((stars, tw, x))
                        worst = max(worst, F(x, p[0]))
    fiber.cache_clear()
    return (count, bad, worst)

@lru_cache(None)
def fiber_pos(n, l, r):
    return envelope(n, l, r + 1, 3 - r if r <= 2 else -1, -H * l, n, 0)

def large_score(n, l, s, ell, tw, high):
    p = powers(n)
    t = s + ell + 2 * tw + high
    a = convolution(outside_counts(s, ell, tw), [comb(high, k) for k in range(high + 1)])
    assert len(a) == t + 1
    neg = H * l * (p[0] + s * p[1] + (ell + tw) * p[2])
    return sum((a[r] * fiber_pos(n, l, r) for r in range(1, t + 1))) - neg

def large_check(n, L, highmax):
    T = n - L - 1
    bad = []
    count = 0
    for high in range(min(T, highmax) + 1):
        for s in range(T - high + 1):
            for tw in range((T - high - s) // 2 + 1):
                for ell in range(T - high - s - 2 * tw + 1):
                    if not s and ell:
                        continue
                    t = s + ell + 2 * tw + high
                    for l in range(1, n - t):
                        x = large_score(n, l, s, ell, tw, high)
                        count += 1
                        if x > 0:
                            bad.append((l, s, ell, tw, high, F(x, powers(n)[0])))
    return (count, bad)

@lru_cache(None)
def lower_weights(n, stars, b):
    y = F(4, n - 4)
    q = F(4, n)
    w = F(1)
    prob = []
    for a in stars:
        t = y * (1 + y) ** a
        w *= 1 + t
        prob.append(t / (1 + t))
    w *= (1 + y * y) ** b
    w1 = w * max(prob, default=F(0))
    p = []
    if len(prob) >= 2:
        p.append(prob[0] * prob[1])
    if stars and stars[0]:
        p.append(prob[0] * q)
    if b:
        p.append(y * y / (1 + y * y))
    w2 = w * max(p, default=F(0))
    return (w, w1, w2)

def max3_score(n, stars, b, c1, c2, c3):
    m = c1 + 2 * c2 + 3 * c3
    rho = F(4 * m, n)
    y = F(4, n - 4)
    W = lower_weights(n, stars, b)
    pos = F(0)
    for i in range(c1 + 1):
        for j in range(c2 + 1):
            for k in range(c3 + 1):
                r = i + 2 * j + 3 * k
                pos += comb(c1, i) * comb(c2, j) * comb(c3, k) * y ** r * max(0, r - rho) * W[2 if i else 1 if j else 0]
    neg = rho * (1 + len(stars) * y + (sum(stars) + b) * y * y) + sum((c * max(0, rho - g) * y ** 3 for g, c in enumerate((0, c1, c2, c3)) if g))
    return pos - neg

def extends(stars, tw, high, small, st, sh):
    return len(stars) >= len(small) and tw >= st and (high >= sh) and all((a >= b for a, b in zip(stars, small)))

def fullpatterns(n, cap=None, hmax=0):
    for high in range(hmax + 1):
        for s in range(n - high + 1):
            for tw in range((n - high - s) // 2 + 1):
                ell = n - high - s - 2 * tw
                if not s and ell:
                    continue
                for stars in partitions(ell, s, cap or max(ell, 1)):
                    yield (stars, tw, high)

@lru_cache(None)
def star_options(l, leaf, center):
    return [(0, 0, 0, 0, 1), (1, 1, center, 1, 1)] + [(j + 1, j, j * leaf + center, 1 if j == 1 else 2, comb(l, j)) for j in range(1, l + 1)]

def merge(arr, opts):
    new = {}
    for (r, g, w, m), v in arr.items():
        for rr, gg, ww, mm, c in opts:
            key = (r + rr, g + gg, w + ww, min(2, m + mm))
            new[key] = new.get(key, 0) + v * c
    return new

@lru_cache(None)
def special_options(stars, tw, high, leaf, center, twcoef, hcoef):
    arr = {(0, 0, 0, 0): 1}
    for l in stars:
        arr = merge(arr, star_options(l, leaf, center))
    if tw:
        arr = merge(arr, [(2 * j, j, 2 * j * twcoef, min(2, j), comb(tw, j)) for j in range(tw + 1)])
    if high:
        arr = merge(arr, [(j, j, j * hcoef, 0 if j == 0 else 2, comb(high, j)) for j in range(high + 1)])
    return tuple(((r, g, w, m, v) for (r, g, w, m), v in arr.items()))

@lru_cache(None)
def special_score(n, stars, tw, high, I, leaf, center, twcoef, hcoef, iso):
    total_active = leaf * sum(stars) + center * len(stars) + 2 * tw * twcoef + high * hcoef + iso * I
    if total_active == 0:
        return 0
    total = 0
    for r, g, w, m, v in special_options(stars, tw, high, leaf, center, twcoef, hcoef):
        mandatory = 2 if m == 0 else 1 if m == 1 else 0
        total += v * envelope(n, I, r, 3 - g, n * w - H * total_active, n * iso, mandatory)
    return total

@lru_cache(None)
def reduced(stars):
    opts = [range(-1, l + 1) for l in stars]
    return tuple(sorted({tuple(sorted((x for x in a if x >= 0), reverse=True)) for a in product(*opts)}))

def special_check(n, stars, tw, high, I, leaf, center, twcoef, hcoef, iso):
    worst = F(-10 ** 30)
    cnt = 0
    for rs in sorted(reduced(stars), key=lambda p: (sum(p) + len(p), p), reverse=True):
        for t in range(tw, -1, -1):
            for h in range(high, -1, -1):
                for i in range(I, -1, -1):
                    v = special_score(n, rs, t, h, i, leaf, center, twcoef, hcoef, iso)
                    cnt += 1
                    if v > 0:
                        return (False, (rs, t, h, i, F(v, powers(n)[0])), cnt)
                    worst = max(worst, F(v, powers(n)[0]))
    return (True, worst, cnt)

@lru_cache(None)
def allowed(stars, tw):
    a = [1]
    for l in stars:
        a = convolution(a, [1] + [comb(l, k) for k in range(l + 1)])
    z = [0] * (2 * tw + 1)
    for j in range(tw + 1):
        z[2 * j] = comb(tw, j)
    return convolution(a, z)

# Lower bound on the missing cylinder union via integer rank counts.
# For two independent violated leaf->sink implications, every upper
# neighbor stays forbidden, giving an additional shadow charge.
def integer_shadow(n, stars, tw):
    m=sum(stars)+len(stars)+2*tw
    if m<=1: return 0
    assert tw==0 and all(l in (0,1) for l in stars) and sum(stars)<=2
    p=powers(n); A=allowed(stars,tw)
    lo=[comb(m,t)-A[t] for t in range(m)]
    charge=lambda t: comb(m-4,t-2) if sum(stars)==2 and 2<=t<=m-2 else 0
    t0=min(m-1,(H*m-1)//n)
    w=[p[t]*(n*t-H*m) for t in range(m)]
    scores={lo[1]:w[1]*lo[1]}
    for t in range(2,max(1,t0)+1):
        prev=sorted(scores); j=0; best=None; now={}
        for f in range(lo[t],comb(m,t)+1):
            while j<len(prev) and (m-t)*prev[j]+charge(t-1)<=t*f:
                x=scores[prev[j]]; j+=1
                best=x if best is None else min(best,x)
            if best is not None: now[f]=best+w[t]*f
        scores=now
    best=None
    for f,val in scores.items():
        x=f
        for t in range(max(1,t0)+1,m):
            x=max(lo[t],((m-t)*x+charge(t-1)+t-1)//t)
            if x>comb(m,t): break
            val+=w[t]*x
        else:
            best=val if best is None else min(best,val)
    assert best is not None
    return best

# Fixed directions (leaf, center, twin, high, isolated) are all
# nonnegative. Values below specify (center, isolated); leaf/twin=20.
SMALL={
17:{(): (5,12),(2,):(5,12),(2,1):(4,7),(3,):(5,12),(3,1):(5,12),
    (4,):(1,6),(4,1):(2,5),(5,):(5,12),(5,1):(2,5),(6,):(1,10),(6,1):(1,6)},
18:{(2,):(5,9),(3,):(1,6),(4,):(1,6),(5,):(1,6),(4,1):(2,5),(5,1):(2,5),(6,1):(2,5),(6,):(2,8)},
19:{(2,):(3,6),(3,):(2,8),(4,):(1,6),(5,):(2,5),(6,):(1,6)},
20:{(4,):(2,5),(5,):(2,5),(6,):(2,5)},
21:{(5,):(2,5),(6,):(2,5)}}
LARGE={17:(7,8,9,11,13),18:(7,7,8,9,12),19:(7,7,8,9,10),20:(7,7,7,8,9),21:(7,7,7,8,8)}
DIR={17:7,18:12,19:7,20:12,21:9}

def check_small(n):
    count,bad,_=small_check(n,6,DIR[n],20)
    full=set()
    for stars,tw,h in fullpatterns(n,6):
        if any(extends(stars,tw,h,small,st,0) for small,st,_ in bad):
            full.add((tuple(x for x in stars if x),tw,stars.count(0)))
    total=0
    for stars,tw,I in sorted(full):
        if n==17 and stars in ((1,),(1,1)):
            assert not tw
            for rs in reduced(stars):
                for i in range(I+1):
                    assert integer_shadow(n,tuple(sorted(rs+(0,)*i,reverse=True)),0)>=0,(n,rs,i)
                    total+=1
        else:
            center,iso=SMALL[n][stars]
            ok,x,c=special_check(n,stars,tw,0,I,20,center,20,0,iso)
            assert ok,(n,stars,tw,I,x)
            total+=c
    return count,len(bad),len(full),total

def check_max3(n):
    count,ex=max_closure_three(n); tested=large=bad=0; full={}
    for s,ell,b,c1,c2,c3,_ in ex:
        m=c1+2*c2+3*c3; active=s+ell+2*b+m; hmax=m+n-active
        cap=LARGE[n][hmax]-1
        for stars in partitions(ell,s,ell or 1):
            if max(stars,default=0)>cap: large+=1; continue
            tested+=1
            if max3_score(n,stars,b,c1,c2,c3)<=0: continue
            bad+=1
            for fs,ft,fh in fullpatterns(n,cap,hmax):
                if fh and extends(fs,ft,fh,stars,b,m):
                    key=(tuple(x for x in fs if x),ft,fh,fs.count(0))
                    full.setdefault(key,[]).append((stars,b,c1,c2,c3))
    total=0
    for (stars,tw,high,I),origins in sorted(full.items()):
        if (n,stars,tw,high,I)==(17,(8,),0,2,6):
            # Every uncovered corner has the full 17 coordinates, and
            # its two size-3 high coordinates form ONE group of size 2.
            assert all(x==((8,0,0,0,0,0,0),0,0,1,0) for x in origins),origins
            p=powers(n)
            for l in range(1,9):
                for s in range(7):
                    for h in range(2):
                        a=convolution([comb(s,j) for j in range(s+1)], [1,0,1] if h else [1])
                        assert sum(a[r]*fiber_pos(n,l,r) for r in range(1,len(a)))<=H*l*(p[0]+s*p[1])
                        total+=1
        else:
            W=(20,5,20,20,9) if (n,stars,tw,high,I)==(17,(7,2),0,1,5) else (20,0,20,0,0)
            ok,x,c=special_check(n,stars,tw,high,I,*W)
            assert ok,(n,stars,tw,high,I,x)
            total+=c
    return count,len(ex),tested,large,bad,len(full),total

def main():
    for n in range(17,22):
        assert rank_condition(n,2)
        assert 4**3*n**(n-4)<=(n-4)**(n-1)
        lc=0
        for h,L in enumerate(LARGE[n]):
            c,bad=large_check(n,L,h); assert not bad,(n,h,L,bad[:1]); lc+=c
        small=check_small(n)
        high=check_max3(n)
        print(n,'large',lc,'small',small,'maximum3',high,flush=True)
        for f in (envelope,fiber,small_counts,fiber_pos,lower_weights,partitions,special_score,special_options,reduced,allowed):
            f.cache_clear()
    print('PASS: all exact rank-envelope and integer-shadow certificates')

if __name__=='__main__': main()

