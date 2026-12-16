"""Exact small-case replay of Newton-module central commutator constructions.

No numerical floating-point or third-party dependencies. This is diagnostic
only; the gap determinant, classification and exponent proof are analytic.
"""
from math import comb
from collections import defaultdict


def w(p, k):
    z = 1
    while k % p == 0:
        k //= p
        z *= p
    return z


def minimal(p, L):
    parts = []
    k = 1
    while L > 0:
        parts.append(L)
        L -= w(p, k)
        k += 1
    return tuple(parts)


def valid(p, parts):
    return all(a-b <= w(p, k) for k, (a, b) in
               enumerate(zip(parts, parts[1:] + (0,)), 1))


def partitions(n, cap=None):
    if n == 0:
        yield ()
    else:
        for a in range(min(n, n if cap is None else cap), 0, -1):
            for tail in partitions(n-a, a):
                yield (a,) + tail


def ident(n):
    return tuple({i: 1} for i in range(n))


def compose(A, B, p):
    out = []
    for col in B:
        acc = defaultdict(int)
        for i, x in col.items():
            for j, y in A[i].items():
                acc[j] += x*y
        out.append({j: x % p for j, x in acc.items() if x % p})
    return tuple(out)


def power(A, k, p):
    B = ident(len(A))
    while k:
        if k & 1:
            B = compose(A, B, p)
        k //= 2
        if k:
            A = compose(A, A, p)
    return B


def matrices(p, parts):
    assert parts and valid(p, parts)
    basis = [(b, a) for b, ell in enumerate(parts) for a in range(ell)]
    pos = {e:i for i,e in enumerate(basis)}
    G, H, C = [], [], []
    for b,a in basis:
        cols = [defaultdict(int) for _ in range(3)]
        def add(col, j, d, x):
            i = pos.get((j,d))
            if i is not None:
                col[i] += x
        # G: x P_b = P_(b+1) + q^b P_b
        add(cols[0], b+1, a, 1)
        # H: P_b(qx) = q^b P_b + (q^(2b-1)-q^(b-1))P_(b-1)
        for d in range(parts[b]-a):
            z = comb(b,d) if d <= b else 0
            add(cols[0], b, a+d, z)
            add(cols[1], b, a+d, z)
        if b:
            for d in range(max(0,parts[b-1]-a)):
                z = ((comb(2*b-1,d) if d <= 2*b-1 else 0)
                     - (comb(b-1,d) if d <= b-1 else 0))
                add(cols[1], b-1, a+d, z)
        add(cols[2], b, a, 1)
        add(cols[2], b, a+1, 1)
        for acc, M in zip(cols, (G,H,C)):
            M.append({i:x%p for i,x in acc.items() if x%p})
    return tuple(G),tuple(H),tuple(C)


def check(p, parts, exponent=None):
    G,H,C = matrices(p, parts)
    n = sum(parts)
    I = ident(n)
    assert compose(H,G,p) == compose(C,compose(G,H,p),p)
    assert compose(C,G,p) == compose(G,C,p)
    assert compose(C,H,p) == compose(H,C,p)
    q = 1
    while q < parts[0]: q *= p
    assert power(C,q,p) == I
    assert q == 1 or power(C,q//p,p) != I
    assert power(H,q,p) == I
    bound = 1
    while bound < n: bound *= p
    assert power(G,bound,p) == I
    if exponent is not None:
        assert power(G,exponent,p) == I
        assert power(H,exponent,p) == I


def main():
    checked = 0
    for p in (2,3,5,7):
        mins = {}
        for n in range(1,23):
            for part in partitions(n):
                if valid(p,part):
                    check(p,part)
                    checked += 1
                    mins.setdefault(part[0],n)
        for L,n in mins.items():
            assert n == sum(minimal(p,L))
    print('valid partitions and exact operator triples:',checked)
    sharp = 0
    for p in (2,3,5,7,11):
        for L in range(1,26):
            parts=minimal(p,L)
            q=1
            while q < L:q*=p
            check(p,parts,q)
            sharp += 1
    print('minimal profiles and controlled generator orders:',sharp)
    for p in (2,3,5,7):
        vals=[]
        a=1
        while p**(a-1)+1 <= 25:
            L=p**(a-1)+1
            part=minimal(p,L)
            check(p,part,p**a)
            vals.append((a,sum(part)))
            a+=1
        print('Heisenberg',p,vals)

if __name__ == '__main__':
    main()
