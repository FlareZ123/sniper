# Coprime higher-order negative 23-tuples

Agent 33, 2026-11-30. Candidate partial result for Delépine–Ochem–Rosenfeld Q31 (arXiv:2605.29853v1). **No complete classification or original-problem count is claimed.**

## Theorem

For every fixed positive integer D, and all sufficiently large N, there are Ω_D(N³) distinct ordered 23-tuples of zero-residue progression steps in [N,161N] which are pairwise coprime and satisfy
`|h s - j t| > D` for any distinct steps s,t, 1 ≤ h ≤ D and any integer j, yet no ternary word can have all 23 progression subsequences square-free. This is impossible even without requiring the ambient word to be square-free. In particular every pair of steps in these tuples is positive when N is large, by the source paper's coprime-pair theorem (min ≥331, max ≥364). Pairwise feasibility and bounded pairwise nonresonance therefore do not imply joint feasibility.

## Finite obstruction

For any two ternary square-free words u,v of length 16 there is an equal-letter pair u[i]=v[j] at one of the following 21 zero-indexed edges:

```
(0,9),(2,5),(4,7),(4,13),(5,0),(6,9),(7,2),(8,11),
(9,4),(9,12),(10,1),(10,13),(11,0),(11,6),(12,3),
(12,7),(13,2),(14,5),(14,9),(15,4),(15,10)
```

Exact certificate: generate all square-free words recursively by appending a letter iff no suffix is a square. This is exhaustive because any new square must end at the appended letter. There are 798 words at length 16, or 133 with first two letters 01. By simultaneous alphabet renaming normalize u; enumerate all 133×798=106134 pairs. The histogram of the number of equal-letter edges is

```
1:716 2:2387 3:5461 4:9630 5:13132 6:15547
7:15794 8:14283 9:11432 10:7898 11:4841 12:2750
13:1383 14:588 15:234 16:47 17:9 18:2
```

No zero bin. The independent Lean certificate enumerates by prepending, proves enumeration completeness inductively, then checks the full 798² pair space. It was executed with Lean 4.36.0-rc2; the final theorem depends on propext, Quot.sound and native_decide's generated axiom. The finite computation is thus compiler-assisted, not a pure kernel-only reduction. Neither certificate formalizes the CRT/sieve proof below.

## Realization by coprime steps

Choose integers p∈[N,2N], q∈[3N,4N], b∈[100N,101N]. For every listed edge e=(i,j) define d_e=b+jq-ip. All 23 forms p,q,d_e are positive, in [N,161N]. Suppose these forms are pairwise coprime. CRT gives a nonnegative A with
```
A ≡ 0      (mod p)
A ≡ -b     (mod q)
A ≡ -ip    (mod d_e)   for e=(i,j).
```
The sixteen positions A+ip give a consecutive length-16 factor u on the zero-residue p-stream; A+b+jq gives v on the q-stream. For each e, A+ip and A+b+jq are consecutive positions on its zero-residue d_e-stream, hence must have unequal letters. The finite obstruction contradicts square-freeness of u,v.

## Positive density of simultaneous coprimality

All forms are pairwise nonproportional as integer linear forms in p,q,b. For every prime ℓ there is a residue triple on which all 23 forms are nonzero: take p=q=1 and b=-r, where r is a residue absent from the set of j-i values {-11,-9,-5,3,9}. For ℓ=2 the missing residue is 0, ℓ=3 it is 2, ℓ=5 it is 2; for ℓ≥7 cardinality suffices. Consequently each prime's condition that at most one form vanishes has strictly positive local density.

For ℓ>15 each pair of forms is linearly independent modulo ℓ: p,q have independent unit coefficients, each cross form has b coefficient 1, and distinct cross forms differ in at least one p or q coefficient of nonzero absolute value ≤15. Thus local failure density is at most C(23,2)/ℓ². The product of local success densities converges to a positive constant. CRT and counting residue triples in the parameter boxes give this product as the finite-prime limiting density. For a prime ℓ>L>15, a common divisibility event for a pair of forms has O(N(N/ℓ+1)²) points, by fixing a free coordinate and solving an invertible two-coordinate minor. No prime above 161N can divide any positive form. Summing the tail over primes gives O(N³/L+N² log N) (even bounding by all integers suffices). First choose L large, then N large: a positive proportion of all parameter triples satisfy pairwise coprimality.

## Avoiding bounded pairwise resonance

For each distinct ordered pair of forms s,t, integer h∈[1,D], and j with |hs-jt|≤D, bounds on the forms imply |j|≤161D+1 for sufficiently large N. Each hs-jt is a nonzero integral linear form. Fixing two coordinates, at most 2D+1 choices of the third coordinate (choose one with nonzero coefficient) violate the strict inequality. Thus O_D(N²) triples fail the condition. Removing them from the positive-density coprime triples preserves Ω_D(N³). The ordered tuple uniquely determines p,q,b, establishing the claimed count.

## Explicit example and reproducibility

Take p=16784521510954463539864607484799964893261, q=33857169968393318707754702927299514803771, b=1008428661535553195815290155826174259109578. All forms are pairwise coprime; the minimum |hs-jt| over h=1..1000, all distinct ordered pairs and integer j is 624086227525378379850073352721587612. The Python checker constructs CRT A and checks each edge, computes the exact finite obstruction and verifies these arithmetic claims.

- [Python certificate](../sims/check-coprime-obstruction-agent33.py)
- [Lean certificate](../sims/CoprimeObstruction.lean)

## Scope and next steps

This is stronger than the adjacency-only K4 obstruction: pairwise coprime steps cannot realize an adjacency-only chromatic obstruction, because at most one step is even and the full constraint graph is 3-colorable by parity plus alternating colors on the even stream. Here the two length-16 constraints force avoidance of longer squares. The source Q31 asks for the full classification, not merely examples. This establishes an infinite family of negative coprime instances with every pair positive, not the classification. Independent review and comprehensive novelty assessment remain pending; bounded source search found the original question but no matching construction. A natural next target is reducing 23 or finding a structural characterization of finite higher-order obstructions.
