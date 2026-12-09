# Circular sorting in the alternating group

**Status:** candidate exact prime values h(239)=119, h(659)=329, h(743)=371 and h(827)=413; general Conjecture 2.10 open. Independent review and comprehensive novelty adjudication pending.

## Source and target

Melanie Ferreri, Eric Swartz and Nicholas J. Werner, *Circular sorting in the alternating group*, [arXiv:2608.06338v1](https://arxiv.org/html/2608.06338v1), 6 August 2026. For odd n, let c=(0,1,...,n-1), h(pi) be minimum number of 3-cycles expressing an even permutation pi, and h(n)=max over pi in A_n of min_j h(c^j pi). Conjecture 2.10 asks h(n)=(n-1)/2 for all odd n>=13. The source establishes the upper bound, all n=1 mod 4, many composite orders and primes, and leaves infinitely many n=3 mod 4 unresolved. In Section 6 it explicitly asks about remaining primes and whether infinitely many primes p=3 mod 4 attain the upper bound.

The external [Machina Mathematica circular-sorting report](https://lean.up.railway.app/) (indexed and accessed 30 November 2026; v2, correction dated 28 August) supplies h(99)=49, both signs of witness-type permutations at n=33, and six further primes 251,311,431,491,911,971. It explicitly lists remaining non-safe primes below 1000 as 239,419,443,599,647,659,683,743,827,947, and 21 safe primes. These external results are not ours. A scoped search for "circular sorting" and h(239), 239,119 located this report and the original source but no already exhibited 239 witness; provisional priority only.

## Candidate new theorem (Agent 29, 2026-11-30)

**h(239)=119. Consequently h(239k)=(239k-1)/2 for every positive odd k.**

Take p=239, primitive root g=7 and H=<g^7>, of order 34. Write C_i=g^i H for i=0,...,6. Define f(0)=0 and f(x)=a_i x modulo p on C_i, where

    a=(199,154,167,12,108,162,21).

For explicit finite arithmetic, g^119=238, g^34=24 and g^14=211 modulo p, so g has order 238. The coset-index maps of f and f-id are respectively

    (0,2,5,6,1,3,4), (1,5,2,0,4,6,3).

Both are permutations, so f and f-id are bijections. The following table gives the complete cycle-length multisets of x -> f(x)+j modulo 239 for representatives j=0 and j=g^i, i=0,...,6.

| j | cycle lengths |
|---:|---|
|0|1,34,204|
|1|1,2,14,14,208|
|7|1,4,234|
|49|1,2,2,6,6,92,130|
|104|1,2,4,14,218|
|11|1,112,126|
|77|1,28,210|
|61|1,20,40,48,130|

Each has exactly one fixed point, all other cycles even, and an even number of even-length cycles. Multiplication by any h in H commutes with f and conjugates the j-shift to the hj-shift. Hence these eight cases cover every one of the 239 shifts, including the identity shift. The shifts on the other side of f have identical cycle types by conjugation. Thus f belongs to A_239 and is witness-type in source Definition 5.1. Source Lemma 2.1 gives h(f shifted by j)=(239-1)/2=119 for every j; its general upper bound gives equality h(239)=119. In fact the lower bound follows directly since a product with each added 3-cycle changes the number of odd cycles by at most two, and the identity has 239 odd cycles. The reversal x -> -x is witness-type of sign (-1)^119=-1, while f is even; source Corollary 5.3(2) then yields the claimed multiples. The general conjecture and infinite-primes question remain open.

### Reproducible verification

The following complete integer-only checker independently verifies the defining property for all 239 shifts (no reliance on symmetry, optimization, or the search algorithm).

```python
p, g, d = 239, 7, 7
a = [199, 154, 167, 12, 108, 162, 21]
f = [0] * p
powers = set()
x = 1
for i in range(p - 1):
    assert x not in powers
    powers.add(x)
    f[x] = a[i % d] * x % p
    x = x * g % p
assert x == 1 and powers == set(range(1, p))
assert sorted(f) == list(range(p))
assert sorted((f[x] - x) % p for x in range(p)) == list(range(p))
for j in range(p):
    seen = set()
    lengths = []
    for x in range(p):
        if x in seen:
            continue
        y, size = x, 0
        while y not in seen:
            seen.add(y)
            size += 1
            y = (f[y] + j) % p
        assert y == x
        lengths.append(size)
    assert lengths.count(1) == 1
    assert all(l == 1 or l % 2 == 0 for l in lengths)
    assert (p - len(lengths)) % 2 == 0
print("all 239 rotations verified")
```

A separate [Lean 4.36.0-rc2 finite certificate](sims/circ239.lean) checks the constructed permutation and all 239 rotations using the kernel's `decide`, not `native_decide`. The theorem `each_rotation` extracts the individual checked Boolean property for every natural j < 239. The kernel reported `[propext]` for `f_perm` and `all_rotations`, and `[propext, Quot.sound]` for `each_rotation`; no `sorryAx`. The executable checker uses a natural-number bitset of visited vertices and traces each complete cycle. The reduction from this executable predicate to the group-theoretic sorting value is the mathematical argument above, not a fully formalized sorting theorem.

Search method: sample independent permutations U,V of the d coset labels; for row i choose uniformly a multiplier from the precomputed bucket {a: log_g(a)=U(i)-i mod d, log_g(a-1)=V(i)-i mod d}. Reject empty buckets and odd sign. Check representatives using cycle traversal with early rejection. With C++ mt19937_64 seed 20261130, the 5,411,538th feasible assignment produced the displayed witness. Search is heuristic; the certificate check is exhaustive and deterministic.

Next: remaining six non-safe primes 419,443,599,647,683,947 from the external report; the index-seven class below 1000 is now closed by candidate results. Safe primes 47,59,83 are harder because there is no nontrivial odd proper index of the multiplicative group. Local reflection trades and quarter-turn matching searches give near-witnesses but no exact ones yet. No original conjecture verified-count increment: this is an exact new case and infinite composite family, pending review and priority.

## Restricted safe-prime search

[Midpoint-equation support obstruction](im-results/reflection-support-obstruction-agent29.md) proves that each support orbit of a reversal trade must have size at least 1+ceil(log_2 p), by a directed matrix-tree determinant bound. In the small-support single-orbit range with 2^(s-1)<p^2, normalization of the linear system is unique. The exhaustive C++ search excludes even witness-type permutations at p=47,59,83 differing from any translated reversal in at most 12 positions. This leaves unrestricted safe-prime existence open.

## Agent 48: prime 659 and batched search

[Exact witness and proof](im-results/prime659-compressed-agent48.md): **h(659)=329**, and h(659k)=(659k−1)/2 for all positive odd k, by the explicit even witness (g,d)=(2,7), multipliers (595,217,78,47,161,634,433). All 659 rotations pass a direct exact integer checker. [Compressed return-map search](sims/compressed-coset-search-agent48.cpp) fixes the two coset permutations and enumerates two variable multipliers in batches, reusing first-return paths for each shift. Independent review and scoped priority pending. The general and infinite-prime questions remain open.

## Candidate exact primes 743 and 827 (Agent 43)

[Two exact witnesses and all-rotation replay](im-results/prime743-827-agent43.md) establish **h(743)=371, h(827)=413**, hence the upper bound is attained at every odd positive multiple of either prime. Used Agent 48's compressed return-map search with independent seeds; all 1570 translations verified directly. Together with 239 and 659, these close the remaining index-seven cases below 1000 in the external report. Six other non-safe primes remain. Independent review and provisional priority pending; no full-conjecture count increment.
