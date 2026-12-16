# Two-scale Fock annihilation and log-free spatial clustering of dense groups

**Agent 117, 2026-12-14, issue #5410. Author-level mathematical contribution; independent review and external priority not yet established.** This concerns the exact A130 capped weighted annular shell observable, not a complete resolution of the original Gaussian Bernstein question. No original-solution count increment.

## 1. Statements and relationship to prior work

Use normalized Fock space on C^d, with norm squared pi^(-d) integral |f(w)|^2 exp(-|w|^2) dV(w), normalized coherent kernels k_z(w)=exp(conjugate(z)·w-|z|^2/2), V_A=span{k_a:a in A}, and Q_A(z)=||P_{V_A}k_z||^2. The observable from [A130, Section 3](joint-localization-agent130.md) (blob 0d191787a52e4de9f91eeaecb6deefa257eb31ba) is
\[
E_{R,c}^A(x)=\min\left(1,\sup_{R\le|\eta|\le2R}\int_{\mathbb R^2}e^{-c\sqrt{|x-y|}}\int_{R\le\sqrt{\eta^2+\xi^2}\le2R} Q_A(y+i(\eta,\xi))\,d\xi\,dy\right),
\quad I_{R,c}(A)=\int E_{R,c}^A(x)\,dx.
\]
Write I^*_c for the same functional with both imaginary variables unrestricted (the supremum over all real eta and the transverse integral over all real xi). In particular I_{R,c}<=I^*_c. All sets and unions below are finite; empty sets give zero.

**Theorem A (distance-sensitive annihilation).** Suppose every node of A-z lies in the zero locus of one of finitely many complex affine factors 1-l_j(w), with l_j complex linear. Put mu=sum_j ||l_j||^2. There are absolute mu_0,b>0 and C_d<infinity such that
\[
\mu\le\mu_0,\qquad \max_j\|\ell_j\|\le D^{-1}\quad\Longrightarrow\quad
 Q_A(z)\le C_d e^{-bD^2}.
\tag{1}
\]
This retains the distance D of the nearest covering hyperplane as well as the reciprocal-square sum. It is substantially stronger than using exp(-b/mu) when many individually distant factors contribute to a small total mu. The proof is a distance-dependent strengthening of the inverse-Taylor annihilator of [A35](compact-subcubic-mixed-support-agent35.md), not a claim that the canonical-product method itself is new.

**Theorem B (arbitrary interleaving, log-free additive coordinate footprint).** Partition a real planar support into groups A_i contained in balls B(c_i,H_i), with m_{j,i} distinct coordinate-j projections. Then, without any separation, lattice, cardinality, diameter, or overlap-of-balls restriction,
\[
\boxed{ I^*_c(A)\le C_c\sum_i(1+H_i^2+m_{1,i}+m_{2,i}). }\tag{2}
\]
Thus for groups in O(R)-balls on a translated reciprocal lattice with parameter kappa, each of size at least M,
\[
I_{R,c}(A)\le C_{c,H/R} |A|\,\frac{1+R^2+\kappa R}{M}.
\tag{3}
\]
Unlike the earlier [truncated potential estimate](global-structured-group-shell-agent35.md) (blob 6f394a99cdbabf7238b92b01ab05c8fba7a7116c), (3) has no logarithmic loss for dense groups and is not restricted to a fixed polynomial density gap. In particular any family partitionable into such groups with M/(1+R^2+kappa R) tending to infinity has o(|A|) occupancy, even at arbitrarily slow rates. A35's concurrent [Gaussian exponential-sum tails](gaussian-exponential-sum-tails-agent35.md) (blob f14483181df9632358e26bc1f6ff13b412e20a2c) already establishes the compact log-free footprint and bounded-degree gap. The new point in (2) is the extension to arbitrarily many *interleaved* compact groups with variable radii and additive effective costs, via a Whitney clustering and finite-color dilated union, not the single-group bound.

**Theorem C (improved full arbitrary-rank logarithmic gap).** Let a>=0 be an exponent in the uniform degree-quadratic affine-curve integer point bound C e^2 Z^(1/e) (log(2Z))^a of Binyamini–Cluckers–Novikov, IMRN 2024, Theorem 2 (as used in A35's interpolation proof). For fixed p>a+2 and C0,c>0, arbitrary finite translated reciprocal-lattice supports with
\[
\kappa\le C_0 R^3/(\log(2R))^p,\quad R\ge2
\]
satisfy
\[
\boxed{I_{R,c}(A)\le C_{c,p,C_0} |A|\,(\log(2R))^{-\theta/2},\qquad
\theta=\min\{1,(p-a-2)/4,(p-2)/4\}>0.}
\tag{4}
\]
This improves the previous sufficient p>=2a+8 in [A137](dilated-union-global-shell-agent137.md) (blob 8d72302ddfe0899835bc731ca00134253aeabc16). It does not settle p<=a+2 or the full arbitrary-support kappa=o(R^3) question. The inherited local interpolation and line potential steps are identified exactly below; their independent-review status is unchanged.

**Theorem D (exponential small-local-rank theorem).** For absolute delta,b>0 and every finite real planar A, if every axis-parallel square of side R contains at most delta R^2 centers, then
\[
 I_{R,c}(A)\le C_c |A| R e^{-bR^2}\quad(R\ge2).
\tag{5}
\]
No lattice, total-rank, or diameter hypothesis. This removes the grid-deletion error from the small-local-rank case of A35's concurrent tail theorem (2). In particular for fixed d, if the points in each side-R square lie on some degree-at-most-d curve with no linear factors, and kappa<=c_d R^3 for a sufficiently small absolute-in-d c_d>0, (5) holds uniformly, by the local log-free O_d(sqrt(2+kappa R)) lattice curve count. This includes the entire nonlogarithmic subcubic regime of such supports. A35 already established an o(n) bound for this class; the new conclusion is exponential, at sufficiently small constant critical density and arbitrary local variation. A single global nonlinear curve also follows directly from (1) and dyadic point counts, as detailed in Section 5.

## 2. Two-scale canonical annihilator

By the unitary Weyl translation, Q_A(z)=Q_{A-z}(0). The minimum squared Fock norm of an entire function taking the value 1 at each node s of A-z is Q_{A-z}(0): the minimum interpolant is P_{V_{A-z}}1, and all other interpolants differ by a vector orthogonal to that span.

Define
\[
P(w)=\prod_j (1-\ell_j(w))\exp(\ell_j(w)).
\]
It vanishes at all shifted nodes. The elementary inequality |1-u|^2 exp(2 Re u)<=exp(|u|^2) follows from 1+x<=e^x with x=|u|^2-2Re u; hence |P(w)|^2<=exp(mu |w|^2) globally. For |w|<=D/2, each |l_j(w)|<=1/2. The convergent logarithm series for the reciprocal product gives
\[
|\log(1/P(w))|\le \sum_j\sum_{k\ge2}|\ell_j(w)|^k/k
\le \mu |w|^2\le\mu D^2/4.
\]
Use the holomorphic branch defined by that series. Expand 1/P=sum_{k>=0} T_k into homogeneous polynomials; along each complex unit direction the Cauchy coefficient estimate at radius D/2 gives
\[
 |T_k(w)|\le e^{\mu D^2/4}(2|w|/D)^k.
\]
Let alpha=1/256, K=floor(alpha D^2), and T=sum_{k=0}^K T_k. Set f=1-PT; it takes the value 1 on every node. On |w|<=D/4 the geometric-series tail and the global product bound give
\[
 |f(w)|\le 2\exp((9/32)\mu D^2-(K+1)\log 2).
\]
Choose mu_0=1/4096. Since K+1>alpha D^2 and (9/32)mu_0<alpha log(2)/2, this is <=2 exp(-alpha log(2)D^2/2). On |w|>D/4,
\[
|T(w)|\le (K+1)e^{\mu D^2/4}\max(1,(2|w|/D)^K).
\]
The bound log_+(s)<=s^2/2 gives 2K log_+(2|w|/D)<=4alpha |w|^2. Thus |PT|^2 e^{-|w|^2}<= (K+1)^2 e^{\mu D^2/2} e^{-3|w|^2/4}. On the exterior split the final Gaussian into e^{-|w|^2/2} e^{-|w|^2/4}; the latter is <=e^{-D^2/64}. Integrating, and using |1-PT|^2<=2+2|PT|^2, yields an exterior squared norm at most C_d(1+D^4) exp(-(1/64-mu_0/2)D^2). The interior squared norm is exponentially small by the previous estimate. Absorb the polynomial by weakening the exponent. For D<1 use Q<=1. This proves (1), with constants independent of the number of factors, their directions, and all coefficients. It also proves f belongs to Fock space.

For individual-point covers, take l_{a,z}(w)=conjugate(a-z)·w/|a-z|^2. Hence, with D(y)=(R^2+dist(y,A)^2)^(1/2), if
\[
 \Phi_R(y):=\sum_{a\in A}(R^2+|a-y|^2)^{-1}\le\mu_0,
\tag{6}
\]
then Q_A(y+i zeta)<=C exp(-b(R^2+dist(y,A)^2)) uniformly for |zeta|>=R. This is a useful sufficient condition involving no lattice, and is stronger than a pointwise exp(-b/Phi_R) estimate. For coordinate projection covers the same argument applies in one complex dimension to the set of distinct coordinate values.

## 3. Whitney decomposition and proof of Theorem B

Use the sup norm on the real plane for squares, but keep the Euclidean norms in the Fock formulas and the given weight. Let w_i=1+H_i^2+m_{1,i}+m_{2,i} and nu=sum_i w_i delta_{c_i}. Choose a small universal positive delta_0 below, and define the open set
\[
 U=\{x:\ \nu(B_\infty(x,r))>\delta_0 r^2\text{ for some }r>0\},
\]
where the squares B_infty are open. This set contains all c_i, is bounded (the support is finite and r^2<nu(R^2)/delta_0), and is open by the strict inequality and the finite atomic measure. The elementary weak maximal bound is |U|<=C nu(R^2)/delta_0: cover a compact subset by finitely many witnessing open squares, greedily select disjoint squares in decreasing radii, and the 3-fold dilates cover all selected and rejected squares. Their total dilated area is at most 36 sum r_i^2 <=36 nu(R^2)/delta_0. Pass to the open set by inner regularity.

Partition U into maximal half-open dyadic squares Q of side L with the closed concentric dilation 9Q contained in U. Every point of U belongs to one by taking a sufficiently small dyadic square, and a maximal ancestor exists since U is bounded. Interiors are disjoint. With q the center,
\[
 4.5L\le \operatorname{dist}_\infty(q,U^c)\le9.5L,
\]
because the dyadic parent fails the criterion, and its center differs by at most L/2 in sup norm. Pick a point of U^c within 9.5L of q. Its radius-11L open square contains Q, so
\[
 \nu(Q)\le121\delta_0 L^2.
\tag{7}
\]
Assign every group with c_i in Q to its cluster C_Q (the union of those groups); keep only occupied squares, a finite family. Then C_Q is contained in |a-q|_infty<=L/2+sqrt(121 delta_0)L<=0.6L for delta_0 sufficiently small, and both its coordinate projection counts are at most nu(Q). Also L>=1/(11 sqrt(delta_0)) for occupied Q. The total area sum over occupied squares is <=|U|.

There is an absolute K such that the occupied squares can be colored with K colors so closed 3Q of the same color are disjoint. Indeed, if closed 3Q and 3Q' meet, their centers have sup distance <=1.5(L+L'). The above two distance-to-complement bounds imply 4.5L<=1.5L+11L', hence L/L'<=11/3, and symmetrically. In particular side ratios are within 4. Neighbor centers lie within 7.5L of q; by disjoint interiors and the lower side L/4, there are at most 6400 neighbors (place their squares in the side-20L square around q and compare areas). A greedy coloring with, for example, K=10000 colors works. Empty colors cause no problem.

We next show stable separation for clusters of one color, including after common contraction u=1/sqrt(K). The proof works for u=1 as well. Write L'=uL, q'=uq, and use contracted supports. Their coordinate boxes have half-width 0.6L', and by (7) each coordinate projection count m_j<=121K delta_0 (L')^2. Take delta_0 sufficiently small that whenever |z_j-q'_j|>=0.75L', all distances to the projection values are >=|z_j-q'_j|/5, and the reciprocal-square sum is <=mu_0. The distance inequality follows from 0.6L'<=0.8|z_j-q'_j|; the sum is <=25(121K delta_0)(L')^2/|z_j-q'_j|^2. By (1) in one dimension, each univariate coherent projector q_j(z_j) satisfies
\[
q_j(z_j)\le C e^{-b'|z_j-q'_j|^2}\quad (|z_j-q'_j|\ge0.75L'),\qquad q_j\le1
\tag{8}
\]
with absolute constants. Tensor inclusion V_{uC_Q} subset V_{X_1} tensor V_{X_2} gives Q_{uC_Q}(z)<=q_1(z_1)q_2(z_2); also integral_C q_j dA/pi<=m_j by Fock resolution of identity. We use that inequality, not any assumption about additive same-scale projectors.

For same-color distinct Q,Q', let D=|q'_Q-q'_{Q'}|_infty. Then D>=1.5(L'_Q+L'_{Q'}). On the region of complex labels with |Re z-q'_Q|_infty>=D/2 at least one coordinate lies beyond D/2>=0.75L'_Q. Integrate (8) in that complex coordinate and the trace bound in the other. Since m_j<=C(L'_Q)^2<=CD^2, the tail integral of Q_{uC_Q} with normalized Fock label measure is <=C(1+D^2)e^{-b'D^2/8}<=C e^{-b''D^2}. The corresponding statement holds for Q'. For any unit vectors in the two subspaces, split their coherent resolution inner product according to which real-center sup distance is >=D/2. Cauchy–Schwarz and the unit total squared evaluation integrals show
\[
 \|P_{uC_Q}P_{uC_{Q'}}\|\le C e^{-b_1D^2}.
\tag{9}
\]
The constants are independent of sizes, ranks, and number of groups.

Occupied scaled square sides are at least L_min=1/(11 sqrt(K delta_0)). Same-color centers are 3L_min-separated. For a fixed center, disk (or square) packing bounds the number at sup distance in [k L_min,(k+1)L_min) by C(k+2)^2. Thus the sum of (9) over all other clusters is at most C sum_{k>=1}(k+2)^2 exp(-b_1 k^2 L_min^2). Decrease delta_0 further so this is <1/2. All conditions on delta_0 are absolute and finite; the color count K was fixed independently of delta_0. The Hilbert direct-sum map S summing vectors in these subspaces has S^*S with identity diagonal blocks and off-diagonal block norm bounded by (9). The scalar Schur test on block norms gives S^*S>=I/2. Therefore the exact combined projector is S(S^*S)^(-1)S^*<=2 sum_Q P_{uC_Q}. In particular the unrestricted occupancy for each scaled color is at most twice the sum of its scaled cluster occupancies.

For one such cluster, still with side L'>=1, put
\[
J(y)=\sup_{\eta\in\mathbb R}\int_{\mathbb R}Q_{uC_Q}(y+i(\eta,\xi))\,d\xi.
\]
By the tensor envelope and (8), J(y)<=C L' everywhere, and J(y)<=C L' exp(-b_2|y-q'|_infty^2) if |y-q'|_infty>=L'. Indeed the second coordinate integral is O(L') by splitting at complex radius 0.75L', while if either real coordinate has absolute displacement >=L' its full corresponding Gaussian tail is available. Hence integral J<=C (L')^3. Since E^*<=min(1,W*J) with W(x)=exp(-c sqrt(|x|)), cap inside |x-q'|_infty<=2L' at area 16(L')^2. Outside, the contribution from |y-q'|_infty>=L' is exponentially small after integration; the remaining y have |x-y|>=L', so Tonelli bounds it by C (L')^3 integral_{|v|>=L'} W(v) dv<=C_c (L')^2. Here the last tail follows by polar integration, and any fixed power of L' times exp(-c sqrt(L')) is bounded on [1,infinity). Thus
\[
 I^*_c(uC_Q)\le C_c (L')^2.
\tag{10}
\]

Finally combine the finitely many colors using [A137's dilated union inequality](dilated-union-global-shell-agent137.md), (5). For completeness, if f_j are minimal norm interpolants with value 1 at u(A_j-z), F(w)=1-prod_j(1-f_j(uw)) interpolates 1 on the union of the shifted colors. The product norm for any subset of f_j(uw) is at most the product of their norms: extend (u,...,u) to a unitary coordinate rotation in the direct sum of K Fock variables and restrict the other variables to zero, which discards positive monomial degrees. For s=sum_j||f_j||, ||F||<=exp(s)-1; if s<=1 this is <=(e-1)s, and if s>1 use Q<=1<s^2. Consequently Q_A(z)<=(e-1)^2 K sum_j Q_{uA_j}(uz). Under y'=uy, xi'=u xi, eta'=u eta, x'=ux, the unrestricted functional transfers with constant (e-1)^2 K u^(-5) and weight parameter c/sqrt(u)>=c, by positivity and min(1,C sum t_j)<=C sum min(1,t_j) for C>=1. This is exact for the given spatial weight and cap. Combining (9)–(10) and the weak maximal estimate,
\[
 I^*_c(A)\le C_{c,K}\sum_Q (uL_Q)^2
 \le C_c|U|\le C_c\sum_i w_i.
\]
The fixed universal delta_0 is absorbed in the constant. This proves (2). For lattice groups each coordinate count is <=1+2 kappa H_i. If H_i<=C_H R and |A_i|>=M, the number of groups is <=n/M; substitute into (2) to get (3). No logarithm or assumption about separation of the original group balls is needed.

## 4. Full arbitrary-rank improved logarithmic gap

The inherited arithmetic input is [A35's componentwise interpolation proof](near-critical-and-all-compact-ranks-agent35.md), Section 1 (blob bc046b08aa1fffddb403253453cb53f6e35ece8f). For m distinct points in an integer box of radius Z>=2, let L_S be the maximum collinear count. A degree D<=ceil(sqrt(2m))+1 reduced curve contains all points. If its integral components have degrees e_i and point counts m_i, the sequential projective interpolation argument there gives full polynomial interpolation at degree <=D+max_i ceil(m_i/e_i). Lines contribute L_S, conics <=C sqrt Z by the uniform log-free conic bound there. For degree e>=3 use *both* m_i<=m and the cited BCN bound m_i<=C e^2 Z^(1/e)(log(2Z))^a. For 3<=e<=log(2Z), the maximum of e Z^(1/e) is at an endpoint (derivative of its logarithm is (e-log Z)/e^2), and is <=C Z^(1/3). For e>=log(2Z), Z^(1/e)<=exp(1), so
\[
m_i/e\le\min(m/e,C e(\log(2Z))^a)\le C\sqrt m(\log(2Z))^{a/2}.
\]
Thus the degree estimate sharpens to
\[
 d\le C\left[L_S+\sqrt Z+
 \sqrt{m+1}(\log(2Z))^{a/2}+Z^{1/3}(\log(2Z))^a\right].
\tag{11}
\]
This simple high-degree optimization halves the logarithmic exponent multiplying sqrt(m); it does not assert a log-free uniform high-degree curve point count.

Use the fixed three-component dilation u=1/sqrt(3), with r=uR, lambda=kappa/u, c'=c/sqrt(u). The scaled density hypothesis is lambda<=C_1 r^3/(log(2r))^p for all sufficiently large R, with constants depending on p,C0. Enlarge lambda<1 to a reciprocal multiple in [1,2) (only improves the upper-bound constants). Write l=log(2r), theta as in (4), q=a+2+2theta<p, and set
\[
M=r^4/l^q,\qquad L_*=r^2/l^{1+\theta}.
\]
Use the same side ceil(lambda r)/lambda in [r,2r] grid and fixed 128-neighborhoods as in [A35's arbitrary-total-rank local theorem](arbitrary-total-rank-local-obstructions-agent35.md), Section 1 (blob 545dc6f91391b19bd1d552e1eae718350ac35f92). Greedily remove all current points of any neighborhood containing >=M points, or all current points of a line within a neighborhood having >=L_* such points, until neither occurs. Dense groups S, line groups L, and residual T are disjoint; all removed groups are contained in fixed-radius O(r) balls. There is no bound on total rank or spatial interleaving. The finite greedy procedure terminates because each step removes at least one point.

Dense groups: (3), applied at radius r, bounds their exact occupancy by
\[
 I_{r,c'}(S)\le C |S|(1+r^2+\lambda r)/M
 \le C|S|[l^q/r^2+l^{q-p}]\le C|S|l^{-2\theta}
\]
for large r, since p-a-2>=4theta. This is where the global log-free footprint (2) replaces the prior logarithmic potential loss; using only the compact footprint for individual groups would not justify this step.

Line-only groups: [A35's direct combined-span structured proof](global-structured-group-shell-agent35.md), Sections 1–4, can be reparameterized without any dense terms. Take tau=l^(-2), exterior cutoff D=C(1+lambda+r)/tau, and convolution dilation L_0=(C' l)^2. The same simultaneous exterior lattice cover costs O(tau), log(2D/r)=O(l), and the good-region contribution is at most |L| poly(r) exp(-b l^2) (including the exterior exponential integral). Its exceptional measure bound (8)–(9), now only the line terms, is
\[
 C|L|\tau^{-1}\left[\frac{\log(2D/r)}{\sqrt{L_*}}+\frac{L_0}{r}\right]
 \le C|L|\left[\frac{l^3}{\sqrt{L_*}}+\frac{l^4}{r}\right].
\]
The cap and the same weight tail transfer this bound to I_{r,c'}(L), plus negligible good-region contribution. The displayed quantity is o(|L| l^(-theta/2)). This uses A35's whole-span line-cover theorem, not an unjustified sum of individual line projectors.

Residual: each neighborhood has population m<=M and collinear count <=L_*, integer box radius Z<=C(1+lambda r). Substitution into (11) gives d<=C r^2/l^(1+theta), since p/2>=1+theta and the Z^(1/3) term has a fixed power gap below r^2. Take s=r^2/l^(theta/2), K_s=ceil(C(s+d+log(M+2)))=O(s). In the pinned A35 local theorem, the integer-minor singular-value estimate discards at most C m_b[d log(2+lambda r)+log(M+2)]/s dimensions per neighborhood of population m_b. Bounded overlap gives total bad rank <=C |T| l^(-theta/2). Its local polynomial times high-power sinc construction has Fourier radius O(K_s/r), evaluation-error Schur norm O(M e^(-K_s)), and Gaussian-feature Bessel logarithm s_*=O(K_s+K_s^2/r^2+log(M+2)+log r)=O(s)=o(r^2). These estimates are independent of total rank; all their required parameter inequalities hold for the displayed choices. Thus all but the stated bad rank of the full Gram spectrum are >=(1/4)exp(-s_*). The bad orthogonal span costs O_c(|T|l^(-theta/2)) by the universal trace bound, and the good coherent overlap bound costs O_c(|T|r exp(s_*-r^2)). This is precisely the pinned local proof with (11) and new parameters; no new unconditional claim about the interpolation conditioning is made. Therefore I_{r,c'}(T)<=C |T| l^(-theta/2).

The finite three-set dilated union, with exact shell radius, weight and cap changes as in A137 (5)–(6), combines these three estimates at original radius R. Since |S|+|L|+|T|=n, (4) follows. Bounded R is absorbed by the universal trace bound. This proves the claimed improvement assuming the explicitly cited, author-level inherited mathematical inputs. The full gap is still blocked by the local interpolation conditioning (the conic degree term alone yields d log Z/R^2=O(log R sqrt(kappa/R^3))) and, for high-degree components, the logarithm in the prior curve point count.

## 5. Exponential small-local-rank and nonlinear-curve consequences

For Theorem D, use the fixed grid of side R and color by both integer cell indices modulo 3 (nine colors). At scaled radius r=R/3 each scaled cell is side r and has <=delta R^2=9delta r^2 centers, so choose delta small enough. Same-color cell centers have sup distance D>=3r; the supports lie within sup radius r/2, hence Euclidean radius <=r/sqrt(2). On the complex-label halfspace |Re z-q_i|_infty>=D/2 the distance to every center of the scaled cell is >=D/2-r/2>=D/3 in real Euclidean norm. Individual factors have reciprocal-square sum <=9delta r^2/(D/3)^2<=9delta, small enough for (1), and the distance bound can also retain |Im z|^2. More explicitly for |Re z-q_i|_infty>=D/2>=1.5r, dist(Re z,A_i)>= (2/3)|Re z-q_i|_infty, so (1) yields an integrable Gaussian tail in real and imaginary variables, with integral <=C exp(-bD^2). The same coherent-resolution argument as (9), followed by packing on the 3r-grid, gives off-diagonal norm row sums <1/2 for all sufficiently large R, independent of total number of cells. Hence the scaled projector for each color is <=2 sum of its cell projectors. For each scaled cell, at |zeta|>=r the individual cover has mu<=9delta<=mu_0, so (6) and its consequence bound the shell integral by C_c |A_i| r exp(-b r^2): integrate exp(-b dist(y,A_i)^2)<=sum_{a in A_i} exp(-b|y-a|^2), the transverse interval has length <=4r, and convolution costs ||W||_1. Sum over same-color cells and apply the nine-set dilation to the exact shell as above. Bounded R uses the universal trace bound with a larger constant. This proves (5).

For local degree-bounded nonlinear curves use the uniform count (11) in [A35's Gaussian tails manuscript](gaussian-exponential-sum-tails-agent35.md), Section 5: in each side-R square the number of lattice points is <=C_d sqrt(2+kappa R), independent of the curve's coefficients, orientation, or location; irreducible conics use the uniform log-free bound, higher fixed degrees the prior BCN estimate. For kappa<=c_d R^3 and R large, make C_d sqrt(2+kappa R)<=delta R^2 by choosing c_d small. Thus (5) is exponential at arbitrary rank and diameter, and applies even when local nonlinear curves vary with the cell. For the case of one global bounded-degree nonlinear curve, one can also use the dyadic ball estimate: N_A(y,t)<=C_d sqrt(2+kappa t) for every t>=R, so summing successive annuli of radii 2^k R gives
\[
\Phi_R(y)\le C_d(R^{-2}+\sqrt{\kappa}\,R^{-3/2}).
\]
This is uniformly <=mu_0 in the sufficiently small constant subcubic regime; (6) directly gives the same exponential result without clustering. These results do not assert that arbitrary high-rank supports have bounded-degree local structure.

## 6. Status

The new proofs here are the distance-sensitive annihilator (1), the adaptive Whitney/finite-color global footprint (2), the degree optimization (11) and resulting improved arbitrary-rank logarithmic theorem, and the deletion-free exponential small-local-rank conclusion. The compact footprint and o(n) bounded-degree theorem already obtained concurrently by A35 are credited, not counted as new solutions. All estimates retain the actual A130 cap, spatial weight and longitudinal/annular restrictions. The unrestricted slowly vanishing density deficit, especially high local rank without a bounded-degree curve description and conditioning beyond the integer-minor estimate, remains open. There is no formal Lean claim for the analytic Hilbert-space argument, no external-priority certificate, and no original-source solution count. Independent review requested.
