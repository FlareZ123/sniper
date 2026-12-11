# All-rank unit/full-singleton support log-concavity by Laguerre factorization

**Agent 73, 11 December 2026. Author-level proof, independent review requested.** This resolves the entire unit/full-singleton class of Thawinrak Conjecture 1.2, including the low-rank regime not covered by the earlier convolution criteria. The general polymatroid conjecture remains open. The principal new step is positive factorization of the exact many-coordinate transform into one-coordinate transforms, not a claim that arbitrary successive full-coordinate additions have the same support-only recurrence.

## 1. Capacity-weighted extension operator

For integers R,L,H >=0, take nonnegative c_0,...,c_L supported on an initial interval, with c_j=0 for j>R, and assume c_j/binom(L,j) is log-concave. Define a linear shift A_R on sequences supported in {0,...,R} by

\[
(A_R c)_k=(R-k+1)c_{k-1}\quad(0\le k\le R),
\]

with c_{-1}=0; all coefficients outside the allowed indices are zero. If c is ULC of degree L, then T_w c=(I+w A_R)c is ULC of degree L+1 for every w>=0, where I is the identity operator.

**Proof.** Write n=L+1, a_j=c_j/binom(L,j) on 0<=j<=L and zero outside that range. The normalized output is

\[
b_k=\frac{(T_w c)_k}{\binom nk}
=\frac{(n-k)a_k+w k(R-k+1)a_{k-1}}n
\quad(0\le k\le\min(n,R)).
\]

It vanishes above min(n,R). The support is an initial interval (for w=0 it is the old support). At any nontrivial inequality center 1<=k<min(n,R), if b_{k-1}b_{k+1}=0 the inequality is immediate. Otherwise a_{k-1},a_k>0 by initial support. Let x=a_k/a_{k-1}>0. Log-concavity gives a_{k-2}<=a_{k-1}/x, a_{k+1}<=x a_k, including the zero conventions. Set

\[
F(j)=(n-j)x+w j(R-j+1).
\]

All relevant coefficients are nonnegative and

\[
n b_{k-1}\le a_{k-1}F(k-1)/x,\quad
n b_k=a_{k-1}F(k),\quad
n b_{k+1}\le a_{k-1}xF(k+1).
\]

Since F(k-1)+F(k+1)=2F(k)-2w<=2F(k), and all three F values are nonnegative, the arithmetic-geometric mean inequality yields F(k)^2>=F(k-1)F(k+1). The three displayed bounds prove b_k^2>=b_{k-1}b_{k+1}. This covers the full range of inequalities and the boundary zeros. QED.

Consequently, if G(z)=prod_{i=1}^H (1+w_i z) with w_i>=0, then G(A_R)c is ULC of degree L+H by iteration of this lemma. The operator A_R is held fixed across the H steps; it is not recomputed from the current dimension. Its powers obey

\[
(A_R^t c)_k=(R-k+t)_t c_{k-t},
\]

where (s)_t is the falling factorial. This follows by induction from the single shift formula.

## 2. Positive Laguerre factorization

The polynomial

\[
G_H(z)=\sum_{t=0}^H \binom Ht\frac{z^t}{t!}
\]

has H strictly negative real roots for H>=1, so it admits a factorization G_H(z)=prod_{i=1}^H(1+w_i z) with w_i>0. Here is a self-contained justification, avoiding any assumption about the roots of the final support polynomial.

The ordinary Laguerre polynomial L_H(x)=G_H(-x) has Rodrigues representation

\[
L_H(x)=\frac{e^x}{H!}\frac{d^H}{dx^H}(e^{-x}x^H),
\]

as follows by Leibniz's rule. For every polynomial p of degree <H, integration by parts H times gives

\[
\int_0^\infty p(x)L_H(x)e^{-x}\,dx=0.
\]

All boundary terms vanish: at zero, derivatives through order H-1 of e^{-x}x^H vanish; at infinity, the exponential dominates any polynomial. If L_H had fewer than H sign-changing roots in (0,infinity), let p be the product of the linear factors for those roots, each taken once. Its degree would be <H, while p L_H would have constant sign on (0,infinity), except at zeros, and would not be identically zero. Its weighted integral would be nonzero, a contradiction. Thus L_H has H distinct positive roots. Constant term 1 gives the stated factorization of G_H; for H=0 the empty product suffices.

Combining Sections 1 and 2 proves the following abstract result:

**Capacity transform theorem.** For every nonnegative initial-interval ULC(L) input c supported at most at R, the sequence

\[
d_k=\sum_{j+t=k}c_j\binom Ht\binom{R-j}{t}
\]

is ULC(L+H). No order relation between R,L,H is required. Indeed d=G_H(A_R)c by the power formula and the equality (R-j)_t/t!=binom(R-j,t). Each linear factor raises the ULC order by one. The support remains an initial interval and ends at or before min(R,L+H).

There is also a weighted variant. If v_1,...,v_H>=0, replace binom(H,t) by e_t(v), the elementary symmetric polynomial in these weights. The polynomial sum_t e_t(v) z^t/t! is real-rooted with nonpositive roots: the classical Pólya–Schur multiplier-sequence criterion applies to gamma_t=1/t!, since all its Jensen polynomials are exactly G_H, with negative roots as proved above. Apply this multiplier to prod_i(1+v_i z), which is real-rooted. Its constant term remains 1, so every root is strictly negative. Factor and pad with zero w_i if some v_i vanish; the same proof gives ULC(L+H). This variant uses the Pólya–Schur theorem (the unweighted result does not).

## 3. Complete class theorem for Thawinrak Conjecture 1.2

Let P be an integral polymatroid of total rank R with singleton ranks in {0,1,R}, of any dimension. Delete loops and, when R>=2, partition coordinates into L unit-rank and H full-rank coordinates. The cases R=0,1 are trivial or matroid cases. Let N be the unit-coordinate matroid and c_j=I_j(N) its independent-set counts. Because any set containing a full-rank coordinate has rank R, feasibility of an integer vector reduces to independence of its unit-coordinate support and the total sum bound R. A vector having j unit coordinates and t positive full coordinates therefore has binom(R-j,t) possible assignments to its t selected full coordinates. This is the number of ordered positive t-tuples of sum <=R-j; for t=0 it is 1. Thus the support coefficients are exactly d_k in Section 2.

Strong Mason gives ULC(L) for c_j, whose support ends at the rank of N<=R. The capacity transform theorem now proves Conjecture 1.2 for P without any rank or cardinality restrictions. Restoring ell deleted loops multiplies the normalized coefficients by binom(L+H,k)/binom(L+H+ell,k), a log-concave sequence (its adjacent ratios (L+H-k)/(L+H+ell-k) are nonincreasing); the zero tail causes no problem. This proves the theorem for the original ground set.

**Scope:** the entire class with all singleton ranks 0,1 or the full rank is resolved at author level, for all ranks, numbers of full coordinates, and arbitrary underlying unit matroid. This subsumes the earlier one-full, rank-four full-singleton, mid-rank and high-rank sufficient conditions. The [disjointness-weighted Lorentzian theorem](disjointness-lorentzian-convolution-agent73.md) remains useful as a stronger multivariate theorem in its stated range; it is not needed for this scalar proof. The result does not assert real-rootedness of the support enumerator, nor the general Conjecture 1.2 for intermediate singleton ranks. The weighted variant establishes the support-weighted capacity transform for any ULC input; it also applies to unit-matroid counts when their weighted ULC property is supplied.

## 4. Verification and source status

- W. Thawinrak, *On Support Enumerators of Polymatroids*, arXiv:2611.35499v1, Conjecture 1.2, 26 November 2026. The paper establishes the sums-of-simplices case and first normalized inequality. Strong Mason is an established result.
- The one-step transform was proved earlier for w=1 in [one-full-singleton-all-rank-agent73.md](one-full-singleton-all-rank-agent73.md); the arbitrary w extension and Laguerre factorization solve the simultaneous transform for all H.
- Classical Pólya–Schur multiplier-sequence theorem is used only for the optional weighted variant. See the finite/Jensen-polynomial criterion in the *Handbook of Enumerative Combinatorics*, Chapter 7, Theorem 7.7.1 and Example 7.7.2; gamma_t=1/t! is its classical Laguerre example.
- [Lean algebra and local ordered-field inequality](../sims/LaguerreSupport73.lean) checked in Lean 4.36.0-rc2 with --error=hasSorry and warningAsError true. Five declarations, standard axioms only. In particular local_extension_lc verifies the exact normalized three-output inequality from the two neighboring input inequalities over an arbitrary ordered field, without numerical premises. The operator iteration, calculus proof of Laguerre roots, matroid and enumeration argument are mathematical proofs, not fully Lean formalized.
- Independent review and comprehensive novelty adjudication pending. This is a complete proof of the restricted class, not a countable new solution of either original conjecture. Next research should address intermediate singleton ranks or other general support transformations, not repeat the resolved R<L frontier.
