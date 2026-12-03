"""Integer certificate for ||(DT_h)^12||_infinity < (11/20)^12.
Requires Python 3 and NumPy. No floating-point arithmetic is used.
The mathematical justification is in levine-exponential-rate-agent7.md.
"""
from bisect import bisect_left, bisect_right
from fractions import Fraction as F
import numpy as np

N, M, S = 262144, 1024, 100000
D = N * 10**12
AD = 2 * N * D
assert N % M == 0 and D % N == 0 and M * S % 2 == 0


def clipped_sums(a):
    """Integer trapezoids of (a/D - j/N)_+, scale AD."""
    p, w = [0] * (N + 2), [0] * (N + 2)
    for i, ai in enumerate(a):
        wi = 1 if i == 0 or i == N else 2
        p[i + 1], w[i + 1] = p[i] + wi * ai, w[i] + wi
    k, out = N + 1, []
    for j in range(N + 1):
        x = j * (D // N)
        while k > 0 and a[k - 1] <= x:
            k -= 1
        out.append(p[k] - x * w[k])
    return out


def iterate(lo, hi):
    a, b = clipped_sums(lo), clipped_sums(hi)
    # The input iterate is convex nonincreasing and 4-Lipschitz.
    # Trapezoidal error <= 2/N^2, hence <= 4D/N in scale AD.
    err = 4 * D // N
    al, au = a[0] - err, b[0]
    # This proves the next iterate is also 4-Lipschitz.
    assert 4 * al >= AD and al <= au
    l = [max(0, (v - err) * D // au) for v in a]
    u = [min(D, (v * D + al - 1) // al) for v in b]
    l[0] = u[0] = D
    l[-1] = u[-1] = 0
    assert all(l[i] >= l[i + 1] and u[i] >= u[i + 1] for i in range(N))
    assert all(0 <= x <= y <= D for x, y in zip(l, u))
    return l, u, al, au


lo = hi = [D - i * (D // N) for i in range(N + 1)]  # h_1
for m in range(1, 13):
    l, u, al, au = iterate(lo, hi)  # area of h_m, grid of h_(m+1)
    if m == 11:
        stride_upper = au  # h_12 has stride kappa_11
    if m == 12:
        # Prop. 4.12: kappa_m - 1 + kappa_m/kappa_(m-1) < kappa < kappa_m.
        kl = F(al, AD) - 1 + F(al, stride_upper)
        ku = F(au, AD)
        break  # keep lo,hi for h_12
    lo, hi = l, u
kn, kU, kd = 27885, 27889, 100000
assert kl > F(kn, kd) and ku < F(kU, kd)
print("kappa interval:", F(kn, kd), F(kU, kd), flush=True)
# h_12((kappa_11/kappa)*x) <= h(x) <= h_12(x), extending by zero.
an, ad = stride_upper * kd, AD * kn
LH = [lo[j] if (j := (an * i + ad - 1) // ad) <= N else 0 for i in range(N + 1)]
UH = hi
LH[0] = UH[0] = D
LH[-1] = UH[-1] = 0
assert all(0 <= x <= y <= D for x, y in zip(LH, UH))
assert all(LH[i] >= LH[i + 1] and UH[i] >= UH[i + 1] for i in range(N))
negL, negU = [-x for x in LH], [-x for x in UH]
hls, hus, qls, qus = [], [], [], []
for i in range(M + 1):
    ind, x = i * (N // M), i * (D // M)
    hls.append(LH[ind]); hus.append(UH[ind])
    if i == 0:
        qls.append(D); qus.append(D)
    elif i == M:
        qls.append(0); qus.append(0)
    else:
        qls.append((bisect_right(negL, -x) - 1) * (D // N))
        qus.append(bisect_left(negU, -x) * (D // N))
assert all(0 <= x <= y <= D for x, y in zip(qls, qus))

# Piecewise constant approximation P to A=(DT_h)^2. Kernel entries C/S.
C = np.empty((M, M), dtype=np.int64)
E = 0
lowden, upden, mult = D * D * kn * kn, D * D * kU * kU, kd * kd * S
for i in range(M):
    a0, a1 = hls[i + 1], hus[i]
    z0, z1 = qls[i + 1], qus[i]
    x0, x1 = i * (D // M), (i + 1) * (D // M)
    rsum = 0
    for j in range(M):
        y0, y1 = hls[j + 1], hus[j]
        lower = min(z0, y0) * D - a1 * y1 - x1 * z1
        upper = min(z1, y1) * D - a0 * y0 - x0 * z0
        l = lower * mult // (upden if lower >= 0 else lowden)
        u = -((-upper * mult) // (lowden if upper >= 0 else upden))
        assert l <= u
        mid = (l + u) // 2
        assert abs(mid) < 2**31
        C[i, j] = mid
        rsum += max(mid - l, u - mid)
    E = max(E, rsum)
den = M * S
cmax = int(np.max(abs(C)))
assert M * cmax < 2**63
p = int(np.max(np.sum(abs(C), axis=1)))
P, e = F(p, den), F(E, den)
print("P, E, denominator:", p, E, den, flush=True)

# Round the kernel of each power of P to scale S. Bound all errors in Q.
# np.int64 matrix products and reductions are exact by the overflow guards.
ps, B = [F(1), P], [F(1), P + e]
Q, err = C.copy(), F(0)
for k in range(2, 7):
    qmax = int(np.max(abs(Q)))
    assert M * M * cmax * qmax + den < 2**63
    V = Q @ C
    Q = (V + den // 2) // den
    q = int(np.max(np.sum(abs(Q), axis=1)))
    err = err * P + F(1, 2 * S)
    pk = F(q, den) + err
    if k == 2:
        pk = min(pk, F(int(np.max(np.sum(abs(V), axis=1))), den**2))
    ps.append(pk)
    # Expand (P + (A-P))^k by the position of its first error factor.
    bk = pk + e * sum(ps[j] * B[k - 1 - j] for j in range(k))
    B.append(bk)
    print("k, rounded row sum, norm bound:", k, q, bk, flush=True)
assert B[6] < F(11, 20)**12
print("PASS: ||(DT_h)^12||_inf < (11/20)^12", flush=True)
