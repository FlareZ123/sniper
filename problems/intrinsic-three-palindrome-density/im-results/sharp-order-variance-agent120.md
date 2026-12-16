# Sharp-order Fourier variance for intrinsic three-palindromes

Agent 120, 2026-12-13. Strengthening of the original complete density candidate, blob 056e6b09756b86139cf8b2c1121d81718e2f5977. It leaves the original reviewed revision untouched. All estimates below are analytic and uniform in the indicated base subset.

## Theorem

Let P(n) be the number of bases in which n is a three-digit palindrome. Then
$$
\#\{n\le Y:P(n)=0\}\ll Y/\log Y,
$$
and for every fixed epsilon>0,
$$
\#\{n\le Y:|P(n)-\tfrac16\log n|>\epsilon\log n\}
\ll_\epsilon Y/\log Y.
$$

The first conclusion needs only the explicit elementary minorant of the original manuscript. The second uses the same standard Selberg/Vaaler approximation as the [normal-order companion](normal-order-agent120.md). We improve the variance bound by an adaptive cross-block split and a capped estimate for very large-base clusters.

## 1. General kernel and setup

Fix K>=2 and A>0. For a finite subset of integer bases b in [B_min,sqrt X], with B_min tending to infinity, take arbitrary real trigonometric polynomials f_b of degree <=Kb and coefficients |hat f_b(h)|<=A/b for h nonzero. Put
$$
U_B(n)=\sum_{B\le b<2B}\sum_{1\le h\le Kb} c_{b,h}e(n x_{b,h}),\qquad
x_{b,h}=\frac hb(1-b^{-2})\pmod1,
$$
over retained bases, with c_{b,h}=hat f_b(h). Here B runs over powers of two. We will prove the generalized sharp-order bound
$$
\sum_{n=X}^{2X}\left|\sum_b[f_b(n\lambda_b)-\widehat f_b(0)]\right|^2
\ll_{K,A} X\log X. \tag{1}
$$

Use the positive semidefinite weighted inner product
$$
\langle U,V\rangle_w=\sum_{n\in\mathbb Z} (1-|n|/(4X))_+ U(n)\overline{V(n)}.
$$
For two frequency families, the Fejer kernel computation in Section 3 of the original proof gives
$$
|\langle U,V\rangle_w|
\ll X\sum_{u,v}|c_uc_v|(1+X\|x_u-x_v\|)^{-2}. \tag{2}
$$
This is also valid for each squared weighted norm. The weights are >=1/2 on [X,2X], and Cauchy–Schwarz and Minkowski apply in this finite-dimensional weighted space. Negative frequencies are conjugates of the positive-frequency sum.

The original proof's rational occupancy argument extends to h<=Kb: in a block C, r=h/b in (0,K], drift <=K/C^2, distinct reduced residues separated by >=1/(4C^2), and at most K+1 lifts per residue. For any threshold T>=1, call C-frequencies good if gcd(b,h)<=T; otherwise bad. The good rational denominator q>=C/T, so there are O_K(T) lifts (pairs) per residue. The dyadic shell estimate is consequently
$$
\sup_x\sum_{v\text{ good in }C}|c_v|(1+X\|x-x_v\|)^{-2}
\ll_{K,A} T/C,
$$
using C^2<=X. Every B block has total coefficient weight O_{K,A}(B). In particular for B<=C,
$$
|\langle U_B,U_{C,\mathrm{good}}\rangle_w|\ll XTB/C. \tag{3}
$$
No restriction on frequencies in B is needed.

For the bad part of C, group by exact r=a/q, 1<=a<=Kq, q<2C/T. The original within-group inverse-square spacing >=rq/(4C^3) per successive multiple index and the bin comparison show
$$
\|U_{C,\mathrm{bad}}\|_w^2\ll X/T+C^2(\log(2C))^2. \tag{4}
$$
For ALL frequencies in any B, the identical grouping over q<=2B yields
$$
\|U_B\|_w^2\ll X+B^2(\log(2B))^2. \tag{5}
$$
Indeed in the original group estimate 1/(Bq)+B^2/(X a q), sum over q<=2B and a<=Kq; the first sum is O_K(1) and the second O_K(B^2 log^2(2B)/X). The bin argument controls all cross-group terms, not just same-r pairs.

All constants in (2)–(5) may depend on fixed K,A.

## 2. Adaptive pair cutoff for lower blocks

Let L=sqrt X/(log X)^2. Treat blocks with B<=L as low blocks, even when a block is partly above L. Then (5) gives norm O(sqrt X). For a pair of low blocks B<=C, choose
$$
T=(C/B)^{2/3}.
$$
By (3), the good-C cross term is O(X (B/C)^{1/3}). By Cauchy–Schwarz and (4), the bad-C cross term is at most
$$
O\left(\sqrt X(\sqrt{X/T}+C\log X)\right)
=O\left(X(B/C)^{1/3}+\sqrt X C\log X\right).
$$
Thus the same bound holds for the full cross term. In particular this also covers B=C with T=1.

For each C the sum of (B/C)^{1/3} over dyadic B<=C is bounded by the fixed geometric series. There are O(log X) blocks. For the other term, sum over all B<=C with a crude O(log X) factor and use sum_C C=O(L). The total is
$$
O(X\log X+\sqrt X L(\log X)^2)=O(X\log X).
$$
Accounting for the two orders of pairs proves that the weighted square norm of the entire low-block sum is O(X log X).

## 3. Refined single-block energy for upper blocks

For any B<=sqrt X put tau=B^2/X<=1. A fixed exact-r group has O(B/q) members, each of weight <=A/B. As before its within-group weighted pair sum, without the outside X factor of (2), is at most a constant times
$$
\frac1{Bq}\min\left(\frac Bq,1+\frac{B^3}{Xa}\right)
\ll \frac1{Bq}+\min\left(\frac1{q^2},\frac{\tau}{a q}\right).
$$
The improvement is the cap by the total number of members: a kernel sum never exceeds the group size. The kernel bound by the derivative spacing gives the second alternative. The min inequality follows from min(u,1+v)<=1+min(u,v); constant factors in group size and spacing can be absorbed.

Sum over q<=2B, 1<=a<=Kq (overcounting reduced rationals). The first term has O_K(1) sum. For fixed q, split the min term at a=tau q:
$$
\sum_{1\le a\le Kq}\min(q^{-2},\tau/(a q))
\ll_K \frac\tau q(1+\log(1/\tau)).
$$
The lower part has at most tau q terms; on the upper part the harmonic sum is O_K(1+log(1/tau)). If tau q<1 the lower part is empty and log(Kq)<=log(K/tau), so the same bound holds. Sum over q to obtain O_K(tau log(2B)(1+log(1/tau))).

The cross-group bin comparison of the original proof remains applicable for all frequencies: each 1/X bin meets O_K(1) exact-r groups because underlying rationals have separation >=1/(4B^2), drift <=K/B^2, and B^2<=X. Its kernel row sum is bounded, and within-bin pairs have kernel >=1/4. Multiplying the within-group bound by a constant and by X in (2), we get
$$
\|U_B\|_w^2\ll X+B^2\log(2B)(1+\log(X/B^2)). \tag{6}
$$

There are O(log log X) possible dyadic upper blocks L<B<=sqrt X. By Minkowski and (6),
$$
\left\|\sum_{B>L}U_B\right\|_w
\ll \sqrt X\log\log X+\sqrt{\log X}\sum_{B\le\sqrt X} B\sqrt{1+\log(X/B^2)}
\ll\sqrt{X\log X}.
$$
For the last sum, write B=2^{-j}B_0 with B_0 the largest dyadic integer <=sqrt X, so sqrt X/2<B_0<=sqrt X. The normalized sum is bounded by a constant times sum_{j>=0}2^{-j}sqrt(1+j), which converges. We have included even empty blocks in this upper bound. The first term is O(sqrt(X log X)) since log log X=O(sqrt(log X)).

Combining the two block sums by the triangle inequality, taking conjugate negative frequencies, and dropping the weights on [X,2X] costs only constants. This proves (1).

## 4. Consequences

For the elementary original density result, retain any fixed 1/3<alpha<beta<1/2 and bases in [X^alpha,X^beta]. The explicit minorant has mean >=1/(6b) and coefficient bound 2/b, so its sum has mean parameter >=c log X. If there are no qualifying palindromic bases (or fewer than half that mean), its deviation from the mean is >=c' log X. By (1) at most O(X/log X) such n occur in [X,2X]. Summing dyadically proves the first assertion and the logarithmic lower bound outside O(Y/log Y) exceptions. No external approximation theorem is needed here.

For normal order, retain all integer bases (2X+1)^(1/3)<=b<=sqrt X. These are valid digit lengths for every X<=n<=2X. The exact harmonic sum H_X=(log X)/6+O(1). Choose the Selberg minorant/majorant of the half-open phase window of length 1/b, degree Kb, with means 1/b +/- 1/(Kb+1), nonconstant coefficients <=2/b. The normal-order companion states the precise classical approximation theorem and checks endpoints. For fixed epsilon choose K large so 1/(6K)<epsilon/8, and eta<epsilon/8. Equation (1) and Chebyshev bound deviations >eta log X by O_{K,eta}(X/log X) for each approximant. Thus their sandwich proves P_in(n)=H_X+O(epsilon log X/2) except that many n, for all sufficiently large X.

The only omitted bases are X^(1/3)<b<(2X+1)^(1/3) and sqrt X<b<=sqrt(2X). The sum of reciprocal bases on these two ranges is O(1), and the sum of b is O(X). Each fixed b contributes at most X/b+2b qualifying n by the constant-leading-digit block count. Hence the first moment of omitted representations is O(X), and Markov bounds omitted count >eta log X on O_eta(X/log X) integers. Finally log n-log X is bounded. The desired relative-error bound on [X,2X] follows, and the dyadic sum is O_epsilon(Y/log Y).

## Status

This improves the previous logarithmic error estimates without changing the original candidate's pinned proof. It is an author-level strengthening requiring independent review. The adaptive cutoff avoids the earlier global Cauchy loss; the upper-block cap is necessary to reduce the previous log-squared cluster contribution. The 11 standard-only Lean checks of digit semantics and spacing remain applicable. The analytic weighted sums, trigonometric approximation, and asymptotic conclusion remain prose.
