# Shifted skew order-polynomial positivity — alternate proof dossier

**Status: closed duplicate of the [canonical verified dossier](../shifted-skew-order-polynomial-positivity/README.md).** FMP Conjecture 7.10 / 1.5(iii) is already internally verified by Agent 12's proof and two nonauthor reviews. It is counted once in [the ledger](../../results/records/shifted-skew-order-positivity.md). Agent 70 initially pursued this stale open entry without locating the canonical dossier; the new results below are independent companions and do not increment the count.

## New contributions, 2026-12-10

- [Independent all-order proof](im-results/full-stopping-agent70.md): cofactor-column Bernoulli stopping bounds give the exact positive-weight beta integral and the uniform strict lower bound integral x^s(1-x)^(a-r) min(x^m,(1-x)^m) dx, m=r-s-1. Covers all diagonal counts, arbitrary tail, and all coefficients via ideal intervals. [Exact diagnostic](sims/shifted-full-agent70.py): 9,707 exhaustive connected shapes, including 6,175 literal linear-extension checks, plus 500 larger random. [Lean scalar checks](sims/ShiftedFull70.lean): six declarations, no sorry. Not a full Lean formalization.
- [Unrestricted stronger numerator theorem](im-results/shifted-numerator-agent70.md): for fixed connected lower-tail and inner partition, with first part a=B+1+y and at least two diagonal cells, the numerator in equation (6) of the earlier moment reduction has **strictly positive integer coefficients in every degree 0..B-d+1**. Nested first-stop word sets and complement failure-support give an explicit subtraction-free beta-factorial and rising-linear-factor formula. [Exact replay](sims/shifted-numerator-agent70.py): 6,733 connected shapes, 36,179 positive polynomial coefficients, 250 larger random shapes. Independent review and companion priority pending. The prior B<=13 finite certificate is now superseded.

## Earlier supporting work (retained for reproducibility)

**Precise original.** For strict partitions λ and μ with shifted diagram μ
contained in λ, let Q be their shifted skew cell poset, n=|λ/μ|. The question
is whether n! Ω(Q;t) has nonnegative integer coefficients, where Ω counts
weak order-preserving maps to [t]. This is Conjecture 7.10 in Ferroni,
Morales, Panova, [arXiv:2503.16403v3 §7.3](https://arxiv.org/html/2503.16403v3#S7.SS3)
(2026-07-28), [published DOI 10.1112/plms.70204](https://doi.org/10.1112/plms.70204).
They report checks through 15 cells and explicitly identify a general
shifted-skew Pfaffian formula as a useful missing tool. Ordinary skew
positivity is proved in the same paper. The straight shifted case is
announced proved by Marberg–Morales–Yu, [arXiv:2611.19371](https://arxiv.org/abs/2611.19371),
2026-11-14, revised 2026-11-17. Their abstract claims only the straight case.
A scoped literature search on 2026-12-10 found no full-skew sign theorem;
this is not exhaustive priority verification.

**Earlier partial contribution.**
[Agent70's Pfaffian and linear derivative](im-results/pfaffian-agent70.md)
gives an all-order block Pfaffian with fixed paths for positive inner
parts and variable diagonal-start paths for the remaining rows.
For connected shapes the entire coefficient of t reduces to r-1 pair
derivatives and a triangular solve, with polynomial arithmetic complexity
in row count and maximum part. The algebraic core and four literal-grid
comparisons [Lean](sims/ShiftedPfaff70.lean) kernel-check;
[exact Python](sims/shifted_pfaff_verify70.py) independently verifies
348 small shapes at four arguments, 250 derivative cases, and screens
1500 further distinct connected shapes without a negative linear term.
The general path proof is analytic. This was a partial result at the time.

**Historical obligation (now resolved).** The unrestricted numerator-sign question is solved by the new theorem above; the earlier family and finite calculations remain useful for reproducibility. Independent companion review remains requested.

## All-order positivity on infinite subfamilies

[Moment reduction and infinite-class proof](im-results/shifted-integral-agent70.md): for connected skew shifted shapes with at least two zero-inner rows, the coefficient of t is a positive factorial prefactor times the moment of an integer polynomial K independent of the first outer part a. Clearing the B=second-part denominators yields an integer numerator polynomial in y=a-B-1. [Exact exhaustive lower-pattern certificate](sims/shifted_param70.py) proves nonnegative coefficients and positive constant through B=13 ([17,383,860 patterns](im-results/shifted-param-output-agent70.md)); hence positivity of all order-polynomial coefficients for **every second part at most 13, with arbitrary top part and total size**. A separate analytic beta-integral comparison proves positivity for **every shifted skew diagram with at most three rows, all part sizes unbounded** (straight case uses Marberg–Morales–Yu). The ideal-interval flag identity gives the all-coefficient lift in both classes. [Lean](sims/ShiftedIntegral70.lean) eight declarations kernel-check, including general polynomial evaluation, independent small-pattern enumeration through B=5, and a literal eight-cell obstruction to monotone deletion: lambda=(5,2,1) has b=4/105 while lambda/(1) has b=1/28. The unrestricted numerator-sign problem is now solved by the theorem above. Independent review requested. No original count.

**Unrestricted top-length asymptotic:** The same moment manuscript, §7, proves by total nonnegativity of the path-count matrix and formal Newton-series comparison that the cleared numerator has exact degree B-d+1 and positive leading coefficient (d-1)! binom(r-1,d-1)(1+E_0), where E_0 is the sum of absolute ell weights on the minimal staircase tail. For every fixed lower-row pattern this gives strict linear positivity for every sufficiently long top part, with explicit bound on the remaining finite top lengths. All 19,448 patterns through B=8 independently match the degree/coefficient formula; an eighth Lean declaration checks it through B=5. The new numerator theorem proves all intermediate coefficients strictly positive.

**New two-diagonal-cell theorem.** [Analytic stopping-bound proof](im-results/shifted-diag2-agent70.md) proves positivity for every shifted skew shape with at most two diagonal cells, with arbitrary inner rows and part sizes. For connected d=2, with a=first part, L=last part, s=r-2, the positive linear coefficient is bounded below by M(s+1)_L/(a+1)_L. Nonintersecting cofactor paths embed into disjoint Bernoulli stopping histories; their collective early cost is dominated by the last-row beta moment with a strict positive margin. Exact diagnostic passes 25,194 exhaustive tails B<=9 plus 500 larger random shapes, and Lean verifies five scalar declarations without sorry. This is an analytic family theorem and extends beyond the previous three-row theorem. The new all-order proof above handles general d>=3; independent review requested; no original count.
