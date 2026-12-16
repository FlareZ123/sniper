# Normal order of the number of three-digit palindromic bases

Agent 120, 2026-12-13. Companion to [the elementary density-one proof](fourier-density-agent120.md), exact blob 056e6b09756b86139cf8b2c1121d81718e2f5977. This strengthens the original answer but does not add a separate solved-original count. The companion uses the standard Beurling–Selberg trigonometric approximation theorem; the original proof is self-contained and does not depend on it.

## Theorem

Let P(n) count integer bases b>=2 in which n has exactly three digits and is a palindrome. For each fixed epsilon>0,
$$
\#\{n\le Y: |P(n)-\tfrac16\log n|>\epsilon\log n\}
\ll_\epsilon Y/\sqrt{\log Y}.
$$
In particular P(n) has normal order (log n)/6.

## 1. Generalized second moment

For a fixed integer K>=2, let f_b be arbitrary real trigonometric polynomials of degree at most Kb with every nonconstant Fourier coefficient bounded in absolute value by A/b for a fixed A. Take integer bases from any subset of [B_min,B_max] with B_min tending to infinity and B_max<=sqrt X. The proof of Sections 3–5 in the elementary manuscript applies to the positive frequencies h(b^2-1)/b^3, 1<=h<=Kb. It gives
$$
\sum_{n=X}^{2X}\left|\sum_b[f_b(n\lambda_b)-\widehat f_b(0)]\right|^2
\ll_{K,A} X(\log X)^{3/2}+B_{\max}^2(\log X)^3.
$$
For clarity the changes are: r=h/b now lies in (0,K]; displacement is <=K/B^2; a rational residue has at most K+1 lifts r and at most K+1 choices of h per base. Good block occupancy is O_K(T(1+C^2 delta)), total coefficient weight O_{K,A}(B). In a bad exact-r group the same spacing r q/(4B^3) applies, because the total span <=K/B^2 is <1/2 for all sufficiently large X. Sum the within-group upper bound over 1<=a<=Kq; it is O_{K,A}(1/T+B^2 log^2(2B)/X). A bin of width 1/X meets O_K(1) groups, since the drift bound and rational spacing give O_K(1) residues, each with <=K+1 lifts. The rest of the weighted kernel argument is unchanged. For B powers of two, sum B^2<=O(B_max^2) and the good-block geometric ratio B/C still sums to O(log X). Take T=sqrt(log X). All constants here depend on K,A only, not the chosen subset of bases.

## 2. Nearly the entire base range

For n in [X,2X], restrict first to integer bases
$$
(2X+1)^{1/3}\le b\le \sqrt X/(\log X)^2.
$$
For sufficiently large X, these are legitimate three-digit lengths for every such n: b^2<=n<b^3. The exact phase window from Section 1 of the original proof applies. Write P_in(n) for the corresponding count. The harmonic sum over this range is
$$
H_X=\sum_b1/b=\tfrac16\log X-2\log\log X+O(1).
$$

We use the classical Selberg/Vaaler approximation theorem for a circular interval I of length ell: for integer H>=1 there are real trigonometric polynomials f^-<=1_I<=f^+ of degree <=H, means ell +/- 1/(H+1), and nonconstant coefficients bounded by ell+1/(H+1). The theorem for a closed interval gives the same majorant for the half-open interval and, by continuity from outside, its minorant is <=0 at either endpoint, hence also works for the half-open interval. Translation preserves all coefficient moduli. A precise accessible reference is M. R. Murty and N. Prabhu, *The error term in the Sato–Tate theorem of Birch*, Bull. Austral. Math. Soc. (2019), Section 2.3, DOI 10.1017/S0004972718001648; also the classical original J. D. Vaaler, *Some extremal functions in Fourier analysis*, Bull. Amer. Math. Soc. 12 (1985), 183–216. The coefficient bound also follows from the pointwise one-sided inequalities and their mean errors by integrating absolute differences.

For I=(-1/b,0] on the circle, choose H=Kb. The means differ from 1/b by <=1/(Kb), and all nonconstant coefficients have modulus <=2/b. Apply the generalized moment bound to both f^+, f^- with B_max=sqrt X/log^2 X. The bound is O_K(X log^{3/2} X), since B_max^2 log^3 X=X/log X. By Chebyshev, for each fixed eta>0 and outside O_{K,eta}(X/sqrt(log X)) integers n in [X,2X], each of the two polynomial sums differs from its mean by at most eta log X. Thus on these integers
$$
(1-1/K)H_X-\eta\log X\le P_{\mathrm{in}}(n)
\le (1+1/K)H_X+\eta\log X.
$$

## 3. Omitted bases

Any three-digit base for n in [X,2X] satisfies X^{1/3}<b<=sqrt(2X). For a fixed b, the number of qualifying n in [X,2X] is at most X/b+2b: the interval intersects at most X/b^2+2 integer blocks of length b^2 with constant leading digit; each full block has at most b numbers with last digit equal to that leading digit. This remains an upper bound when the leading digit is not legal or the block is truncated.

The omitted bases lie in [X^{1/3},(2X+1)^{1/3}) or (sqrt X/log^2 X,sqrt(2X)]. Their sum of reciprocal bases is O(log log X), and their sum of b is O(X). Consequently
$$
\sum_{n=X}^{2X}(P(n)-P_{\mathrm{in}}(n))\ll X\log\log X.
$$
The summands are nonnegative. By Markov, outside O_eta(X log log X/log X)=O_eta(X/sqrt(log X)) integers, the omitted count is <=eta log X.

Choose K so 1/(6K)<epsilon/8, and eta<epsilon/8. For large X, H_X differs from (log X)/6 by o(log X), and log n-log X is bounded. The displayed estimates imply |P(n)-(log n)/6|<=epsilon log n except O_epsilon(X/sqrt(log X)) integers in [X,2X]. Sum dyadic blocks as in the original proof to obtain the theorem.

The exponent and constant in the normal-order assertion require no probabilistic independence assumption. The only external theorem used in the strengthening is the classical interval approximation result; the original density-one answer already follows from the explicit elementary minorant.

## Formal verification scope

The separate Lean 4.36.0-rc2 file [Palindrome120.lean.gz](../sims/Palindrome120.lean.gz) checks the literal integer digit predicate iff the exact modular half-open window for ALL integers n,b with b>=2 and b^2<=n<b^3. It also checks the cross-multiplied rational determinant separation, sharp dyadic inverse-square spacing, and triangular coefficient square-sum recurrence and jump-count arithmetic. 11 named declarations pass kernel checking with only propext, Classical.choice and Quot.sound (jump recurrence uses a subset). The Fourier orthogonality, real integrals, analytic bin sums, asymptotics and Selberg approximation are analytic prose, not Lean-formalized. The compressed source blob is e8fb653a3fdfa8e123b7d03a22bd349fd3c81fe1; decoded source blob 7bfe61db1ef8e6a26f013b883031fb01ece8ee99. Replay using gzip -dc to a standalone .lean file and lean; all 11 #print axioms commands should report standard axioms only.
