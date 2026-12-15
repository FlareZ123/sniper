#!/usr/bin/env python3
"""Constructive binary Gram checker for the compressed odd-root lemma.
Matrix representation: columns are bit-packed vectors, low bit first.
No external dependencies. This verifies finite instances, not the proof.
"""
from itertools import product
import argparse
import random


def dot(x, y): return (x & y).bit_count() & 1

def mv(A, x):
    out = 0
    while x:
        k = (x & -x).bit_length() - 1
        out ^= A[k]
        x &= x - 1
    return out

def mm(A, B): return [mv(A, b) for b in B]

def tr(A, m): return [sum(((v >> i) & 1) << j for j, v in enumerate(A)) for i in range(m)]

def gram(A, B): return [sum(dot(a, b) << i for i, a in enumerate(A)) for b in B]

def add(A, B): return [a ^ b for a, b in zip(A, B)]

def ident(n): return [1 << i for i in range(n)]

def elim(A):
    piv = {}
    ker = []
    for i, v in enumerate(A):
        x = 1 << i
        while v:
            j = v.bit_length() - 1
            if j not in piv:
                piv[j] = (v, x)
                break
            w, y = piv[j]
            v ^= w; x ^= y
        if not v: ker.append(x)
    return piv, ker

def rank(A): return len(elim(A)[0])

def ker(A): return elim(A)[1]

def solve(A, b):
    piv, _ = elim(A)
    x = 0
    while b:
        j = b.bit_length() - 1
        if j not in piv: raise ValueError('not in image')
        w, y = piv[j]
        b ^= w; x ^= y
    return x

def inv(A):
    assert rank(A) == len(A)
    return [solve(A, e) for e in ident(len(A))]

def extend(B, candidates):
    out = list(B)
    for v in candidates:
        if rank(out + [v]) > len(out): out.append(v)
    return out

def basis(A): return extend([], A)

def intersection(A, B):
    A, B = basis(A), basis(B)
    return basis([mv(A, x & ((1 << len(A)) - 1)) for x in ker(A + B)])

def stack(A, B, m): return [a | (b << m) for a, b in zip(A, B)]

def pair(G, x, y): return dot(x, mv(G, y))

def diag(G): return sum(((v >> i) & 1) << i for i, v in enumerate(G))

def diagonal_completion(J):
    n = len(J)
    if n == 0: return []
    for d in range(1, 1 << n):
        K = [c ^ (((d >> i) & 1) << i) for i, c in enumerate(J)]
        if rank(K) == n: return K
    raise AssertionError('no nonalternating completion')

def orthogonal_split(G, B):
    """B spans a nonsingular subspace. Return norm-one lines and hyperbolic pairs."""
    lines, pairs = [], []
    B = list(B)
    while B:
        u = next((x for x in B if pair(G, x, x)), None)
        if u is not None:
            lines.append(u)
            B = basis([x ^ (u if pair(G, u, x) else 0) for x in B])
        else:
            u = B[0]
            v = next(x for x in B if pair(G, u, x))
            pairs.append((u, v))
            B = basis([x ^ (u if pair(G, v, x) else 0) ^ (v if pair(G, u, x) else 0) for x in B])
    return lines, pairs

def gram_factor(G, t):
    """Factor a symmetric form into t standard rows, preserving its radical as kernel."""
    n = len(G)
    rad = ker(G)
    nonrad = extend(rad, ident(n))[len(rad):]
    lines, pairs = orthogonal_split(G, nonrad)
    if lines:
        for u, v in pairs:
            e = lines.pop()
            lines += [e ^ u, e ^ v, e ^ u ^ v]
        src = lines + rad
        dst = ident(len(lines)) + [0] * len(rad)
    elif pairs:
        g = 2 * len(pairs)
        assert g + 1 <= t
        even = [(1 << i) | (1 << g) for i in range(g)]
        ln, hp = orthogonal_split(ident(g + 1), even)
        assert not ln and len(hp) == len(pairs)
        src = [x for p in pairs for x in p] + rad
        dst = [x for p in hp for x in p] + [0] * len(rad)
    else:
        src, dst = rad, [0] * len(rad)
    assert all(v < 1 << t for v in dst)
    B = mm(dst, inv(src))
    assert gram(B, B) == G and rank(B) == rank(G)
    return B

def cancel_form(C, N, H, r, a, b):
    """Find inverse active-root form J with rank(H+C^T J N)<=2t-a-b-r."""
    t = len(C)
    I = intersection(C, N)
    Cb = extend(I, C)
    Nb = extend(I, N)
    W = Cb[len(I):] + I + Nb[len(I):]
    assert len(W) == r and rank(W) == r
    Jb = [0] * r
    ic = range(len(Cb))
    jn = range(len(Cb)-len(I), r)
    common = set(range(len(Cb)-len(I), len(Cb)))
    for i in ic:
        x = solve(C, W[i])
        for j in jn:
            if i in common and j in common: continue
            y = solve(N, W[j])
            if dot(x, mv(H, y)):
                Jb[j] |= 1 << i; Jb[i] |= 1 << j
    Jb = diagonal_completion(Jb)
    Wi = inv(W)
    J = mm(tr(Wi, r), mm(Jb, Wi))
    D = add(H, mm(tr(C, r), mm(J, N)))
    assert rank(D) <= min(t-a, t-b, 2*t-a-b-r)
    return J, D

def coordinate_map(K, count, t):
    """Map first count kernel basis vectors independently, extend arbitrarily."""
    assert count <= len(K)
    Q = extend(K, ident(t))
    mask = (1 << count) - 1
    return [x & mask for x in inv(Q)]

def construct(t, C0, N0, H, M0):
    # Compress root coordinate space by the common incident kernel.
    Ct, Nt, Mt = tr(C0, t), tr(N0, t), tr(M0, t)
    Kall = ker(stack(stack(Ct, Nt, t), Mt, 2*t))
    E = extend(Kall, ident(t))[len(Kall):]
    R = len(E)
    C, N, P = gram(E, C0), gram(E, N0), gram(M0, E)
    Z = ker(stack(tr(C, R), tr(N, R), t))
    A = extend(Z, ident(R))[len(Z):]
    z, r = len(Z), len(A)
    order = A + Z
    E = mm(E, order)
    C, N, P = gram(E, C0), gram(E, N0), gram(M0, E)
    assert rank(P[r:]) == z
    a = len(ker(stack(C, tr(H, t), R)))
    b = len(ker(stack(N, H, R)))
    h = min(z, a, b)
    J, D = cancel_form(C, N, H, r, a, b)
    G = inv(J) + [0] * h + [1 << i for i in range(r+h, R)]
    # Embed the compressed root with prescribed cross-product to a balanced frame V.
    Tmap = ident(t)
    Egram = add(G, gram(P, P))
    if rank(Egram) == t and not diag(Egram):
        assert t >= 2 and R == t and any(P)
        i = next(i for i, v in enumerate(P) if v)
        p = P[i]
        target = 3 if ((G[i] >> i) & 1) else 1
        Tmap = mm(extend([target], ident(t)), inv(extend([p], ident(t))))
        P = mm(Tmap, P)
        Egram = add(G, gram(P, P))
        assert diag(Egram)
    assert not intersection(ker(Egram), ker(P))
    B = gram_factor(Egram, t)
    U = stack(P, B, t)
    V = tr(inv(Tmap), t)
    assert rank(U) == R and gram(U, U) == G
    # Nondegenerate root part supplies prescribed edge products; radical gives free columns.
    Uact = U[:r]
    R0 = U[r:r+h]
    X = mm(Uact, mm(J, C))
    Y = mm(Uact, mm(J, N))
    E0 = extend(R0, ker(tr(U, 2*t)))[h:]
    assert len(E0) == 2*t-R-h
    dual = mm(E0, inv(gram(E0, E0)))
    q = rank(D)
    X0 = tr(basis(D), t)
    Y0 = [solve(basis(D), v) for v in D]
    Kx = ker(stack(C, tr(D, t), R))
    Ky = ker(stack(N, D, R))
    assert len(Kx) == a and len(Ky) == b
    px, py = a-h, b-h
    assert q+px+py <= len(E0)
    Xmap = stack(X0, coordinate_map(Kx, px, t), q)
    Ymap = stack(Y0, [v << px for v in coordinate_map(Ky, py, t)], q)
    X = add(X, mm(E0, Xmap))
    Y = add(Y, mm(dual, Ymap))
    X = add(X, mm(R0, coordinate_map(ker(X), len(ker(X)), t)))
    Y = add(Y, mm(R0, coordinate_map(ker(Y), len(ker(Y)), t)))
    root_basis = E + Kall
    U = mm(U + [0] * len(Kall), inv(root_basis))
    assert rank(X) == rank(Y) == rank(V) == t
    assert rank(U) == R
    assert gram(U, X) == C0 and gram(U, Y) == N0
    assert gram(X, Y) == H and gram(U, V) == M0
    return U, X, Y, V, h

def expand_odd_path(t, X, Y, labels):
    """Labels oriented from even to odd positions; their sum equals X^T Y."""
    n = len(labels)
    assert n % 2 == 1
    assert gram(X, Y) == __import__('functools').reduce(add, labels)
    if n == 1: return [X, Y]
    K = ker(tr(Y, 2*t))
    I = intersection(X, K)
    A, B = extend(I, X)[len(I):], extend(I, K)[len(I):]
    W = [a ^ b for a, b in zip(A, B)] + extend(basis(X + K), ident(2*t))[rank(X+K):]
    W = mm(W, inv(gram(Y, W)))
    T = X + W
    Tdual = tr(inv(T), 2*t)
    frames = [X]
    S = [0] * t
    for i in range(0, n-1, 2):
        Bmat = stack(add(labels[i], S), ident(t), t)
        frames.append(mm(Tdual, Bmat))
        S = add(S, add(labels[i], labels[i+1]))
        Amat = stack(ident(t), tr(S, t), t)
        frames.append(mm(T, Amat))
    frames.append(Y)
    for i, L in enumerate(labels):
        a, b = frames[i:i+2]
        assert (gram(a,b) if i%2 == 0 else gram(b,a)) == L
    assert all(rank(f) == t for f in frames)
    return frames

def run(full):
    rng = random.Random(3800612)
    count = 0; alt_repairs = 0; radical = 0
    for t in (1, 2):
        matrices = list(product(range(1 << t), repeat=t))
        tuples = product(matrices, repeat=4) if full or t==1 else (tuple(rng.choice(matrices) for _ in range(4)) for i in range(1500))
        for C,N,H,M in tuples:
            _,_,_,_,h = construct(t,list(C),list(N),list(H),list(M))
            count += 1; radical += bool(h)
    path_count = 0
    for t in range(2, 9):
        for _ in range(160):
            def mat():
                # Variable-rank products include many singular and zero blocks.
                r = rng.randrange(t+1)
                return mm([rng.randrange(1<<t) for i in range(r)], [rng.randrange(1<<r) for i in range(t)])
            labels = [mat() for i in range(rng.choice((1,3,5,7)))]
            H = __import__('functools').reduce(add, labels)
            U,X,Y,V,h = construct(t,mat(),mat(),H,mat())
            expand_odd_path(t,X,Y,labels)
            path_count += 1; radical += bool(h)
    print(f'PASS: {count} triangle labelings; {path_count} literal odd paths; {radical} positive-radical cases')

if __name__ == '__main__':
    p=argparse.ArgumentParser(); p.add_argument('--full',action='store_true'); run(p.parse_args().full)
