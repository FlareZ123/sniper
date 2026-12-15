"""Exact stdlib audit of Scherbak prefixes; coefficients in ascending order."""
from itertools import combinations, product
from math import comb, gcd, prod
from functools import reduce


def trim(p):
    p = list(p)
    while p and p[-1] == 0:
        p.pop()
    return p


def primitive(p):
    p = trim(p)
    if not p:
        return []
    c = reduce(gcd, p, 0) * (1 if p[-1] > 0 else -1)
    return [v // c for v in p]


def pgcd(a, b):
    a, b = primitive(a), primitive(b)
    while b:
        while a and len(a) >= len(b):
            h, l = len(a) - len(b), a[-1]
            a = [v * b[-1] for v in a]
            for i, v in enumerate(b):
                a[h+i] -= l*v
            a = primitive(a)
        a, b = b, a
    return a


def wronskian(d, ms):
    k = len(ms)
    shift = k*(k-1)//2
    c = [0]*(sum(ms)-shift+1)
    blocks = [range(a+1,b+1) for a,b in zip((-1,)+ms,ms)]
    for e in product(*blocks):
        c[sum(e)-shift] += prod(comb(d,a) for a in e)*prod(b-a for a,b in combinations(e,2))
    return trim(c)


def derivative(p):
    return [i*p[i] for i in range(1,len(p))]


def stripped(d, ms):
    w = wronskian(d,ms)
    # Scherbak (15): a's last k-1 entries; special partition at -1 contributes 0.
    e = sum(m+1-j for j,m in enumerate(ms[:-1],1))
    assert w[:e] == [0]*e and w[e] != 0
    assert sum(v*(-1)**i for i,v in enumerate(w)) != 0
    return primitive(w[e:])


def census(d):
    bad, cache = {}, {}
    for k in range(1,d+1):
        for ms in combinations(range(d),k):
            p = cache[ms] = stripped(d,ms)
            mult = pgcd(p,derivative(p))
            adj = pgcd(p,cache[ms[:-1]]) if k>1 else [1]
            assert (len(mult)>1) == (len(adj)>1), (d,ms,mult,adj)
            if len(mult)>1:
                bad[ms] = (mult,adj)
    assert len(cache) == 2**d-1
    return bad, len(cache)


if __name__ == '__main__':
    assert wronskian(9,(1,2,3)) == [0,0,18144,54432]
    assert wronskian(9,(1,2,3,5)) == [0,0,0,18289152,109734912,164602368]
    assert wronskian(9,(1,2,3,5,9)) == [0]*5+[221225582592*comb(5,i) for i in range(6)]
    assert wronskian(8,(1,2,3,4)) == [0]*3+[5268480,10536960]
    assert wronskian(8,(1,2,3,4,6)) == [0]*4+[8851046400,35404185600,35404185600]
    assert wronskian(8,(1,2,3,4,6,8)) == [0]*6+[59479031808000*comb(3,i) for i in range(4)]
    total = 0
    for d in range(2,13):
        bad, n = census(d)
        total += n
        if d<=7:
            assert not bad
        if d==8:
            assert bad == {(1,2,3,4,6):([1,2],[1,2])}
        if d==9:
            assert bad[(1,2,3,5)] == ([1,3],[1,3])
        if d<=12:
            assert all(len(ms)>=4 for ms in bad)
        print(d, n, len(bad), bad, flush=True)
    assert total == 8177
    print('PASS:',total,'exact prefixes; minimum degree 8, minimum rank-four degree 9')
