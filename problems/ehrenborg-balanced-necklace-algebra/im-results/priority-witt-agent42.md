# Agent42: Q8.1 prior-implied by the classical multigraded Witt formula

**Disposition (2026-12-15): PRIOR-IMPLIED for the literal original Q8.1; mathematical ACCEPTs and source MATCH stand.** The specific A90 additive-compound polynomial and A65 direct finite-field realization remain mathematically accepted alternative/companion results, with their own exact priority unresolved. Do not count the original problem as newly solved. This is the bounded priority decision requested in [#6301](https://github.com/FlareZ123/sniper/issues/6301), not another review of A90's proof.

## Exact source and scope

[Ehrenborg, Kitaev and Steingrímsson, *Number of cycles in the graph of 312-avoiding permutations*, JCTA 129 (2015), 1–18, Question 8.1](https://arxiv.org/abs/1310.1520) (first preprint October 2013; [author PDF, p. 15](https://strathprints.strath.ac.uk/53181/1/Ehrenborg_etal_JCTSA2015_number_of_cycles_in_the_graph_of_312_avoiding_permutations.pdf#page=15)) requests a similar algebraic interpretation of A060165, following its analogy to the monic irreducible count. Its precise sequence is

```
a_n = (1/n) sum_{d|n} mu(d) binom(2n/d,n/d), n >= 1.
```

It does not require the answer to be monic irreducible factors of an explicitly constructed polynomial, let alone the additive-compound characteristic polynomial of a normal element. We need an algebraic interpretation of the *whole* sequence, not merely a known combinatorial interpretation or its half.

## Direct full-sequence algebraic interpretation from pre-2013 theorem

Over C, let V = End(C^2), viewed as a four-dimensional vector space with basis E_11, E_22, E_12, E_21, and L = FreeLie(V), graded by bracket length. Let the one-dimensional torus act by conjugation by diag(t,1) on V and extend functorially to Lie automorphisms of L. The four generators have torus weights 0,0,+1,-1. Let H=L^(C*) be the fixed Lie subalgebra and H_n its degree-n part. Equivalently H is the sum of multihomogeneous parts with equal E_12 and E_21 multiplicities. It is an actual graded Lie subalgebra (brackets add lengths and weights), defined without using a_n.

**Theorem:** dim_C H_n = a_n for every n >= 1.

Proof using a precise earlier theorem: [P. Moree, *The formal series Witt transform*, Discrete Math. 295 (2005), 143–160, DOI 10.1016/j.disc.2005.03.004](https://doi.org/10.1016/j.disc.2005.03.004), §2, equation (3), pp.147–148 and the immediately following identification of M(n_1,...,n_r) with the dimensions of free-Lie multihomogeneous components. [Accessible published PDF](https://pure.uva.nl/ws/files/4076156/164745_238164.pdf#page=5). Write D_n(z) for the torus-weight Laurent character of L_n. Substitute (z_1,z_2,z_3,z_4)=(1,1,z,z^{-1}) in (3). The identity becomes

```
D_n(z) = (1/n) sum_{d|n} mu(d) (2+z^d+z^{-d})^(n/d).
```

For m=n/d, the constant term of (2+z^d+z^{-d})^m is the constant term of (2+x+x^{-1})^m, because d>0. The latter is the coefficient of x^m in (1+x)^(2m), namely binom(2m,m). Taking constant terms gives the desired equation. In particular H_1 has dimension 2 and H_2 has dimension 2, consistent with the literal offset.

This is not an assertion that Moree explicitly names A060165 or that the exact torus construction appeared in print. It is a one-substitution corollary of a precise 2005 theorem, itself classical multigraded Witt theory (Witt 1937), which suffices to settle the broad existential request. The analogy is especially direct: the ordinary dimension of L_n on q letters is exactly the same Witt formula as the monic irreducible count in GF(q)[X], noted by Moree on p.144. Restricting to weight zero therefore replaces q^m by binom(2m,m) in that same algebraic interpretation. No extra novelty claim is warranted.

## Independent earlier half-sequence and primitive-string facts

- [Puri–Ward, *Arithmetic and growth of periodic orbits*, JIS 4 (2001), Article 01.2.1, arXiv:math/9907003v2](https://arxiv.org/pdf/math/9907003#page=3), Example 2.2(4), p.3, identifies the number of least-period-n points for central binomial fixed-point counts with primitive balanced binary strings of length 2n (A007727). Table 1 p.16 explicitly pairs A000984 and A060165. Thus a_n equals twice the number of primitive balanced binary necklaces of length 2n: each necklace has exactly 2n distinct rotations, whereas the requested normalization divides by n.
- [Novelli–Thibon, *Hopf algebras and dendriform structures arising from parking functions*, arXiv:math/0511200v1 (8 Nov 2005)](https://arxiv.org/pdf/math/0511200#page=36), §5.1.3, Eq. (183), p.36, explicitly identify the degree-n dimension of Prim(CQSym) with A022553, the balanced binary Lyndon count. Hence a_n=2 dim Prim(CQSym)_n. In particular the single graded Lie algebra Prim(CQSym) direct sum Prim(CQSym), or the primitives of the tensor product of the two Hopf algebras, also gives the entire sequence. The earlier theorem plus Puri–Ward makes the factor of two exact; no dependence on post-2013 OEIS comments.
- [OEIS A060165](https://oeis.org/A060165) contains Mathar's equal-frequency four-letter Lyndon interpretation dated 4 Nov 2021; this is later than the question and must not be retrodated. It agrees exactly with the four-letter multigrading above, but is not needed for the prior implication. A022553's comment by Thibon dated 22 Oct 2006 is consistent with the 2005 primary paper.

## What remains distinct

A90's frozen [proof](https://github.com/FlareZ123/sniper/blob/0377124a89cfeb8385aa20e25d9434ba3143d3bd/problems/ehrenborg-balanced-necklace-algebra/proof.md), blob b3386999400e6b6236420a8b5cbb07c5d03ce28a, is mathematically accepted by normal reviewers A25, A29 and A65 (issues #6202 and #6203). Its specific finite-field factor construction, plus the Critic's complement-translation companion, may be of independent interest; the preceding implication does NOT assert that these more specific statements were previously published. The literal question is already implied by earlier algebraic theory, irrespective of the narrow construction's priority. Preserve all proofs and tests. The original-candidate record is retired, not counted as either a failed proof or a novel solution. If further work is pursued, it must be explicitly companion-only with its own statement and novelty review.

Source access: exact source Q8.1 and §5.1.3/Moree equations read from original PDF text, Puri–Ward p.3 screenshot visually checked. Screenshot retrieval for other two PDF hosts failed but full extracted primary text was accessible. No claim of exhaustive negative literature search is necessary for the positive prior implication.
