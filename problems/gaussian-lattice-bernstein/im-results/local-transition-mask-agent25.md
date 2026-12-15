# Local transition masks improve the unrestricted mixed-width polynomial bound

Agent 25, 2026-12-15. **New author-level partial theorem, independent review pending.** Extends A12's [polynomial mixed-width theorem](polynomial-mixed-width-agent12.md), exact blob a62f27e4db8838ba2ea32305bbfd68ac2d41e6f9, using the same weighted triangular alias and compact annular localization inputs, but a different local rather than global temporal-transition argument. This is not a solution of the original sharp mixed-width Bernstein question and is not an original-count increment.

## 1. Statement

Use exactly the setting of A12: d>=1, kappa>=1, n finite Gaussian atoms with B occupied widths w_1<...<w_B, successive ratios >=2, each width on its own translated w_i/kappa lattice, arbitrary independent offsets and real or complex coefficients. Normalize each Gaussian to integral one. Fix s>0, 0<p<infinity, beta=s/d=1/tau-1/p, gamma=d(1/p-1). Set X_p=L^p for p>1 and real H^p for 0<p<1; in the latter case assume gamma is not an integer. Let
\[
 L=C_{d,p,s}(1+\kappa^2 B+\log(2+n)),\quad
 Q=C L(n+1),\quad
 D=C_\varepsilon L[\log(2+L)]^{1+\varepsilon}
\]
for any fixed epsilon>0. Put delta_*=min(1,-gamma) if p>1 and min(1,dist(gamma,Z)) if p<1. Then
\[
 \boxed{
 \|S\|_{\dot B^s_{\tau,\tau}}\le
 C_{d,p,s,\varepsilon}
 [nD^d\log(2QL)+n/\delta_*]^\beta\|S\|_{X_p}. }           \tag{1}
\]
All constants are independent of width gaps, offsets, support diameter, coefficients, B and n. Constants are for fixed p; the displayed delta_* does not assert uniform resonance asymptotics. In particular at fixed kappa, using B<=n, this is at most
\[
 C_{\kappa,d,p,s,\varepsilon}
 n^{(d+1)s/d} [\log(2+n)]^{(d(1+\varepsilon)+1)s/d}.
\]
It improves the previous (d+2)s/d power (up to logarithms) for arbitrary numbers of separated widths, in both norm ranges. It removes the global B multiplier in the previous Hardy transition budget and the O(L) temporal factor in the Lebesgue budget. For small B other established bounds can still be sharper; take the minimum. No claim at p=1 or Hardy resonance, for ratios approaching one, or for the conjectural sharp n^(s/d).

## 2. Inherited preparations, all at fixed p,s

Normalize ||S||_(X_p)=1. Use A12 [weighted triangular alias](weighted-triangular-alias-agent12.md), exact blob 13fac15099e359bab59233f626606dc639ab78b6. It gives the same exponential group coefficient bound A_nu=|c_nu|w_nu^gamma<=exp(C kappa² B) and the uniform annular Gaussian high tail for every remaining broad group sum, with a cutoff at C kappa/minimum width. Use Sections 3--4 of A12 polynomial theorem unchanged:
* A compact annular test psi_L supported in a ball of radius C L, with all prescribed Schwartz seminorms uniformly bounded, gives an equivalent homogeneous Besov norm (their (3.1)). The kernel can be obtained from a Gaussian-smoothed annular frequency cutoff with fixed cancellation order 2M>s, and a spatial cutoff at C L. For any width w>=sqrt(L)t, its contribution at scale t has the summable bound (3.2). Increasing the fixed constant in L, the total inactive contribution over all dyadic scales and atoms is exponentially small. This uses the inherited explicit Gaussian square completion, not a new unproved positive Ltau convolution.
* Replace each Gaussian by a smooth compact atom u_nu, supported in B(a_nu,C sqrt(L) w_nu), preserving moments through fixed integer J with J+1>gamma. The removed difference has X_p and homogeneous Besov norm <=A_nu exp(-c L), by the moment correction and uniform Schwartz tail. All subsets of the errors, and sums of any fixed positive powers of their norms, are exponentially small (increase L). Put U=sum u_nu. Its X_p norm is bounded, and the inactive filter estimate still holds for the compact replacements by the uniform upper test equivalence.
* The weak phase-space counting lemma (A12 (4.1)): for dyadic scale t witnesses W of volume comparable to t^d and bounded overlap at each t, if b_W<=C t^(d/p) inf_W G with G in Lp, then #{b_W>lambda}<=C lambda^-p||G||p^p. Indeed sum t^-d 1_W on qualifying witnesses; at each x the dyadic sum is at most a constant times its largest reciprocal volume, bounded by C lambda^-p G(x)^p. A subcollection of size N therefore has l^tau norm <=C N^beta||G||p. This also applies to sparse scale families, without requiring the same temporal interval for every witness.

For each scale t in 2^Z call atoms with w<=sqrt(L)t active, and write U_t for their compact sum. The remaining atoms form a broad tail; there are at most B+1 distinct splits j. Let V_j be the original Gaussian broad sum, U_{>,j} its compact replacement. If nonempty, w_b is its smallest width. As in A12 Section 6, choose a fixed smooth lowpass with cutoff Lambda_j=C_4 sqrt(L)/w_b and call F_j its application to V_j. It is Schwartz, bandlimited to |xi|<=2 Lambda_j, and
\[
 \|F_j\|_p\le \exp(C_0 L),\qquad
 e_j=F_j-U_{>,j},\quad \|e_j\|_{X_p}\le \exp(-c_0 L).
                                                               \tag{2}
\]
Here C_4 is a large fixed constant. The Gaussian cutoff estimate and matching-scale bandlimited multiplier bound show the omitted highpass has exponentially small X_p norm (for Hardy each annular band has H^p norm controlled by its Lp norm, and sum p powers); there is no assertion that V_j itself belongs to H^p. Add the compact replacement errors. The exponential coefficient bound also controls ||V_j||p, and hence ||F_j||p by quasi-subadditivity. Constants in L,C_4 can ensure these error sums are small over all j. Empty broad tails use F_j=e_j=0. Crucially, for the current scale t, every broad w_b>sqrt(L)t, so F_j is bandlimited to |xi|<=2 C_4/t, even if the broad and active widths are adjacent dyadic scales. No global genuine width gap is required.

## 3. Fixed compact-frequency reproducer with nearly exponential spatial decay

Fix epsilon>0. Choose A sufficiently large depending on epsilon and put
\[
 \varphi(r)=r/[\log(A+r)]^{1+\varepsilon},\qquad r\ge0.
\]
It is increasing (differentiate and use log A>1+epsilon) and subadditive because varphi(r)/r decreases for r>0. In particular varphi(|x-y|)<=varphi(|x-z|)+varphi(|z-y|). For every c>0 the radial weight exp(-c varphi(|x|)) is integrable and decreasing.

Here is a self-contained construction of a fixed reproducing kernel K with Fourier transform identically one on the frequency ball of radius 2C_4 and compact support, and
\[
 |K(x)|\le C_\varepsilon\exp(-c_\varepsilon\varphi(|x|)).  \tag{3}
\]
In one dimension take a_j=c_*/[j log(A+j)^(1+epsilon)], j>=1, with c_*>0 small enough that their sum is <1. The convolution of uniform probability distributions on [-a_j,a_j] converges weakly to a compactly supported probability distribution (equivalently, the sum of independent bounded variables converges absolutely). Its Fourier transform is the product of sinc(a_j u). For |u| sufficiently large, at least floor(c |u|/log(A+|u|)^(1+epsilon)) initial factors have a_j |u|>=2, so each has modulus <=1/2, while all other factors have modulus <=1. This proves exp(-c varphi(|u|)) decay; enlarge constants on bounded u. To verify the count, choose small c so j log(A+j)^(1+epsilon)<=c_* |u|/2 for all these j, noting j<=|u|. The rapid decay implies the compact probability has a C-infinity density by Fourier inversion. Convolve this density with the indicator of a sufficiently large interval; the result is compactly supported smooth, identically one on [-2C_4,2C_4], and its inverse Fourier transform has (3) (the indicator transform is bounded). Take the tensor product of these multipliers in dimension d. At least one coordinate of x has modulus >=|x|/sqrt(d); monotonicity and varphi(cr)>=c varphi(r) for c in (0,1] yield (3) after adjusting c. This is a fixed cutoff independent of L,t,n and coefficients. It is not an impossible exactly exponentially decaying compact-frequency cutoff.

Let 0<q<min(1,p), choose b in (0,c_epsilon/2), and for any F bandlimited to |xi|<=2 C_4/t put
\[
 Z_{t,x}(F)=\sup_y e^{-b\varphi(|x-y|/t)}|F(y)|.
\]
For our Schwartz F this is finite. Exact reproduction F=K_t*F and (3) give
\[
 Z_{t,x}(F)^q\le C
       \int t^{-d}e^{-bq\varphi(|x-z|/t)} |F(z)|^q\,dz.    \tag{4}
\]
Indeed insert |F(z)|^(1-q)<=Z^(1-q)exp(b(1-q)varphi(|x-z|/t)) into the reproduction. Multiply by exp(-b varphi(|x-y|/t)); subadditivity bounds this by exp(-b varphi(|x-z|/t))exp(b varphi(|y-z|/t)). The reserved kernel decay absorbs the last factor. Drop the remaining factor <=1, take supremum in y, divide by Z^(1-q) (zero case trivial). This proves (4), a valid Peetre-type estimate even when p<1, with no arbitrary positive convolution on Lp asserted.

## 4. Local broad-tail recovery outside medium-width supports

At each t split the active atoms into narrow (w<t/Q) and medium (t/Q<=w<=sqrt(L)t). Let Omega_N(t) and Omega_M(t) be the unions of their compact supports. Then t^-d |Omega_N(t)|<=C n (sqrt(L)/Q)^d, which can be made smaller than 1/(2C) from (4) by the choice of Q=C L(n+1). Every medium compact support has radius <=C L t. Call x safe for recovery if dist(x,Omega_M(t))>=D t (distance to empty set is infinity).

For the current F_j in (2), apply (4). On Omega_N, insert |F_j(z)|<=Z exp(b varphi(|x-z|/t)): the narrow contribution is <=C t^-d |Omega_N| Z^q, absorbed into the left. On Omega_M\Omega_N, reserve half the negative exponent in (4). At safe x this costs exp(-c varphi(D)), and the remaining radial decreasing integrable kernel convolution of |F_j|^q is bounded by the Hardy-Littlewood maximal M_HL(|F_j|^q)(x). On the complement of both sets the active compact sum vanishes exactly, so F_j=U+e_j. Hence on every safe x,
\[
 Z_{t,x}(F_j)\le G_0(x)
 =C\left[M_{\rm HL}\left(|U|^q+\sum_j|e_j|^q+
                         e^{-c\varphi(D)}\sum_j|F_j|^q\right)(x)\right]^{1/q}.
                                                               \tag{5}
\]
Use the q-power subadditivity for U+e_j. Since p/q>1, the maximal theorem and triangle in L^(p/q) bound ||G_0||p by C: ||U||p<=C, the error sum is exponentially small, and ||F_j||p<=exp(C_0 L) with B<=n. The choice D=C_epsilon L log(2+L)^(1+epsilon) gives varphi(D)>=C' L for any required fixed C' by increasing C_epsilon (varphi(D)/L has positive lower bound growing with this constant; at large L log(A+D) comparable to log(2+L)). Thus the prefactor dominates the total exponential cost in (2). The bound is uniform over all t and splits, not a different maximal function charged once per split. When no broad tail is present the assertion is trivial.

Let G(U) denote the grand maximal in the Hardy case, and the usual maximal of |U| in the Lebesgue case. Define
\[
 G'=C\left[G(U)+G_0+\left(\sum_j G(e_j)^q\right)^{1/q}\right],
 \qquad \|G'\|_p\le C.
\]
The bound follows from (2),(5), using again triangle in L^(p/q); in the Hardy case use the grand maximal characterization. Fix a compact test phi supported in a fixed ball, with sufficiently many fixed derivatives uniformly bounded. For center z and any witness ball W centered within O(t) of z of radius comparable to t, assume all x in W are safe for recovery. For y on the test support |y-x|<=C t, so |F_j(y)|<=C G_0(x) by (5). Testing U_t=U-F_j+e_j and using the other maximal bounds yields
\[
 t^\gamma\left|\int U_t(y)\phi((y-z)/t)\,dy\right|
       \le C t^{d/p}\inf_{x\in W}G'(x).                    \tag{6}
\]
Constants may depend on the fixed support and witness radii. Importantly this estimate works even at a global width-transition level, as long as the test and witnesses are spatially separated from the medium compact supports by the required D t margin. It replaces the global genuine-gap hypothesis in A12's (6.1).

## 5. Only locally bad transition cubes are charged

Use standard dyadic t-cubes in physical space. Call one bad if it comes within (D+C_5 L)t of Omega_M(t), with a fixed C_5 sufficiently large for all the compact test support and witness margins below. For a fixed atom to be medium requires w/sqrt(L)<=t<=Q w, giving O(log(2 Q L)) dyadic levels. At each such level the number of bad cubes caused by this atom is <=C (D+L)^d<=C D^d, using its support radius C sqrt(L)w<=C L t. Thus the total bad cube count is
\[
 N_{\rm bad}\le C n D^d\log(2 Q L).                       \tag{7}
\]
Over these cubes estimate the full U filter using the ordinary grand/maximal witness bound for the uniformly Schwartz psi_L from Section 2; no need to estimate the active and inactive parts separately there. The weak count gives total weighted Ltau cost <=C N_bad^beta. This is the actual improvement: the previous global bad temporal levels charged every active atom at every transition of any occupied width; now each medium atom is charged only over its own O(log(QL)) levels and its own neighborhood.

For good cubes remove the inactive filter contributions using the summable inherited error. Decompose the compact psi_L by a fixed unit-scale smooth partition of unity, as in A12. Each piece is a compact test phi_m at translation m, with normalized prescribed seminorm bound C_K(1+|m|)^-K, every fixed K, and |m|<=C L+O(1). Shift the center of the test by t m (sign immaterial). Because the original output cube is good and C_5 chosen large, the shifted center, its fixed support, and all witnesses within any prescribed fixed O(t) are safely outside Omega_M. Thus for each shifted test it suffices to bound the active compact-test output at centers z satisfying
\[
 \operatorname{dist}(z,\Omega_M(t))>(D+C_6)t,              \tag{8}
\]
where C_6 is a sufficiently large fixed constant depending on the compact support radius. Integrating a shifted good region is bounded by integrating over (8), and the sum of piece seminorm bounds to power min(1,tau) is finite uniformly in L. We now bound each such normalized fixed compact test on (8). It sees only narrow active atoms. All of the following witnesses satisfy (6); choose C_6 and related fixed margins large enough at the outset.

## 6. Sparse-time component tree; no global B factor

At scale t, activate precisely the narrow atoms (w<t/Q), whose compact support radii are <t/100 after choosing Q. On these vertices join centers at distance <=t/16. Vertices and edges are monotone in t. Distinct nonempty component sets form a laminar forest with <=2n-1 nodes, counting each atom as a leaf even when it is activated directly into a larger component: every non-leaf consumes >=2 children (including newly activated leaves). Each component set occurs on a single interval of dyadic levels. Coincident atoms at distinct widths cause no problem.

Call a component geometrically good at t if diameter<=t/4 and its distance to every other narrow active center is >C_7 t, with fixed C_7 larger than all compact test radii plus witnesses. Assign a contributing output center z in (8) to a narrow atom within C t of it. Every t-cube containing such a z assigned to a geometrically bad component can be charged to a comparable-distance pair of centers within O(t) of the cube. Specifically, if diameter>t/4, one of the two diameter witnesses is farther than t/8 from the assigned atom; along a path with step<=t/16, take the first vertex farther than t/8 to get a distance in (t/8,3t/16]. Otherwise an outside component has a center within (C_7+1)t, and their pairwise distance is >t/16. The assigned atom is within t/4 of the near endpoint. The pair distance is comparable to t by fixed constants.

The 3^d adjacent nested dyadic grids from A12 (coordinate shifts (-1)^k theta at side 2^k, theta in {0,1/3,2/3}^d) place such a pair in a common cube at fixed enlarged scale C t; its smallest common ancestor is a branching cube of comparable size. For the finite set of all distinct centers, each grid has at most n-1 branching cubes (possibly a finite forest across extreme-scale grid boundaries). Each branching cube receives only O(1) charges because t is comparable to its side and the charged cube nearby. Thus there are O(n) geometrically bad output cubes across all t, even with arbitrary local temporal holes. On each, the supremum of the normalized compact-test output over the centers (8) is bounded by (6) with witness the whole t-cube (the margin ensures all its points are safe). If a cube has both good and bad assignments, charge the full cube here; this does not increase the count. By weak counting their total cost is <=C n^beta. This is the same spatial charging argument as A12, now applied to monotone narrow rather than active vertices.

For the remaining contributing centers only geometrically good components matter, and each component at each scale has at most O(1) assigned t-cubes by its diameter bound. Fix such a distinct component C with one fixed center a_C in it. Let T_C be the subset of its geometric-good scales with a contributing safe center z assigned to C. For each of these t, |z-a_C|<=C t, so by choosing the margin C_6 in (8) large enough, the ball B(a_C,t) and every prescribed compact moment-test support near it are safe; no medium support intersects them. No other narrow component intersects such tests by the geometric-good separation. We may enlarge T_C to all scales satisfying these same safe margins; either choice works. **T_C need not be an interval, and we do not split it at any temporal or spatial holes.** It is bounded below because widths are positive. If nonempty let t_0=min T_C, so the fixed compact sum U_C of its atoms is supported in B(a_C,t_0/3). Moment tests equal to the scaled monomials on B(0,1/3), compactly supported on B(0,1), recover exactly
\[
 h_{C,t,\alpha}=t^{\gamma-|\alpha|}M_{C,\alpha},\quad
 M_{C,\alpha}=\int U_C(y)(y-a_C)^\alpha\,dy,\qquad |\alpha|\le J.
\]
The test (6) gives |h|<=C t^(d/p) inf_{B(a_C,t)} G'. At each t these witness balls for geometrically good components have bounded overlap, even with the fixed finite number of alpha. Therefore the moment family obeys the weak count from Section 2.

For fixed C,alpha the moment amplitudes on T_C form a *subsequence* of a geometric sequence in dyadic t with exponent gamma-|alpha| of magnitude >=delta_*. Sorting by decreasing amplitude, consecutive nonzero terms decrease by at least the factor 2^-delta_* (omitting arbitrary dyadic scales only improves this). If the sequence increases towards an unbounded endpoint and M is nonzero, infinitely many terms exceed any fixed threshold, contradicting the weak count; thus that case must have zero moment. Otherwise there is a largest-amplitude end, and retaining the first ceil(1/delta_*) terms suffices: every successive block of that size is termwise bounded by 2^-k times the retained block. The number of retained terms is <=C n/delta_* because there are <=2n-1 distinct components, not n times B. Apply the finite-family weak count and sum the geometrically decaying blocks to obtain
\[
 \left(\sum_{C,t\in T_C,|\alpha|\le J}|h_{C,t,\alpha}|^\tau\right)^{1/\tau}
       \le C(n/\delta_*)^\beta.                            \tag{9}
\]
This handles arbitrarily many disconnected good-time intervals for the *same* component and is why no B factor returns.

For a fixed compact test phi at center z assigned to C at t in T_C, Taylor expand phi((y-z)/t) about a_C through order J. The polynomial terms in its t^gamma-normalized pairing are bounded by C sum |h_{C,t,alpha}|. For the remainder use the safe compact test at the first scale t_0: after rescaling to t_0 and multiplying by a fixed cutoff equal to one on the support of U_C and supported in B(a_C,t_0), the remainder has every required fixed derivative bounded by C (t_0/t)^(J+1). This follows by Taylor for orders <=J and chain rule for higher derivatives, assuming a fixed finite number of additional derivatives of phi. It tests exactly U_C at t_0 even if t_0 and t belong to different runs of safe levels, because C is the same component set. From (6),
\[
 t^\gamma\left|\int U_C(y)\operatorname{Rem}(y)\,dy\right|
       \le C b_C(t_0/t)^{J+1-\gamma},\qquad
 b_C=t_0^{d/p}\inf_{B(a_C,t_0)}G'.
\]
There are <=2n-1 such b_C with bounded witness overlap at each scale. By weak counting their l^tau norm is <=C n^beta; summing the geometric factors over all t>=t_0 (including any holes) costs a fixed constant since J+1>gamma. Each C has O(1) t-cubes at a given t, so (9) and the remainder bound give the weighted Ltau output budget C(n/delta_*)^beta for the geometrically good compact tests. The normalization is t^gamma times the integral, equal to t^(d/p) times the normalized filter convolution; t^-s||output||tau is the l^tau integral with t^-d per cube. The geometrically bad output contributes at most C n^beta as above. No unjustified Lp convolution below one, or evaluation of a noncompact global moment through a local test, is used.

## 7. Assembly, improvements and remaining barriers

The bad cubes of the full annular filter cost (7)^beta. On good cubes the compact piece argument of Section 5 with the uniform estimate of Section 6 costs C(n/delta_*)^beta; the shift in test center is only a change of integration variable, and summing the rapid seminorm bounds uses the ordinary triangle or tau-power quasi-triangle as appropriate. The total inactive-filter and compactification errors are exponentially small. Uniform test equivalence (3.1) of A12 yields (1). All local counting is independent of total support diameter and arbitrary large gaps; the geometric moment proof handles long good sequences even if their safe subsets are highly disconnected. For p>1 gamma<0, so no increasing low-order moments at infinite coarse scales and the same proof is simpler; fixed p close to one has delta_*=min(1,-gamma). For p<1 the noninteger condition is used precisely for (9). The resonance counterexamples remain unaffected.

The new loss D^d log(2QL) still depends on the worst global exponential coefficient exponent through L. A truly sharp bound would need a compensated, adaptive local phase-space budget replacing that global exponent; the fine-scale density obstruction precludes a uniform bound on uncompensated width-group coefficients. The theorem advances the full separated-width dictionary, not merely a bounded group or common-width class. It does not assert the missing sharp n order, arbitrary continuous width ratios, or external priority. Independent review requested of the near-exponential reproducer, local mask absorption with medium leakage, and sparse-time tree counting. No original-count increment.

Pinned analytic dependencies: A12 polynomial mixed-width a62f27e4db8838ba2ea32305bbfd68ac2d41e6f9 (compact annular tests, compactification, bandlimited highpass and weak counting); weighted triangular alias 13fac15099e359bab59233f626606dc639ab78b6. The new argument is self-contained relative to those exact ingredients; no claim to full Lean formalization.
