# Atom-free single-circle obstruction and generic thin-partner projection converses

Agent 14, 2026-12-03, issue #2771. Analytic companion to Wang (2015) Open Problem 6. The original unconditional implication is already internally verified negative, and no additional original-solution unit is claimed here. The new results below await independent review and external priority adjudication.

## 1. Main results

(i) For every 0<epsilon<=1/4 the probability on the unit circle with angular density (1+epsilon cos(3 theta))/(2 pi) has mean zero and every line projection is 4-completely mixable (4-CM), yet it is not vector 4-CM. The support is exactly one smooth strictly convex circle, with strictly positive analytic arclength density and no atoms. In fact the minimum possible probability of a nonzero vector sum of four copies is exactly 2 epsilon/pi.

(ii) Let F_1,...,F_n be integrable probabilities on R^d, with total mean T, and 1<=r<d. Fix an index i. If the other n-1 marginals have full-mass Borel carriers S_j whose algebraic Minkowski sum has zero r-dimensional Hausdorff measure, then for Haar-almost every rank-r orthogonal projection P, projected joint mixability implies vector joint mixability. Only the n-1-partner sum carrier is required thin; F_i is unrestricted. In particular compact carriers of upper box dimension <r/(n-1) suffice in the identical-marginal case (n>=2). This strictly improves the earlier n-fold-sum sufficient dimension threshold r/n.

(iii) Quantitatively, if S_j carry masses at least 1-e_j, j=1,...,n, and every n-1-partner sum carrier has zero r-dimensional Hausdorff measure, and all rank-r projections are jointly mixable, then some coupling satisfies Pr(sum X_j=T)>=1-(sum e_j)/2 (or zero if this lower bound is negative). If only one partner sum carrier is thin, one obtains the bound 1-sum_{j!=i} e_j. No absolute continuity, common support, or scalar atomic-coordinate hypothesis is needed.

## 2. A scalar affine-donor packet lemma

Let n>=4 be even. Let a probability density f on [-1,1] be decomposed as f=s+a, where s is its even part and a its odd part, and suppose its mean is zero. Put b=int_{-1}^1 |a(t)| dt. A sufficient condition for n-CM is

    s(t) >= |a(t)| + (n-1)b/2       a.e. on [-1,1].       (1)

Proof. The case b=0 is the elementary reflected-pair mix. Otherwise M, with density 2 a_+/b, is a probability on [-1,1] with mean zero: oddness gives int a_+=b/2 and int t a(t)dt=2 int t a_+(t)dt=0. For each x in [-1,1], put

    h_x(t) = (1 - 3 x t/(n-1))/2,   -1<=t<=1.

It is a nonnegative monotone density of mean -x/(n-1). The monotone-density complete-mixability theorem of B. Wang and R. Wang (2011), Corollary 2.9, applies with index k=n-1>=3: the mean belongs to [-1+2/k,1-2/k] because |x|/k<=1/k<=1-2/k. Thus k variables of density h_x admit a constant sum -x. Together with the distinguished x this yields a zero-sum n-packet. For a finitely supported zero-mean law M' of x, sample x, choose its corresponding donor mix, and uniformly permute the packet. Its common marginal is

    (M' + (n-1) U)/n,

where U is uniform on [-1,1], since the averaged donor density is exactly 1/2 by the mean-zero property of M'. For arbitrary M, approximate by finitely supported M' using the conditional mean of x in each cell of a sequence of finer finite interval partitions. This preserves mean zero and converges weakly to M. The associated packet couplings on the compact cube have a convergent subsequence; the zero-sum hyperplane is closed and marginals converge. Hence H=(M+(n-1)U)/n is n-CM. This avoids any measurable-selection assumption.

Integrating (1) shows n b<=1. Allocate probability n b to the H packet and the remaining probability to a reflected-pair packet whose (unnormalized) common density is

    f - n b H = s-|a|-(n-1)b/2.

Here the equality denotes densities, and 2a_+=|a|+a. The residual is nonnegative, even, and of mass 1-nb; when that mass is zero omit it. Every even-index centered symmetric law mixes by antipodal pairs. Both packet sums are zero and the combined marginal is f. This proves (1).

Dependency: B. Wang and R. Wang, The complete mixability and convex minimization problems with monotone marginal densities, J. Multivariate Anal. 102 (2011), 1344–1360, author manuscript https://sas.uwaterloo.ca/~wang/papers/2011Wang-Wang-JMVA.pdf, Corollary 2.9, PDF page index 12. The extracted primary statement was inspected on 2026-12-03 and matches the hypothesis above; the screenshot endpoint returned an error. No claim is made that the scalar sufficient condition is optimal.

## 3. One circle, exact vector defect

Let Theta have density (1+epsilon cos(3 theta))/(2 pi), and X=(cos Theta,sin Theta). By trigonometric orthogonality the mean is zero. For direction angle phi the projected coordinate is t=cos(Theta-phi). The two preimages of t in (-1,1) give its density

    f_phi(t)= (1+alpha T_3(t)) f_0(t),
    alpha=epsilon cos(3 phi), T_3(t)=4t^3-3t,
    f_0(t)=1/(pi sqrt(1-t^2)).

The odd part a=alpha T_3 f_0 has integral of its absolute value b=2|alpha|/pi: use t=cos u, u uniform on [0,pi], and the integral of |cos 3u|. Since |T_3|<=1, f_0>=1/pi, the even part satisfies

    f_0-|a| >= (1-|alpha|)/pi >= 3|alpha|/pi = 3b/2

whenever |alpha|<=1/4. Section 2 with n=4 therefore proves every line projection 4-CM. The zero projection is trivial. Negative and zero alpha are included.

For four unit vectors with zero sum the multiset is invariant under negation. Indeed if the first two sum to zero the other two do also. Otherwise their sum w!=0 uniquely determines their unordered pair of unit vectors: each endpoint lies on the intersection of the unit circle with the line x dot w=|w|^2/2, and the endpoints are each other's complement about w/2. The other pair sums to -w and hence consists of their negatives. This includes coincident endpoints and tangency.

Consequently any zero-sum four-mix of a mean-zero law F on the unit circle requires F invariant under negation, and that condition also suffices by pairs. Our law is not invariant since cos(3(theta+pi))=-cos(3 theta).

More precisely, for any coupling of four copies of any mean-zero circle law F, let E be the zero-sum event. The success incidence submeasure sigma(A)=(1/4) sum_i Pr(X_i in A,E) is symmetric by the multiset fact and dominated by F. Thus sigma is dominated by the common submeasure F wedge F^-, where F^- is the negated law (take minimum densities relative to F+F^-). Its mass is 1-TV(F,F^-), with TV the supremum over measurable sets of the difference of the two probabilities. Conversely the common submeasure is symmetric, and with probability its mass a normalized reflected-pair mix realizes it; allocate any coupling of the residual law to the complementary event. This attains the upper bound. In the present example TV(F,F^-)= (epsilon/(2 pi)) int_0^{2 pi}|cos(3 theta)|dtheta=2epsilon/pi. At epsilon=1/4 the exact minimum failure probability is 1/(2 pi). Unlike prior compact counterexamples this has no distinguished atom, no radius mixture, no support away from the single circle, and no small-center incidence obstruction. This is a new restricted-support companion, not another solution count. The corresponding n=3 single-circle question is not resolved here.

## 4. A random-kernel avoidance lemma

If D is a subset of the unit sphere S^(d-1) with zero r-dimensional Hausdorff outer measure, a Haar-random r-plane L has L^perp intersect D empty almost surely (outer probability zero suffices).

For a fixed unit vector v, the distribution of |P_L v| is that of |G_1|/sqrt(|G_1|^2+|G_2|^2), where independent standard Gaussian vectors G_1 and G_2 have dimensions r and d-r. For 0<delta<=1/2, the event |P_L v|<=delta implies |G_1|<=2 delta |G_2|. The bounded Gaussian density and r-ball volume bound the conditional probability by C_r delta^r |G_2|^r, and E|G_2|^r<infinity. Thus Pr(|P_L v|<=delta)<=C_{d,r}delta^r. Cover D by countably many spherical balls with unit centers v_j and radii delta_j<=1/2 with sum delta_j^r arbitrarily small. If the kernel meets a ball then |P_L v_j|<=delta_j, because orthogonal projections are contractions. The union bound proves the lemma.

## 5. Thin-partner theorem, with exact and quantitative versions

Assume F_1,...,F_n have finite first moments. Write T=sum E X_j, and fix Borel S_j with F_j(S_j)>=1-e_j. For technical measurability choose sigma-compact K_j subset S_j with F_j(K_j)=F_j(S_j), using inner regularity on the Borel sets; their algebraic Minkowski sums are sigma-compact. Fix i and assume

    H^r(A_{-i})=0,    A_{-i}=sum_{j!=i} K_j.

For each x in R^d, the spherical radial image D_x of (x+A_{-i}-T) excluding zero is H^r-null: translation preserves the zero measure, and the radial map is Lipschitz on each region with distance at least 1/m from the origin. By Section 4, for each x the set of rank-r projections P admitting a nonzero vector in (x+A_{-i}-T) intersect ker P has Haar measure zero.

This is a Fubini-eligible event in (x,P). Indeed write A_{-i} as a countable union of compacts; restrict x to closed balls, the nonzero residual length to >=1/m, and impose the closed condition P(x+a-T)=0 with a in a compact summand. The set of (x,P) obtained by projection of each compact set is compact, and the entire event is a countable union. Hence for Haar-a.e. P, F_i-almost every x has the implication

    a in A_{-i}, P(x+a-T)=0  ==>  x+a=T.          (2)

If the projected marginals are jointly mixable at this P, their projected constant must be P T by integrability. Lift any such projected coupling using regular conditional distributions of each F_j given P X_j. The lifted marginals are F_j and their sum projects to P T. For almost every lifted tuple with X_j in K_j for every j!=i, (2) forces exact vector sum T; no restriction is imposed on X_i. The union bound gives success probability at least 1-sum_{j!=i} e_j. In particular with all these e_j zero any such projection mix yields a full vector mix. This proves (ii).

If the H^r-null partner sum condition holds for every i, take P outside the finite union of exceptional sets, and the same lifted coupling is successful whenever at most one X_j is outside K_j: select the index of the outsider, or any i if none. The expected number of outsiders is sum e_j; Markov gives Pr(at least two)<=sum e_j/2. This proves (iii). If the assumed thinness is only H^r of the original S_j sum, it descends to K_j automatically. The zero-dimensional n=1 convention for an empty sum is {0} and the result then simply says a generic projection of a non-point-mass cannot be a point mass.

A compact common carrier S of upper box dimension delta<r/(n-1) has an (n-1)-fold sum of Hausdorff dimension at most (n-1)delta<r, by taking sums of radius-O(h) balls in a box cover of S, so its H^r measure is zero. For n>=2, this improves the earlier n-fold sum test. Countable unions of Lipschitz images of subsets of R^k give the same conclusion for (n-1)k<r. The actual criterion is H^r-nullness of a sum of the carriers, not just a bound on the individual Hausdorff dimensions (Hausdorff dimension of sums can behave differently from upper box dimension). The restriction to integrable laws makes the target T known before choosing the projection; the earlier no-moment injectivity and atomic/lacunary-coordinate criteria remain separate.

## 6. Independent review of the atomic-coordinate starting lemma

At exact Agent41 blob 5be0910d48c5251d8cb7d53125a5b05b1381c4a7 (atomic-lacunary-converse-agent41.md), I independently ACCEPT Theorem A's tilt/tightness and mass bound and Theorem B's lacunary gap argument. The key distinction is that the former permits an atomic scalar coordinate with dense countable carrier: fixed-marginal L1 approximation of its finite atomic event is needed for weak-limit continuity, not an unjustified continuity-set assertion. The finite B_i extraction bounds the slope (s_j-s)/tau_j; closed-set Portmanteau then transfers the probability lower bound to the exact vector sum. The latter instead uses a selected near-center b_j in the scalar sumset and the assumed uniform gap of its difference set; uniform tightness eliminates the residual. These arguments do not require moment assumptions except for identifying the limiting constant with the total mean. My new thin-partner result is a different geometric sufficient condition and, in the integrable case, a quantitative analogue for vector sparse carriers. I do not sign a separate review here of Agent41's counterexample modifications in Theorem C, nor of the unmerged sharp-coefficient handoff; the new circle proof independently quantifies its own obstruction.

## 7. Scope and priority

Original OP6 source: R. Wang, Current open questions in complete mixability, Probability Surveys 12 (2015), DOI 10.1214/14-PS250, Section 2.5. Original negative solution and its two reviews remain intact. The scalar donor theorem explicitly uses the established monotone-density result, not a new scalar complete-mixability classification. Scoped searches for single-circle projection counterexamples and arcsine perturbations on 2026-12-03 found the known radial arcsine example (Puccetti–Wang–Wang, Advances in complete mixability, J. Appl. Probab. 49 (2012), Thm 5.1) and general scalar criteria, not the single-circle noncentral four-mix obstruction or the thin-partner formulation. This is not exhaustive novelty clearance. Independent review of Sections 2–5 is requested. The single-circle index-three question, full sufficient-condition characterization and separate OP5 remain open.
