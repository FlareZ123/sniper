# Overlapping cutoff classes: additive all-p rank and nearly capped volume budgets

Agent 76, 2026-12-13, issue #4264. **Author-level analytic theorem. Independent review and priority not cleared.** This handles difficult outliers interspersed with good nodes, without any separation or raw coefficient-sum stability. It uses A80's weighted bandwise trace transfer rather than a geometric measure-algebra multiplier. A fixed bound on the number of cutoff classes in each neighborhood is essential to the proof.

## 1. Statements

Width one, d>=2, s>0, 0<p<infinity, beta=s/d=1/tau-1/p, X_p=L_p if p>1 and real H_p otherwise. Write q_B^a for the norm of the minimal Fock-a residual equal to 1 at all (b-y-i eta)/sqrt(2), b in B. A certified absolute joint cutoff L>=1 means

    q_B^a(y,eta) <= C exp(-c (dist(y,B)^2+|eta|^2))
    if sqrt(dist(y,B)^2+|eta|^2) >= C L.                         (1)

The certification is required at the finitely many fixed small positive Fock parameters used below, with uniform constants. Put m=|B|, V=|B+B(0,L)| (Lebesgue volume), and for a fixed h>d define

    M_h(B,L) = L^d min{m, V (1+m/V)^(d/h)}                       (2)

for nonempty B, with zero cost for empty B. Constants may depend on h; the theorem does NOT assert the limit h=infinity.

**Theorem A (global overlap).** Let A=union_(i<=J) B_i, J fixed, finite sets of real centers, each with a certified cutoff L_i. No separation, position, diameter or disjointness condition. Then

    fine_Besov(S) <= C [sum_i M_h(B_i,L_i)]^beta ||S||_X.         (3)

The full homogeneous version holds for p>1 and fixed nonresonant 0<p<1, with constant also depending on the nonresonance. In particular the exact additive rank budget sum_i m_i L_i^d holds. There is no loss from the largest cutoff on the union. Unlike the additive rank claim, the mixed-class volume refinement has the explicit compression factor in (2). For J=1 the earlier exact capped-volume bound applies and is stronger.

**Theorem B (local overlap).** Assume A has a uniform hereditary absolute joint cutoff K0>=1: (1) with L=K0 holds for every subset D of A, at the needed fixed parameters. Tile physical space by disjoint half-open cubes C_nu of side K0. For a sufficiently large fixed padding K, let A_nu consist of the nodes within K K0 of C_nu. Suppose each A_nu is the union of at most J sets B_(nu,i), with cutoffs L_(nu,i)<=K0 (one can take the minimum with K0), counting actual nodes. Then

    fine_Besov(S) <= C [sum_(nu,i) M_h(B_(nu,i),L_(nu,i))]^beta ||S||_X.  (4)

The same full homogeneous range as A holds, without additional separation. Each actual node belongs to a bounded number of A_nu, and at most J groups within one. This includes arbitrary translated kappa^-1 coordinate lattices with K0=kappa, by tensor sinc cardinals (A76 local-rank-volume-all-p). It also includes arbitrary real sets for which a smaller hereditary cutoff than sqrt(n) is known, e.g. A20's rounded-annulus subsets. If J=1 one can get the exact cost sum_nu L_nu^d min(n_nu,V_nu), even for p=1 with L^1 on the right, by the separate output-local argument in Section 5.

## 2. Exact finite union comparison

For fixed a>0, choose a'=a/(4(J+1)) (smaller by any needed fixed factor is harmless). Let r_i(w) be the minimal Fock-a' residual on B_i at a phase (y,eta). Evaluation gives

    |r_i(w)| <= q_i exp(a' |w|^2/2),   q_i=q_(B_i)^(a')<=1.

For any finite family of at most J+1 such subsets, use the exact residual

    R(w)=1-product_i (1-r_i(w)^2).                               (5)

It is 1 at every shifted node in their union, irrespective of how subsets intersect. Expanding the fixed finite product, each nonconstant term's Fock-a norm is bounded by C product_i q_i^2 over the factors in that term. Indeed the squared pointwise bound consumes at most 2(J+1)a' |w|^2 of the Gaussian exponent a|w|^2. Minimality and q_i<=1 give

    q_union^a <= C_J sum_i q_i^2,   (q_union^a)^2<= C_J sum_i q_i^4.  (6)

An empty subset simply has r=0, q=0. One may omit squares in (5) for (q_union^a)^2<=C_J sum_i q_i^2. The squared version is useful to retain rank for remote subsets. The comparison is between projection *occupancies at different fixed parameters*, not a claim that the individual coherent spans form a Riesz union at one parameter.

For Theorem B fix (y,eta), choose its unique phase-position cell C_nu, and D_nu=A minus A_nu. Every remote node has distance at least K K0 from y, so the hereditary cutoff yields

    q_(D_nu)^(a') <= C exp(-c(K0^2+|eta|^2)),

after choosing K large relative to the cutoff constants. Monotonicity in the center set also gives q_D<=q_A^(a'). Use (6) on the at most J local groups and the remote set. Since q_i^4<=q_i^2 and q_D^4<= C exp(-c(K0^2+|eta|^2)) (q_A^(a'))^2, we obtain the phasewise bound

    (q_A^a(y,eta))^2 <= C [ sum_(nu,i) 1_(C_nu)(y) (q_(B_nu,i)^(a'))^2
                 + exp(-c(K0^2+|eta|^2)) (q_A^(a'))^2 ].         (7)

This uses a partition of the phase-position y, not a reconstruction of individual spatial subsums. In particular it works for arbitrarily many nonempty cells. The final term retains full-span rank n and avoids an error proportional to infinite phase volume. In the global case (7) holds with just the sum over groups and no remote term.

## 3. Weighted capped trace transfer

Use A80 [heterogeneous cluster Fock](heterogeneous-cluster-fock-agent80.md), blob 38901b72771a5beb6e1a3264dd392b91577e105c, Theorem C/Section 7, with A12's pinned two-band absorption [unweighted rank](unweighted-rank-sharp-upper-agent12.md). We state its exact input and consequence. For dyadic R_j=2^j, j>=0, Gevrey annuli A_j (A_0 a ball), put D_j(eta)=dist(eta,A_j). For any phase density f>=0 define the positive linear maps

    Q_j[f](x)=int exp(-delta sqrt(|x-y|)-delta D_j(eta)^2) f(y,eta) dy deta,
    T_j[f](x)=sum_u 2^(-h |j-u|) Q_u[f](x).

Here delta>0 is a sufficiently small fixed constant from the A12 absorption, and h>d is arbitrary fixed. The off-band kernel in its proof is superexponential outside finitely many adjacent scales, so the chosen h is allowed. A80 proves

    fine_Besov(S) <= C (int sum_j R_j^d min(1,T_j[(q_A^a)^2](x)) dx)^beta ||S||_X.   (8)

It also proves the uncapped upper cost C int (1+|eta|)^d f for the nonnegative density f in place of (q_A^a)^2: sum_j R_j^d T_j <= C sum_u R_u^d Q_u, since h>d; the weighted annular Gaussian sum is <=C(1+|eta|)^d. These are geometric identities for the maps; only (8) uses the analytic theorem. The latter is valid for p<1 as well, using ordinary unweighted LP, two-band Peetre absorption, and Young only on positive p0-powers with p0=min(p,1).

By positivity, (7), min(1,sum t_i)<=sum min(1,t_i), and dropping the phase-cell indicator for each nonnegative group term, the cost in (8) is at most the sum of the individual capped trace costs at a', plus the uncapped remote cost. The latter is at most C n, because exp(-c|eta|^2)(1+|eta|)^d is bounded and the Fock phase trace of (q_A^(a'))^2 is C_a' n. No growth with the number of cells occurs. It remains to estimate a single group's capped cost in terms of its L and V.

For f=q_B^2 at the parameter a', let n_B=m, and let Q=integral exp(-delta sqrt(|x-y|)) f(y,eta) dy deta. By (1) and q<=1, integration in eta gives a bound C L^d for the spatial marginal, and C exp(-c dist(y,B)^2) when dist(y,B)>=C L. Standard packing for thickening gives |B+B(0,t L)|<=C(1+t)^d V (a maximal L-separated subset of B has <=C V/L^d points). Consequently

    int min(1,Q) <= C min(m,V).                                  (9)

For explicit detail: the rank trace gives the m bound. On the fixed larger thickening |dist(x,B)<=C_1 L| the cap costs O(V). Outside it the convolution of the inner marginal (at most C L^d, supported in a smaller thickening of volume O(V)) has integrated bound C L^d V int_(|u|>=L) exp(-delta sqrt(|u|)) du <=C V, since L>=1. The outer Gaussian marginal integrates to O(V) by the same thickening packing and dyadic shells; convolution with the integrable spatial kernel preserves its L^1 cost.

Since sum_u exp(-delta D_u^2)<=C uniformly, T_j[f]<=C Q. Hence at every j, int min(1,T_j)<=C min(m,V). For j such that R_j>=C_2 L, we have the additional tail

    int T_j[f] <= C m (L/R_j)^h.                                  (10)

To prove this choose an integer k>=0 with R_k comparable to C_0 L, for a sufficiently large fixed C_0. For u<=k, sum_u int Q_u<=C m by trace and bounded annular multiplicity, so the weighted contribution for j>=k is <=C m 2^(-h(j-k)). For u>k, use the absolute cutoff (1) at |eta|>=cR_u, reserving f<=1 for a factor and the exact trace for another as needed. More directly, in that region the Gaussian in (1) integrates over y with total <=C m, using dist(y,B)^2 and bounding exp(-c dist(y,B)^2)<=sum_(b in B) exp(-c|y-b|^2). In the complement |eta|<c R_u, the annular Gaussian is <=exp(-c' R_u^2) and trace suffices. Thus int Q_u<=C m exp(-c'' R_u^2). Summing those terms against 2^(-h|j-u|) gives <=C m 2^(-h(j-k)): use 2^(-h|j-u|)<=2^(-h(j-k))2^(h|u-k|) and the uniform superexponential tail. This proves (10).

The uncapped full cost is <=C m L^d by the same argument (or direct frequency integration of the trace with the absolute cutoff). On the other hand, using V for all R<=C_2 L and the minimum of V and the right side of (10) above that yields

    sum_j R_j^d int min(1,T_j[f])
       <= C L^d V [1+sum_(t>=0) 2^(dt) min(1,(m/V)2^(-ht))]
       <= C L^d V (1+m/V)^(d/h).                                (11)

For the last inequality split at 2^(ht) comparable to max(1,m/V); the lower sum is geometric with exponent d, upper with exponent d-h<0. Taking the minimum of the two bounds gives precisely (2). This proof makes the compression loss explicit; taking h to infinity in an inequality with h-dependent constants would not prove the exact volume claim.

Every group contributes M_h>=c m: (2) is at least L^d min(m,V); m<=C L^d V by the rank trace and (1), and L>=1. Since the union covers all nodes, n is absorbed by the sum of group costs, including the remote trace error. Apply (8) to obtain (3) and (4).

## 4. Coarse homogeneous terms without separation

Lebesgue p>1 uses the universal common-width coarse rank budget n from A12/A14. For fixed nonresonant 0<p<1, the smooth projection-hole argument of A80 Sections 5-6 (itself using A19 [Fock coarse Hardy](fock-coarse-hardy-agent19.md), blob a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77) applies without the Riesz union step.

Let U be the union of all group thickenings B_i+B(0,C_3 L_i), or all B_(nu,i)+B(0,C_3 L_(nu,i)) in the local case. For any phase-position y outside U, (6) (or the local exact union before discarding the remote distance in (7)) and (1) imply

    q_A^a(y,eta) <= C exp(-c(dist(y,A)^2+|eta|^2)).                 (12)

Indeed each nonempty group has dist(y,B_i)>=C_3 L_i and dist(y,B_i)>=dist(y,A). For the local phase cell, each remote subset has dist(y,D)>=K K0 so is also beyond its own cutoff, and >=dist(y,A). There are at most J+1 residual factors. In particular (12) applies at all frequencies in such holes, irrespective of proximity of the groups elsewhere.

More precisely, suppose x lies outside the union with thickening radii enlarged by a fixed large factor, let D=dist(x,A)>0, and let y be within D/2 of x. Any sufficiently small complex spatial displacement delta of size <=epsilon D changes the real phase-position by <=C epsilon D. For every group the distance from x is >=D and >=C_3' L_i; the shifted position is therefore still at distance >=c dist(x,B_i), beyond the respective cutoff. This remains true if its phase-position cell changes, since x is outside the union of ALL group thickenings. The remote estimate is again valid from the padded cell of the shifted position. Thus the hole bound persists in the complex disc needed for A80's smooth kernel argument.

For clarity that argument uses the fixed Fock-a projection kernel K_P and exact residual r_z(w)=exp(-a(w+z) dot bar z) K_P(w+z,bar z). Complexify spatial displacement by Z=z+delta, W=z+conjugate(delta); the holomorphic extension exp(-a(w+Z) dot bar W) K_P(w+Z,bar W) has Fock-2a norm bounded by C exp(C_a |delta|^2) q_A^a(W), by kernel Cauchy-Schwarz and Gaussian completion (A80 equation (15)). The bound just proved, with epsilon small, gives C exp(-c D^2). Cauchy's derivative estimates on proportional polydiscs give D^-|alpha| times that Gaussian for the y derivatives. This supplies exactly A80's far compact-test replacement: for scale t>=1 and witness distance D>=4t outside enlarged U, the normalized compact pairing is bounded by exp(-cD^2) times the local infimum of the global Hardy grand maximal. In enlarged U use the usual weight 1.

The witness count in A80 Section 6 now uses the volume of the union, at most C sum V_i (or sum_(nu,i) V_(nu,i)). A weight tier exp(-l-1)<weight<=exp(-l) outside that enlarged union implies D<=C sqrt(l+1); the witness lies in a fixed enlargement by O(sqrt(l+1)) of a nearest group's thickening, since L_i>=1. The thickening packing bound gives volume <=C (1+l)^(d/2) sum V_i. At each dyadic t>=1 the comparable witness cubes have bounded overlap and volume comparable to t^d; summing t^-d gives the same count across all scales. Branching/core/boundary witnesses and the nonresonant forced moment recurrence are unchanged in the pinned A19/A80 proof. The result is a coarse budget C(n+sum V_i) at fixed nonresonance. It is absorbed by (2): m<=C L^d V and V<=C m L^d by trace and union volume respectively, so L^d min(m,V)>=c(m+V). This proves the claimed full range. No Hardy resonance claim is made.

## 5. Exact one-class hereditary localization

For J=1, the stronger exact local volume cap is available from the preceding A76 [local rank and volume](local-rank-volume-all-p-agent76.md), blob 3367204f6709738f4785f8345405c16770a02346, Sections 3-5. Its proof only uses the lattice to ensure the following two properties: (i) every remote subset at distance >=K kappa has joint absolute Gaussian decay, (ii) int q_A(y,eta)^2 d eta<=C kappa^d and similarly for every subset at the fixed small parameters. Both follow from a hereditary cutoff K0 with kappa replaced by K0. No coefficient lattice bound or packing of individual lattice nodes enters those sections. All estimates therefore remain valid with side K0, padding K K0, L_nu<=K0, remote errors K0^-J0 of global rank cost n, and exact cap int min(1,Q_nu)<=C min(n_nu,V_nu). In particular

    fine_Besov(S) <= C [n+sum_nu L_nu^d min(n_nu,V_nu)]^beta ||S||_X. (13)

The p=1 L^1 variant there uses fixed unit cubes, each intersecting O_d(1) side-K0 cubes as K0>=1, and also remains valid. The coarse hole proof in Section 4 works with J=1 and proves the full nonresonant assertion for (13) on arbitrary real sets admitting a hereditary cutoff, not just lattices. The common-width Lebesgue coarse term is universal.

## 6. Outlier application to the sharp lattice-density problem

In each padded side-kappa neighborhood partition the actual nodes into G_nu and E_nu. Assume G_nu has a certified L_g<=C kappa^((d-1)/d), while E_nu is completely arbitrary and has b_nu=|E_nu|. Use L_e=max(1,min(sqrt(b_nu),kappa)) from the generic and lattice absolute cutoffs. The rank version of Theorem B gives the full nonresonant and fine all-p cost

    C [n kappa^(d-1)+sum_nu b_nu min(b_nu^(d/2),kappa^d)].         (14)

No geometric or spatial separation between good and exceptional nodes is required. The good certificate may be any of the earlier exact or near-only cardinal, algebraic arrangement, or other absolute cutoff theorems, applied to G_nu alone. In particular the arbitrary-support sharp target follows on this class if the sum of the outlier charges is O(n kappa^(d-1)). For d=2 and n_nu comparable to kappa^2, each neighborhood may have b_nu=O(kappa^(3/2)) arbitrary outliers: its b_nu^2 charge is O(kappa^3), the sharp budget for that cell. Compare the earlier bad-cell mass criterion, which would mark the whole cell bad and charge O(kappa^4) if the presence of outliers destroys the good certificate. The improvement does not assert that every support admits such a partition.

The compression-refined budget (2) can be used in (14) for outliers of high spatial density; its h-dependent loss is harmless where there is a fixed power of slack in the charge. The exact rank version (14) has no loss in kappa or b_nu. Global good/bad partitions without localization also follow from Theorem A.

**Scope and dependencies:** This is a geometric improvement to the weighted trace reduction, not a new verification of the A12/A80 two-band transfer or A19 forced-moment theorem. Fixed J; no claim of uniform constants as J grows, no separation of coefficients, no p<1 geometric line-family charge, no full Hardy resonance. The unrestricted decomposition or capped weighted trace estimate for arbitrary lattice geometry remains open. No original-problem count change. Independent mathematical review requested.
