"""Exact rational witnesses for the large-width construction.

The entropy grid uses high-precision Decimal arithmetic (numerical diagnostic);
the block sums and the strict real-root sufficient criterion are exact.
"""
from decimal import Decimal as Dec, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction


def entropy_rate(n, i):
    t = Dec(i) / n
    return -Dec(n) * (t * t.ln() + (1 - t) * (1 - t).ln())


def rate_grid(n, q):
    assert n >= 3 and q >= 2
    degree = n * q - 1
    anchors = {}
    for i in range(1, n // 2 + 1):
        j = i * q - 1
        height = entropy_rate(n, i)
        anchors[j] = anchors[degree - j] = height
    if n % 2:
        height = Dec(n) * Dec(2).ln()
        anchors[degree // 2] = anchors[(degree + 1) // 2] = height
    pairs = sorted(anchors.items())
    (j0, v0), (j1, v1) = pairs[:2]
    endpoint = v0 - j0 * ((v1 - v0) / (j1 - j0) + Dec(1) / (n*q))
    anchors[0] = anchors[degree] = endpoint
    pairs = sorted(anchors.items())
    eps = Dec(1) / (16*n*q*q)
    v = [None] * (degree + 1)
    for (a, va), (b, vb) in zip(pairs, pairs[1:]):
        ell = b-a
        slope = (vb-va)/ell
        for t in range(ell+1):
            v[a+t] = va+slope*t+eps*t*(ell-t)
    return v


def block_sums(n, p):
    N = n*p-1
    sums = [0]*n
    c = 1
    for j in range(N+1):
        sums[j//p] += c
        if j != N:
            c = c*(N-j)//(j+1)
    assert sum(sums) == 1 << N
    assert sums == sums[::-1]
    return sums


def witness(n, p, q):
    v = rate_grid(n, q)
    b = block_sums(n, p)
    ln2 = Dec(2).ln()
    a = []
    for k in range(n):
        block = v[k*q:(k+1)*q]
        high = max(block)
        exps = [int((p*(x-high)/ln2).to_integral_value(rounding=ROUND_FLOOR))
                for x in block]
        # Uniform shift removes negative powers; the normalized weights are exact.
        w = [1 << (x-min(exps)) for x in exps]
        W = sum(w)
        a.extend(Fraction(b[k]*t, W) for t in w)
    assert all(x>0 for x in a)
    assert all(sum(a[k*q:(k+1)*q]) == b[k] for k in range(n))
    assert all(a[j]*a[j] > 4*a[j-1]*a[j+1] for j in range(1,len(a)-1))
    print("EXACT rational witness PASS", "n", n, "p", p, "q", q)


def main():
    with localcontext() as ctx:
        ctx.prec = 70
        count = 0
        for n in range(3, 26):
            for q in range(2, 13):
                v = rate_grid(n, q)
                gap = Dec(1)/(8*n*q*q)
                tol = Dec("1e-55")
                assert all(abs(v[j]-v[-1-j]) < tol for j in range(len(v)))
                assert all(2*v[j]-v[j-1]-v[j+1] >= gap-tol
                           for j in range(1,len(v)-1))
                for k in range(n):
                    i = min(k+1,n-k)
                    target = (Dec(n)*Dec(2).ln() if 2*i>n
                              else entropy_rate(n,i))
                    assert abs(max(v[k*q:(k+1)*q])-target) < tol
                count += 1
        print(count, "high-precision entropy-grid diagnostics PASS (not formal)")
        n,q=5,2
        A=n*q*q
        p=int((256*Dec(A)*Dec(16*A).ln()).to_integral_value(rounding=ROUND_CEILING))
        if p%q==0:
            p+=1
        witness(n,p,q)
        # Much smaller empirical widths; exact certificate independently verifies.
        witness(5,1025,2)
        witness(6,2305,3)

if __name__ == "__main__":
    main()
