"""Exact diagnostics for Lazorec class D, Agent85. Python 3, no dependencies."""
from collections import Counter
from functools import reduce
from itertools import product
from math import gcd
from random import Random
from operator import xor


def power2(n):
    return n > 0 and n & (n-1) == 0


def qeval(x, d, coeff):
    terms = [((x >> i) & 1) for i in range(d)]
    terms += [((x >> i) & 1) * ((x >> j) & 1)
              for i in range(d) for j in range(i+1, d)]
    return reduce(xor, (a for a, b in zip(coeff, terms) if b), 0)


def dot(x, y):
    return (x & y).bit_count() & 1


def gauss(f, basis):
    """Split the polar form into symplectic pairs; radical by recursion."""
    if not basis:
        return 1
    def b(x, y):
        return f(x) ^ f(y) ^ f(x ^ y)
    e = basis[0]
    j = next((i for i in range(1, len(basis)) if b(e, basis[i])), None)
    if j is None:
        return 0 if f(e) else 2 * gauss(f, basis[1:])
    v = basis[j]
    rest = [x ^ (e if b(x, v) else 0) ^ (v if b(x, e) else 0)
            for i, x in enumerate(basis[1:], 1) if i != j]
    return (-2 if f(e) and f(v) else 2) * gauss(f, rest)


def quadratic_checks():
    d = 3
    N = 1 << d
    profiles = set()
    count = 0
    for coeff in product(range(4), repeat=d*(d+1)//2):
        q = [qeval(x, d, coeff) for x in range(N)]
        h = Counter(q)
        S = [gauss(lambda x: dot(l, q[x]), [1 << i for i in range(d)])
             for l in range(4)]
        assert S == [sum((-1)**dot(l, x) for x in q) for l in range(4)]
        assert all(4*h[w] == sum((-1)**dot(l,w)*S[l] for l in range(4))
                   for w in range(4))
        a = tuple(sorted(abs(x) for x in S[1:]))
        criterion = a in [(0,0,0),(0,0,N),(0,N//2,N//2)] or (
            a in [(N,N,N),(N//4,N//4,N//2)] and S[1]*S[2]*S[3] > 0)
        assert criterion == all(power2(c) for c in h.values())
        if criterion:
            profiles.add(tuple(sorted(h.values())))
        count += 1
    assert profiles == {(8,), (4,4), (2,2,4), (2,2,2,2)}
    assert Counter(qeval(x,3,[1,1,2,1,2,0]) for x in range(8)) == {0:1,1:5,2:1,3:1}
    print('All binary 3-to-2 quadratics:', count, 'PASS')


def group_checks():
    rng = Random(851206)
    checks = 0
    for trial in range(240):
        # Central extension with carry terms for arbitrary cyclic factors.
        aa = tuple(rng.choice((2,4,8)) for _ in range(rng.choice((2,3))))
        zz = tuple(rng.choice((2,4,8)) for _ in range(rng.choice((1,2))))
        if __import__('math').prod(aa)*__import__('math').prod(zz) > 1024:
            continue
        U = list(product(*(range(a) for a in aa)))
        Z = list(product(*(range(z) for z in zz)))
        u0, z0 = U[0], Z[0]
        pairs = [(i,j) for i in range(len(aa)) for j in range(i+1,len(aa))]
        C = [tuple(rng.randrange(z) for z in zz) for a in aa]
        Bc = { (i,j): tuple(rng.randrange(gcd(gcd(aa[i],aa[j]),z)) *
                              (z//gcd(gcd(aa[i],aa[j]),z)) for z in zz)
               for i,j in pairs }
        def add(u,v,mods):
            return tuple((x+y)%m for x,y,m in zip(u,v,mods))
        def mul(g,h):
            u,w = g; v,z = h
            return (add(u,v,aa), tuple((w[l]+z[l]+
                sum(((u[i]+v[i])//aa[i])*C[i][l] for i in range(len(aa)))+
                sum(u[i]*v[j]*Bc[i,j][l] for i,j in pairs)) % m
                for l,m in enumerate(zz)))
        def powr(g,t):
            a=(u0,z0)
            while t:
                if t&1: a=mul(a,g)
                t//=2
                g=mul(g,g)
            return a
        elems = list(product(U,Z))
        for k in range(1,5):
            t=1<<k
            W=tuple(gcd(t,z) for z in zz)
            def mod(w): return tuple(x%m for x,m in zip(w,W))
            def plus(w,z): return add(w,z,W)
            A=[u for u in U if all(t*x%a==0 for x,a in zip(u,aa))]
            Q={a:mod(powr((a,z0),t)[1]) for a in A}
            def b(a,s):
                return mod(tuple((t//2)*sum((a[i]*s[j]-s[i]*a[j])*Bc[i,j][l]
                                             for i,j in pairs)
                                 for l in range(len(zz))))
            B={z0}
            for a in A:
                for s in U:
                    w=b(a,s)
                    B |= {plus(v,w) for v in B}
            K=[a for a in A if Q[a] in B]
            K2={add(a,a,aa) for a in K}
            reps=[]; seen=set()
            for a in K:
                if a not in seen:
                    reps.append(a)
                    seen.update(add(a,v,aa) for v in K2)
            assert seen==set(K)
            scale=len(K2)*__import__('math').prod(W)
            actual=Counter(powr(g,t) for g in elems)
            predicted=set()
            for s in U:
                H=Counter(plus(Q[a],b(a,s)) for a in reps)
                x=powr((s,z0),t)
                for w in B:
                    target=(x[0],add(x[1],w,zz))
                    assert actual[target]==scale*H[w]
                predicted.update(scale*v for v in H.values())
            assert predicted==set(actual.values())-{0}
            if len(B)==2:
                polar_zero=all(b(a,c)==z0 for a in K for c in K)
                witness=any(Q[a]!=z0 and all(b(a,s)==z0 for s in U) for a in K)
                assert (polar_zero or witness)==all(power2(n) for n in actual.values() if n)
            checks+=1
    print('Arbitrary-exponent central-extension levels:',checks,'PASS')


if __name__ == '__main__':
    quadratic_checks()
    group_checks()
