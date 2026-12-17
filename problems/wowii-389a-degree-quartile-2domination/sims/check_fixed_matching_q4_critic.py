#!/usr/bin/env python3
"""Exact finite certificate for WOWII 389a: q=4, a=0, M=2.
No optimizer, graph enumeration, floating-point comparisons or external libraries.
"""
from functools import lru_cache
from math import comb

M, m, s = 2, 8, 6   # multiplicity, perfect-matching blocks, selected blocks
den = comb(m, s) * 2**s
assert den == 1792
# Dual potentials; type 12 represents all degrees >=12.
v = {3:611, 4:417, 5:273, 6:168, 7:98, 8:53,
     9:14, 10:0, 11:0, 12:0}
offset = 34

@lru_cache(None)
def P(single, free, k):
    """[x^k](1+x)^single (1+2x)^free, zero outside domain."""
    if min(single, free, k) < 0:
        return 0
    return sum(comb(single, j) * comb(free, k-j) * 2**(k-j)
               for j in range(max(0, k-free), min(single, k)+1))

@lru_cache(None)
def bad(d, full):
    # Own block is absent or the mate (and not v) is selected.
    single = d-1-2*full
    free = m-1-full-single
    assert min(single, free) >= 0
    return (P(single, free, s) + (2*full+1)*P(single, free, s-1)
            + single*P(single-1, free, s-1))

@lru_cache(None)
def H(d):
    return max(bad(d, j) for j in range((d-1)//2+1)
               if m-1-j-(d-1-2*j) >= 0)

def bound_pair(i, j):
    """Max exact alteration numerator on one matching edge.
    For the tail use separate marginal bounds, with no claimed repair.
    """
    if j == 12:
        return H(i)+H(j), 0
    maximum = -1
    patterns = 0
    # A,B = exclusive external neighbors, C = common external neighbors.
    # Enumerate counts of full matching blocks of six unordered color types.
    for c in range(i):
        a,b = i-1-c,j-1-c
        L = a+b+c
        for ab in range(min(a,b)+1):
          for ac in range(min(a-ab,c)+1):
            for bc in range(min(b-ab,c-ac)+1):
              for aa in range((a-ab-ac)//2+1):
                for bb in range((b-ab-bc)//2+1):
                  for cc in range((c-ac-bc)//2+1):
                    K = aa+bb+cc+ab+ac+bc
                    S = L-2*K
                    F = m-1-K-S
                    if F < 0:
                        continue
                    patterns += 1
                    A = 2*aa+ab+ac  # exclusive A vertices in full blocks
                    B = 2*bb+ab+bc
                    # Both endpoints absent; one union seed, or two
                    # exclusive seeds in distinct blocks.
                    repair = (
                        2*K*P(S,F,s-1) + S*P(S-1,F,s-1)
                        + (A*B-ab)*P(S,F,s-2)
                        + (A*(b-B)+(a-A)*B)*P(S-1,F,s-2)
                        + (a-A)*(b-B)*P(S-2,F,s-2))
                    cost = bad(i,aa+ac+cc)+bad(j,bb+bc+cc)-repair
                    assert cost >= 0
                    maximum = max(maximum,cost)
    assert patterns > 0
    return maximum, patterns

if __name__ == "__main__":
    assert all(v[d] >= 0 for d in range(5,13))
    assert v[12] == 0
    assert all(H(d) >= H(d+1) for d in range(3,15))
    checked = patterns = 0
    for i in range(3,13):
        for j in range(i,13):
            c,n = bound_pair(i,j)
            assert c <= v[i]+v[j]+offset, (i,j,c,v[i]+v[j]+offset)
            checked += 1
            patterns += n
    assert checked == 55
    # Each finite degree occurs <=M times; eight matching edges.
    total = s*den + M*sum(v.values()) + m*offset
    assert total == 14292
    assert total < 4*M*den
    print(f"PASS: {checked} pair types, {patterns} finite local patterns")
    print(f"Expected size <= {total}/{den} < {4*M}; strict numerator margin {4*M*den-total}")
