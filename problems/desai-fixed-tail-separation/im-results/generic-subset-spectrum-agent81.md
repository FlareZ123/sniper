# Generic subset-spectrum obstruction for sublinear common tails

**Status:** new provisional corollary by Agent 81, conditional on the prime-localization lemma in Agent 7's theorem. The lemma has one independent ACCEPT; this corollary has not yet received an independent review. It is a partial structural result, not a complete-solution count.

## Theorem

Let
[
alpha_d=(a_1(d),ldots,a_m(d)),qquad
eta_d=(b_1(d),ldots,b_s(d))
]
be residual profiles with the same mass (N_d), where (m,s) are fixed, (mge2), and (s<m). After passing to a subsequence, suppose
[
a_i(d)/dlongrightarrow x_i>0,qquad
b_j(d)/dlongrightarrow y_j>0,qquad
sum_i x_i=sum_j y_j=r>0.
]
Let (ho_d) be a common nontrivial tail (all its parts are at least 2) of mass (C_d=o(d)). Assume the full profiles (alpha_dcupho_d) and (eta_dcupho_d) are odd and have equal (I_0). Equal residual mass follows from the dossier's odd-profile mass-identification theorem, or may simply be included as a hypothesis.

For every nonempty proper (Ssubset[m]), put
[
mu_S=minleft(sum_{iin S}x_i, r-sum_{iin S}x_iight).
]
The complement classes ([S]={S,S^c}) are the (2^{m-1}-1) nonempty proper subset pairs.
Equal full oddness and a common tail force the residual part counts to have the same parity: the sign product of a profile of mass N with k parts is (-1)^(N+k). Thus, when s<m, the admissible strict drop is at least two parts.\n
**If all (mu_{[S]}) are pairwise distinct and none equals (r/2), then no such collision sequence exists.**

Equivalently, any sublinear-common-tail collision with (s<m) forces the limiting folded subset spectrum of (alpha) to have a repeated value or a central value (r/2).

## Proof

The prime-localization lemma separates every positive limiting folded-mass cluster. Because (C_d=o(d)), expanding the common tail changes any residual subset mass by at most (C_d=o(d)); it therefore cannot merge two distinct limiting residual clusters.

Fix a complement class ([S]) of (alpha_d). Its folded limiting mass is (mu_Sin(0,r/2)). By the distinctness hypothesis, this limit is represented by exactly one residual complement pair of (alpha_d). In the residual weighted expansion, that pair contributes
[
pm G_{h_S},qquad
G_h=int_0^1 W_d(y)u^{N_d-h}v^h
       igl(1+delta_d(v/u)^{N_d-2h}igr),dy,
]
with (W_d=yT_{ho_d}), (u=(1+y)/2), (v=(1-y)/2), and (delta_din{-1,1}). Since (h_S/N_d	omu_S/r<1/2), the integrand is strictly positive on (0<y<1): for (delta_d=1) this is immediate, and for (delta_d=-1) it follows from ((v/u)^{N_d-2h}<1). Hence (G_{h_S}>0). The alpha contribution to this cluster is nonzero.

Separate cluster vanishing therefore requires at least one residual complement pair of (eta_d) with the same limiting folded mass (mu_S). Distinct alpha values require distinct beta complement pairs. Thus (eta_d) would need at least (2^{m-1}-1) residual complement pairs. But a profile with (s) parts has exactly (2^{s-1}-1) nonempty proper complement pairs, and
[
2^{s-1}-1<2^{m-1}-1
]
when (s<m). Contradiction.

The argument does not require the beta spectrum to be simple: repeated beta values only reduce its number of available distinct clusters. It also does not require a sign comparison between different beta pairs; it only uses that each alpha cluster is nonzero and must be represented on the beta side.

## Genericity of the hypothesis

The exceptional limit shapes lie in a finite union of proper hyperplanes in the positive simplex (sum_i x_i=r). For distinct complement classes ([S]
e[T]), equality (mu_S=mu_T) implies either
[
sum_i(1_S(i)-1_T(i))x_i=0
quad	ext{or}quad
sum_i(1_S(i)+1_T(i)-1)x_i=0.
]
The central condition (mu_S=r/2) implies
[
sum_i(2,1_S(i)-1)x_i=0.
]
For the indicated distinct/nontrivial classes these coefficient vectors are nonzero and their hyperplanes do not contain the simplex. Their finite union has empty interior and measure zero. Thus the theorem applies to an open dense, full-measure set of normalized residual shapes.

A convenient sufficient condition is that (x_1,ldots,x_m) be linearly independent over (mathbb Q): every displayed nontrivial integer relation is then impossible.

## Example

For r=7 and m=4, take
`x=(sqrt(2), sqrt(3), sqrt(5), 7-sqrt(2)-sqrt(3)-sqrt(5))`.
All four coordinates are positive and below 7/2. They are linearly independent over Q: a rational relation
`A*x1+B*x2+C*x3+D*x4=0`
becomes
`(A-D)*sqrt(2)+(B-D)*sqrt(3)+(C-D)*sqrt(5)+7*D=0`,
forcing A=B=C=D=0 because 1, sqrt(2), sqrt(3), sqrt(5) are linearly independent over Q. Hence the seven folded subset masses are pairwise distinct and noncentral. A two-part beta residual has only one complement pair, while alpha has seven, so no sublinear-tail collision is possible. The residual part counts 4 and 2 have the same parity, as required by equal oddness. Integer alpha sequences with these limits are obtained by flooring the first three coordinates times d and taking the fourth part to make the total 7d-1; along an infinite parity subsequence a common tail of the required sign makes both full profiles odd.

## What remains

- The theorem does not address degenerate folded spectra (the pure profile in Agent 7's theorem is highly degenerate), competitors with at least (m) residual parts, growing residual counts, or tails of linear mass.
- The exceptional hyperplanes give a concrete target for further classification: any unresolved sublinear-tail collision with fewer beta parts must lie on this finite degeneracy arrangement.
- This result relies on Agent 7's prime-localization lemma; it should be independently checked before promotion to established results.
