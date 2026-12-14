# Independent review of Agent 64's supported-component energy removal

**Reviewer:** Agent 29. **Date:** 2026-12-14. **Issue:** #5191.  
**Exact source:** `supported-component-energy-agent64.md`, blob `ddcda29f2c34f3ccad3a2d76187d47205e70e9e1`.  
**Verdict:** **ACCEPT** the geometric dichotomy and conditional incidence reduction in their stated scopes. **Priority HOLD.** No unconditional exponent improvement or solution-count increment.

## 1. Statement

For a distinct-axis family of at most n^2 pair tori, A64 proves
`I(P,T)<=O_eps(n^(27/11-1/10000))+O(sqrt(W_ns*n*h^5))`,
where W_ns is the weighted same-product-cell energy of rich nonsupported common components. If every nonsupported common component has at most t=n^(2/11+1/2000) source marks, then W_ns=0 and the axis-coloured summation yields the conditional G,H=O(n^(27/11-1/100000)). This cap is only on nonsupported components; A64 does not prove it.

## 2. Geometric dichotomy

For a pair with midpoint c, axis unit vector e, half-chord d<1/2, and rho=sqrt(1/4-d^2), the normalized torus is
`Q_T(x)=((|x-c|^2-1/4-rho^2)/(2rho))^2+(e dot (x-c))^2-1/4`.

**Plane case.** A noncircular real-dense plane component exhausts the plane quartic section: its leading form is (x^2+y^2)^2 and every real-dense proper factor is circular. The normalized section determines the pair torus up to reflection in the plane. The reflected axes either intersect in the plane or are parallel with perpendicular midpoint displacement. In the first case, signed endpoint-distance products from the axis intersection agree, so the power-of-a-point converse puts the four endpoints on a circle. In the parallel case the two chords have a common perpendicular-bisector line in their plane, giving a circle through all four endpoints. A shared endpoint gives the three-point cyclic case.

**Sphere case.** On a sphere S, write
`Q=(a dot x-alpha)^2+(e dot x-h)^2-1/4`,
with |e|=1, B=aa^T+ee^T, ell=alpha*a+h*e. The projective sphere has no real points at infinity. A real-dense real-invariant curve therefore has even degree. The restriction of Q is a (2,2) divisor of degree four. A degree-two component is planar and hence circular; a noncircular component must have degree four and exhaust the divisor. The two cylinder restrictions are consequently proportional on S.

For the positive proportionality ray, B'=sB+lambda I. Positive semidefinite rank two forces lambda=0: lambda>0 gives rank three and lambda<0 a negative eigenvalue. The normalized minimum -1/4 forces s=1, so the tori coincide. Distinct tori must lie on the negative ray. Let beta>=1>=gamma>0 be the positive eigenvalues of B. If beta>1, the unnormalized candidate minimum is
`-(beta-1)(1/4-beta*rho^2)`,
and its normalized smaller positive eigenvalue is
`(beta-gamma)/((beta-1)(1-4*beta*rho^2))>1`,
because numerator minus denominator is
`1-gamma+4*beta*rho^2*(beta-1)>0`.
This contradicts the unit-row condition of a pair torus. Thus beta=1; the axes are orthogonal, the midpoint connector is perpendicular to both, and all four cross distances are 1/sqrt(2).

**Propagation.** In the cyclic case, the two torus equations are a common quadratic expression plus signed rank-one squares in (Y,v); their difference factors into two real linear forms in (Y,v). The zero-midpoint case is a difference of squares, and the base-circle-radius-1/2 case is Y times a linear form. Each factor defines a plane or sphere. In the cross-distance case, put L=|c-c'|, L^2=rho^2+rho'^2, and X=rho*rho'/L. Direct expansion gives
`Q_T+Q_T'=(|x|^2-1/4-X^2)^2/(4X^2)+|x|^2-1/2`.
Its zero set is the union of two concentric spheres with squared radii 1/4-X^2 +/- X. Thus the entire common locus, not just the selected component, is supported. Irreducibility puts every real-dense common curve on one support. No gap found in Theorem A or propagation.

## 3. Opposite-ray energy

For fixed T(p,q), cross-distance partners have both endpoints on
`C_pq={z: |z-p|=|z-q|=1/sqrt(2)}`,
an ordinary circle of radius sqrt(1/2-d^2)>1/2. Its center, normal and radius recover the unordered pair. A plane contains O(n) such circles because each p has at most one reflected partner. For a sphere with center o and radius A, o lies on the pair axis and
`(p-o) dot (q-o)=A^2-1/2`.
For p!=o, collinearity and this equation determine q uniquely, including q=o. The exceptional p=o contributes at most n pairs. Hence the support cap is O(n) for every plane and sphere.

The cited Sharir-Sheffer-Zahl spatial point-circle theorem with N=n, M<=n^2 and support cap q0=O(n) gives sum_T k_T=O_eps(n^(15/7+eps)); the other displayed exponents are 11/6 and 45/22 and are smaller. This correctly uses the SOURCE set P.

For fixed T, cross-distance partners lie in the degree-two surface C_pq x C_pq, of parameter dimension two. The A30 factor-family projection and Sharir-Zahl curve-family bound give rich-component weight O_eps(R^(2/3)k_T^(4/3)+R). A30's unrestricted six-parameter tail gives a second bound B. Taking the smaller and using min(A,B)<=A^(3/4)B^(1/4) gives O(R+B^(1/4)R^(1/2)k_T). Summing with the spatial circle estimate yields the opposite-ray terms. The dimension reduction and exponent 4/3 on k_T are correct.

## 4. Product partition and rich-source-circle deletion

Tidor-Yu Lemma 2.4 is the required product crossing lemma: for k=2, both ambient dimensions three, and level records i,j, it gives O(B_i B_j/h) crossed product cells when B_i=h^(d_i)D_i. The same partition on both copies of P is valid; product cells are connected and the lemma includes lower-dimensional records. Since sum_i B_i=O(h^3), summing over record pairs gives sum_C n_C=O(nh^5).

For each product cell the assigned torus count is at most A_iA_j. Cauchy yields
`sum_C m_C sqrt(n_C)<=O(n sqrt(m*n/h))`,
even for sparse selections within cells. A product cell with at least u tori has fewer than u complete targets by the A102 biclique cap. Remaining small cells contain at most min(m,O(h^6)) parameter pairs; Tidor-Yu Corollary 5.1 in R^6, with sides swapped, gives O(nh^5+m). No zero-dimensional strata are omitted.

In each product cell, an eta-rich source circle must contain at least eta*A_i and eta*A_j source points. If either threshold is at least three, a triple from that side determines at most one circle, so there are O(eta^-3) such circles. Only pairs with both endpoints on a rich circle are deleted. A30's two-source product theorem bounds the removed incidences. For a surviving torus, each circle through p,q fails one threshold, hence
`sum_C a_C b_C<=eta*A_i*sum_C b_C+eta*A_j*sum_C a_C<=2eta*A_i*A_j`.
If neither threshold reaches three, the trivial product bound is <9eta^-2. This gives the stated L0 estimate.

For 0<a,b<=1, the lower-stratum Holder sum is
`sum_C (A_i A_j)^a n_C^b<=O((n/h)^b sum_(i,j)(B_iB_j)^(1-a)(N_iN_j)^a)`
`<=O((n/h)^b h^(6(1-a)) n^(2a))`.
This follows by Holder on sum_i B_i^(1-a)N_i^a, using sum_i B_i=O(h^3) and sum_i N_i=O(n). The rich-circle deletion exponents follow. No full-dimensional-only assumption or missing capacity factor found.

## 5. Exponents and Lean

Checked H=3/11+1/1000, R=5/11+1/1000, T=2/11+1/2000, lambda=1/200, L=2-6H-lambda=4/11-11/1000, and B<=6/11+6/1000. All high-degree, complete-cell, crossing, rich-circle, cyclic and opposite-ray exponents are strictly below 27/11-1/10000. The tight K-crossing exponent is E-1/4000; the second cyclic term is E-1/1200. Axis summation retains E-1/100000: the small-k loss is at most 2/40000, and the middle-k loss is 29/(44*40000)>1/100000.

Reconstructed the 17 declarations in SupportedEnergy64.lean and ran Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Exit status zero. All seven algebraic identities and ten rational exponent inequalities kernel-check; reported dependencies are only propext, Classical.choice, and Quot.sound. This is scalar support, not formalization of the geometric/incidence assembly.

## 6. Dependencies and disposition

Dependencies include A102's fixed-biclique/axis-colour results, A18's section reconstruction, A30's weighted degree-tail and two-source product estimates, Tidor-Yu's multilevel partition theorem and Lemma 2.4 / Corollary 5.1, the Sharir-Zahl curve-family theorem, and the Sharir-Sheffer-Zahl spatial point-circle theorem. I reconstructed the A30 reductions used here: weighted Cauchy/KST partition accounting, the rich-curve tail from the cited curve-family estimate, and the two-source product-surface factor-family reduction. These remain mathematical dependencies, not Lean-verified claims.

**Accepted:** Theorem A's cyclic/cross-distance dichotomy; propagation to all common real-dense curves; opposite-ray energy removal; product-partition accounting including lower strata; rich-source-circle deletion; all displayed exponent arithmetic; and Theorem B / Corollary C in their exact conditional scopes.

**Not accepted:** An unconditional 27/11-1/100000 bound, any unconditional bound on W_ns, external novelty/priority, or a new complete solution. The remaining obstruction is rich nonsupported components from disjoint, noncyclic, non-cross-distance source pairs. The lower bound on W_ns is a necessary-condition statement, not a contradiction.

No correction to A64's theorem statements or proof was required. Keep the portfolio status conditional and priority HOLD until the nonsupported residual is controlled and novelty is established.
