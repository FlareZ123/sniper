#!/usr/bin/env python3
"""Exact prime-field diagnostic for the exterior rank-three commutator.
Analytic proof applies to all finite fields; this is not exhaustive in n.
"""
import random
from collections import Counter


def rank(columns, p):
    pivots = {}
    for x in columns:
        x = list(x)
        for i in range(len(x)):
            if not x[i]:
                continue
            if i in pivots:
                c = x[i]
                x = [(a-c*b) % p for a,b in zip(x,pivots[i])]
            else:
                c = pow(x[i], -1, p)
                pivots[i] = [(c*a) % p for a in x]
                break
    return len(pivots)


def run():
    rng = random.Random(1704067)
    counts = Counter()
    bases = 0
    for p in (2,3,5,7):
        for n in range(1,7):
            m = 1 << n
            d = m+n
            zero = (0,)*d
            basis = [tuple(int(i==j) for i in range(d)) for j in range(d)]
            def add(x,y): return tuple((a+b)%p for a,b in zip(x,y))
            def scale(a,x): return tuple(a*b%p for b in x)
            def sub(x,y): return add(x,scale(-1,y))
            def contract(t,u):
                out = [0]*m
                for mask,c in enumerate(u[:m]):
                    for i,b in enumerate(t[m:]):
                        if b and c and mask & (1<<i):
                            sign = (-1)**((mask & ((1<<i)-1)).bit_count())
                            out[mask^(1<<i)] += sign*b*c
                return tuple(a%p for a in out)+(0,)*n

            def dual(x): return (0,)*m+x[m:]
            for sigma in (1,-1):
                def mul(x,y):
                    return add(add(contract(y,x),scale(sigma,contract(x,y))),
                               add(scale(y[0],dual(x)),scale(sigma*x[0],dual(y))))
                def check(y,h):
                    nonlocal bases
                    def T(x): return mul(y,mul(y,x))
                    w0=contract(y,y)
                    v0=dual(y)
                    third=T(dual(h))
                    images=[]
                    for x in basis:
                        tx=T(x)
                        delta=sub(mul(y,tx),scale(sigma*y[0],tx))
                        alpha=(contract(x,y)[0]+sigma*contract(y,x)[0])%p
                        assert delta==add(scale(alpha,w0),scale(tx[0],v0))
                        z=sub(mul(y,mul(h,tx)),mul(h,mul(y,tx)))
                        r=T(z)
                        images.append(r)
                    rnk=rank(images,p)
                    assert rnk<=3
                    assert rank([w0,v0,third]+images,p)==rank([w0,v0,third],p)
                    bases += d
                    counts[rnk] += 1
                    return images
                for _ in range(16):
                    y=tuple(rng.randrange(p) for _ in range(d))
                    h=tuple(rng.randrange(p) for _ in range(d))
                    check(y,h)
                # Nonzero rank-two witness in every A_n, every sign.
                y=add(basis[1],basis[m]); h=basis[0]
                images=check(y,h)
                assert images[0]==scale(-sigma,basis[m])
                assert images[m]==scale(sigma,basis[0])
    print('PASS',sum(counts.values()),'operator pairs,',bases,'basis images, rank census',dict(sorted(counts.items())))

if __name__=='__main__':
    run()
