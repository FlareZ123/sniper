#!/usr/bin/env python3
"""Exact finite diagnostics for the analytic A19 one-excess theorem."""
import argparse
from collections import Counter

def rank2(rows):
    basis = {}
    for x in rows:
        while x:
            k = x.bit_length() - 1
            if k in basis:
                x ^= basis[k]
            else:
                basis[k] = x
                break
    return len(basis)

def solve2(rows, rhs):
    basis = {}
    for i, x in enumerate(rows):
        v = (rhs >> i) & 1
        while x:
            k = x.bit_length() - 1
            if k in basis:
                a, b = basis[k]
                x ^= a
                v ^= b
            else:
                basis[k] = (x, v)
                break
        else:
            if v:
                return None
    sol = 0
    for k in sorted(basis):
        x, v = basis[k]
        if ((x & sol).bit_count() & 1) ^ v:
            sol |= 1 << k
    return sol

def gram_data(word, uvw):
    n = len(uvw)
    pos = [[] for _ in range(n)]
    for j, i in enumerate(word):
        pos[i].append(j)
    L = []
    for i, (a, b, c) in enumerate(pos):
        u, v, w = uvw[i]
        L.append(sum(1 << k for k in range(a+1, b)) |
                 (u << a) | (v << b) | (1 << c))
        L.append(sum(1 << k for k in range(b+1, c)) |
                 (1 << a) | (v << b) | (w << c))
    E = [e for a, b, c in pos for e in [(1 << a)|(1 << b), (1 << b)|(1 << c)]]
    H = [sum(((row & e).bit_count() & 1) << j for j, e in enumerate(E)) for row in L]
    assert all(((H[i] >> j) ^ (H[j] >> i)) & 1 == 0
               for i in range(2*n) for j in range(2*n))
    B = [sum(((row >> a) & 1) << i for i, row in enumerate(L)) for a, b, c in pos]
    return L, H, B

def reconstruct(H, B):
    C = [solve2(H, b) for b in B]
    assert None not in C
    return [sum(((b & c).bit_count() & 1) << j for j, c in enumerate(C)) for b in B]

def istrans(out, mask):
    return len({(out[i] & mask).bit_count() for i in range(len(out))
                if (mask >> i) & 1}) == mask.bit_count()

def fvs_le1(mat):
    n = len(mat)
    assert all(((mat[i] >> j) ^ (mat[j] >> i)) & 1 == 0
               for i in range(n) for j in range(n))
    out = [sum(1 << j for j in range(n) if i != j and
               (((mat[i] >> j) & 1) == (i > j))) for i in range(n)]
    return any(istrans(out, ((1 << n)-1) ^ (1 << i)) for i in range(n))

def state_walks(n, j, f):
    # Independent first-event p_i, except p_j=f (j=-1: all independent).
    p = [1 << i if i != j else f for i in range(n)]
    q, u, v, w, cnt = ([0]*n for _ in range(5))
    word = []
    def visit(s, k):
        if len(word) == 3*n:
            assert s == 0
            yield tuple(word), tuple(zip(u,v,w))
            return
        if k < n:
            i = k
            cnt[i] = 1
            word.append(i)
            for ui in (0,1):
                u[i] = ui
                q[i] = s ^ (p[i] if ui else 0)
                yield from visit(s ^ p[i], k+1)
            word.pop()
            cnt[i] = 0
        for i in range(k):
            if cnt[i] == 1:
                if s != p[i] and s != q[i]:
                    continue
                cnt[i] = 2
                word.append(i)
                for vi in (0,1):
                    if s != (q[i] if vi else p[i]):
                        continue
                    v[i] = vi
                    yield from visit(s ^ p[i] ^ q[i], k)
                word.pop()
                cnt[i] = 1
            elif cnt[i] == 2:
                if s != p[i] and s != p[i]^q[i]:
                    continue
                cnt[i] = 3
                word.append(i)
                for wi in (0,1):
                    if s != (p[i] if wi else p[i]^q[i]):
                        continue
                    w[i] = wi
                    yield from visit(s ^ q[i], k)
                word.pop()
                cnt[i] = 2
    yield from visit(0,0)

def verify(n):
    ind = Counter()
    for word, uvw in state_walks(n,-1,0):
        L,H,B = gram_data(word,uvw)
        d,r = rank2(L),rank2(H)
        assert d == n
        if d+(d-r) > n+1:
            continue
        ind[(r,d-r)] += 1
        if r == n:
            assert all(word[3*i:3*i+3] == (i,i,i) for i in range(n))
        else:
            local = [rank2([(H[2*i+k] >> (2*i)) & 3 for k in range(2)])
                     for i in range(n)]
            assert local.count(0) == 1 and local.count(1) == n-1
            j = local.index(0)
            assert [i for i in word if i != j] == [i for i in range(n) if i != j for _ in range(3)]
    visits, retained = 0,0
    for j in range(n):
        for f in range(1 << j):
            for word,uvw in state_walks(n,j,f):
                visits += 1
                L,H,B = gram_data(word,uvw)
                if rank2(H) != n+1 or rank2(L) != n+1:
                    continue
                retained += 1
                assert f.bit_count() <= 1
                assert fvs_le1(reconstruct(H,B)), (n,j,f,word,uvw)
    return dict(ind),visits,retained

if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--max-n", type=int, default=5)
    args = ap.parse_args()
    for n in range(1,args.max_n+1):
        print(n,verify(n),flush=True)
