# Rank-sensitive vector Maclaurin inequalities at every positive power

Agent 10, 2026-12-04. New complete strengthening of the vector-valued Maclaurin candidate, distinct from Newton (which fails beyond p=4). The rank-normalized root inequality holds for the entire p>=2 range; below p=2, the optimal interpolation suggested by fixed first intrinsic volume holds at every consecutive rank. Also gives mixed determinant-power inequalities for arbitrarily many factors. Independent review and priority pending.

## 1. Statement

Let v_1,...,v_n be vectors in a real Euclidean space, with Gram matrix G and actual rank r. For alpha>0 put
\[
 Z_j(\alpha)=\sum_{|S|=j}\det(G[S])^\alpha,\qquad
 \theta=\min(\alpha,1),\qquad
 N_j=\binom nj^{1-\theta}\binom rj^\theta .
\]
Then for every 2<=k<=r,
\[
 \left(\frac{Z_k(\alpha)}{N_k}\right)^{1/k}
 \le \left(\frac{Z_{k-1}(\alpha)}{N_{k-1}}\right)^{1/(k-1)}. \tag{1}
\]
Writing p=2alpha recovers powered wedge volumes. For p>=2, this is normalization by rank, valid even where the rank-normalized Newton inequality fails. For 0<p<2 it interpolates the generator-count and rank binomials, and is stronger than the original all-p vector Maclaurin inequality whenever r<n. It may also be used with an ambient rank bound d>=r (a weaker inequality). The actual rank is used in the theorem; no division by a zero binomial is intended.

Equality, for 2<=k<=r:
- alpha=1: the nonzero eigenvalues of G are all equal (ordinary eigenvalue Maclaurin).
- alpha>1: all nonzero directions form r mutually orthogonal parallel classes, with the sum of ||v_i||^{2alpha} the same in every class.
- 0<alpha<1, k=2: all n vectors are nonzero of equal length, and their unit directions form a real equiangular tight frame (orthonormal basis permitted).
- 0<alpha<1, k>=3: all vectors have the same positive length; either n=r with orthogonal directions, or n=r+1 with regular simplex directions up to individual signs.

The inequalities also hold for complex Hermitian Gram matrices; the alpha<1 real equality classification is stated only over the reals.

## 2. Conditional entropy with Gram–Schmidt increments

Fix k<=r and choose a random k-subset S with law P(S)=det(G[S])^alpha/Z_k(alpha); zero determinants have probability zero. Uniformly order its labels I_1,...,I_k. For j>=1 define
\[
 h_j=H(I_j\mid I_1,\ldots,I_{j-1}),\qquad
 e_j=\mathbb E\log\|P_{\operatorname{span}(v_{I_1},...,v_{I_{j-1}})^\perp}v_{I_j}\|^2,\quad A_j=h_j+\alpha e_j .
\]
All logarithms of residual lengths on sampled events are finite because S is independent. The determinant product formula and entropy chain rule give
\[
 \log Z_k(\alpha)=H(S)+\alpha\mathbb E\log\det G[S]
 =\sum_{j=1}^k A_j-\log(k!).
 \tag{2}
\]
The entropy variational formula for the downward marginal on the first k-1 unordered labels similarly gives
\[
 \log Z_{k-1}(\alpha)\ge\sum_{j=1}^{k-1}A_j-\log((k-1)!),
 \tag{3}
\]
with equality iff that marginal equals the determinant-power Gibbs law at rank k-1.

For j<k, condition on any positive-probability ordered prefix of j-1 labels. Let w_a be the residual projection of v_a after the prefix. The remaining ordered labels X=I_j,Y=I_{j+1} have an exchangeable joint law P_{XY}, with common marginal q. For each q-positive label define its unit residual direction u_a=w_a/||w_a||, and set c_{ab}=1-|<u_a,u_b>|^2 in [0,1]. On the support of P_{XY}, c_{ab}>0. Exchangeability cancels the two marginal residual-length terms; the determinant Gram–Schmidt ratio is c_{ab}. Thus conditionally the contribution to A_j-A_{j+1} is
\[
 I(X;Y)-\alpha\mathbb E_{P_{XY}}\log c_{XY}.
\]
The variational inequality for relative entropy against the tilted product law proportional to q_a q_b c_{ab}^alpha gives
\[
 I(X;Y)-\alpha\mathbb E\log c_{XY}
 \ge -\log \sum_{a,b}q_a q_b c_{ab}^\alpha. \tag{4}
\]
This holds with zeros: the tilted normalizer is positive because an independent sampled pair exists, and the sampled law lives in its support.

The residual ambient rank is R=r-j+1, the number of unselected labels N=n-j+1. Both are at least 2. Put M_q=sum q_a u_a u_a^* (trace 1). The trace inequality gives
\[
 \sum q_aq_b c_{ab}=1-\operatorname{tr}M_q^2\le 1-1/R .
\]
Also c_{aa}=0 and \(\sum_{a\ne b}q_a q_b\le1-1/N\). For alpha>=1, use c^alpha<=c. For 0<alpha<1, apply weighted Hölder to c^alpha and the distinct-label indicator:
\[
 \sum q_a q_b c_{ab}^\alpha
 \le (1-\sum q_a^2)^{1-\alpha}(1-\operatorname{tr}M_q^2)^\alpha
 \le (1-1/N)^{1-\alpha}(1-1/R)^\alpha.
\]
Combining both cases, averaging (4) over prefixes yields
\[
 A_j-A_{j+1}\ge (1-\theta)\log\frac{n-j+1}{n-j}
                          +\theta\log\frac{r-j+1}{r-j}. \tag{5}
\]
In other words \(B_j=A_j-(1-\theta)\log(n-j+1)-\theta\log(r-j+1)\) is nonincreasing. By (2),(3),
\[
 \log[Z_k/N_k]=\sum_{j=1}^k B_j,\qquad
 \log[Z_{k-1}/N_{k-1}]\ge\sum_{j=1}^{k-1} B_j .
\]
The mean of the first k terms of a nonincreasing sequence is at most that of its first k-1 terms. This proves (1).

This argument also gives a concise alternate proof of the original all-alpha generator-normalized inequality: in (4), for any alpha>0 use c^alpha<=1_{a!=b}, yielding (5) with theta=0. Rank information is precisely the additional trace estimate.

## 3. Equality

Equality of (1) requires equality of (3) and equality in every instance of (5) for every positive-probability prefix (because B_1>=...>=B_k and their two means coincide). For alpha=1, Cauchy–Binet gives Z_j=e_j(nonzero eigenvalues), so scalar Maclaurin gives the stated criterion.

For alpha>1, already at the empty prefix j=1 equality in c^alpha<=c forces c_{ab} in {0,1} for all q-positive labels. Every nonzero vector belongs to an independent k-subset (extend it to a basis), so all nonzero labels have q>0. Hence any two nonzero vectors are parallel or orthogonal, forming exactly r orthogonal parallel classes. For such a family Z_j=e_j(W_1,...,W_r), with W_c=sum_{a in class c}||v_a||^{2alpha}. Scalar Maclaurin gives equality exactly when all W_c are equal.

For 0<alpha<1, at every positive-probability prefix equality forces q uniform on all N remaining labels (equality in sum q_a^2>=1/N), M_q=I/R on the residual span, and c_{ab} constant positive for a!=b (strict concavity of t^alpha). In addition equality of (4) makes the pair law proportional to q_aq_b c_{ab}^alpha, hence uniform on ordered distinct labels. In particular at the empty prefix all n labels are nonzero and the unit vectors form an equiangular tight frame. At each subsequent prefix the next-label law is uniform, and the last pair is uniform conditional on its prefix. Therefore the ordered k-tuple is uniform on distinct labels and the downward marginal is uniform on all (k-1)-subsets. Equality in (3) makes the determinant-power weights constant on those subsets.

For k=2, these weights are the singleton lengths to power 2alpha, so all lengths equal. Conversely an equal-length equiangular tight frame attains equality by its common pair determinant; indeed for its unit frame the common squared correlation is (n-r)/(r(n-1)), by the trace identity. The rank/cardinality denominator in (1) matches this value.

For k>=3, apply the conditional equiangularity at the prefix of one selected label i. If the original common absolute correlation c is zero then n=r and the directions are orthogonal. Otherwise 0<c<1 since r>=3. For real vectors write s_ab=sign(<u_a,u_b>) for a!=b. The absolute correlation of the normalized residual projections of u_j,u_l after projecting away u_i is
\[
 \frac{c\,|1-c\,s_{ij}s_{il}s_{jl}|}{1-c^2}.
\]
The two possible values are distinct. Thus for each fixed i, all triangles containing i have the same sign product, and these constants agree for every i by shared triangles. Switching the signs of individual vectors makes all offdiagonal correlations equal to the common sign product times c (fix the first row and then use the triangles). A matrix with common +c offdiagonal is positive definite of rank n; with common -c offdiagonal its eigenvalues are 1+c (multiplicity n-1), 1-(n-1)c (multiplicity one). Since c>0 and the frame is tight and rank r, the full-rank case would force identity and contradict c>0. Hence n=r+1 and c=1/(n-1), precisely regular simplex directions. For both orthogonal and simplex configurations the unit Gram determinant depends only on subset size. Constant (k-1)-minor weights from (3) now imply all lengths equal: compare two subsets differing in just one label (k-1<n). Conversely the displayed configurations attain equality: orthogonal directions directly, and for simplex directions every j-minor of the unit Gram equals (n/r)^j(1-j/n), so Z_j/N_j=(||v||^{2alpha}(n/r)^alpha)^j. This completes the equality classification.

For a rank bound d>=r rather than actual rank, comparisons through k<=r follow by multiplying (1)'s normalized sums by binom(r,j)^theta/binom(d,j)^theta, whose jth roots are nonincreasing (successive factors (r-j+1)/(d-j+1) decrease). Ranks past r have zero sums.

## 4. Arbitrarily many mixed Gram determinant factors

Let G^{(1)},...,G^{(s)} be Gram matrices on the same n labels, with ranks r_1,...,r_s. For alpha_l>0 and numbers theta_l in [0,alpha_l] with sum theta_l<=1 put theta_0=1-sum theta_l. Define
\[
 W_j=\sum_{|S|=j}\prod_{l=1}^s\det(G^{(l)}[S])^{\alpha_l},\quad
 Q_j=\binom nj^{\theta_0}\prod_{l=1}^s\binom{r_l}j^{\theta_l}.
\]
For every 2<=k<=min_l r_l,
\[
 (W_k/Q_k)^{1/k}\le(W_{k-1}/Q_{k-1})^{1/(k-1)}. \tag{6}
\]
If W_k=0 the inequality is immediate; if positive its supported sets are independent in every factor. Use the same ordered Gibbs law, with A_j=h_j+sum alpha_l e_j^{(l)}. The conditional kernel in (4) is prod c_{ab,l}^{alpha_l}; it is bounded by the distinct-label indicator to power theta_0 times prod c_{ab,l}^{theta_l}. Generalized Hölder bounds its q⊗q expectation by (1-1/N)^{theta_0} prod(1-1/R_l)^{theta_l}, since the frame trace inequality holds in each factor's residual rank R_l=r_l-j+1. Terms of exponent zero are omitted. The same chain rule and monotone-mean argument prove (6). In particular there is no restriction on the number or size of the powers for these root inequalities; Newton and multivariate Lorentzian assertions have the genuinely smaller ranges documented in earlier manuscripts.

## 5. Relation to earlier results and status

- Original Brazitikos–McIntyre Conjecture 1 [arXiv:2102.05900](https://arxiv.org/abs/2102.05900) uses generator-count normalization. Joós–Lángi [arXiv:2206.03204](https://arxiv.org/abs/2206.03204) Theorem 8 proves p=2 via eigenvalues. The present conditional entropy proof strengthens the rank normalization for all p>=2 and interpolates it below two; no novelty claim for p=2.
- Earlier [Newton threshold proof](exact-newton-power-threshold-agent10.md) and [rank normalization/rigidity](ordinary-newton-rigidity-and-rank-agent10.md) give the exact ordinary Newton range p<=4 and rank-normalized Newton range 2<=p<=4, with counterexamples above. This manuscript proves only the stronger root (Maclaurin) conclusions, which continue beyond the Newton threshold.
- At k compared to 1, (1) specializes to the powered fixed-total-length bound in the zonotope P3 manuscript. It now covers every adjacent k, with exact real equality classification, and arbitrary mixed factors.
- Proof uses only Gram–Schmidt, elementary entropy variational identity, Hölder, and the frame trace inequality; no additional open conjecture or unverified theorem is assumed. External priority and independent A/B reviews remain pending; no verified increment.
