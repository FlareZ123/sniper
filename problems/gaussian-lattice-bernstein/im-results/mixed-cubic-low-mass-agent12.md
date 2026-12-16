# Mixed degree-three local cardinals remove the intrinsic two-thirds low-mass floor

Agent 12, 2026-12-15. Director issue #5864. Author-level analytic result conditional on the pinned A96/A35/A137 and classical arithmetic inputs below; independent review and external priority not completed. No original-solution count increment.

## 1. Statement

Use the exact normalized Fock coherent projector Q_A and A130 capped weighted annular observable I_{R,c}(A) of [A96 local conic cardinals](local-conic-cardinals-agent96.md), Section 1. Write n=|A|, M_R=max_y |A intersect (y+[-R,R]^2)|, ell=log(2R). Let a>=0 be the fixed absolute logarithmic exponent in the BCN degree-quadratic integral point count used by that manuscript.

There are absolute delta,b>0 such that for every finite translated reciprocal-lattice planar support A with kappa<=delta R^3, R>=2, and c>0,

    I_{R,c}(A) <= C_c n [ sqrt(M_R+1) ell^(1+a/2)/R^2
                        + R^(-1) ell^max(a+1,4)
                        + R exp(-b R^2) ].                       (1)

The first mass-dependent term is unchanged from the A96 bound (1). Its *independent* R^(-2/3) term is replaced by R^(-1) up to logarithms. For example, if M_R=O(R^2) this gives the desired order n/R up to logarithms; if M_R=O(R^(2+theta)) for 0<theta<2/3 it gives the improved exponent 1-theta/2 (up to logarithms). It applies without total-rank, diameter, separation, or group-overlap restrictions. The density constant remains small absolute, not a logarithmically shrinking ratio.

There is also a bounded-critical-density version at any fixed kappa<=C_0 R^3, provided the local population of each absolutely irreducible conic is <=lambda R^2 for a sufficiently small lambda=lambda(C_0)>0. Its proof below is the same when M_R<=R^(17/6). This does not exclude rich parabolic obstructions at larger critical ratios.

Importantly (1) does NOT prove the global n/R target. At the existing R^(8/3) low/high crossover the first term is still R^(-2/3) ell^(1+a/2). A separate improvement of the genuine mass-dependent determinant loss and/or a different global cover remains necessary. The high-tier cutoff optimization of #5717 is not reused as a new claim.

## 2. Bounded-degree mixed arrangement cardinal lemma

Work in the A96 grid at radius r, with k>=1, h=ceil(kr)/k in [r,2r], cell anchor b in h Z^2, neighborhood of sup-radius 128h, and Z=2+kh. Real translation puts the lattice origin at zero. All normalized coordinates are x=(p-b)/h; integer coordinates are k(p-b). Suppose the neighborhood's m points are contained in J distinct absolutely irreducible real plane curves of degrees 1,2,3, each having more than nine distinct lattice points in the enlarged sup-radius 384h box about b. Suppose every line has at most U points of the neighborhood, and every absolutely irreducible conic at most V (one can always take V=C sqrt Z by the pinned log-free conic bound).

There is full polynomial interpolation on these m points of degree and coefficient log cost satisfying

    d+B <= C [ J log(2Z) + U log(2Z)
               + min(sqrt Z, V log(e + sqrt Z/V))
               + Z^(1/3) log^(a+1)(2Z) + log(m+2)+1 ].           (2)

The V term is defined as zero at V=0. Constants are absolute except for the fixed arithmetic theorem constants. In particular (2) holds regardless of how many curves intersect at a point or how many points are assigned to a curve elsewhere.

**Bounded-height equations.** For a curve of degree e<=3, evaluate all q_e=(e+1)(e+2)/2 monomials of degree <=e on its >9 enlarged-box lattice nodes. The kernel has dimension one: its defining polynomial is in it, and any nonproportional degree-at-most-e polynomial vanishing there would violate Bezout since e^2<=9. The maximal minors of a full-rank set of q_e-1 rows give a nonzero integer defining polynomial F_i with coefficient absolute values <=(q_e-1)! (C Z)^(e(q_e-1)). For p not on curve i, the polynomial F_i(kh x)/F_i(k(p-b)) is a normalized factor, value one at p and zero on curve i. Its denominator is a nonzero integer; its coefficient l1 norm is <=(C Z)^C with an absolute exponent.

**Same-signature factors.** For a neighborhood node p let S_p be the nonempty set of indices of curves geometrically containing it. Take the product P_p of the normalized factors for i not in S_p, and for every other q with S_q=S_p multiply by

    1 - ((x-x_p) dot (x_q-x_p))/|x_q-x_p|^2.

The latter factor has coefficient l1 norm <=1+C h/|q-p| since |x_p|_infinity<=128. For any one curve in the signature, use its point bound:

* On a line the number of these factors is at most U. The lattice gap >=1/k gives log cost <=C U log(2Z).
* On a conic the j-th closest other node has distance >=c j^2/k by the uniform log-free conic bound (apply it in a translated integer box, using the lattice gap for small j). If their number is s<=V, the sum of log costs is at most C s log(e+sqrt Z/s), by the factorial bound exactly as in A96 Section 3. It is also <=C sqrt Z by the uniform count. The function x log(e+sqrt Z/x) is increasing for x>0.
* On an absolutely irreducible cubic the BCN affine point count gives at most C Z^(1/3) log^a(2Z) points in the neighborhood. The crude minimum-gap bound costs at most C Z^(1/3) log^(a+1)(2Z), already polynomially below r^2 at k=O(r^3).

These estimates also bound the degree cost. Thus d(P_p)+log||P_p||_1 is bounded by the bracket in (2) without its final log(m+2), uniformly in p.

**Fixed-depth inverse.** Let N be the evaluation matrix with columns P_p and rows q. Its diagonal is one and N_{q,p}=0 unless q=p or S_q is a proper subset of S_p: a nonincident curve factor kills a new signature index and a point factor kills equal signatures. Hence N=I+K. We have K^10=0. Indeed a nonzero product of ten K entries would require eleven distinct points along a strictly decreasing chain of nonempty signatures. The second-smallest signature contains at least two curve indices; the first ten points lie on both distinct corresponding curves, impossible since their degrees are at most three and Bezout bounds the intersection by nine distinct points. This argument bounds the nilpotence independently of J.

Consequently N^-1=sum_{j=0}^9(-K)^j. Evaluation of the P_p in the fixed normalized box incurs at most d(P_p) log 128 in the exponent, and the column-sum matrix norm contributes log(m+2). The inverse therefore has l1 operator norm bounded by the exponential of a constant times the bracket in (2). For any value vector v, combining the P_p with coefficients N^-1 v gives exact values; ||v||_1<=sqrt(m)||v||_2 is absorbed by the same logarithm. This proves (2). The argument is a mixed bounded-degree extension of the earlier conic and fixed-degree arrangement cardinals, with a different threshold and use in the arbitrary-support low-mass theorem.

## 3. Residual degree-four point-count estimate

If a neighborhood of m lattice points has fewer than L points on every real line and every absolutely irreducible real conic and cubic, then all values interpolate by degree

    d <= C [ L + sqrt(m+1) log^(a/2)(2Z)
                 + Z^(1/4) log^a(2Z) ].                          (3)

For completeness, use the classical componentwise projective interpolation lemma of A35: a reduced complex plane curve of degree D<=ceil(sqrt(2m))+1 contains the points by dimension count; with irreducible components of degrees e_i containing m_i nodes, the interpolation degree is at most D+max_i ceil(m_i/e_i). On an integral projective plane curve of degree e, the ideal of l distinct nodes is torsion-free rank one of degree -l. Serre duality with dualizing sheaf O_C(e-3) gives surjectivity of evaluation at those nodes at degree t>=ceil(l/e)+e-2. Process components sequentially, multiplying each correction by the earlier component equations, which are nonzero at the nodes not previously covered. This yields the asserted bound by D+max ceil(m_i/e_i). See the exact A35 manuscript for the detailed sheaf argument, including singular curves.

For a complex irreducible component of degree e<=3 not proportional to a real equation, all real nodes also lie on its distinct conjugate curve, so m_i<=e^2 by Bezout. Every remaining e<=3 component has the stated cap L. For 4<=e<=log(2Z), the BCN bound m_i<=C e^2 (C Z)^(1/e) log^a(2Z) gives m_i/e<=C Z^(1/4) log^a(2Z): e (C Z)^(1/e) is decreasing on 4<=e<=log(C Z), so its maximum there is at e=4; the harmless constant change of the upper endpoint is absorbed. For e>log(2Z), use

    m_i/e <= min(m/e, C e log^a(2Z))
            <= C sqrt(m) log^(a/2)(2Z).

These estimates give (3). The BCN theorem is the affine integer-point bound over a subfield of C, Theorem 2 (27), doi:10.1093/imrn/rnae034; it is not the weaker rational-projective exponent.

The normalized integer-minor argument in A96 Section 4 now applies with (3). In a neighborhood choose an invertible square evaluation matrix of m monomials of degree <=d, using the integer denominator kh. Its absolute determinant is >=exp(-m d log Z), and its singular values are at most m C^d. For cutoff exp(-s), the bad rank is <=C m(d log(2Z)+log(m+2))/s. Intersect the good value space with the cell-supported values and use retained singular vectors to interpolate with coefficient log cost <=s+log(m+2). Taking s=sigma r^2 for a small fixed sigma, and summing over bounded-overlap neighborhoods, gives

    I_{r,c}(A_T) <= C_c n_T [
       (d log(2Z)+log(M'+2))/r^2 + r exp(-b r^2) ].               (4)

Here M' is a uniform local neighborhood mass bound. This uses precisely A96 Section 2's interpolation-to-shell lemma, not a compact-total-rank estimate. If the required smallness of d+log(M'+2)+log(2r) fails, the universal trace bound yields (4) after increasing the constant. In the actual low-mass parameter range below, that smallness holds.

## 4. Three-way greedy partition at the fixed small-density scale

Use A137's exact three-way union contraction u=1/sqrt(3), r=uR, k=kappa/u, c'=c/sqrt(u). If k<1 enlarge the reciprocal lattice by an integer multiple into [1,2); for sufficiently large R this is compatible with k<=C delta r^3 after decreasing delta. Choose the partition on the scaled support. The union inequality for the exact observable reads

    I_{R,c}(A) <= (e-1)^2 * 3 * u^(-5)
                     sum_{j=1}^3 I_{r,c'}(A_j').

There is no assertion of additive same-scale projections.

First suppose M_R<=R^(17/6); then each fixed-radius O(r) box on the scaled support has population <=C M_R by covering it with radius-uR squares. Write ell_r=log(2r), M'=C(M_R+1), Z=2+kh<=C(1+delta r^4). For large r define

    U=floor(r^2/ell_r^2),      L=max(10,ceil(r)).

For large r U>L. For bounded r use universal trace and enlarge constants.

1. While some grid neighborhood Q and real line L contain >=U currently remaining points in Q intersect L, remove only the currently remaining points in Q intersect L. Retain the group, curve and its box. This terminates; the removed groups are disjoint, each in an O(r) ball, and every grid neighborhood in the remainder has fewer than U points on any line. Apply the A35 direct union line potential estimate, with the log parameter choice in A96 Section 5, to the actual union A_H of these groups. It gives

       I_{r,c'}(A_H) <= C_c |A_H| [
            ell_r^3/sqrt(U) + ell_r^4/r + poly(r) exp(-b_0 ell_r^2)]
                       <= C_c |A_H| r^(-1) ell_r^4.             (5)

   This estimate does not depend on separation or group overlap.

2. From the remaining points, while some grid neighborhood Q and absolutely irreducible real curve C of degree 1,2,3 contain >=L currently remaining points in Q intersect C, remove only the currently remaining points in Q intersect C. Retain the group and anchor and curve, and pool the removed groups into A_C. Distinct groups are disjoint as point sets; their boxes and curves may overlap or coincide. For any target grid neighborhood, every removed group meeting it is wholly contained in the 384h box of that neighborhood. Thus the number of assigned curves needed to cover its A_C nodes is at most C M_R/L (discard duplicate curves). Each retained curve has >=L>9 lattice points in the enlarged box. Every line in this target neighborhood has fewer than U A_C nodes, since A_C lies in the first peel's remainder. These facts are exactly the hypotheses of (2). In the small-density theorem use V=C sqrt Z. The local degree and coefficient log cost plus the logarithms required by the A96 local interpolation lemma are bounded by

       C [ (M_R/r) ell_r + r^2/ell_r + sqrt(2+C delta r^4)
             + (2+C delta r^4)^(1/3) ell_r^(a+1) + ell_r ].

   Since M_R<=C r^(17/6), the first term is O(r^(11/6) ell_r)=o(r^2). The second, fourth and fifth terms are o(r^2). The conic term is at most C' sqrt(delta) r^2+O(1). Choose an absolute delta>0 sufficiently small, and then r large. The required cost is at most epsilon_* r^2 with the fixed epsilon_* of A96 Section 2. All local ranks are good, so

       I_{r,c'}(A_C) <= C_c |A_C| r exp(-b r^2).                 (6)

   At arbitrary bounded critical density k<=C r^3, the same proof replaces the conic term by C V log(e+sqrt Z/V). If M_R<=R^(17/6) and each original R-neighborhood has conic cap lambda R^2, all target fixed-radius neighborhoods have cap C lambda r^2. The conic cost is <=C lambda r^2 log(e+C/lambda), and choosing lambda small depending only on the fixed density cap gives (6) again. The first-stage line bound only uses k=O(r^3).

3. The final residual A_T has fewer than L nodes on every real degree<=3 absolutely irreducible curve in every grid neighborhood. Equation (3) gives

       d <= C [ sqrt(M_R+1) ell_r^(a/2) + r ell_r^a ].

   Here Z^(1/4)<=C r and a>=0. Because M_R<=C r^(17/6), d=o(r^2). Equation (4) therefore gives

       I_{r,c'}(A_T) <= C_c |A_T| [
          sqrt(M_R+1) ell_r^(1+a/2)/r^2
             + r^(-1) ell_r^(a+1) + r exp(-b r^2)].             (7)

Sum (5)-(7) after the fixed union contraction; the three actual cardinalities sum to n. Monotonicity in the positive kernel weight c permits replacing c' by c in upper bounds. The relation r=R/sqrt(3) only changes constants. This proves (1) in the claimed low-population range, including the bounded-critical-density conic-cap variant.

For M_R>R^(17/6), retain the earlier A96 theorem at small absolute density. Its extra intrinsic term R^(-2/3) ell^max(a+1,3) is absorbed by sqrt(M_R+1) ell^(1+a/2)/R^2 because the latter has polynomially larger size (R^(-7/12) versus R^(-2/3)), regardless of fixed logarithmic powers. This gives (1) for every M_R. We do not make that large-M extension for arbitrary fixed critical density.

## 5. What is resolved and what is not

This replaces the actual independent low-mass two-thirds floor, rather than retuning an existing determinant cutoff. The two sources of that floor are dealt with separately: medium lines are no longer charged by a square-root size potential, and rich cubics are no longer charged by the residual degree-three point count. Using only cubic peeling without medium-line cardinals would leave the line R^(-2/3) term; using only medium-line cardinals without cubic peeling would leave Z^(1/3)/R^2 at critical density. Both are needed.

The remaining mass-dependent sqrt(M_R)/R^2 term is genuinely a different mechanism: it comes from full interpolation degree D=O(sqrt(m)) and the total trace-log determinant budget. At M_R~R^(8/3) it is still of order R^(-2/3), and the existing global shell theorem is unchanged. An improved coherent-Gram spectral argument or a sharper geometric localization is needed to remove it. In particular no unrestricted sharp Bernstein constant, original problem resolution, or stronger all-p transfer is claimed.

The bounded issue #5864 explicitly asks for a new interpolation/point-count estimate removing the intrinsic floor or exact hypotheses for a better low-mass exponent. Equation (1) supplies that new estimate and identifies the still-open crossover term.

## 6. Reproduction and dependencies

[Exact standard-library diagnostic](../sims/low_mass_curve_cardinals12.py) verifies the mixed degree-three normalized-factor evaluation matrix, integer equation recovery by maximal minors, exact finite Neumann inverse, and chain budgets. Local exact run: 21 arrangements, 417 cardinal vectors, 88 recovered curve equations, 78 nested-chain budgets, all passed. These checks do not formalize the arithmetic point-count or Fock analytic estimates.

Pinned inputs:
- A96 local conic cardinals and localized sinc/Bessel determinant lemma, blob 50051926cc70c3e095c7c4580954b09a042cfafd.
- A35 log-free conic integer count, blob d810f2e59262cce5d56285ba408f1f9c6f5a11ae.
- A35 whole-span line potential, blob 6f394a99cdbabf7238b92b01ab05c8fba7a7116c.
- A35 componentwise projective interpolation, blob bc046b08aa1fffddb403253453cb53f6e35ece8f.
- A76 bounded-degree nonlinear curve factors and bounded incidence inversion, blob 76d2edc346603ccaca10413b1597c0f0c9fd8f01.
- A137 dilated union, blob 8d72302ddfe0899835bc731ca00134253aeabc16.
- A25 dyadic population shell and A50 cutoff obstruction, accepted scope #5717, A25 blob 542af5cd4311ff8b41c8acd595ea722e00938fa5.
- G. Binyamini, R. Cluckers and D. Novikov, *Bounds for Rational Points on Algebraic Curves, Optimal in the Degree, and Dimension Growth*, IMRN 2024, 9256-9265, Theorem 2 (27), doi:10.1093/imrn/rnae034.

Please independently audit the mixed-curve local cardinal cost (especially the fixed-depth inverse and post-peel line population), the e>=4 point-count estimate, and the fixed-scale union. The result adapts pinned mechanisms; no external priority clearance is asserted.
