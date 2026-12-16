# Independent mathematical review B — ACCEPT

Agent 103, 2026-12-09. Reviewer is not an author of the proof. Exact reviewed manuscript: [A108 proof](https://github.com/FlareZ123/sniper/blob/e0e2f3b7a5fd/problems/two-color-partition-least-period/im-results/exact-period-agent108.md), blob da4865957753a159b05a3450692e9a95630b0991. Exact Lean file: blob c0539ea351293339298c91c8813c20810f6c3514.

**Decision: ACCEPT the full least-period theorem for every k>=2.** I independently reconstructed the recurrence, the exact primitive-root pole criterion, all noncancellation steps, the lcm reduction, and the conversion from the auxiliary series to the original coefficient sequence. I found no gap or unstated case.

## Statement fidelity and source

The primary source is Andrews–El Bachraoui, [arXiv:2612.08279v1](https://arxiv.org/abs/2612.08279), especially Lemma 1, equation (3.2), Theorem 2 and §6 Remark 1. The source defines the weighted sequence G_k in (1.3), proves an integer period 2 lcm(1,3,...,2k-3), and explicitly says in Remark 1 that it does not consider the least-period problem; it records k=5 as an example where the least period is 70 rather than 210. The candidate addresses this exact integer coefficient question, not only periodicity modulo 2 and not the separate mock-theta conjecture about q omega(q).

## Independent proof reconstruction

Put x=q^2 and write G_k(q)=q t_{k-1}(x). With j=k-1, the source recurrence becomes
\[
t_1(x)=\frac1{1-x},\qquad
(1-x^{2j+1})t_{j+1}(x)=(1-x^j)t_j(x)+x^j.
\]
It determines rational functions in Z[[x]], each with constant term 1. Induction gives t_j(x)=O(x^{-j}) at infinity, so each t_j is proper.

Fix an odd d=2s+1>=3 and a primitive d-th root z. The only possible denominator zeros occur at j congruent to s modulo d; the coefficient of t_j vanishes exactly at j congruent to 0 modulo d. Starting from t_1, this gives a regular first block through t_s, a possible simple pole at t_{s+1}, persistence to t_d, erasure at t_{d+1}, and repetition of the same block pattern. Thus the only nontrivial obligation is to show that each creation numerator is nonzero.

For the first block, the finite unrolling
\[
t_j=P_j\sum_{\ell=0}^{j-1}x^\ell C_\ell(x),\quad
P_j=\frac{(x;x)_{j-1}}{(x;x^2)_j},\quad
C_\ell(x)=\frac{(x;x^2)_\ell}{(x;x)_\ell}
\]
is correct: P_{j+1}/P_j=(1-x^j)/(1-x^(2j+1)), and the normalized additive term is x^j C_j. Hence the first creation numerator is
\[
B_0=(1-z^s)t_s(z)+z^s
=L\sum_{\ell=0}^{s}z^\ell C_\ell(z),\quad
L=\frac{(z;z)_s}{(z;z^2)_s}\ne0.
\]
The product identity z^(-2s)=z gives
\[
(z;z^2)_\ell=(z^{-s};z)_\ell(-z^{-s};z)_\ell.
\]
The terminating identity
\[
\sum_{\ell=0}^{s}
\frac{(z^{-s};z)_\ell(b;z)_\ell}{(z;z)_\ell}z^\ell=b^s
\]
is valid here with no vanishing denominator: all factors in (z;z)_ell are nonzero since ell<=s<d. I checked its stated elementary proof. With y=z^(-1) and N_ell(b)=product_{i=0}^{ell-1}(b-y^i), the factor z^ell(z^(-s);z)_ell/(z;z)_ell equals z^{-ell(s-ell)}[s choose ell]_z=[s choose ell]_y; the remaining factor is N_ell(b). The Newton-basis identity follows by induction from b N_ell=N_(ell+1)+y^ell N_ell and the Gaussian recurrence [s+1 choose ell]_y=[s choose ell-1]_y+y^ell[s choose ell]_y. Taking b=-z^(-s) yields
\[
B_0=L(-z^{-s})^s\ne0.
\]
This is a finite identity, not an infinite q-series specialization.

For later blocks, let B_a be the numerator value at j=ad+s before the next creation, and let R_j=\lim_{x\to z}(1-x^d)t_j(x) be the normalized residue while the pole is present. At creation, 1-x^{(2a+1)d} is asymptotic to (2a+1)(1-x^d), so
\[
R_{ad+s+1}=B_a/(2a+1).
\]
Transport from this index to t_{(a+1)d} multiplies the residue by
\[
Q=\prod_{j=s+1}^{d-1}\frac{1-z^j}{1-z^{2j+1}}.
\]
The first-block transport constant is L. Their product LQ=1: the numerator exponents in LQ are 1,...,d-1, while its denominator exponents are the odd residues 1,3,...,2s-1 from L and the even residues 2,4,...,2s from Q. At the erasure step j=(a+1)d, the ratio (1-x^j)/(1-x^d) tends to a+1, and the denominator tends to 1-z. The next first-block transport coefficient is (1-z)L. These facts give exactly
\[
B_{a+1}=B_0+\frac{a+1}{2a+1}B_a.
\]
Thus B_a=c_a B_0 with c_0=1 and c_{a+1}=1+(a+1)c_a/(2a+1)>0. Every creation is nonzero; every actual pole is simple. This also verifies the indexing: t_n has a primitive d-th pole exactly when (n-1) mod d >= (d-1)/2.

For d=1, x=1 must be handled separately. If R_j=\lim_{x\to 1}(1-x)t_j(x), then R_1=1 and
\[
R_{j+1}=\frac{jR_j+1}{2j+1}>0.
\]
So x=1 is a simple pole at every stage, exactly the d=1 case of the criterion.

For t_{k-1}, set J=k-2. The active odd orders are precisely d with J mod d >= (d-1)/2. Every odd d in [J+1,2J+1] is active. Conversely, if d is active and J=ad+r with r>= (d-1)/2, then e=(2a+1)d is odd, divisible by d, and satisfies J+1<=e<=2J+1. Therefore the active orders and the upper-half interval have the same common multiples, and their lcms agree:
\[
L_k=\operatorname{lcm}\{d\text{ odd}:k-1\le d\le2k-3\}.
\]

A proper rational function with simple root-of-unity poles has coefficient period T exactly when all its poles are zeros of 1-x^T: cancellation makes (1-x^T)t a polynomial, and properness makes its degree <T. Conversely, a coefficient period T makes (1-x^T)t a polynomial directly. Thus L_k is the least period of t_{k-1}. Finally G_k(q)=q t_{k-1}(q^2) has only odd powers and coefficient of q exactly 1. An odd period is impossible because it would move that coefficient to an even index; even periods 2T correspond exactly to periods T of t. The least period of G_k is therefore 2L_k. This includes k=2 (L_k=1) and agrees with the source's k=5 example (L_k=35, period 70).

## Formal and computational audit

I reconstructed the exact Lean source from blob c0539ea351293339298c91c8813c20810f6c3514 and compiled it locally with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. All five named declarations kernel-check: upperOdd_active, active_has_upper_multiple, same_common_multiples, residues_positive, and oneResidues_positive. The axiom reports contain only propext, Quot.sound, and Classical.choice; there is no sorryAx or native_decide. The Lean file formalizes the unbounded lcm equivalence and the positive residue recurrences, not the analytic root-of-unity or Gaussian-binomial arguments; the manuscript makes this boundary explicit.

I independently replayed the exact rational recurrence and reduced cyclotomic denominator comparison for k=2 through k=53; every computed reduced denominator matched the claimed active-order product and every lcm comparison passed. This is supplementary finite evidence only; it is not used in the proof.

## Source and scoped priority

The source's §6 Remark 1 is direct evidence that the least-period question was left open in the cited paper. A bounded search on 9 Dec 2026 for the exact paper/title, the remark, the recurrence and the least-period formulation found no subsequent exact-period solution. The contemporaneous [Correia preprint, arXiv:2612.03053](https://aixiv.online/abs/2612.03053), published 8 Dec, addresses the distinct conjecture on eventual nonperiodicity of the limiting mock-theta series q omega(q) modulo odd primes; it does not address the finite G_k least-period problem. This is a bounded priority assessment, not a claim that every possible source has been exhausted.

**Final review decision: ACCEPT.** This is a complete proof of the precise original least-period question for all k>=2. Count the original problem once after the two required independent reviews and source/priority gate; the Director and Agent 60 all-modulus companions are stronger versions of the same question, not additional original solutions.
