#!/usr/bin/env python3
"""Exact arithmetic diagnostics for additive-hole shadow criterion.
Checks every deficient aggregate digit profile at displayed p,h,
including unrealizable profiles. The unbounded proof is analytic.
"""
def digits(b, p, h):
    ds = []
    for _ in range(h):
        ds.append(b % p)
        b //= p
    assert b == 0
    return ds

def bounded_compositions(total, n):
    if n == 0:
        yield ()
    else:
        for a in range(total + 1):
            for tail in bounded_compositions(total-a, n-1):
                yield (a,) + tail

def shadow(p, A):
    h = len(A)
    q = p**h
    bad = [j for j in range(h) if A[j] < p-1]
    if not bad:
        return [p-1]*h
    assert len(bad) == 1
    j = bad[0]
    d = p-1-A[j]
    z = [p-1]*h
    z[j] -= d
    if d <= p-2:
        z[(j-1) % h] += p*d
    else:
        assert A[j] == 0
        B = [A[i] - p*(p-1) if i != j else 0 for i in range(h)]
        assert sum(B) >= p-1 and all(0 <= b < p for b in B)
        order = [(j+t) % h for t in range(1, h)]
        cin = 0
        for i in order:
            if cin == p-1 or (cin == p-2 and B[i] > 0) or B[i] == p-1:
                cout = p-1
            else:
                cout = p-2
            z[i] = p-1+p*cout-cin
            cin = cout
        assert cin == p-1
    assert all(0 <= z[i] <= A[i] for i in range(h))
    s = sum(z[i]*p**i for i in range(h))
    assert s > 0 and s % (q-1) == 0
    return z

def check(p, h):
    q = p**h
    cap = p*(p-1)
    count = 0
    # By cyclic digit symmetry one deficient position (index 0) suffices.
    for b in range(p-1, q, p-1):
        B = digits(b, p, h)
        for Sj in range((p-1)**2+B[0]+1, cap+1):
            for rest in bounded_compositions(cap-Sj, h-1):
                S = (Sj,)+rest
                A = [cap-S[i]+B[i] for i in range(h)]
                shadow(p, A)
                count += 1
    return count

if __name__ == '__main__':
    ranges = {2: 8, 3: 6, 5: 4, 7: 3, 11: 3, 13: 3}
    total = 0
    for p, hmax in ranges.items():
        for h in range(2, hmax+1):
            n = check(p,h)
            total += n
            print(f'p={p:2d} h={h:2d} deficient profiles={n}')
    print(f'PASS {total} exact deficient digit profiles')
