#!/usr/bin/env python3
"""Deterministic exact regression of the two-arbitrary-heavy Hessian theorem."""
from fractions import Fraction
from itertools import combinations
from random import Random


def rank2(xs):
    p = {}
    for x in xs:
        while x:
            j = x.bit_length() - 1
            if j in p:
                x ^= p[j]
            else:
                p[j] = x
                break
    return len(p)


def tri(x):
    return x * (x + 1) // 2


def pair_count(a, b, c):
    d = a + b - c
    assert 0 <= d <= min(a, b)
    return a * b - tri(d)


def exact_psd(M):
    M = [[Fraction(x) for x in row] for row in M]
    for i in range(len(M)):
        p = M[i][i]
        if p < 0:
            return False
        if p == 0:
            if any(M[i][j] for j in range(i+1, len(M))):
                return False
            continue
        for j in range(i+1, len(M)):
            for k in range(i+1, len(M)):
                M[j][k] -= M[j][i]*M[i][k]/p
    return True


def literal_weight(r, S, m):
    units = S & ~3
    ans = 0
    for a in range(1, r[1]+1) if S & 1 else [0]:
        for b in range(1, r[2]+1) if S & 2 else [0]:
            good = True
            T = S
            while True:
                if (a if T & 1 else 0)+(b if T & 2 else 0)+(T & units).bit_count() > r[T]:
                    good = False
                    break
                if T == 0:
                    break
                T = (T-1) & S
            ans += good
    return ans


def check(r, m, literal, counts):
    L = ((1 << m)-1) & ~3
    if any(r[1 << i] != 1 for i in range(2, m)):
        return
    if any(r[S] < S.bit_count() for S in range(1 << m)):
        return
    def caps(D):
        W = L & ~D
        return [r[W|T]-W.bit_count() for T in (1,2,3)]
    a,b,c = caps(0)
    d = a+b-c
    F = pair_count(a,b,c)
    assert F > 0
    w = {0:F}
    for i in range(m):
        D = 1 << i
        W = L & ~D
        if i == 0:
            w[D] = r[W|2]-W.bit_count()
        elif i == 1:
            w[D] = r[W|1]-W.bit_count()
        else:
            w[D] = pair_count(*caps(D))
    for i,j in combinations(range(m),2):
        D = (1<<i)|(1<<j)
        W = L & ~D
        H = 3 & ~D
        w[D] = (1 if H == 0 else r[W|H]-W.bit_count() if H < 3 else pair_count(*caps(D)))
    if literal:
        for D,y in w.items():
            assert literal_weight(r, ((1<<m)-1)^D, m) == y
            counts['literal'] += 1
    p = a*b
    q = 2*p-F
    ts = {}
    for i in range(2,m):
        al,be,ga = [x-y for x,y in zip(caps(1<<i),(a,b,c))]
        assert al in (0,1) and be in (0,1) and ga in (0,1) and al <= ga and be <= ga
        h = al+be-ga
        u = b*al+a*be-d*h
        lam = d+al+be-1 if ga else 0
        assert lam >= 0
        assert w[1<<i] == F+u
        assert (F*q+d*F*h)**2 <= F*(F+u+lam)*q*q
        ts[i] = (al,be,ga,h,u,lam)
        counts['type_'+str((al,be,ga))] = counts.get('type_'+str((al,be,ga)),0)+1
    # Verify the exact rank-parallel correction on every pair, including
    # the homogeneous-type property of total-rank parallel classes.
    for i,j in combinations(range(2,m),2):
        ai,bi,gi,hi,ui,li = ts[i]
        aj,bj,gj,hj,uj,lj = ts[j]
        ap,bp,cp = caps((1<<i)|(1<<j))
        ea,eb,ec = a+ai+aj-ap,b+bi+bj-bp,c+gi+gj-cp
        assert ea in (0,1) and eb in (0,1) and ec in (0,1)
        if ea:
            assert ai == aj == 1
        if eb:
            assert bi == bj == 1
        if ec:
            assert (ai,bi,gi) == (aj,bj,gj) and gi == 1 and ea == ai and eb == bi
        k = ai*bj+aj*bi-hi*hj
        assert w[(1<<i)|(1<<j)] == F+ui+uj+k-(b-d)*ea-(a-d)*eb-li*ec
        counts['pairs'] += 1
        counts['collisions'] += ea+eb+ec
    bs = [w[1<<i] for i in range(m)]
    M = [[(m-1)*bs[i]*bs[j] - (m*F*w[(1<<i)|(1<<j)] if i!=j else 0) for j in range(m)] for i in range(m)]
    assert exact_psd(M), (r,m,bs,w,M)
    counts['hessians'] += 1


def linear_case(rng,m):
    l = m-2
    dim = l+rng.randrange(2,8)
    blocks = [[1<<l],[1<<(l+1)]] + [[1<<i] for i in range(l)]
    for k in range(2):
        for _ in range(rng.randrange(0,dim+2)):
            blocks[k].append(rng.randrange(1,1<<dim))
        for i in range(l):
            if rng.randrange(3)==0:
                blocks[k].append(1<<i)
    cap = rng.randrange(m,dim+1)
    return [min(cap,rank2(x for i,B in enumerate(blocks) if S>>i&1 for x in B)) for S in range(1<<m)]


def sum_uniform_case(rng,m):
    n = rng.randrange(1,7)
    blocks = [0]*n
    for i in range(2,m):
        blocks[rng.randrange(n)] |= 1<<i
    for k in range(n):
        for i in range(2):
            if rng.randrange(3):
                blocks[k] |= 1<<i
    caps = [rng.randrange(1,max(2,b.bit_count()+1)) for b in blocks]
    r = [sum(min(c,(S&b).bit_count()) for b,c in zip(blocks,caps)) for S in range(1<<m)]
    R = rng.randrange(m,max(m+1,r[-1]+1))
    return [min(R,x) for x in r]


def main():
    rng = Random(731214)
    counts = dict(hessians=0,pairs=0,collisions=0,literal=0)
    for t in range(4000):
        m = rng.randrange(2,10)
        r = (linear_case if t%2==0 else sum_uniform_case)(rng,m)
        check(r,m,t<400,counts)
    print(dict(sorted(counts.items())))
    print('PASS: exact rational PSD, pair correction, all type budgets, literal support counts')


if __name__ == '__main__':
    main()
