#!/usr/bin/env python3
"""Independent small exact checks for displacement/shear and product blocks."""
from itertools import combinations

def apply(cols, x):
    y = 0
    while x:
        low = x & -x
        y ^= cols[low.bit_length()-1]
        x ^= low
    return y

def bases(d, pref=(), span=(0,)):
    if len(pref) == d:
        yield pref
        return
    for v in range(1,1<<d):
        if v not in span:
            yield from bases(d,pref+(v,),span+tuple(z^v for z in span))

def parity(x):
    return x.bit_count() & 1

def extract(cols,w):
    aw = apply(cols,w)
    h = next(h for h in range(1,1<<len(cols))
             if parity(h&w) == parity(h&aw) == 1)
    lam = sum(parity(h&(col^(1<<i)))<<i for i,col in enumerate(cols))
    assert parity(lam&w) == 0
    return lam

def mul(a,b,k,poly):
    s = 0
    while b:
        if b&1: s ^= a
        a <<= 1
        if a>>k: a ^= poly
        b >>= 1
    return s

def main():
    nmat = checks = 0
    for d in range(1,5):
        for A in bases(d):
            nmat += 1
            f = extract(A,1)
            for x in range(1<<d):
                dx = apply(A,x)^x
                if dx in (0,1):
                    assert parity(f&x) == int(dx == 1)
                    checks += 1
    assert (nmat,checks) == (20335,59634)
    cuts = mchecks = 0
    for n in range(1,4):
        edges = list(combinations(range(1,n+1),2))
        As = list(bases(n+1))
        fs = [extract(A,1) for A in As]
        for mask in range(1,1<<len(edges)):
            E = [e for i,e in enumerate(edges) if mask>>i&1]
            mc = max(sum(((b>>i)^(b>>j))&1 for i,j in E) for b in range(1<<(n+1)))
            best = 0
            for A,f in zip(As,fs):
                score = sum(apply(A,x) == x^1 for i,j in E
                            for x in ((1<<i)^(1<<j),(1<<i)^(1<<j)^1))
                C = sum(((f>>i)^(f>>j))&1 for i,j in E)
                assert score <= 2*C
                best = max(best,score)
                mchecks += 1
            assert best == 2*mc
            cuts += 1
    assert (cuts,mchecks) == (8,141288)
    field_checks = 0
    for k,poly in [(1,0b11),(2,0b111),(3,0b1011),(4,0b10011)]:
        q = 1<<k
        block = [a|(b<<k)|(mul(a,b,k,poly)<<(2*k)) for a in range(q) for b in range(q)]
        assert len(set(block)) == q*q
        all_p = {p^(t<<(2*k)) for p in block for t in range(q)}
        assert len(all_p) == q**3
        for h in range(1,q**3):
            assert abs(sum(1-2*parity(h&p) for p in block)) <= q
            field_checks += 1
    assert field_checks == 4676
    print(nmat,checks,cuts,mchecks,field_checks)

if __name__ == "__main__":
    main()
