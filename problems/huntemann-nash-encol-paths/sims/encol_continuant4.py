#!/usr/bin/env python3
"""Independent exact regression for the EnCol(k) continuant and order theorem."""
from collections import defaultdict, Counter
from itertools import product
import sympy as sp


def add(*ps):
    out = defaultdict(int)
    for p in ps:
        for m, c in p.items():
            out[m] += c
    return {m: c for m, c in out.items() if c}


def neg(p):
    return {m: -c for m, c in p.items()}


def mul(p, q):
    out = defaultdict(int)
    for (a,b,c), v in p.items():
        for (d,e,f), w in q.items():
            out[a+d,b+e,c+f] += v*w
    return {m: c for m, c in out.items() if c}


def poly(k):
    one = {(0,0,0): 1}
    z = {(1,0,0): 1}
    a = add(one, z, {(k+1,1,1): -1})
    old, p = {}, one
    for _ in range(k):
        old, p = p, add(mul(a,p), neg(mul(z,old)))
    d = add(p, neg(mul(z,old)))
    b = add({(1,1,0): 1, (1,0,1): 1}, mul({(2,1,1): 2},old))
    numerator = add(d, mul({(i,0,0): 1 for i in range(k)},b))
    denominator = add(d, neg(mul(z,d)), neg(mul({(k,0,0): 1},b)))
    return d,b,numerator,denominator


def by_z(p):
    out = defaultdict(dict)
    for (i,b,r), c in p.items():
        out[i][b,r] = c
    return out


def series(num, den, limit):
    ns, ds = by_z(num), by_z(den)
    assert ds.pop(0) == {(0,0): 1}
    out = []
    for n in range(limit+1):
        cur = defaultdict(int, ns.get(n,{}))
        for j, p in ds.items():
            if j <= n:
                for (b,r), c in p.items():
                    for (bb,rr), v in out[n-j].items():
                        cur[b+bb,r+rr] -= c*v
        out.append({m: c for m,c in cur.items() if c})
    return out


def brute(k,n):
    ans = Counter()
    for w in product(range(3),repeat=n):
        if all(not w[i] or w[i] != w[j]
               for i in range(n) for j in range(i+1,min(n,i+k+1))):
            ans[w.count(1),w.count(2)] += 1
    return dict(ans)


def cooldown(k,limit):
    states = {(0,0,0,0): 1}
    out = []
    for n in range(limit+1):
        cur = Counter()
        for (_,_,b,r),v in states.items():
            cur[b,r] += v
        out.append(dict(cur))
        nxt = Counter()
        for (u,v,b,r),c in states.items():
            a,d = max(u-1,0),max(v-1,0)
            nxt[a,d,b,r] += c
            if u == 0:
                nxt[k,d,b+1,r] += c
            if v == 0:
                nxt[a,k,b,r+1] += c
        states = nxt
    return out


def to_expr(p,z,x,y):
    return sum(c*z**i*x**b*y**r for (i,b,r),c in p.items())


def specialized(p,z,x,y):
    ds = defaultdict(lambda: 0)
    for (i,b,r),c in p.items():
        ds[i] += c*x**b*y**r
    return sp.Poly.from_dict({(i,):sp.expand(v) for i,v in ds.items()},z,extension=sp.I)


def order(k,x,y):
    if x == y == 0:
        return 1
    if x*y == 0:
        return k+1
    if x == y:
        return k*(k+1)//2+1
    return k*(k+1)+1


if __name__ == '__main__':
    z,x,y = sp.symbols('z x y')
    brute_cases = dp_cases = matrix_cases = order_cases = 0
    for k in range(1,9):
        d,b,num,den = poly(k)
        ans = series(num,den,40)
        assert ans == cooldown(k,40)
        dp_cases += 41
        if k <= 6:
            for n in range(10):
                assert ans[n] == brute(k,n), (k,n)
                brute_cases += 1
        if k <= 4:
            m = sp.Matrix(k,k,lambda i,j:z**(j+1) if i+j+2>k else 0)
            u = sp.Matrix([[z**i for i in range(1,k+1)]])
            a = sp.eye(k)-x*y*m*m
            dd = a.det()
            bb = z*((x+y)*dd+x*y*(u*a.adjugate()*(2*sp.eye(k)+(x+y)*m)*sp.ones(k,1))[0])
            assert sp.expand(dd-to_expr(d,z,x,y)) == 0
            assert sp.expand(bb-to_expr(b,z,x,y)) == 0
            matrix_cases += 1
        print(f'k={k}: coefficientwise recurrence/cooldown PASS', flush=True)
    weights = [(1,2),(2,3),(1,-1),(-2,-2),(1,1),(3,3),(0,3),(0,0),
               (sp.I,sp.I),(sp.I,-sp.I),(1,sp.I),(0,sp.I)]
    for k in range(1,11):
        _,_,num,den = poly(k)
        for x,y in weights:
            nn,qq = specialized(num,z,x,y),specialized(den,z,x,y)
            reduced = qq.exquo(sp.gcd(nn,qq))
            assert reduced.degree() == order(k,x,y), (k,x,y,reduced.degree())
            order_cases += 1
        print(f'k={k}: all 12 exact specialized minimal orders PASS', flush=True)
    print(f'PASS: {brute_cases} literal bivariate word cases; {dp_cases} bivariate cooldown cases; '
          f'{matrix_cases} generic matrix identities; {order_cases} exact specialized gcd/degree cases')
