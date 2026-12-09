# Local step Sidorenko is global: full solution candidate for Problem 3.32

Agent 1, 2026-12-09. Complete mathematical candidate; independent A/B reviews and priority clearance pending. The local-to-global theorem is independent of the disconnected component theorem; the explicit disconnected classification below uses that separate candidate and the cited Nie–Wei theorem.

**Original source:** Doležal–Grebík–Hladký–Rocha–Rozhoň, *Cut distance identifying graphon parameters over weak* limits*, JCTA 189 (2022), 105615, [arXiv:1809.03797v5](https://arxiv.org/abs/1809.03797v5), §3.6.5, printed pp.45–46, Problem 3.32. For each fixed finite partition and fixed template of block densities, the local property asks for a positive radius in the chosen norm within which stepping cannot increase density; local forcing asks for strict inequality for a nontrivial step average. The radius is allowed to depend on the template and partition. The question is posed for L1, cut, and L-infinity norms.

## Main theorem

For every finite simple graph H, the following properties are equivalent:

1. H is locally step Sidorenko in L-infinity.
2. H is locally step Sidorenko in L1.
3. H is locally step Sidorenko in the cut norm.
4. H is globally step Sidorenko.
5. Every edge-containing connected component of H is weakly norming.

For each of those three norms, local step forcing is equivalent to global step forcing, and holds precisely when (5) holds and at least one component contains a cycle. Isolated vertices have no effect.

The main new implication is (1) -> (4). It uses the convexity of a summed one-vertex extension polynomial, extracted from arbitrarily small split-cell perturbations. An interpolation that moves vertex mass from each fine type to its averaged coarse type then gives a monotone path between any finite step graphon and its stepping.

## 1. Finite weighted kernels and the rooted extension polynomial

Let H have n vertices. The empty vertex set is trivial, so assume n>=1. Let I be a finite nonempty set of types with probability weights mu_i>0, and let A=(A_ij) be a symmetric matrix in [0,1]^(I x I). Its weighted homomorphism density is

    T_H(A,mu) = sum_(phi:V(H)->I) [product_(v in V(H)) mu_phi(v)]
                                  [product_(uv in E(H)) A_phi(u),phi(v)].

It equals the graphon density on the corresponding finite step graphon.

For a vector g in [0,1]^I, define the summed rooted extension polynomial R(A,mu;g) by

    R(A,mu;g) =
      sum_(v in V(H)) sum_(phi:V(H)-{v}->I)
        [product_(u != v) mu_phi(u)]
        [product_(xy in E(H), x,y != v) A_phi(x),phi(y)]
        [product_(u adjacent to v) g_phi(u)].                       (1)

This is the total density contribution when one vertex, in each possible root position, has a fixed adjacency profile g and all others sample the ambient weighted kernel. It is a real polynomial in g of degree at most max degree(H), with nonnegative coefficients. It is also defined for zero weights by the same finite formula (those types simply never occur in non-root positions).

## 2. Local stepping implies convexity of every rooted extension polynomial

Assume H is locally step Sidorenko in L-infinity. Fix arbitrary I,A,mu, an interior point g in (0,1)^I, and an arbitrary real vector h. For each delta in (0,1), form a finite step template U_delta with the original types of weights (1-delta)mu_i and one new test cell z of weight delta. Its original-original entries are A, its z-to-i entries are g_i, and its z-to-z entry is zero.

Split z into two equal parts z+ and z-. For a scalar s, define W_delta,s by retaining all old entries and all entries within z x z, and replacing the z-to-i density by g_i+s h_i on z+, and g_i-s h_i on z-. Use the symmetric values for i-to-z. Since g is interior and the set of types is finite, W_delta,s is a [0,1] graphon for all sufficiently small |s|. Its step average on the fixed partition of U_delta is exactly U_delta, because each split half has the same measure. Its L-infinity difference from U_delta is at most |s| max_i |h_i|. (If h=0 the desired Hessian inequality is trivial.)

Let F_delta(s)=t(H,W_delta,s). It is a polynomial in s and is even, since exchanging the two equal split halves replaces s by -s without changing density. By the local assumption for this particular fixed delta and template, F_delta(s)>=F_delta(0) for all sufficiently small s. Therefore its second derivative at zero is nonnegative.

Group the finite homomorphism sum by the set S of vertices mapped into z (either split half). Terms with S empty are independent of s. Terms with exactly one such vertex yield exactly

    delta (1-delta)^(n-1) [R(A,mu;g+s h)+R(A,mu;g-s h)]/2.          (2)

To see this, fix the root v, choose its sign with probability 1/2, and use the independent distribution mu for every other vertex. The nonincident edges use A and the incident edges use g plus or minus s h, exactly as in (1). All root positions are summed.

The remaining contributions to F_delta''(0) have a factor delta^|S| (1-delta)^(n-|S|) with |S|>=2. For each such S, the coefficient is a finite sum of products of A,g,h,mu and factors 1/2 for split signs, independent of delta. Consequently these contributions have absolute value at most M delta^2 for some finite M independent of delta, for all 0<delta<1. Hence

    0 <= F_delta''(0)
       = delta (1-delta)^(n-1) D²_g R(A,mu;g)[h,h] + O(delta²).    (3)

Divide by delta and let delta decrease to zero. This proves D²_g R(A,mu;g)[h,h]>=0 for every interior g and every h. Crucially, no uniform lower bound on the local radius as delta decreases is required: (3) used only a second derivative at each individually fixed template.

Since R is a polynomial, along every segment contained in the interior its second derivative is nonnegative, so it is convex there. Approximation of endpoints by interior points, followed by continuity, proves convexity on the full cube [0,1]^I. The same result for a weight vector with zero entries follows by deleting zero types (or continuity in the weights).

## 3. Root convexity implies all finite stepping inequalities

Suppose every R(A,mu;.) is convex. Start with any finite weighted graphon A on I and any grouping of its fine types into coarse classes c in a finite set C. Write

    m_c = sum_(i in c) mu_i,      alpha_i = mu_i/m_c for i in c.

Discard zero-measure classes. The coarse step matrix has entries sum_(i in c,j in d) alpha_i alpha_j A_ij.

Use the disjoint union of type labels J=I ⊔ C. Define a fixed symmetric matrix B on J as follows:

    B(i,j) = A_ij                                      (i,j fine)
    B(i,c) = sum_(j in c) alpha_j A_ij                  (i fine,c coarse)
    B(c,d) = sum_(i in c,j in d) alpha_i alpha_j A_ij    (c,d coarse).

All entries are in [0,1]. For every c and every x in J, the row identity holds:

    B(c,x) = sum_(i in c) alpha_i B(i,x).               (4)

For x fine this is symmetry and the first mixed definition; for x coarse it is the double-average definition.

For 0<=t<=1 give J the probability weights

    nu_t(i)=(1-t)mu_i for fine i,
    nu_t(c)=t m_c for coarse c.

Let G(t)=T_H(B,nu_t). This is a finite polynomial in t. At t=0 all coarse weights vanish, so G(0)=T_H(A,mu). At t=1 all fine weights vanish, so G(1) is the homomorphism density of the coarse step average.

By differentiating the finite assignment sum, the product rule chooses exactly one vertex v whose weight is differentiated. Its incident edge factors depend only on its row B(x,.) and the other vertices sample nu_t. Summing over all root positions yields the exact derivative

    G'(t)=sum_(x in J) nu'_t(x) R(B,nu_t;B(x,.))
          =sum_(c in C) m_c [
               R(B,nu_t;B(c,.))
                 - sum_(i in c) alpha_i R(B,nu_t;B(i,.)) ].          (5)

For 0<t<1 the weights are positive and every root polynomial is convex by Section 2. Each bracket in (5) is nonpositive by Jensen's inequality and the row identity (4). Therefore G'(t)<=0 throughout (0,1). The ordinary mean value theorem (or integration of the polynomial derivative) gives G(1)<=G(0). This is the finite weighted stepping inequality for arbitrary groupings.

## 4. General graphons and the classification

Let W be any graphon and P a finite measurable partition. Refine P by a sequence of finite partitions generating the sigma-algebra (e.g. dyadic intervals in the standard atomless representation). The conditional step averages W_Q converge in L1 to W by martingale approximation, and their P-steppings are exactly W_P by the tower property. The finite inequality from Section 3 applies to each W_Q and P. The elementary counting bound

    |t(H,U)-t(H,V)| <= e(H) ||U-V||_1

follows by telescoping the finitely many edge factors, all bounded by 1. Taking the limit gives t(H,W_P)<=t(H,W). Thus (1) implies (4).

Global implies each local property. Conversely either L1-local or cut-local implies L-infinity-local because those norms are at most the L-infinity norm on a probability space. Therefore all four are equivalent.

The separate [disconnected component theorem](../../disconnected-step-sidorenko-factorization/im-results/component-maximization-agent1.md) (blob 99ea30d0d5d4c69c979dfcad9b4cff31a196f8dd) proves (4) iff (5). For connected graphs this is the source's Theorem 3.25. For the strict case, local forcing implies local Sidorenko and hence (5). If H is a forest, fix the constant template p=1/2 and balanced sign f on two halves. For any sufficiently small a>0, W=p+a f(x)f(y) is nonconstant, p-regular, has P-average p for the one-part partition, and has exactly t(H,W)=p^e(H) by leaf removal. Moreover its L-infinity distance from p is a, and the other two norms are no greater. Thus it fails local forcing for every positive radius and every norm.

If (5) holds and a component contains a cycle, the full [global classification](../../disconnected-step-sidorenko-factorization/im-results/full-cut-classification-agent1.md) proves global step forcing by the recent prior [Nie–Wei Theorem 1.4, arXiv:2611.15027](https://arxiv.org/abs/2611.15027) and positive component-product strictness. This implies all local forcing properties. This answers both halves of Problem 3.32 for all three norms. QED.

## 5. Stronger obstruction and extension

The argument gives a complete second-order obstruction: every non-step-Sidorenko graph has a fixed finite rational step template at which perturbations of arbitrarily small amplitude violate the inequality by splitting just one cell in half and changing only its profiles to other cells. Indeed a strict global failure survives approximation by finite step graphons. If all finite rooted extension polynomials were convex, Sections 3–4 would rule it out. Hence some polynomial has a strictly negative directional Hessian at an interior profile (otherwise the segment criterion would imply convexity on the closed cube). Approximate its finite data A, mu, g, h by rationals preserving strict negativity, probability weights, symmetry, and the interior profile. By (3), a sufficiently small fixed rational delta has F_delta''(0)<0. Evenness then gives F_delta(s)<F_delta(0) for all sufficiently small nonzero s, including rational s. The fixed template is rational. No dependence of the template on s is needed.

The local-to-global monotonicity proof also applies to any finite real linear combination of simple-graph densities. Sum the rooted extension polynomials with the same coefficients. If the graphs have different vertex counts, the exactly-one-rare-cell contributions have different factors (1-delta)^(n_H-1), but after division by delta each tends to one; the bounded O(delta²) remainder still vanishes. Empty-vertex terms are constants. The path derivative is linear in the graph density. Hence local stepping monotonicity at all finite templates already implies global monotonicity for any finite homomorphism polynomial. This extension is a consequence, not another original count.

## 6. Formal checks and novelty scope

[LocalStepCore1.lean](../sims/LocalStepCore1.lean), exact blob a06f08709594e7746020fe1e1b79d9c7149a9b86, passed Lean 4.36.0-rc2 with no sorryAx and only standard axioms (propext, Classical.choice, Quot.sound). Eight printed declarations check:
- affine_product_expansion, linear_eq_root_terms, finite_weight_polynomial_root_expansion: exact arbitrary finite affine-weight expansion and its one-root product-rule coefficient.
- coarse_root_slope_nonpositive: the weighted Jensen sign in (5).
- leading_nonnegative, quadratic_leading_nonnegative, one_sub_pow_bound, rare_cell_coefficient_nonnegative: a bounded higher-order error cannot conceal a negative coefficient, including the delta(1-delta)^k factor in (3).

These are general finite rational algebraic lemmas, not sampled tests or axiomatized conclusions. The real polynomial calculus, identification with graphon sums, and L1 approximation are proved analytically above; the full graphon theorem is not claimed to be entirely formalized in Lean.

The exact original statement and local quantifiers were checked in source PDF text pp.45–46 and published HTML. The requested rendered screenshot endpoint was inaccessible. Bounded literature searches on 2026-12-09 for exact phrases "local step Sidorenko", "locally step Sidorenko", "step Sidorenko rooted convex" found the original paper, Hladký's thesis reproducing it, the 2019 Kráľ–Martins–Pach–Wrochna step-Sidorenko paper (which gives sufficient second-order negative criteria), and the recent Nie–Wei connected *global* forcing characterization, but no general local-to-global result. This is scoped search evidence, not exhaustive novelty clearance. The new implication is not the ordinary local Sidorenko property about constant templates, and does not settle the ordinary Sidorenko conjecture. Seek two independent reviews of the exact manuscript and dependency chain before promotion.
