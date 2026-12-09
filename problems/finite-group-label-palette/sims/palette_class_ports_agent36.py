"""Exact signed-class tests, standard library only.

Each virtual pair (u,v,m) contributes bits x,x^m at its endpoints.
A fixed pair keeps both contributions in the baseline.  The integer
DP stores total parity and red counts mod 4 at every requested pin.
No sampling of edge assignments is used within a tested class.
"""
from itertools import product
import random


def cut_min(n, edges):
    return min(sum(u != v and bool(mask >> u & 1) != bool(mask >> v & 1)
                   for u, v, _ in edges)
               for mask in range(1, 1 << (n - 1)))


def profiles(n, edges, fixed, pins):
    # Red parity at all vertices, red residue mod 4 at each pin.
    loc = {v: i for i, v in enumerate(pins)}
    states = {(0, (0,) * len(pins))}
    for i, (u, v, m) in enumerate(edges):
        options = [fixed[i]] if i in fixed else [0, 1]
        contrib = []
        for x in options:
            y = x ^ m
            q = [0] * len(pins)
            if u in loc:
                q[loc[u]] += x
            if v in loc:
                q[loc[v]] += y
            contrib.append(((x << u) ^ (y << v), tuple(z % 4 for z in q)))
        states = {(p ^ a, tuple((b+c) % 4 for b,c in zip(rs, ts)))
                  for p, rs in states for a, ts in contrib}
    return states


def degrees(n, edges):
    d = [0] * n
    for u,v,_ in edges:
        d[u] += 1
        d[v] += 1
    return d


def check_port(n, edges, fixed, pin):
    rest = [e for i,e in enumerate(edges) if i not in fixed]
    assert cut_min(n, rest) >= 3
    parity = sum(m for _,_,m in edges) % 2
    actual = profiles(n, edges, fixed, (pin,))
    required = {(p, (r,)) for p in range(1 << n) if p.bit_count()%2 == parity
                for r in range(4) if r%2 == (p >> pin & 1)}
    assert actual == required, (n, edges, fixed, pin, required - actual)
    return len(required)


def check_two_ports(n, edges, i, j, pin):
    assert edges[i][0] == edges[j][0] == pin
    rest = [e for k,e in enumerate(edges) if k not in (i,j)]
    assert cut_min(n, rest) >= 2
    d = degrees(n, edges)
    assert d[pin] >= 4 and d[pin]%2 == 0
    parity = sum(m for _,_,m in edges)%2
    count = 0
    for x in (0,1):
        actual = profiles(n, edges, {i:x, j:1-x}, (pin,))
        for p in range(1<<n):
            if p.bit_count()%2 != parity or (p>>pin&1) == (d[pin]//2)%2:
                continue
            for s in (-2,2):
                assert (p, (((d[pin]+s)//2)%4,)) in actual
                count += 1
    return count


def rand_class(rng, n):
    # Two Hamilton circuits (including two digons for n=2) give mincut >=4.
    E = []
    for _ in range(2):
        v = list(range(n)); rng.shuffle(v)
        E.extend((v[i],v[(i+1)%n],rng.randrange(2)) for i in range(n))
    # Additional loops may have either sign; every original degree stays even.
    for _ in range(rng.randrange(5)):
        u = rng.randrange(n); E.append((u,u,rng.randrange(2)))
    return E


def singleton_check():
    count=0
    for m in range(1,10):
        for P in range(m+1):
            signs = [0]*P+[1]*(m-P)
            e = [(0,0,s) for s in signs]
            for i in range(m):
                for bit in (0,1):
                    values = {r[0] for _,r in profiles(1,e,{i:bit},(0,))}
                    if P == 0:
                        assert values == {m%4}
                    elif P >= 2:
                        assert values == {(m-P)%4,(m-P+2)%4}
                    elif signs[i] == 0:
                        assert values == {(m-1+2*bit)%4}
                    else:
                        assert values == {(m-1)%4,(m+1)%4}
                    count += 1
    return count


def main():
    rng=random.Random(361207)
    total=two=0
    for n in range(2,8):
        for _ in range(60):
            E=rand_class(rng,n)
            pin=rng.randrange(n)
            fixed={i:rng.randrange(2) for i,(u,v,m) in enumerate(E) if u==v and rng.randrange(2)}
            i=rng.randrange(2*n); fixed[i]=rng.randrange(2)
            total+=check_port(n,E,fixed,pin)
            pairs=[(u,v,m) if u==pin else (v,u,m) if v==pin else (u,v,m) for u,v,m in E]
            inc=[i for i,(u,v,m) in enumerate(pairs) if u==pin and v!=pin]
            i,j=rng.sample(inc,2)
            two+=check_two_ports(n,pairs,i,j,pin)
    print('360 signed classes, one-port exact requested profiles:',total)
    print('360 signed classes, two opposite ports requested profiles:',two)
    print('singleton exact one-fixed-pair cases:',singleton_check())


if __name__ == '__main__':
    main()
