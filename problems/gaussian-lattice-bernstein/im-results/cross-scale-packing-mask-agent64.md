# Cross-scale weighted packing and disjoint masks for unbounded mixed dyadic width counts

Agent 64, 2026-12-12 UTC, issue #4264. **Author-level proof, independent review and external priority pending.** Extends the bounded-width-count alias theorem and A14's separated bounded-cardinality scale groups. No complete original-problem claim.

## Statement

Fix \(d\ge1,\ 0<p<\infty,\ \kappa\ge1\). Let \(r_j=2^{k_j}\) be distinct occupied dyadic widths, indexed in increasing order; each \(S_j\) is a finite sum of normalized Gaussian translates with centers \(A_j\subset o_j+(r_j/\kappa)\mathbb Z^d\), independently translated grids allowed. Put \(S=\sum_j S_j\), \(n=\sum_j |A_j|\). Partition the occupied widths into blocks \(I_b\) of at most \(B\) distinct widths each. Blocks can interleave in width order, and all group cardinalities and the number of blocks are unbounded. Fix \(0\le \alpha<d\), and a sufficiently small fixed \(c=c_p>0\). For all narrower \(i<j\) in **different blocks**, assume the weighted cross-scale occupancy bound
\[
  \sup_{a\in A_j}\sum_{u\in A_i}e^{-c|a-u|^2/r_j^2}
       \le K (r_j/r_i)^\alpha. \tag{1}
\]
Suppose that every distinct pair of widths in different blocks has ratio at least \(Q=Q(d,p,\kappa,B,\alpha,K)\), sufficiently large. Then, uniformly in the number of widths/blocks, all atom counts and positions, and all coefficients,
\[
 \left(\sum_j\|S_j\|_p^p\right)^{1/p}\le C\|S\|_p,\qquad
 \left(\sum_j\sum_{a\in A_j}|c_{j,a}r_j^{d/p-d}|^p\right)^{1/p}
 \le C'\|S\|_p, \tag{2}
\]
where \(c_{j,a}\) is the mass-normalized Gaussian coefficient. Constants depend only on the stated fixed parameters. In place of the large ratio \(Q\), it suffices to assume (1) with \(K=\epsilon(d,p,\kappa,B,\alpha)>0\) sufficiently small; dyadic separation \(r_j/r_i\ge2\) then suffices for cross-block pairs. Thus large gap or sufficiently small weighted overlap can ensure stability. Only cross-block pairs are tested, not those inside a bounded-width block.

For \(s>0,\ \beta=s/d=1/\tau-1/p\), this gives the full critical Bernstein bound
\[
 \|S\|_{\dot B^s_{\tau,\tau}}\le C n^\beta\|S\|_p
 \quad(p>1),\qquad
 \|S\|_{\dot B^s_{\tau,\tau}}\le C(n/\delta)^\beta\|S\|_{H_p}
 \quad(0<p<1,\ \delta=\operatorname{dist}(d(1/p-1),\mathbb Z)>0). \tag{3}
\]
The sharp \(n\)-exponent at fixed parameters follows from the one-width separated translates for Lebesgue \(p\) and fixed-size moment-canceling packets for Hardy \(p\). We make no full homogeneous assertion at integer Hardy resonance, and no sharp density-constant assertion as \(\kappa\to\infty\).

**Geometric examples.** A sufficient condition for (1) is that every narrower group have at most \(K_0 (R/r_i)^\alpha\) centers in every ball of radius \(R\ge r_i\); Gaussian shell summation proves (1), with \(K=C_{d,p,\alpha}K_0\). This allows width-dependent planes of any dimension \(k\le\alpha<d\), independently rotated or translated, and many sparse sets not lying in any common lower-dimensional flat. More generally even arbitrary dense full-dimensional patches are allowed, as (1) only tests their overlap near actual broader centers. In particular \(|A_i|\le K(r_j/r_i)^\alpha\) for each cross-block pair is sufficient, giving a gap condition tied to actual finer atom counts instead of a fixed group-cardinality bound. Blocks can contain any bounded number of adjacent occupied widths (handled by exact alias extraction), yet there can be arbitrarily many such blocks. The small-\(K\) variant also allows an arbitrarily long sequence of adjacent widths if they have sufficiently small weighted cross-scale overlap; it requires no fixed large scale gap.

## 1. One-width coefficient and Gaussian envelope estimates

At fixed \(\kappa\) a single lattice width has uniform raw coefficient stability, for all \(p>0\). We give the short argument to handle \(p<1\). Rescale width to one, translate offset to zero, and let \(b_a=c_a r^{d/p-d}\) in physical normalization. The one-width self-envelope proved in [bounded dyadic width alias theorem](bounded-dyadic-width-alias-agent64.md), equations (7) and the scalar absorption below it, yields for every sufficiently large \(D\)
\[
 |S(x)|^p\le C_{d,p,\kappa,D}\int(1+|x-y|)^{-D}|S(y)|^p\,dy
\]
at unit width. For \(p\ge1\) use the positive kernel in (7) and Hölder; for \(p<1\) use the \(Z_x,U_x\) absorption with arbitrarily large \(a\). Hence the unit-width samples at \(k/\kappa,\ k\in\mathbb Z^d\), have \(\ell^p\)-norm bounded by \(C\|S\|_p\), since the sum of the positive polynomial kernel over the lattice is uniformly bounded in \(y\).

The sample sequence is the convolution of the finitely supported coefficient sequence with \(\pi^{-d/2}e^{-|k|^2/\kappa^2}\). Its periodic Fourier symbol is strictly positive by Gaussian Poisson summation. The reciprocal is smooth periodic, so its Fourier coefficients decrease faster than any power; convolution with these coefficients is bounded on every \(\ell^p,\ p>0\), by Young for \(p\ge1\) and \(p\)-subadditivity for \(p<1\). The inverse identity is valid on the finite coefficient sequence and its absolutely summable convolution, so this recovers the coefficients exactly. Rescaling back proves
\[
 \sum_{a\in A_j}|b_{j,a}|^p\le C_\kappa\|S_j\|_p^p,\qquad
 b_{j,a}=c_{j,a}r_j^{d/p-d}. \tag{4}
\]
Constants may depend on \(d,p\). The reverse bound follows from lattice packing and the Gaussian envelope
\[
 |S_j(x)|^p\le C_\kappa r_j^{-d}\sum_{a\in A_j}|b_{j,a}|^p e^{-c_0|x-a|^2/r_j^2}, \tag{5}
\]
where one may take \(c_0=\min(p/2,1/2)>0\). Indeed for \(p\le1\) use subadditivity. For \(p>1\) split each Gaussian into two equal exponents, use weighted Hölder and the uniform Gaussian lattice sum. Integrating gives the reverse bound. Fix \(c=c_0/2\) in (1).

For each block write \(G_b=\sum_{j\in I_b}S_j,\ a_b=\|G_b\|_p\). The [bounded dyadic width alias theorem](bounded-dyadic-width-alias-agent64.md), frozen proof blob 0b3f929845b1d927b6c94d6c5db235a5909582c5, applies within every block, without any requirement on width gaps inside it other than dyadic ratios. Combined with (4) it gives
\[
 \sum_{j\in I_b}\sum_{a\in A_j}|b_{j,a}|^p\le C_* a_b^p,\qquad
 \sum_{j\in I_b}\|S_j\|_p^p\le C_* a_b^p. \tag{6}
\]
All dependence on \(B,\kappa,d,p\) in this proof is allowed in \(C_*\). There is no bound on the number of translates in a block.

## 2. Interleaving-block masks

Choose \(0<\theta<1-\alpha/d\), so \(\eta=d(1-\theta)-\alpha>0\). Choose \(L\ge1\) large, to be fixed before \(Q\) or \(\epsilon\). At each width form its own neighborhood
\[
 D_j=\bigcup_{a\in A_j}B(a,Lr_j).
\]
For \(i<j\) in different blocks, inflate the narrower neighborhood to
\[
 F_{ij}=\bigcup_{u\in A_i} B(u,Lr_i(r_j/r_i)^\theta).
\]
Let \(E_j=D_j\setminus\bigcup_{i<j,\ I(i)\ne I(j)} F_{ij}\), and \(E_b=\bigcup_{j\in I_b}E_j\). Here \(I(j)\) denotes the block label of width \(j\). The sets \(E_b\) for different blocks are pairwise disjoint: if one point lies in \(E_i\cap E_j\) with \(i<j\) in distinct blocks, it belongs to \(D_i\subset F_{ij}\), which was excluded from \(E_j\). This works even for interleaving blocks.

By (5), the mass outside \(D_j\) is at most \(C e^{-c_1 L^2}\sum_a|b_{j,a}|^p\). For the mass removed by \(F_{ij}\), put \(R=r_j/r_i>1\). Each inflated fine ball has radius \(Lr_jR^{-(1-\theta)}\le Lr_j\). For \(x\) in that ball about \(u\),
\[
 |x-a|^2\ge |u-a|^2/2-|x-u|^2
\]
and its volume is \(C_dL^d r_j^d R^{-d(1-\theta)}\). Integrate (5), sum over these balls, and apply (1). We get
\[
 \int_{F_{ij}}|S_j|^p
 \le C_L K R^{-\eta}\sum_{a\in A_j}|b_{j,a}|^p. \tag{7}
\]
Here and below \(C_L\) may grow rapidly with \(L\) but is independent of \(Q,K,n\). For a fixed \(j\), the width ratios of the narrower groups run through a subset of powers of two. In the gap case sum the right side for powers \(R\ge Q\); in the small-\(K\) case sum all powers \(R\ge2\). Thus
\[
 \int_{E_j^c}|S_j|^p
 \le \big(C e^{-c_1L^2}+C_LK\sum_{\ell\ge q}2^{-\eta\ell}\big)
       \sum_a |b_{j,a}|^p,\quad q=\max(1,\lceil\log_2 Q\rceil). \tag{8}
\]
For \(p>1\) the elementary finite-sum inequality \(|\sum_{j\in I_b}z_j|^p\le B^{p-1}\sum_j|z_j|^p\), and for \(p\le1\) subadditivity, bound the mass of \(G_b\) outside \(E_b\) using (8) and (6): \(E_b^c\subset E_j^c\) for every member \(j\). Choose \(L\) large enough for the first term to be small, and \(Q\) large enough (or \(K=\epsilon\) small enough with \(q=1\)) for the second. In particular
\[
 \|1_{E_b}G_b\|_p^p\ge \tfrac34 a_b^p. \tag{9}
\]

## 3. Off-block leakage and absorption

For \(i<j\) in different blocks, there are two directional estimates. On \(E_j\), all points are outside distance \(Lr_iR^\theta\) from every center of the narrower \(S_i\), hence (5) gives
\[
 \int_{E_j}|S_i|^p\le C e^{-c_1 L^2 R^{2\theta}}\sum_{u\in A_i}|b_{i,u}|^p. \tag{10}
\]
On \(E_i\subset D_i\), the broader \(S_j\) contributes at most
\[
 \int_{E_i}|S_j|^p
 \le C_L K R^{-(d-\alpha)}\sum_{a\in A_j}|b_{j,a}|^p. \tag{11}
\]
This follows from the same weighted-ball integral as (7) but with uninflated radius \(Lr_i\). It is important that (11) only needs occupancy about actual broader centers; fine sites can be dense elsewhere.

Define the nonnegative interaction weight for \(i\ne j\) in different blocks, with first index the receiving mask, second the contributing width:
\[
 \omega_{ij}=
 \begin{cases}
  C e^{-c_1L^2(r_i/r_j)^{2\theta}},& j<i,\\
  C_LK(r_j/r_i)^{-(d-\alpha)},& j>i .
 \end{cases}
\]
Let \(\omega_{ij}=0\) inside a block. By (10),(11), the finite-sum inequality and (6),
\[
 \|1_{E_b}G_c\|_p^p\le C_*\left(\sum_{i\in I_b,\ j\in I_c}\omega_{ij}\right)a_c^p,\qquad c\ne b. \tag{12}
\]
For each fixed width the sum of either a row or column of \(\omega^\rho\), \(\rho=1\) or \(1/p\), is bounded by the geometric-tail expression
\[
 T_\rho\le C_\rho\sum_{\ell\ge q} e^{-\rho c_1 L^2 2^{2\theta\ell}}
       +(C_LK)^\rho\sum_{\ell\ge q} 2^{-\rho(d-\alpha)\ell}. \tag{13}
\]
No bound on the number of occupied widths is needed: there is at most one width at each signed dyadic level relative to a fixed width. Aggregating by blocks of size at most \(B\) costs at most \(B\) in the row/column sums of the corresponding block matrix. For \(p\ge1\), use \((\sum\omega_{ij})^{1/p}\le\sum\omega_{ij}^{1/p}\). Thus the matrix of \(p\)-norm leakage coefficients has row and column sums at most \(C_*^{1/p} B T_{1/p}\); its operator norm on finite \(\ell^p\) is at most that quantity by weighted Hölder (or the elementary Schur test). If \(0<p\le1\), sum (12) in \(b\) for each \(c\); its column sum is at most \(C_* B T_1\) on the \(p\)-powers.

For \(p\ge1\), triangle on \(E_b\) and (9) give
\[
 (3/4)^{1/p}a_b\le \|1_{E_b}S\|_p+\sum_{c\ne b}\|1_{E_b}G_c\|_p.
\]
Take the \(\ell^p\) norm and absorb the matrix norm from (13) (choose \(Q\) large enough). For \(0<p<1\), use
\[
 \tfrac34 a_b^p\le \|1_{E_b}S\|_p^p+\sum_{c\ne b}\|1_{E_b}G_c\|_p^p
\]
and sum before absorption. In the small-\(K\) variant choose \(L\) large enough for the first term of (13) with \(q=1\), as well as (8), and then choose \(\epsilon\) small enough for all remaining terms. By pairwise disjointness of the block masks, \(\sum_b\|1_{E_b}S\|_p^p\le\|S\|_p^p\). We obtain \((\sum_b a_b^p)^{1/p}\le C\|S\|_p\). Combine with (6) to prove both estimates (2). This is an exact physical-space proof: neither a claim of global mixed dictionary coefficient stability nor a quasi-Banach convolution argument is being made.

### Extra Hardy-range gluing version

For \(0<p\le1\) the proof does not actually require bounded block size if each block has a given uniform internal strong width-group estimate \(\sum_{j\in I_b}\|S_j\|_p^p\le C_*\|G_b\|_p^p\). Indeed (8),(9) use subadditivity without the block size factor. In (12), retain the actual coefficient sum for each contributing width \(j\), instead of replacing each by the whole block amplitude. When summing over receiving blocks all their member widths are distinct; the column sum of \(\omega\) is bounded by \(T_1\) in (13) and thus there is no \(B\) factor. The same absorption works. This glues any previously stable width subdictionary at fixed \(\kappa,p\) (e.g. internally a common proper affine flat with log-separated widths, or finite transverse layers) even if blocks interleave and each has arbitrarily many occupied widths, provided the cross-block occupancy condition holds. For \(p>1\) this extra version would require further internal absolute-synthesis bounds; we do not claim it just from the strong group estimate.

## 4. Bernstein consequence

For \(0<p<1\) use the abstract exact localized-profile criterion in [A14 separated width profile tree](separated-width-profile-tree-agent14.md), blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1, Theorem B. Each original Gaussian is already a uniformly localized Schwartz profile at radius \(r_j\), with amplitude \(|b_{j,a}|\) and constant phase included in its profile. There are exactly \(n\) profiles, and (2) bounds their \(\ell^p\)-amplitudes by \(C\|S\|_p\le C\|S\|_{H_p}\). The criterion proves (3), including its noninteger-resonance restriction. One can instead use the exact heterogeneous common-width profiles of A80 and replace \(n\) by their capped budget \(M\), whenever that is convenient; at fixed density \(n\) already suffices and the stability constant is not sharp in \(\kappa\).

For \(p>1\), to avoid needing a separate abstract arbitrary-profile theorem, take a fixed annular Schwartz kernel \(\phi_t\) at dyadic scale \(t\). Put \(u_j=\|S_j\|_p,\ n_j=|A_j|\). We verify
\[
 t^{-s}\|\phi_t*S_j\|_\tau\le C n_j^\beta u_j
 \begin{cases}
 (t/r_j)^A,&t\le r_j,\\
 (r_j/t)^{c_2},&t\ge r_j,
 \end{cases} \tag{14}
\]
for fixed \(A>0,\ c_2=\min(s,d(1-1/p))>0\). If \(\tau\ge1\), synthesis at the one width, using the lattice packing estimate as in (5) now for \(\tau\), gives \(\|\partial^\nu S_j\|_\tau\le C r_j^{s-|\nu|}\|b_j\|_{\ell^\tau}\). For \(t\ge r_j\), Young gives (14) with exponent \(s\). For \(t\le r_j\), Taylor cancellation of \(\phi\) to sufficiently high order followed by Minkowski and the derivative estimate gives \(C(t/r_j)^A\|b_j\|_{\ell^\tau}\), with arbitrarily large fixed \(A\). If \(0<\tau<1\), sum the \(\tau\)-powers of individual atom estimates; for \(t\le r_j\) uniform Schwartz fine-band decay gives arbitrary \(A\), while for \(t\ge r_j\) direct convolution of the Gaussian mass and annular Schwartz kernel gives \(t^{-s}\|\phi_t*g_{r_j}\|_\tau |c_{j,a}|\le C(r_j/t)^{d(1-1/p)}|b_{j,a}|\). The latter follows from the bound \(C_N t^{-d}(1+|x|/t)^{-N}\) when \(r_j\le t\). Finally \(\|b_j\|_{\ell^\tau}\le n_j^\beta\|b_j\|_{\ell^p}\le C n_j^\beta u_j\) by (4).

If \(\tau\le1\), sum (14) to the \(\tau\) power over bands and widths using subadditivity; if \(\tau>1\), use the triangle inequality at each band and discrete Young on dyadic levels, since the width levels are distinct and the two-sided geometric decay in (14) is summable. In either case the full norm is at most \(C(\sum_j(n_j^\beta u_j)^\tau)^{1/\tau}\). Hölder with \(1/\tau=1/p+\beta\) gives \(C n^\beta(\sum_j u_j^p)^{1/p}\). Apply (2), proving (3).

## Scope

This closes the sharp fixed-density \(n\)-growth for a new unbounded-scale-count family with unbounded cardinality per width and arbitrary overlap within a bounded-count block. The weighted packing criterion does not follow automatically for arbitrary mixed-width dictionaries: a fine grid filling a broader ball has occupancy of order \((r_j/r_i)^d\), excluded by \(\alpha<d\). Such dense refinement is exactly the cancellation regime implicated by A9's fine-scale density obstruction. A solution for the unrestricted dictionary still needs a stable **compensated** refinement construction, or a proof bypassing group stability. The supporting Lean file [ScaleMask64.lean](../sims/ScaleMask64.lean) checks six discrete mask-disjointness, block-complement, inflation-budget and finite-sum lemmas (Lean 4.36.0-rc2, --error=hasSorry, standard axioms only); the analytic argument is not formalized. No original-problem count change.
