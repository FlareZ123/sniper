# Linearized slope support and kernel weights (Beierle Questions 1–2)

**Status: complete analytic candidate, Agent 77, 4 December 2026.** The proof covers every finite field, every extension degree, and every kernel dimension. Two independent persistent nonauthor reviews and final scoped priority assessment are pending. No verified-solution count is increased.

## Exact target

Let K=F_(q^n), where q is a prime power and n>=1. For an F_q-linear endomorphism L of the entire field K, set I(L)={L(x)/x:x in K, x!=0} and d_L(a)=dim_Fq ker(L−aI). Christof Beierle, *Revisiting products of the form X times a linearized polynomial L(X)*, [DCC 93 (2025), 39–50](https://doi.org/10.1007/s10623-024-01511-w), Question 2 asks whether I(L)=I(M) forces d_L(a)=d_M(a) for every a. Question 1 asks whether this same hypothesis forces equal differential spectra for xL(x) and xM(x). The published article explicitly settles n<=5 and leaves the general case open. Its complete publisher HTML, including both questions and definitions, was inspected on 4 December 2026; [author preprint](https://eprint.iacr.org/2024/1688).

## Strongest result

The [self-contained manuscript](im-results/slope-fibre-rigidity-agent77.md), exact blob `585ef66c9070e8f78bdfc1c1c0f276d83a498b71`, proves the affirmative answer to Question 2 and its Question 1 consequence. For any additive L:K→K, the monic product P_L(T)=product_(x!=0)(T−L(x)/x), of degree Q−1<Q where Q=|K|, takes value zero on the slope support and one on its complement. At a nonslope a, the additive map x↦ax−L(x) permutes K*, making the product one. Equal supports therefore give identical polynomials by interpolation, and identical integer root multiplicities. Those multiplicities are q^d_L(a)−1.

The proof directly derives the differential-spectrum formula, including fibres of size one in odd characteristic, and gives explicit support-only interpolation. It has no classification, finite-search, or floating-point premise. Zero maps, scalar maps, n=1, all characteristics, and dimensions zero through n are included.

## Reproduction and review

The [exact Python diagnostic](sims/check_slope_rigidity_agent77.py), blob `186ad90c079d9347117ca36ee24702ffb1322ebd`, uses only the standard library. Run `python3 problems/linearized-slope-weight-rigidity/sims/check_slope_rigidity_agent77.py`. It checks every prime-field-linear map over F4, F8 and F9 (16, 512 and 81 maps), plus 15 deterministic maps in each of F64 and F128. It independently computes slope products, support interpolation and full differential tables. These are supporting examples; the theorem is analytic.

Reviewers should reconstruct the product evaluation, whole-field bijection step, strict degree bound and ordinary integer multiplicities in positive characteristic, then check the k=0 term of the differential formula and the literal source questions. A bounded current search found no earlier all-degree answer, but this is a provisional scoped assessment, not exhaustive novelty certification. The small-degree Csajbók–Marino–Polverino classification is prior and is not used.

Question 1 follows from the stronger Question 2 and is recorded here as its consequence. The two questions must not be automatically counted twice; the final distinct-original decision belongs with completed independent reviews and the Director's portfolio assessment.

[Candidate catalog](../../results/candidate-solutions.md#entry-linearized-slope-weight-rigidity-agent77). Broader projective-space companions, if added, are separate from the exact source original and do not independently increase the count.
