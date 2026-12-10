from collections import defaultdict

def qadd(a, b): return (a[0] + b[0], a[1] + b[1])
def qneg(a): return (-a[0], -a[1])
def qmul(a, b):
    return (a[0]*b[0] - a[1]*b[1],
            a[0]*b[1] + a[1]*b[0] - 4*a[1]*b[1])

Z, O, T = (0, 0), (1, 0), (0, 1)
T2 = qmul(T, T)

def p_add(p, q):
    out = defaultdict(lambda: Z)
    for m, c in p.items(): out[m] = qadd(out[m], c)
    for m, c in q.items(): out[m] = qadd(out[m], c)
    return {m: c for m, c in out.items() if c != Z}
def p_neg(p): return {m: qneg(c) for m, c in p.items() if c != Z}
def p_sub(p, q): return p_add(p, p_neg(q))
def p_scale(c, p):
    return {m: qmul(c, v) for m, v in p.items() if qmul(c, v) != Z}
def p_mul(p, q):
    out = defaultdict(lambda: Z)
    for m, a in p.items():
        for n, b in q.items():
            if m & n == 0: out[m | n] = qadd(out[m | n], qmul(a, b))
    return {m: c for m, c in out.items() if c != Z}
def var(i): return {1 << i: O}
def p_sum(*ps):
    out = {}
    for p in ps: out = p_add(out, p)
    return out
def ratio(i): return O if i < 3 else T2 if i < 6 else T
def degree(mask): return mask.bit_count()

def make_partition(deleted):
    A, B, C = [0, 1, 2], [3, 4, 5], [6, 7, 8, 9, 10]
    if deleted in A:
        ar = [j for j in A if j != deleted]
        x, w = ar
        y, pair1, z, pair2 = B[0], B[1:], C[:3], C[3:]
    elif deleted in B:
        br = [j for j in B if j != deleted]
        x, pair1, y, w, z, pair2 = A[0], A[1:], br[0], br[1], C[:3], C[3:]
    else:
        cr = [j for j in C if j != deleted]
        x, pair1, y, pair2, z, w = A[0], A[1:], B[0], B[1:], cr[:3], cr[3]
    return x, y, z, w, pair1, pair2

assert qadd(qadd(T2, qmul((4, 0), T)), O) == Z
assert T != Z and T2 != Z

for deleted in range(11):
    x, y, zs, w, pair1, pair2 = make_partition(deleted)
    chosen = [x, y, *zs, w, *pair1, *pair2]
    assert len(set(chosen)) == 10
    assert set(chosen) == set(range(11)) - {deleted}
    assert ratio(pair1[0]) == ratio(pair1[1])
    assert ratio(pair2[0]) == ratio(pair2[1])
    xv, yv = var(x), var(y)
    zv = p_sum(*(var(j) for j in zs))
    U = p_sum(xv, yv, zv)
    V = p_sum(xv, p_scale(T2, yv), p_scale(T, zv))
    one_plus_t = qadd(O, T)
    t_one_plus_t = qmul(T, one_plus_t)
    F = p_mul(zv, p_sum(p_scale(one_plus_t, xv), p_scale(t_one_plus_t, yv), p_scale(qneg(T), zv)))
    P = p_sum(p_scale((1, 2), p_sub(xv, yv)), p_scale(qneg(T), zv))
    Q = p_sum(p_scale((-7, -2), xv), p_scale((1, 2), yv), p_neg(zv))
    G = p_sub(F, p_mul(var(w), p_sum(P, p_scale(ratio(w), Q))))
    d1 = p_sub(var(pair1[0]), var(pair1[1]))
    d2 = p_sub(var(pair2[0]), var(pair2[1]))
    H = p_mul(p_mul(G, d1), d2)
    u = p_sum(*(var(j) for j in range(11) if j != deleted))
    v = p_sum(*(p_scale(ratio(j), var(j)) for j in range(11) if j != deleted))
    product = p_mul(p_mul(u, v), H)
    witness_mask = (1 << zs[0]) | (1 << zs[1]) | (1 << pair1[0]) | (1 << pair2[0])
    assert product == {}, (deleted, product)
    assert H and all(not ((mask >> deleted) & 1) for mask in H)
    assert all(degree(mask) == 4 for mask in H)
    assert H.get(witness_mask) == (0, -2), (deleted, H.get(witness_mask))
    assert all(u.get(1 << j) == O for j in range(11) if j != deleted)
    assert all(v.get(1 << j) == ratio(j) != Z for j in range(11) if j != deleted)
    print(f"delete {deleted}: exact annihilation, degree 4, avoids deleted coordinate, coefficient {H[witness_mask]}")
print("PASS: all 11 coordinate deletions checked over Z[t]/(t^2+4t+1), no sampling")
