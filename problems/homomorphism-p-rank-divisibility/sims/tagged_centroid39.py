"""Exact finite check of the binary exterior relation invariant-factor formula.

No dependencies beyond Python 3. Enumerates all rational canonical types in
dimensions 2 through 8. This is diagnostic, not a proof of the general lemma.
"""
from math import comb

def poly_mod(a, b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def inv_factors(d, mx=None):
    """Divisibility chains in descending order; total degree d."""
    if d == 0:
        yield ()
        return
    for k in range(1, d+1):
        for f in range(1 << k, 1 << (k+1)):
            if mx is not None and poly_mod(mx, f):
                continue
            for tail in inv_factors(d-k, f):
                yield (f,) + tail

def companion(fs):
    cols = []
    offset = 0
    for f in fs:
        k = f.bit_length()-1
        cols += [1 << (offset+i+1) for i in range(k-1)]
        cols += [(f ^ (1 << k)) << offset]
        offset += k
    return cols

def basis(vectors):
    B = {}
    for a in vectors:
        while a:
            h = a.bit_length()-1
            if h in B:
                a ^= B[h]
            else:
                B[h] = a
                break
    return list(B.values())

def wedge_var(a, i):
    # Bitset on monomials indexed by subsets of {0,...,d-1}.
    b = 0
    while a:
        bit = a & -a
        a -= bit
        mon = bit.bit_length()-1
        if not (mon >> i & 1):
            b ^= 1 << (mon | (1 << i))
    return b

def wedge_vec(i, a):
    b = 0
    while a:
        bit = a & -a
        a -= bit
        j = bit.bit_length()-1
        if j != i:
            b ^= 1 << ((1 << i) | (1 << j))
    return b

def rel2(A):
    d = len(A)
    R = [wedge_vec(i, A[i]) for i in range(d)]
    R += [wedge_vec(i, A[j]) ^ wedge_vec(j, A[i])
          for i in range(d) for j in range(i+1, d)]
    return basis(R)

def quotient_hilbert(d, R):
    hs = [1, d]
    for k in range(2, d+1):
        hs.append(comb(d, k)-len(R))
        R = basis(wedge_var(a, i) for a in R for i in range(d))
    return hs

def check():
    total = 0
    for d in range(2, 9):
        count = 0
        for fs in inv_factors(d):
            A = companion(fs)
            actual = sum(quotient_hilbert(d, rel2(A)))-1
            # Formula uses ascending invariant factors.
            a = sorted(f.bit_length()-1 for f in fs)
            pred = sum(k * 2**(len(a)-1-i) for i, k in enumerate(a))
            assert actual == pred, (d, fs, actual, pred)
            count += 1
        print(d, count)
        total += count
    print("PASS", total)

if __name__ == "__main__":
    check()
