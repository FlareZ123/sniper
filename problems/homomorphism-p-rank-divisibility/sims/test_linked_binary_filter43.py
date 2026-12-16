"""Deterministic independent finite checks for the linked binary rank filter.
No external packages. Every weight is evaluated on actual binary subspaces.
These are diagnostics; the unbounded existence theorem is in the manuscript.
"""
from collections import Counter
from itertools import product
from math import gcd, prod
from random import Random

rng = Random(43005223)


def rank(rows):
    p = {}
    for r in rows:
        while r:
            h = r.bit_length() - 1
            if h in p:
                r ^= p[h]
            else:
                p[h] = r
                break
    return len(p)


def dot(x, y):
    return (x & y).bit_count() & 1


def span(rows):
    ans = {0}
    for r in rows:
        ans |= {r ^ a for a in ans}
    return ans


def expand(rows, t):
    """All nonzero coefficient vectors of a t-list padded with zero forms."""
    assert len(rows) <= t
    a = Counter({0: 1})
    for r in rows:
        a += Counter({})  # nonnegative multiplicities
        b = a.copy()
        for f, m in a.items():
            b[f ^ r] += m
        a = b
    a.pop(0, None)
    return Counter({f: m << (t - len(rows)) for f, m in a.items()})


def exponent(chars, rows):
    return sum(a for chi, a in chars.items() if any(dot(chi, x) for x in rows))


def phase(rows, t, S):
    r = rank([sum(dot(f, x) << i for i, x in enumerate(S)) for f in rows])
    return (1 << t) - (1 << (t-r))


def add(a, b, k=1):
    for f, m in b.items():
        a[f] += k*m


def weights(chars, u, mod, rows):
    return pow(u, exponent(chars, rows), mod)


def phases_test():
    checks = 0
    for n in range(1, 7):
        for t in range(1, 8):
            for _ in range(50):
                L = [rng.randrange(1 << n) for _ in range(rng.randrange(t+1))]
                S = list(span([rng.randrange(1 << n) for _ in range(rng.randrange(n+1))]))
                a = exponent(expand(L,t), S)
                b = phase(L,t,S)
                assert a == b
                j = rank(S)
                for s in range(1,8):
                    if s+j <= t:
                        assert a % (1 << s) == 0
                    elif s+j == t+1:
                        rr = rank([sum(dot(f,x) << i for i,x in enumerate(S)) for f in L])
                        assert a % (1 << s) == ((1 << (s-1)) if rr==j and j else 0)
                    checks += 1
    return checks


def order(a,m):
    b = a % m
    k = 1
    while b != 1:
        b = b*a % m
        k += 1
    return k


def two_primary_two(m):
    o = order(2,m)
    while o % 2 == 0:
        o //= 2
    return pow(2,o,m)


def old_weight(n, mod):
    units = [a for a in range(1,mod) if gcd(a,mod)==1] if mod < 5000 else [1,2,4,8]
    return {f: rng.choice(units) for f in range(1,1<<n)}


def w(uw, rows, mod):
    return prod(a for f,a in uw.items() if any(dot(f,x) for x in rows)) % mod


def filter_test():
    checked = 0
    # The same phase exponent is used at the adjacent linked order levels.
    for mods, t in [((27,25),2),((25,17),3),((17,257),4)]:
        ma, mb = mods
        M = ma*mb
        u = two_primary_two(M)
        assert order(u,ma) == 1 << (t-1)
        assert order(u,mb) == 1 << t
        for _ in range(10):
            n = rng.randrange(2,4)
            k = rng.randrange(n)
            q = n-k
            f = rng.randrange(2)
            m = q+f
            # A coordinate projection suffices by change of basis, but
            # use all nonzero cosets (including random affine target).
            L = [1 << (k+i) for i in range(q)]
            b = rng.randrange(1 << q)
            e = b << k
            old = old_weight(n,M)
            a = Counter()
            for i,ell in enumerate(L):
                y = 1 << (n+i)
                add(a,expand([ell,y],t))
                add(a,expand([ell],t),-1)
                add(a,expand([y],t),-1+((b>>i)&1))
            # Check every old rank <=2 (all higher ranks follow exactly
            # from equality of restrictions of paired form lists).
            for x,z in product(range(1<<n),repeat=2):
                assert exponent(a,[x,z]) == 0
                checked += 1
            for mod,j in [(mb,1),(ma,2)]:
                mask = (1<<n)-1
                if j==1:
                    actual = sum(w(old,[x&mask],mod)*weights(a,u,mod,[x]) for x in range(1<<(n+m))) % mod
                    expected = ((1<<m)*sum(w(old,[e|x],mod) for x in range(1<<k))) % mod
                    assert actual==expected
                    checked += 1 << (n+m)
                else:
                    # No quotient by GL_2: count ordered source pairs.
                    actual = sum(w(old,[x&mask,z&mask],mod)*weights(a,u,mod,[x,z]) for x,z in product(range(1<<(n+m)),repeat=2)) % mod
                    expected = ((1<<(2*m))*sum(w(old,[x,z],mod) for x,z in product(range(1<<k),repeat=2))) % mod
                    assert actual==expected
                    checked += 1 << (2*(n+m))
    return checked


def paired_test():
    checks=0
    for n in range(1,6):
        e=1<<n
        for ell in range(1,1<<n):
            chars=Counter({ell|e:1,ell:-1,e:-1})
            for x,z in product(range(1<<n),repeat=2):
                assert exponent(chars,[x,z])==0
                checks+=1
            for x in range(1<<n):
                assert exponent(chars,[e|x])==-2*dot(ell,x)
                checks+=1
    return checks


def low_orders_test():
    checks=0
    for k in range(1,5):
        m=3**(k+1)
        # Every ternary H_2 target with n_1,n_2 chosen mod 3^k.
        values={pow(4,n,m) for n in range(3**k)}
        assert values==set(range(1,m,3))
        # The same dimension can have arbitrary mod-4 parity state.
        for h in values:
            n=next(n for n in range(3**k) if pow(4,n,m)==h)
            assert {pow(2,n+i*3**k,5) for i in range(4)}=={1,2,3,4}
            checks+=1
    for q in (3,5,17):
        for k in range(1,5):
            m=q**k
            s={3:1,5:2,17:3}[q]
            a=pow(2,1<<s,m)
            assert order(a,m)==q**(k-1)
            checks+=1
    for i in (4,13):
        a=(1+i)*pow(2,-1,17)%17
        assert order(a,17)==16
        checks+=1
    return checks


def comparator_test():
    """Truth-table counts for a uniform-size prefix comparator circuit."""
    checks=0
    for bits in range(1,10):
        for C in range(1<<bits):
            count=0
            for x in range(1<<bits):
                eq=1; lt=0
                for i in reversed(range(bits)):
                    a=(x>>i)&1; c=(C>>i)&1
                    lt ^= eq*(1-a)*c
                    eq *= 1-a-c+2*a*c
                assert lt==int(x<C)
                count+=lt; checks+=1
            assert count==C
    return checks


if __name__=='__main__':
    print('all-combinations/diagonal phase checks:', phases_test())
    print('actual linked rank-one/rank-two filter summands and reserve restrictions:', filter_test())
    print('paired-character reserve checks:', paired_test())
    print('small-order arithmetic checks:', low_orders_test())
    print('uniform-size Boolean comparator checks:', comparator_test())
