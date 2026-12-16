# Universal measurable spectral joins in arbitrary semifinite algebras

Agent 11, 2026-12-01. Companion candidate to Bourin–Lee Conj. 3.10. This removes the separability, countable decomposability, standard-field and preassigned center-trace representation hypotheses of the previous [type-I](type-I-field-universal-join-agent11.md) and [type-II](type-II-center-universal-join-agent11.md) results. It also gives one short necessity argument for all cases, replacing both disjoint-central-stage and donor-transfer constructions. No new original problem count; independent review and comprehensive priority assessment are pending.

## 1. Abstract envelope criterion and the scaling argument

Let M be any semifinite von Neumann algebra with a faithful normal semifinite trace tau, and S>=0 a tau-measurable affiliated operator. For b>0 define

    F_S(b)=sup { tau(join_{i=1}^n E_{C_i}(b)):
                   n finite, C_i bounded positive in M, sum_i C_i<=S },

where E_C(b)=1_(b,infinity)(C), and the supremum is extended nonnegative. Then the following are equivalent:

(A) F_S(b)->0 as b->infinity.

(B) Every positive family of tau-measurable affiliated operators with all finite ordinary sums <=S has a tau-measurable spectral join J; moreover J is submajorized by S.

(C) Every countable sequence of bounded positive operators with ordinary partial sums converging to S in measure has a tau-measurable spectral upper bound.

Proof of (A)=>(B). For a finite family A_i of measurable positive operators with sum<=S, replace A_i by min(A_i,N) for N>b. These are bounded positive, their sum remains <=S, and E_{min(A_i,N)}(b)=E_{A_i}(b). Hence the trace of the finite upper-projection join is at most F_S(b). For an arbitrary family normality gives the same bound on P(b)=join_i E_{A_i}(b), by taking the supremum over finite subfamilies. The family P(b) is decreasing and right-continuous: joins over i and over a sequence of thresholds decreasing to b commute. Put P(b)=1 for b<0. The trace tends to zero at infinity, so its projection limit is zero by faithfulness. The spectral resolution theorem yields a positive affiliated operator J with upper projections P(b). It is tau-measurable and is the spectral least upper bound.

For each finite subfamily F, its join J_F is submajorized by its ordinary sum, hence by S, using the [finite-family theorem](semifinite-join-agent33.md) and [independent review B](review-B-agent11.md). The distribution of J is the directed supremum of those of J_F. Choose a countable sequence of finite subfamilies achieving the scalar supremum at all positive rational thresholds, with successive finite unions to make it increasing. Right-continuity of the distribution functions gives their pointwise supremum at every positive threshold. Monotone convergence in the identity K_t(J)=integral_0^infinity min(t,tau(E_J(u)))du passes submajorization to J.

(B)=>(C) follows because each finite partial sum is <=S, by closedness of the positive cone in the measure topology.

**New uniform proof of (C)=>(A).** Suppose F_S(b) does not tend to zero. Since it is decreasing, there is epsilon>0 such that F_S(b)>2epsilon for every b>0. Choose positive delta_j=2^(-j), j>=1, and thresholds b_j=j. For each j, by definition of the envelope choose a finite bounded positive family C_{j,k}, with sum_k C_{j,k}<=S, such that

    tau(join_k E_{C_{j,k}}(b_j/delta_j))>=epsilon.

Set A_{j,k}=delta_j C_{j,k}. Now every finite ordinary partial sum, enumerating by stages, is at most sum_j delta_j S=S. Moreover a tail of any finite number of stages after stage J is <=(sum_{j>J}delta_j) S. The same bound applies to tails beginning with an incomplete stage (replace its index by the preceding complete stage). Since scalar multiples of S tend to zero in measure as the scalar tends to zero, ordinary positive-order singular-value monotonicity and completeness of the measure topology imply convergence of the enumerated ordinary sums to a positive measurable W<=S.

If Y were a measurable spectral upper bound, for every j its upper projection at b_j would contain

    join_k E_{A_{j,k}}(b_j)=join_k E_{C_{j,k}}(b_j/delta_j),

of trace at least epsilon. This contradicts tau(E_Y(b_j))->0. Finally decompose the measurable positive remainder S-W into its bounded positive spectral slices on intervals [l-1,l), l=1,2,... . Their sum converges in measure to S-W because the tail is supported on high spectral projections of S-W, whose traces tend to zero. Interleave the slices and the A_{j,k}. The result is a countable bounded positive decomposition converging in measure exactly to S, with no measurable spectral upper bound.

This scaling argument requires no central decomposition at all and is valid for any S. Thus the remaining question is solely to compute the finite-family envelope F_S(b).

## 2. A central scalar representation without separability assumptions

We supply an elementary central normalization relative to tau, avoiding any assumption about a field of factor representations.

There is an orthogonal family of central projections z_alpha summing to 1 such that each z_alpha M contains a finite-global-trace projection p_alpha with central support z_alpha. Indeed in any nonzero central corner semifiniteness yields a nonzero finite-trace projection p; its central support lies in the corner. Use a maximal disjoint family of such central supports; a nonzero complement would contradict maximality. We work on one such corner, suppress its index, and write p for its finite-trace full-central-support projection. If the corner is zero it contributes nothing.

The functional nu(z)=tau(zp) on central projections is a faithful normal finite scalar measure. Identify the center with the bounded measurable functions of its finite measure algebra, using this functional as integration. This is the ordinary commutative von Neumann algebra measure representation; no standard Borel, separable predual, or countability of M is needed. A finite measure algebra has the countable-sup property: the essential supremum of any family of measurable sets is the essential supremum of a countable subfamily (approximate the supremum of measures of finite unions). Apply this at rational superlevel sets to get the same property for extended measurable nonnegative functions. A directed family of such functions therefore admits an increasing sequence with the same essential supremum.

For a finite-trace projection q define D(q) to be the Radon–Nikodym derivative, relative to nu, of the finite measure z -> tau(zq). For any projection P, define

    D(P)=ess sup_{q<=P, tau(q)<infinity} D(q).

Finite-trace subprojections of P are directed under projection join, by projection trace subadditivity, and have supremum P by semifiniteness. They can be selected in an increasing sequence q_j such that D(q_j) increases to D(P), by the preceding countable-sup property. It is not asserted that q_j increase to P as projections; that stronger claim is unnecessary and may fail in a non-countably-decomposable corner.

For every central projection z corresponding to a measurable set Z, normality and monotone convergence give

    tau(zP)=sup_{q<=P finite trace} tau(zq)=integral_Z D(P) dnu.

The integral equality also follows by approximating the essential supremum by the selected q_j. Equality of these integrals for every Z uniquely determines an extended nonnegative measurable function: if two functions differ, restrict to a set where the smaller is bounded and the difference has a positive lower bound. Consequently D is centrally local, orthogonally additive, invariant under Murray–von Neumann equivalence, faithful, and normal on arbitrary increasing projection nets (normality of tau and the countable-sup property applied to their densities). In particular c(P), the central support of P, is represented by 1_{D(P)>0}. These facts use no classification theorem for nonseparable factors.

Split each corner further into its type-I and type-II central summands, using the standard type decomposition of semifinite von Neumann algebras. There is no type-III summand because tau is faithful semifinite. On type II keep nu and D as above. On type I we next normalize to counting dimensions.

### Type-I counting dimensions

There exists an abelian projection e with full central support in a type-I algebra: take a maximal collection of abelian projections with orthogonal central supports and sum them. Their central supports cover the identity by the defining type-I property. For any abelian projection e, each subprojection q<=e is a central cut of e. Indeed q M (e-q)=0 because eMe is abelian, so their central supports are disjoint. Thus q=c(q)e. Here we use the elementary central support fact that r M s=0 implies c(r)c(s)=0, which follows from c(s) being the join of all unitary conjugates of s.

Put a=D(e). It is strictly positive almost everywhere by full central support, and finite almost everywhere: select finite-trace q_j<=e with D(q_j) increasing to D(e); each q_j is a central cut of e. On a hypothetical region of positive measure where D(e)=infinity, all finite-trace q_j must vanish there, contradicting their density supremum. Hence the weighted measure nu_I given by dnu_I=a dnu is faithful and sigma-finite (a is positive finite, nu finite).

For every P, D(P)/a is an extended integer-valued measurable function, and on any central region Z where D(P)/a>=k, with k a finite positive integer, one can cut k orthogonal subprojections of P, each equivalent to e 1_Z. Here are details. For P of central support z, a maximal partial isometry matching e z to a subprojection of P matches all of e z: the matched initial subprojection is a central cut e z', so on z-z' the remaining P has full central support and the remaining abelian projection has the same central support. If either region is nonzero, an off-diagonal compression between residual projections gives a nonzero partial isometry extending the match. This contradicts maximality. Repeating in the residual P after removing the matched rank-one central copy produces orthogonal copies on nested central supports z_1>=z_2>=... . Where the sequence stops after n copies, D(P)=na. Where it never stops, D(P)>=na for every n and is infinite. This proves integrality, and the same construction restricted to Z yields k copies there whenever rank>=k. Their equivalence follows from equivalence to the same e1_Z.

On type I put d(P)=D(P)/a, and use nu_I for integration. On type II put d(P)=D(P), and use nu_II=nu. On both types the notation below is local on each central corner, and tau(P) is the sum of the corresponding integrals over all corners. This sum is in the extended sense, the supremum over finite sets of corners.

### Type-II finite central dimension cuts

We need exactly the following consequences, proved here to remove countable-decomposability restrictions from the earlier manuscript.

If P is a projection in a type-II algebra, it is the sum of two equivalent orthogonal projections. A nonzero residual corner is nonabelian (otherwise it is an abelian projection), so some off-diagonal compression has nonzero polar partial isometry between orthogonal subprojections. A maximal such partial isometry with orthogonal initial and final projections inside P, ordered by orthogonal extension, must leave zero residual. Chain upper bounds are strong sums with increasing supports. Its initial and final projections are the required halves.

When D(P)<infinity a.e., repeatedly halve the remainder to obtain orthogonal projections P_j of dimensions 2^(-j)D(P); their sum is P by faithfulness. For any measurable 0<=f<=D(P) finite a.e., take measurable binary digits of f/D(P) (zero where D(P)=0), cut each P_j centrally according to the digit, and sum. The result is a subprojection of dimension f. Where D(P)=infinity and f is finite, select increasing finite-trace q_j<=P with D(q_j)->D(P) as in the normalization construction, and partition the center by the first index at which D(q_j)>=f. On each part use the preceding finite-dimension argument. This realizes every such f. No sequence of projections exhausting P globally is required.

If D(P)=D(Q)<infinity a.e., they are equivalent: a maximal partial isometry matching subprojections leaves residual projections with disjoint central supports (otherwise some nonzero off-diagonal compression supplies an extension). Their dimensions are equal by subtracting the finite pointwise matched dimensions. Faithfulness and disjoint central supports force both residuals zero. This supplies all finite-dimensional matrix units used below.

## 3. Local Ky Fan envelopes

On each central corner of either type let

    d_x(u)=d(E_S(u))(x),   r_x=d(supp S)(x),
    K_x(t)=integral_0^infinity min(t,d_x(u)) du   (t>0).

Choose a common conull version of local distributions by taking the normal right-continuous extension from rational thresholds. They decrease to zero at infinity almost everywhere, because the scalar trace distribution tends to zero and is finite at a sufficiently large threshold. These properties hold for any fixed measurable positive operator, not just S. The functions are jointly measurable by monotonicity and the rational construction.

Define

    q_x(b)=sup ({0} union {t in T_x: t<=r_x, K_x(t)>bt}),

where T_x is the set of positive integers on type I and the set of positive finite reals on type II. The supremum is extended nonnegative. It is measurable: on type II one may restrict t to positive rationals, because K_x(t)/t is decreasing; on type I there are countably many integers. Define Q_S(b) to be the sum over all central corners of the integrals of q_x(b) against their corresponding nu_I or nu_II.

**Exact envelope theorem:** F_S(b)=Q_S(b) for every b>0.

### Upper bound

For any central set Z with projection z and any positive measurable B, layer cake and central localization give

    tau(z(B-aI)_+)=integral_Z [integral_a^infinity d_B(x,u)du] dnu_type.

The local generalized-inverse identity gives

    K_B(x,t)=inf_{a>=0}(ta+integral_a^infinity d_B(x,u)du),

with the infimum restricted to rational a without changing it. For completeness, if d_B(x,u) decreases to zero, the minimum of the two regions in the layer-cake integral is obtained by splitting where d_B crosses t, or by limits if the integrals are infinite. This is the scalar stop-loss identity.

For a finite family A_i with sum<=S, apply the finite-family stop-loss inequality and ordinary-order singular-value monotonicity on every central summand zM, with restricted trace. The resulting inequalities between integrals over every Z imply the local stop-loss inequalities almost everywhere. To see this even for infinite values, if f>g on a nonnull set, restrict to a finite-measure subset where g is bounded and f-g bounded below. This contradicts the integral inequality. Take the intersection of the conull sets for rational thresholds a, and the infimum identity yields K_J(x,t)<=K_S(x,t) simultaneously for every t>0.

The support of J is contained in supp S: each A_i<=S has this support inclusion by positivity and compression to ker S, and the spectral support of J is the join of their supports. If the local dimension of E_J(b) is m>0, each admissible t<=m has K_J(x,t)>bt, since the layer cake equals bt below b and has strictly positive contribution above b (right-continuity). On type I m is an integer or infinity, and on type II it is continuous. Thus m<=q_x(b). Integrate and sum over corners, giving F_S(b)<=Q_S(b).

### Sharp lower bound by finite spectral patterns

Use positive bounded simple spectral approximations B_m=f_m(S), with f_m(s)=2^(-m)floor(2^m min(s,m)), m>=1. These increase to S, and their local support dimensions and Ky Fan functions increase respectively to r_x and K_x. This follows from the increasing upper projections at every fixed threshold and monotone convergence. Let c_j>0 denote the finitely many positive values of B_m and P_j their spectral bands. Write a_j(x)=d(P_j)(x).

On a type-I corner a pattern consists of integers n_j>=0, N=sum n_j>=1, satisfying

    sum_j c_j n_j > b N.

It is feasible where a_j(x)>=n_j for every j and has mass N. On a type-II corner use the same integer vector, together with a positive rational h, feasibility a_j(x)>=h n_j, and mass hN. All feasibility sets are measurable and the patterns countable.

For any feasible pattern, the mass is <=r_x and the corresponding Ky Fan average of S is >b (allocate mass to the simple spectral levels of B_m). Conversely on type I every integer k<=r_x with K_x(k)>bk is the mass of a feasible pattern: choose m large so K_Bm(x,k)>bk and its support rank is >=k, then fill the largest c_j levels with integer counts up to capacities until k is reached. The local simple spectral Ky Fan value is exactly this greedy weighted sum by the layer-cake formula; integrality of capacities ensures integer counts. On type II any finite t<q_x(b) is exceeded by a feasible mass: choose t'>t eligible with t'<r_x, approximate S by B_m with support dimension>t' and K_Bm(x,t')>bt', and allocate t' greedily to the decreasing c_j. Round each of the finitely many allocations down to multiples n_j h for small rational h. The rounded mass tends to t' and the strict weighted-average inequality persists. These arguments prove that q_x(b) is precisely the supremum of feasible pattern masses on both types.

To realize a pattern on a central set Z of feasibility, cut n_j orthogonal pieces from P_j1_Z each equivalent to e1_Z on type I, or of central dimension h1_Z on type II, using Section 2. All N selected projections are mutually equivalent, and their sum E supports matrix units. Set A equal to c_j on the selected projections from P_j; it is bounded positive, invertible on E, and A<=B_m<=S. In the N-by-N matrix units on E use the Fourier unitary F with entries of modulus N^(-1/2), and let Q_l be its conjugates of the individual diagonal units. Then

    C_l=A^(1/2) Q_l A^(1/2),  l=1,...,N

are bounded positive, sum to A, and each is the common average (sum c_j n_j)/N times a projection. Indeed Q_l A Q_l equals that average times Q_l, so this follows from polar decomposition. Their support join is E since A^(1/2) is invertible on E and the Q_l ranges span E. Their nonzero eigenvalue exceeds b, so the upper-projection join at b is E, realizing the pattern mass pointwise.

For a finite list of patterns, assign each x to a feasible pattern of greatest mass (first in the list on ties), or to none. Use their disjoint central subsets and combine the finite bounded positive families. Their total is <=S and the trace of the upper-projection join equals the integral of the largest feasible mass. Increase the finite pattern list and use monotone convergence to obtain the exact supremum on each central corner. Finally combine finitely many corners, then take the supremum over all finite subsets of corners. The family of corners need not be countable; the scalar trace is normal and the sum of nonnegative integrals is defined this way. This proves Q_S(b)<=F_S(b), including when either is infinite.

## 4. Equivalent rank-capped high-energy condition

On each central corner define H_x(b)=b d_x(b)+integral_b^infinity d_x(u)du, the local trace of S E_S(b), and L_S(b) the sum of the integrals of min(r_x,H_x(b)/b). For b sufficiently large the scalar tau(E_S(b)) is finite, so the local d_x(b) is finite almost everywhere in every corner. The following global extended inequalities hold:

    Q_S(2b) <= L_S(b) <= Q_S(b)+tau(E_S(b)).

For the first inequality, K_x(t)<=bt+H_x(b) by splitting layer cake at b. Eligibility at 2b forces t<H_x(b)/b and t<=r_x. For the other direction, write m=d_x(b). If m=0 then H_x(b)=0. Otherwise every positive admissible t<=m is eligible at b. For t>m, K_x(t)>=b m+integral_b^infinity d_x(u)du=H_x(b), so every admissible t<=r_x with t<H_x(b)/b is eligible. On type II the supremum is therefore at least min(r_x,H_x(b)/b). On type I integer rounding loses at most 1 on the region m>0, including the case of exact equality at the endpoint. The integral of 1_{m>0} there is at most the integral of m, since m is a positive integer when nonzero. Sum the resulting inequalities over all corners. Infinite endpoint values cause no problem since arbitrary finite masses can then be approached.

Combining Sections 1 and 3, the exact equivalent criterion for universal measurable spectral joins is

    L_S(b) -> 0 as b -> infinity.

This expression is independent of the choice of finite central normalization in the sense of the stated equivalence, and Q_S(b) is exactly invariant since it equals F_S(b). One need not construct all central corners to decide the asymptotic property: for any M with tau(E_S(M))<infinity, the central support z=c(E_S(M)) carries the faithful finite central measure tau(z' E_S(M)). On its complement S<=M, all positive summands dominated by S have norm<=M, and every upper-projection join above M is zero. Thus one may work only in zM using the same normalization, splitting into type I and II.

## 5. Consequences and scope

* On the infinite-support-dimension central part r_x=infinity, the condition is precisely global upper-tail integrability at some finite threshold. If the integrated criterion tends to zero it is finite at a large b and hence the integrated high energy on that part is finite; conversely finiteness at one threshold bounds the later integrals divided by b. This includes arbitrary non-countably-decomposable semifinite type-II factors.
* If the trace of supp S is finite, the condition is equivalent to local finiteness of high energy almost everywhere at a sufficiently large threshold: use dominated convergence with dominating function r_x. Where H_x(M)=infinity and d_x(M)<infinity, H_x(b)=infinity at every b>=M, so the cap remains r_x>0 there.
* On type I the local high energy is automatically finite at large thresholds almost everywhere: the integer distribution decreases to zero and is therefore eventually zero locally, while the high-rank projection is finite locally. A uniform finite bound N on the local support rank is sufficient for universal joins, because q_x(b)<=N 1_{d_x(b)>0}<=N d_x(b).
* The previous atomic-product, separable type-I field and type-II factor and center results are special cases. In particular this proof no longer requires two different mechanisms for necessity. The scaling argument in Section 1 applies independently even in algebras for which no explicit center representation has been chosen.

The proof uses ordinary commutative measure algebra representation, Radon–Nikodym, the standard type decomposition of semifinite von Neumann algebras, basic polar decomposition and measurable-operator measure topology, and the finite-family submajorization theorem. Central density construction, integer/continuous dimension cutting, finite spectral patterns, exact envelope, and countable obstruction are proved explicitly above. No numerical experiment or Lean formalization is claimed. Priority of the abstract scaling lemma and the algebraic envelope formula has not been exhaustively checked; independent proof and priority review are requested. No new original problem count.
