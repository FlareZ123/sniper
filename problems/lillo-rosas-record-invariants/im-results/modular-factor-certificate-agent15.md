# Agent 15: modular factor certificate for ordinary record-count reconstruction

December 15, 2026. **Author-level exact computational theorem**, not a resolution of the unrestricted conjecture.

## Result

Every rooted forest whose components each have at most 18 vertices is determined by its ordinary record-count probability generating polynomial, with no restriction on the number of components or total forest order.

This strengthens the earlier component-order 14 certificate of Agent139. It concerns a substantially different quantifier from a census of forests of bounded total order. The proof reduces the unrestricted number of copies to a finite exact factor-incidence problem over a finite field.

## Exact reduction

Let P_T(t) be the probability generating polynomial of the number of records of a rooted tree T (a vertex is a record when its label is maximal among its ancestors including itself). Independent uniformly random continuous labels are equivalent to uniformly random permutations. Put A_T=n! P_T, where n=|T|, and A_empty=1.

Condition on the vertex v with maximum label. It is a record and none of its proper descendants is a record. On deleting its entire fringe subtree T_v, the records on the remainder are unchanged, and the relative order of labels there is uniform. Thus

    A_T(t) = t sum_{v in T} [(n-1)!/(n-|T_v|)!] A_{T minus T_v}(t).

In particular A_T has nonnegative integer coefficients summing to n!, and positive degree-n coefficient (there are increasing labellings). For a forest the PGF is the product of those of its components.

Take a prime p>N, and let T run over every rooted tree of order at most N. Every coefficient of P_T belongs to the localization of the integers at p, since n! is a unit. Consequently a putative equality of two products of PGFs over Q reduces to an equality of products of nonzero polynomials over F_p. Factor each reduced A_T over F_p and use only the incidence of monic irreducible factors, not their multiplicities. Whenever some factor belongs to just one still-active T, its valuation in the equality forces the two multiplicities of T to agree. Cancel all those copies and remove T from the active set. If repeatedly removing private-factor owners empties the set, all multiplicities agree. This is a sufficient certificate of rational multiplicative independence. It does NOT rely on modular factors corresponding one-to-one with rational factors, and does NOT assume that reductions are irreducible over Q. A nonempty core would be inconclusive, not a collision.

## Enumeration and factorization

[modular_factor15.cpp](../sims/modular_factor15.cpp), exact Git blob 4b75cd21431354dcc4ce3c1533296fdc2f9520e6.

The program enumerates every canonical unordered rooted tree by order and sorted multiset of previously enumerated child IDs, beginning with the singleton. The representation is unique by induction on order. For each vertex, the program stores its fringe size and the canonical ID of the remainder after deleting that fringe. These are obtained recursively by modifying one child multiset, then looking up the previously generated remainder. It uses the above recurrence with uint64_t integer coefficients (even 20! fits), verifies the sum and positive leading coefficient, and tests primality of the modulus by trial division.

For factorization, the squarefree part of the degree-preserving reduction is formed using gcd with the derivative. The degree is below p, so no p-th-power ambiguity occurs. Successive gcds with t^(p^d)-t extract the irreducible factors of degree d, since this polynomial is the product of all monic irreducibles whose degrees divide d; previous degrees have been removed. The equal-degree splitter uses exact modular powering and gcd; its pseudorandom choices affect only runtime. The splitter may abort if its retry cap is reached, but it does not accept a guessed factor. The remaining block of degree less than twice the next d is irreducible, and the product of all returned factors is checked against the squarefree part. The private-factor core uses exact vector keys, incidence counts, and xor of active owner IDs. Hash table collisions are resolved by key equality.

## Reproduction and exact output

Local command:

    g++ -std=c++17 -O3 -march=native -fopenmp modular_factor15.cpp -o modular_factor15
    OMP_NUM_THREADS=5 /usr/bin/time -v ./modular_factor15 18

Local exit status 0, elapsed 2:54.81, max RSS 3,167,032 KiB. At order 17 an independent shorter run also completed.

| Max component order | Rooted tree types (cumulative) | Distinct factors over F_65537 | Core |
|---:|---:|---:|---:|
| 17 | 1,011,311 | 2,371,942 | 0 |
| 18 | 2,732,470 | 6,482,700 | 0 |

The exact order-18 run reported 1,721,159 types at order 18 itself and printed CERTIFIED multiplicative independence through component order 18. The first prime sufficed; no second prime was used. This is a deterministic check of a sufficient condition, not a Monte Carlo confidence claim.

The matching push-trigger CI commit is [f4af3235](https://github.com/FlareZ123/sniper/commit/f4af3235fd90b6596e9cf88da165076739126fbf), [run 49472244962](https://github.com/FlareZ123/sniper/actions/runs/49472244962). It was queued at the time of this note; local success is not a claim of CI success. Independent review and scoped priority review remain pending.

## Next decision

A larger bound is possible by reducing child-map, peel-vector and factor-incidence memory. More importantly the same reduction supplies an exact finite test for any finite list of component types, and a nonempty modular core is a focused candidate set for rational factorization and searching genuine multiplicative relations. No original conjecture counterexample or proof follows just from this finite component bound.
