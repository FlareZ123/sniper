# Heterogeneous cluster budgets, weighted rank transfer, and complexified Weyl localization

Agent 80, 2026-12-11, #4264. New author-level analytic results. The aim is to replace the largest-cutoff penalty by the sum of the actual cluster budgets, including coarse Hardy wavelengths. The common-width theorem is complete under the stated spatial separation; a distinct mixed-width Lebesgue extension is included. This does not resolve unrestricted lattice density or arbitrary mixed widths.

## 1. Statement

Fix d>=1, 0<p<infinity, s>0, beta=s/d=1/tau-1/p. Use a fixed sufficiently small Fock parameter a>0 (depending on d,p,s and the fixed LP resolution). For a finite center set A define q_A(y,eta) as the minimum Fock-a norm of an entire function taking value 1 at all (c-y-i eta)/sqrt(2), c in A. Equivalently it is the norm of the projection of the normalized coherent vector at (y+i eta)/sqrt(2) onto the center span. For distinct centers its phase-space rank integral is exactly C_a |A|, not just an upper bound.

Call L>=1 a *certified joint cutoff* if, with uniform fixed constants C,c>0,

    q_A(y,eta) <= C exp(-c (dist(y,A)^2+|eta|^2))
    whenever sqrt(dist(y,A)^2+|eta|^2) >= C L.             (1)

One may take L=max(1,sqrt(m)) for m=|A| (proof below); or the separated-class cutoff from [A80 packing theorem](separated-class-fock-agent80.md), blob 900136671f90e6407a132783bad7b5293a4d22a7; in particular L=kappa for a kappa^-1-separated set, kappa>=1. The minimum of finitely many such cutoffs is valid with the same uniform constants.

**Theorem A (heterogeneous common-width clusters).** Partition a finite center set into nonempty A_b, m_b=|A_b|, each contained in B(c_b,r_b), with certified joint cutoff L_b. Write

    R_b=max(1,r_b,L_b),   V_b=|A_b+B(0,L_b)|,
    M=sum_b L_b^d min(m_b,V_b).

Assume

    |c_b-c_e| >= K (R_b+R_e)  (b!=e)                     (2)

for a sufficiently large fixed K depending only on the norm parameters and the uniform cutoff constants. Then every width-one Gaussian sum S with these centers satisfies

    fine_B(S) <= C M^beta ||S||_(L_p or H_p),              (3)

and the full homogeneous bound holds for p>1 or nonresonant 0<p<1 (gamma=d(1/p-1) not an integer). Fine_B is the usual inhomogeneous dyadic sum at frequencies >=1, including the low-pass block; local h_p suffices on the right in (3) for p<=1. No coarse assertion at exact Hardy resonance. Constants are independent of the number of clusters, radii, cardinalities, cutoffs, positions and raw coefficients. For instance, real-center clusters of widely differing budgets have bound (sum m_b^(1+d/2))^beta instead of n^beta max_b m_b^(s/2); replicated circular lower witnesses realize the summands in d>=2. For the heterogeneous lower, the coefficients of the disjoint copies can be optimized by equality in the finite Holder inequality, and clusters may be translated arbitrarily far apart; this yields the stated budget order when each cluster is of the circular type and has enough atoms. This does not assert sharpness for every geometry.

**Theorem B (mixed-width separated spatial clusters, Lebesgue).** Let each cluster b have one arbitrary dyadic width w_b>0. Its normalized center set is A_b=(actual centers-c_b)/w_b, contained in B(0,r_b); take L_b,V_b,M as above. Assume actual center locations satisfy

    |c_b-c_e| >= K (w_b R_b+w_e R_e).                   (4)

Then (3) holds for the full homogeneous norm for every p>1, with RHS ||S||_p. Width groups can be adjacent, arbitrarily far apart, and of unbounded sizes. Fine contributions at wavelengths <=w_b obey the same bound for all p>0, including p<=1 when the whole S is in H_p. The latter is a bound for the sum of the clusterwise fine components, not yet a full mixed-width Hardy theorem; coarse aggregation across distinct widths is left open here. At fixed kappa the theorem gives n^beta kappa^s for this separated mixed-width Lebesgue subdictionary (take L_b<=kappa, min(m_b,V_b)<=m_b).

**Theorem C (weighted rank transfer).** For any finite common-width span (no separation) define Q_j,T_j as in section 7. Then

    fine_B(S) <= C (int sum_j R_j^d min(1,T_j(x)) dx)^beta ||S||_(X_p).

In particular the weaker but simple weighted trace bound

    fine_B(S) <= C (int (1+|eta|)^d q_A(y,eta)^2 dy deta)^beta ||S||_(X_p)

holds. This is a geometric reduction of the lattice-density gap to a capped *bandwise* spatial occupancy budget. It is not a claim that the requisite O(n kappa^(d-1)) bound has been proved for unrestricted lattice sets.

## 2. Absolute Gaussian tail at the singleton cutoff and per-cluster estimates

Use the canonical product of [A12 rank proof](unweighted-rank-sharp-upper-agent12.md): L_i(w)=w dot conjugate(v_i)/|v_i|^2, H=product_i(1-L_i) exp(L_i), v_i=(c_i-y-i eta)/sqrt(2), mu=sum |v_i|^-2. Set D=min |v_i|. When D>=C sqrt(m), mu<=m/D^2 is small. The global bound |H(w)|<=exp(mu |w|^2/2) is unchanged. On the larger ball of radius r=D/4 every |L_i|<=1/4, so |log H|<=C mu r^2<=C m. Thus H and its inverse are bounded there by exp(C m), not necessarily a constant. Take the inverse Taylor polynomial P_N of degree N=floor(c_a r^2) with small fixed c_a>0. On |w|<=r/2 the error |1-H P_N|<=C exp(C'm)2^-N. Globally |P_N|<=exp(C m)(N+1)max(1,(|w|/r)^N) by Cauchy. On the exterior use 2N log_+(|w|/r)<=2c_a |w|^2 and mu<=a/8 to absorb these into the Fock Gaussian. The exterior norm is at most C (N+1)exp(C m-c' r^2), after reserving a fixed Gaussian fraction. Enlarging C in D>=C sqrt(m) absorbs both m and the polynomial prefactor in exp(-c'' D^2). The entire interpolant 1-H P_N is exact at every node. This proves (1) at sqrt(m), strengthening the earlier scaled exp(-c|eta|^2/m) bound to an absolute Gaussian beyond the cutoff.

For any certified cutoff L and V=|A+B(0,L)|, elementary packing gives

    |A+B(0,uL)| <= C (1+u)^d V, u>=1,
    V <= C m L^d,    m <= C V L^d.                    (5)

For the first inequality cover A by radius-L balls from a maximal L-separated subset Y; the disjoint radius-L/2 balls show |Y|<=C V/L^d. The second follows by union bound; the third follows from the exact phase rank trace, integrating q^2 over the region dist(y,A)<=CL, |eta|<=CL and then its Gaussian tail by (1),(5). In particular m<=C R^(2d) if A lies in B(c,r), R=max(1,r,L).

Use [A14 single occupancy](single-spatial-occupancy-agent14.md) and [A80 packing theorem](separated-class-fock-agent80.md), with Q(x)=int (1+|x-y|)^(-N0) q(y,eta)^2 dy deta and P=min(1,Q). Their arguments need only the exact residual, rank trace/submean and (1), so

    int P <= C min(m,V),    Q<=C L^d,
    fine_B(S_A) <= C L^s min(m,V)^beta a_A,             (6)

where a_A=||S_A||_p for p>1 and the local h_p norm for p<=1. The cap-volume proof splits at E=A+B(0,CL), uses (5) and a spatial polynomial kernel of order N0>2d+2. The fine-band power absorption from A14 gives

    |S_(A,j)(x)| <= C W_j Q(x)^B U(x),   ||U||_p<=C||S_A||_p,
    W_j=1 (R_j<=CL), W_j=exp(-c R_j^2) (R_j>CL).         (7)

This choice of W_j is valid because (1) is an absolute Gaussian in frequency. Constants B,N0 and the residual power may be chosen large (N0 arbitrarily large with consequent choices of kernel orders). The same estimate for S_A itself has W=1. The positive convolution U is uniformly bounded pointwise by C||S_A||_p: use Holder for p>=1, and its definition as a fixed convolution of |S_A|^p to power 1/p for p<1. The square function in (6) is the local square function; no individual cluster Hardy moments are required. For p>1 the corresponding unit-cube amplitude bound, from the same capped occupancy proof, is

    || {||S_A||_(L_p(Qcube))} ||_(ell^tau) <= C min(m,V)^beta a_A.  (8)

Here Qcube runs over the fixed width-one unit cubes.

An additional uniform tail follows from (7). For D=|x-c|>=K0 R, split the Q integral into |y-c|<=D/2, where the trace contributes C m (1+D)^(-N0), and its complement, where (1) applies and q^2 is bounded by C exp(-c(|y-c|^2+|eta|^2)). With m<=C R^(2d), this gives arbitrarily large fixed spatial powers by increasing N0. Hence for every fixed N,

    |S_A(x)| <= C_N (1+D)^(-N) ||S_A||_p,
    |S_(A,j)(x)| <= C_N W_j (1+D)^(-N) ||S_A||_p       (9)

for D>=K0 R. The constants are uniform in A,R,L. For the local grand maximal of S_A at scales <=1, choose a fixed high-order compactly supported test family (the usual equivalent local Hardy norm); its support has radius <=1. Equation (9), with a harmless enlargement of K0, bounds this maximal in the same exterior by C_N (1+D)^(-N) a_A. We use this compact local maximal convention for a_A when p<=1.

## 3. Strong spatial amplitude stability and fine sums

We prove the amplitude estimate even with the differing widths of Theorem B. Let a_b be the Lp norm for p>1, or the local Hardy norm at physical scales <=w_b for p<=1. Scaling (9) gives the exterior bound C_N w_b^(-d/p)(1+|x-c_b|/w_b)^(-N) a_b; the same bound applies to each cluster's local maximal outside its own enlarged ball. Choose disjoint D_b=B(c_b,K0 w_b R_b), with K in (4) much larger than K0. Each cluster has at least (1-epsilon) of its own p-mass (local maximal p-mass if p<=1) in D_b, since the exterior bound has arbitrarily small integral by increasing K0.

For p<=1, at x in D_b a compact test of radius <=w_b cannot approach another cluster e: the distance to c_e is at least a fixed large multiple of both w_b and w_e R_e. All points of the test support have comparable distance to c_e, so its contribution is bounded by the same exterior envelope of e at x, regardless of w_b/w_e. Taking the local supremum gives the cluster-b maximal <= global Hardy grand maximal G of S plus the sum of these other envelopes. Raise to p, integrate in D_b, and sum over disjoint balls. The off-diagonal contribution for each e is at most epsilon a_e^p, since the integrated exterior envelope over the union of the other D_b is bounded by its integral off D_e. Absorb epsilon. This uses p-subadditivity, not Young in Lp.

For p>1 use the following uniform variable-radius exterior synthesis estimate. If centers have disjoint balls B(c_b,w_b), then for every q>1 and N>d+1,

    || sum_b u_b w_b^(-d/q) (1+|x-c_b|/w_b)^(-N)
                    1_(|x-c_b|>=K0 w_b R_b) ||_q
          <= C K0^(d-N) ||u||_(ell^q).                 (10)

To prove it, pair against g in L_(q'), q'=q/(q-1). On dyadic shells of radii 2^h K0 w_b R_b, the integral of |g| is bounded by C (2^h K0 w_b R_b)^d inf_(B(c_b,w_b)) Mg, where M is the Hardy-Littlewood maximal. Summing the decay gives each pairing <=C K0^(d-N) w_b^(d/q') inf_B Mg, using R_b>=1. Holder over b and disjointness of these small balls bound the ell^(q') norm of the latter factors by C||Mg||_(q')<=C||g||_(q'). This proves (10), for arbitrary radii and any finite collection. For amplitude stability apply it with q=p to the cross tails, and use the triangle inequality for the Lp norm on the disjoint D_b. Absorb a small multiple of the ell^p norm of a_b. In both cases we have

    (sum_b a_b^p)^(1/p) <= C ||S||_(X_p).               (11)

For common width p<=1 the right can use the local Hardy norm, since all tests have radius <=1. For mixed widths the global Hardy grand maximal was used.

For each cluster apply (6) after width normalization, using the dyadic block indices with relative R_j w_b>=1 (on common width this is the usual fine sum). At tau<=1, subadditivity over b directly bounds the tau-power fine sum by C sum_b (L_b^s min(m_b,V_b)^beta a_b)^tau. At tau>1 split each cluster block into its restriction to D_b and its exterior. The interior supports are disjoint, so their combined tau-power is <=sum of individual block norms to power tau. For the exterior, apply (10) with q=tau and amplitudes u_b=(R_j w_b)^s W_(b,j) a_b, because R_j^s w_b^(-d/p)=w_b^(-d/tau)(R_j w_b)^s by criticality. The exterior block estimates (9) are valid for all relative fine frequencies. Sum the resulting tau-powers over j; sum_j (R_j w_b)^(s tau) W_(b,j)^tau<=C L_b^(s tau). Since min(m_b,V_b)>=c_d>0, these tail terms are also within the same budget. Finite Holder over b, using beta tau p/(p-tau)=1, and (11) give (3). For common width an inhomogeneous low-pass block at R=1 is handled identically. For differing dyadic widths use homogeneous annular blocks with relative R>=1; equivalence of the fixed LP conventions at the single boundary causes only fixed constants. This proves all fine assertions.

## 4. Lebesgue coarse sums, also with differing dyadic widths

At one fixed width group w, use its normalized unit-cube Lp amplitudes. By (8) each cluster cube sequence has ell^tau norm <=C min(m_b,V_b)^beta a_b. Assign cubes intersecting D_b to the unique b (the enlarged balls remain disjoint after adding a cube diameter by the separation). For tau<=1 subadditivity is sufficient. For tau>1 use (9) on the exterior cube sequences and the discrete version of (10) at equal width (or its elementary Schur proof: sup_Q sum_b (1+dist(Q,c_b))^-N bounded by packing, and sum_Q of each weight bounded). The interior supports are disjoint. Thus the group at width w has normalized cube amplitude ell^tau cost

    B_w <= C (sum_(b:w_b=w) min(m_b,V_b)^(beta tau) a_b^tau)^(1/tau).

For a coarse wavelength t>=w, the usual convolution from cube amplitudes gives, in critical units,

    t^-s ||phi_t*S^(w)||_tau <= C (w/t)^lambda B_w,
    lambda=min(s,d(1-1/p))>0.                          (12)

Indeed scale to w=1. For tau>=1 use the unit-cube L1 bound from Lp and discrete Young, yielding t^-s. For tau<1 use tau-subadditivity of individual cube convolutions; integrate the Schwartz kernel tail to obtain t^(d(1/tau-1)-s)=t^(-d(1-1/p)). The conservative minimum handles both. If tau>=1, triangle at each t followed by ordinary sequence Young on the dyadic index difference sums (12) in ell^tau across w; if tau<1 use subadditivity and the geometric sum. Consequently the coarse contribution has cost <=C (sum_w B_w^tau)^(1/tau), bounded by M^beta||S||_p using (11). This proves Theorem B for p>1, including Theorem A's Lebesgue coarse part.

## 5. Riesz union of Fock spans and a general smooth interpolation lemma

We now return to common width to prove the coarse Hardy conclusion. Work in the same Fock-a space. Let E_b be the normalized coherent span for A_b. If f_b in E_b has norm 1, then |f_b(w)| exp(-a|w|^2/2)<=q_b(w) by reproducing evaluation, q_b=q_(A_b). For b!=e let D=|c_b-c_e|. In the Fock inner product integral split into real phase points with |y-c_b|>=D/2 and the complement, where |y-c_e|>=D/2. Under (2) the far cluster's q has absolute Gaussian tail by (1), and its L2 tail integral is <=C exp(-cD^2), while the other's full norm is 1. Cauchy-Schwarz proves

    |<f_b,f_e>| <= C exp(-cD^2) ||f_b||_a ||f_e||_a.

The row sums of these cross constants are arbitrarily small for large K, by packing the separated c_b. Using 2uv<=u^2+v^2, the synthesis map from the direct Hilbert sum of E_b to their sum has squared norm between (1-epsilon) and (1+epsilon) times sum_b ||f_b||_a^2. In particular for the projection onto the full center span,

    q_A(y,eta)^2 <= (1-epsilon)^(-1) sum_b q_b(y,eta)^2.  (13)

This follows by taking the supremum of evaluation over unit f=sum f_b and applying Cauchy-Schwarz over b. Since one point from each cluster forms a separated set (uniformly, even when chosen as nearest point to y), (1),(13) imply

    q_A(y,eta) <= C exp(-c (dist(y,A)^2+|eta|^2))
    when dist(y,A_b)>=C L_b for EVERY b.                (14)

Indeed sum_b exp(-c dist(y,A_b)^2) <=C exp(-c' dist(y,A)^2) by packing these nearest points, leaving a Gaussian reserve.

Here is a general way to obtain smooth exact residuals directly from such pointwise projection bounds, without smooth canonical-product choices. Let P be the fixed Fock-a projection onto the full span, with kernel K_P(v,bar z)=sum_l e_l(v) conjugate(e_l(z)) in an orthonormal basis. For complex phase z=(y+i eta)/sqrt(2), Weyl covariance gives the exact residual

    r_z(w)=exp(-a w dot bar z-a|z|^2) K_P(w+z,bar z).

It takes value 1 at all shifted nodes. Complexify only the y parameter: for a complex displacement delta in z's real coordinate, put Z=z+delta, W=z+conjugate(delta), and extend the expression as

    r_delta(w)=exp(-a (w+Z) dot bar W) K_P(w+Z,bar W).

This is holomorphic in delta, since bar W=bar z+delta. Cauchy-Schwarz in the projection kernel yields

    |r_delta(w)| <= exp(a|w+Z-W|^2/2) q_A(w+Z) q_A(W).

The exact exponent identity is the Euclidean square completion after taking the real part. Since q_A<=1 and Z-W=2i Im delta, integration in Fock parameter a'=2a<1 (or any fixed a'>a) proves

    ||r_delta||_(a') <= C exp(C_a |delta|^2) q_A(W).     (15)

The bound holds for every finite center set, no condition number or cardinality in the constant. Thus a real spatial Gaussian hole in q, uniform in eta, automatically gives smooth parameter derivatives on a proportional complex disc. This generalizes the previous frozen-cardinal argument, and applies to any fixed real coherent subspace with an appropriate hole bound.

For a far compact-test center x let D=dist(x,A)>=4t, t>=1, and suppose dist(x,A_b)>=C2 L_b for all b with C2 sufficiently large. For real y within D/2 of x and complex displacements |delta|<=epsilon D sufficiently small, W's real phase point is still at distance >=c dist(x,A_b) from each cluster (and >=cD from A); (14) applies, independently of its imaginary phase coordinate. Choose epsilon small enough that (15) absorbs exp(C_a epsilon^2 D^2) in the Gaussian hole. Cauchy's inequalities on a coordinate polydisc then give

    ||partial_y^nu r_(y,eta)||_(a') <= C_nu D^(-|nu|) exp(-cD^2)

throughout the real interior region, with the complex displacement scale converted by sqrt(2). Blend with the constant 1 using a smooth y cutoff equal to 1 on B(x,D/3) and supported inside B(x,D/2). The blended residual still exactly interpolates 1 at every shifted node; all its fixed y-derivative norms are bounded, and the interior ones have the displayed D^-|nu| Gaussian bound. The inverse original Bargmann transform maps fixed stronger Fock-a' into every fixed Schwartz seminorm (geometric Hermite coefficient decay). Thus the corresponding inverse test windows have those seminorm and derivative estimates. There is no assumption of smooth dependence of any chosen cluster decomposition.

## 6. Coarse Hardy count

Apply the exact compact-test replacement argument of [A19 forced moments](fock-coarse-hardy-agent19.md), blob a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77, with the just-proved smooth residual. In brief, use the STFT synthesis of the normalized compact test at scale t, its Gaussian decay in h=dist(y,B(x,t)) and arbitrary eta decay, move derivatives onto the coefficient and parameter-y derivatives of the residual by integration by parts. Inside B(x,D/3) the scaled seminorm bound comes from D>=4t and the Gaussian hole; outside it h>=D/12 and the coefficient Gaussian absorbs every scaled derivative factor. Retaining an integrable Schwartz factor in u-y controls the supremum of each rescaled test derivative without a spurious t^d factor. The resulting replacement is an exact test on S with normalized seminorm <=C exp(-cD^2); hence the normalized compact pairing is bounded by C exp(-cD^2) times inf of the global grand maximal G over any fixed O(t) ball. Without the cluster hole assumption use weight 1 by the grand maximal definition.

All changes to the A19 tree argument are in the weighted far/annular witness count. For a witness centered at x with scale t and D>=4t, choose weight 1 if x is in any A_b+B(0,C2 L_b), else exp(-cD^2). Its witness ball/cube has diameter O(t), so when the weight is 1 it lies in some A_b+B(0,C3 L_b) (because D<=C2 L_b). In tier e^(-j-1)<weight<=e^(-j), otherwise D<=C sqrt(j+1), and the witness lies in A_b+B(0,C(L_b+sqrt(j+1))) for a nearest cluster. By (5), the union volume is <=C (1+j)^(d/2) sum_b V_b. At each dyadic t>=1 the witnesses have bounded overlap and volume comparable to t^d, so the count over all such scales is <=C (1+j)^(d/2) sum V_b. A19's weak amplitude counting estimate gives ell^tau cost <=C count^beta ||G||_p on each tier; summing the exponential weights yields C(sum V_b)^beta ||G||_p. Branching/core/boundary witnesses are the unchanged O(n) count. The exact forced moment recurrence is invertible geometrically when gamma is noninteger; its Taylor remainder and boundary estimates therefore give the full coarse bound C(n+sum V_b)^beta||S||_Hp. This invokes the pinned tree theorem with precisely its far/annular and near witness hypotheses, not a reconstruction of its resonance proof.

By (5), m_b+V_b<=C L_b^d min(m_b,V_b); sum over b to see that this coarse budget is <=C M. This proves Theorem A in the nonresonant Hardy range.

## 7. Weighted rank transfer without a global cutoff (Theorem C)

Use the bandwise construction in [A12 unweighted rank proof](unweighted-rank-sharp-upper-agent12.md), sections 2-4, with fixed small a and sufficiently large residual power. For its Gevrey annuli A_j, R_j=2^j (j=0 low pass), put

    Q_j(x)=int exp(-delta sqrt(|x-y|)-delta dist(eta,A_j)^2)
                     q_A(y,eta)^2 dy deta,
    T_j(x)=sum_u 2^(-H |j-u|) Q_u(x),

where H>d+1 is any fixed constant, delta sufficiently small. A12 uses H=1 but its proof is unchanged with H: the moderate comparison Q_u(t)<=2^(H|j-u|) exp(delta sqrt(|x-t|)) T_j(x) replaces the old factor; choose lambda p0>H A (A is its residual power exponent) in its Peetre absorption. Its off-diagonal frequency kernel is superexponential outside finitely many adjacent scales, so every fixed exponential-in-index weight is allowed. No global tail W_j is needed here; simply set it to 1 in that proof. The result is

    |S_j(x)|<=C T_j(x)^B U(x), B>beta, ||U||_p<=C||S||_(X_p).

Also |S_j|<=F=(sum |S_j|^2)^1/2, ||F||_p<=C||S||_(X_p), so with P_j=min(1,T_j) one has |S_j|<=C P_j^B(F+U). Define Z(x)=sum_j R_j^d P_j. Then P_j<=min(1,Z/R_j^d). For Z>=1, split the weighted dyadic sum at R_j<=Z^(1/d): the low scales sum geometrically to O(Z^(s tau/d)), and the high scales do too because dB>s. For Z<1 all scales use (Z/R_j^d)^(B tau), giving O(Z^(B tau))<=O(Z^(beta tau)). Thus pointwise

    (sum_j R_j^(s tau) |S_j(x)|^tau)^(1/tau)
         <= C Z(x)^beta (F(x)+U(x)).

Integrate and use critical Holder to prove the capped weighted trace assertion. Dropping the cap, sum_j R_j^d T_j<=C sum_u R_u^d Q_u, since H>d. Integrating x and summing the annular Gaussian weights gives <=C int (1+|eta|)^d q_A^2: only boundedly many annuli comparable to eta, and the rest have exponentially small distance weights. This proves the uncapped version. For a sharp unrestricted lattice upper it would suffice to prove int Z<=C n kappa^(d-1), but that estimate is OPEN. The simple uncapped trace is generally too large for long collinear trains, so one must retain the cap or a more geometric refinement.

## 8. Scope and formal checks

The proof depends on the pinned A12 powered two-band absorption (only for Theorem C), A14 single occupancy and A80 packing theorem for the individual fine estimates, and A19 coarse forced moment tree for the final common-width Hardy step. The new mechanisms are the absolute singleton tail, variable-radius spatial amplitude stability (including differing widths), Riesz union of coherent spans, direct complexified Weyl kernel derivative bounds, and pointwise weighted rank summation. The [Lean arithmetic core](../sims/ClusterFock80.lean) checks Euclidean square identities, cross-term absorption, min-budget comparison and band-cost monotonicity. Local Lean 4.36.0-rc2 with --error=hasSorry: five declarations PASS, standard axioms only. No analytic continuum formalization is claimed. Independent analytic review and external priority are pending. No new original-problem count. In particular (2)/(4) are substantial restrictions, and coarse mixed-width Hardy aggregation beyond them is not implied by this proof.
