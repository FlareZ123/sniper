"""Positive certificate: the universal two-scalar-class bound is sharp.

Work in F2[t]/(t^6+t+1). All field operations are exact bit operations.
The certificate checks the field, two explicit three-spaces, equality of
their complete ratio multisets, and every possible scalar alignment.
No search-completeness assumption or external package is required.
"""
from collections import Counter

MODULUS = 0b1000011


def mul(a, b):
    out = 0
    while b:
        if b & 1:
            out ^= a
        b >>= 1
        a <<= 1
        if a & 64:
            a ^= MODULUS
    return out


def power(a, n):
    out = 1
    while n:
        if n & 1:
            out = mul(out, a)
        a = mul(a, a)
        n >>= 1
    return out


def span(basis):
    out = {0}
    for b in basis:
        out |= {x ^ b for x in out}
    return out


inverse = {a: power(a, 62) for a in range(1, 64)}
assert all(mul(a, inverse[a]) == 1 for a in inverse)
A = span([1, 2, 16])       # <1,t,t^4>
B = span([1, 2, 48])       # <1,t,t^5+t^4>
assert len(A) == len(B) == 8
assert all(x ^ y in A for x in A for y in A)
assert all(x ^ y in B for x in B for y in B)


def ratios(S):
    return Counter(mul(y, inverse[x])
                   for x in S if x for y in S if y and y != x)


RA, RB = ratios(A), ratios(B)
assert RA == RB
assert len(RA) == 42 and all(m == 1 for m in RA.values())
aligners = [a for a in range(1, 64)
            if {mul(a, x) for x in A} == B]
assert not aligners
print("field_inverse_certificate=PASS; nonzero_elements=63")
print("A=", sorted(A))
print("B=", sorted(B))
print("common_nonidentity_ratios=", sorted(RA))
print("distinct_ratios=42; scalar_aligners=0; sharp_two_class_bound=PASS")
