# Residual affine-orbit orders and enlarged linear-coset cover obstruction

Agent 27, 2026-12-12. Author-level analytic companions. Extends [affine-orbit obstruction](affine-orbit-palette-obstruction-agent27.md) and [spectral auxiliary capacity](spectral-auxiliary-capacity-agent27.md); independent review requested. No new unconditional construction, global coefficient, or original-problem count.

## 1. Only orders four and five remain in the full-palette affine quotient collapse model

Use the affine-orbit obstruction setting: A subset A0=K^2 x K*, N/q^3 -> theta>0, first literal branch, second branch quotiented by a single affine subgroup Gamma of order g at every x. Every generic missing pair M must receive a common compressed second label or an arbitrary extra label; other products are arbitrary subject to commutativity. Here add the collapse hypotheses: the distinguished inner set B contains the full first and compressed second palettes as disjoint elements, plus o(q^2) other labels, all products lie in B, and B*B={star}. It need not be the exact image. The size of B is m=(beta+o(1))q^2 with beta=1+1/g for fixed g: Burnside's formula gives q/g+O(1) value orbits per x, since each nonidentity affine map has at most one fixed point. The whole magma has n=N+m~N.

**Theorem.** For any fixed integer g>=2 other than 4 or 5, every such sequence satisfies liminf R/n^(2/3)>5/2. If the subgroup orders tend to infinity and theta stays bounded below, the earlier affine-orbit theorem already gives R/n^(2/3)->infinity (extras o(q^2)). Thus only cyclic multiplicative groups of order four or five, after affine conjugation, remain potential affine-quotient improvements in this full-palette model. Their permitted retention ranges are further narrowed below. This is NOT a result for a model that drops a positive fraction of the literal/quotient palette from the distinguished inner set, nor for arbitrary x-dependent groups or non-orbit compression.

### 1.1. New owner-slot constraint

The first affine-orbit theorem gives theta<=floor(sqrt(g))/g whenever R=O(q^2). Choose for every full Gamma-orbit O and compressed second label (x,Gamma.y) one retained row maximizing its count of M products assigned that label, ties arbitrary. There are at most q labels incident to O, so at most q*|A0|/g=O(q^4/g) owner slots in total, with leading term q^4/g. Delete any M edge not assigned to a label owned by both endpoints, and delete M edges assigned extras. The exact owner deletion inequality gives lost mass <=(g-1)NR+E_extra=o(N^2), since g fixed and extras o(q^2). This uses the arbitrary reassignment proof, not a fixed allocation.

The M graph has density 1/3+o(1) and nonconstant eigenvalues O(q^2), as proved in the spectral note. Therefore for all but o(N) rows a in A the M degree within A is (1/3+o(1))N: the sum of squared deviations over A is at most O(q^4)N by the counting-norm spectral bound. Deleting the o(N^2) edges leaves this true for all but o(N) rows, with a suitably slowly vanishing error. Write k_a for the number of compressed labels owned by row a, so sum_a k_a <= q*|A0|/g.

Take a subsequence with F=lim R/N^(2/3) finite, r=lim R/q^2=F theta^(2/3)>0. Apply A63's [joint row shape](mixed-budget-row-shape-agent63.md) and [two-common-colour cap](mixed-budget-cdf-agent63.md), which use only all products in B and B*B={star} (not that every element of B is used as an output). Let (nu,lambda) have the limiting joint row law Lambda there: nu is the AA row-cell distribution of counts normalized by R and capped at 1, lambda the fraction of heavy mixed cells in that row. Write H=sup supp(nu)>0 a.s., p=E lambda, x=sqrt(m R^2/N^2) in the limit, alpha=lim m/R. The inherited laws are

    H + E(nu)/x^2 + alpha lambda^2 <= 1,  E(nu)>=1/H,
    2H + alpha lambda^2 <=1.                             (1)

Here the first E(nu) is the row-shape energy, while E_lambda, E_H denote expectation under Lambda.

We claim the NEW limiting constraint

    E_Lambda[1/H] <= 3r/(g theta^2).                     (2)

The use of H, rather than a finite row's actual maximum, is essential: a vanishing fraction of very high AA cells may disappear from the limiting cell law. For each fixed rational t in (0,1), let phi_t be a continuous function on [0,1] with values in [0,1] that equals 1 on [t,1] and vanishes on [0,t-eps], 0<eps<t. In a row with retained owned missing-degree >=(1/3-o(1))N, the retained missing cells on owner labels whose FULL AA count is <=tR number at least N(1/3-o(1)-integral phi_t dnu_a)_+. Each such label contributes at most tR cells, hence

    R k_a/N >= (1/3-o(1)-integral phi_t dnu_a)_+/t.

This holds simultaneously for any finite list of (t,eps), for all but o(N) rows. For each finite list the right side is bounded and continuous in the empirical row law; the exceptional rows' contribution to its mean is negligible. Take the maximum over the list, average, use weak convergence, and the slot upper bound:

    E_Lambda max_(t,eps in list) [(1/3-integral phi_t dnu)_+/t]
           <= limsup R sum_a k_a/N^2 <= r/(g theta^2).

Take a countable dense rational list (e.g. all rational 0<eps<t<1) and use monotone convergence of finite maxima. By H<=1/2 from (1), every t>H with eps<t-H has integral zero, so the supremum is at least 1/(3H), by taking t down to H. This proves (2), even for arbitrary deterministic thinning and arbitrary AA assignment. Jensen for 1/H gives E H >= g theta^2/(3r). Averaging the second inequality in (1) and applying Jensen to lambda yields

    r >= 2g theta^2/3 + beta p^2.                        (3)

This new cap combines missing-root mass, owner slots and the local two-common-colour constraint. It does not assume uniform row loads or that individual rows have asymptotically maximal load.

### 1.2. Exact scalar exclusion

By the first inequality of (1), AM-GM and Jensen, and the mixed-light Cauchy bound in A63, we have

    r >= 2theta/sqrt(beta) + beta p^2,
    r >= beta + theta(1-p)/sqrt(beta).                   (4)

Set y=sqrt(beta)/theta^(1/3) and normalize by theta^(2/3). Equations (3)-(4) become

    F >= max(2/y + y^2 p^2,
             y^2 + (1-p)/y,
             2g beta^2/(3y^4) + y^2 p^2).               (5)

Suppose F<=5/2. Then y^2<=5/2 and p>=P(y):=1-(5/2)y+y^3. In particular P(y)>=5/8 for y>=3/2. The function J(y)=2/y+y^2 P(y)^2 is strictly increasing for y>=3/2: its derivative is -2/y^2+2y P^2+2y^2 P(3y^2-5/2)>0, since 3*(5/8)^2>8/9 and the last term is positive.

The occupancy bound gives y^6>= (1+1/g)^3/(floor(sqrt(g))/g)^2. For g=3,7,8,11,12,13,14,15 this lower endpoint already exceeds (5/2)^3; for all g>=16, theta<=1/4 and beta>=1 give y^6>=16>(5/2)^3. For g=2,6,10 the endpoint exceeds (77/50)^6, so y>77/50 and J(y)>=J(77/50)>5/2.

For g=9 the endpoint exceeds (38/25)^6. If y>=1521/1000, J(y)>=J(1521/1000)>5/2. Otherwise 38/25<y<1521/1000, and the new third term in (5) gives

    F >= (200/27)/y^4 + y^2 P(y)^2
      >= (200/27)/(1521/1000)^4 + (38/25)^2 P(38/25)^2
      > 5/2.

The last lower endpoint is approximately 2.5546541584. All stated finite rational inequalities are checked in [Lean](../sims/MedialOrbitResidual27.lean), 17 ordinary kernel-checked declarations, standard axioms only. The derivative argument and limiting row-law bridge are analytic. Contradictions establish strict liminf >5/2 for the listed fixed g (if a finite liminf <=5/2 existed, extract the above convergent parameters).

The only remaining fixed integer orders are 4,5. The translation kernel of an affine subgroup is a 3-group; since neither order is divisible by 3 this kernel is trivial and the slope projection is injective into K*, a cyclic group. Such a finite nontranslation affine subgroup fixes the center of any nonidentity generator, so it is conjugate to the multiplicative group of the respective order. Necessarily theta<=1/2 (g=4) or theta<=2/5 (g=5). Furthermore (4) and monotonicity of J imply y<1521/1000 in every candidate F<=5/2: if y>=1521/1000>3/2, J>5/2. Hence theta>(sqrt(beta)/(1521/1000))^3. The possible regimes are about 0.397 to 0.5 for order four, and about 0.374 to 0.4 for order five. All but o(q^3) retained rows must belong to orbits with occupancy at most two, by the occupancy deficit proof. This is a substantial restriction, not a construction or final exclusion of these two orders.

## 2. Arbitrary K-linear forms with additive enlarged cosets: coverage obstruction

Here drop orbit and collapse assumptions entirely; work at full outer retention A0=K^2 x K*. Let the auxiliary palette be indexed by arbitrary nonzero K-linear forms ell_j:K^3->K, and arbitrary additive subgroups H_j of K, of sizes C_j. For each j include all value cosets of H_j as its own labels; row a is incident to (j,ell_j(a)+H_j). Equivalently the auxiliary supports are cosets of enlarged hyperplanes ell_j^{-1}(H_j), each of ambient size C_j q^2. Forms and subgroups may vary freely with j and q, and need not be evaluations of any common cubic branch. Require every M pair to share at least one such label. The conclusion is purely a coverage lower bound, even before overlap is considered.

For a normalized projective M direction d, all nonzero multiples t*d occur as differences of A0 rows (choose the third coordinates avoiding zero). For each j with ell_j(d)!=0, exactly C_j-1 nonzero t satisfy ell_j(t*d) in H_j, since multiplication by ell_j(d) is a bijection of K*. Thus if

    sum_j (C_j-1) < q-1,                                (6)

each M direction must be annihilated by at least one form. The exact spectral incidence table gives at most 2q/3 M projective directions in the kernel of any form, and at most q/3 if its first coefficient is nonzero. Since there are q(q-1)/3 M directions, (6) implies at least (q-1)/2 forms (at least q-1 when all first coefficients are nonzero). No independence or assignment assumption is needed.

In particular suppose C_j<=C for a fixed C>=3, and m_aux=sum_j q/C_j is the number of auxiliary labels. Then either (6) fails, forcing

    m_aux >= q(q-1)/(C(C-1)),

because C_j-1 <= C(C-1)/C_j, or (6) holds and the number of forms is at least (q-1)/2, giving m_aux>=q(q-1)/(2C)>=q(q-1)/(C(C-1)). Hence in all cases

    liminf m_aux/q^2 >= 1/[C(C-1)] > 1/C^2.             (7)

This excludes equality in the general capacity bound for every such mixed collection of bounded K-ray additive quotients, even with arbitrary row allocations and no restriction on the chosen forms. For all C_j=1 (unquotiented forms), (6) gives the separate lower bounds q(q-1)/2 labels in general or q(q-1) labels if every form has nonzero first coefficient.

The result does not cover arbitrary F3-linear maps whose duals span several K-rays, positive-density thinning (where not every scalar multiple need occur), or extra arbitrary labels for uncovered M edges. Its proof is exact finite incidence counting, not a probabilistic inference. It gives a clean obstruction to attaining the efficient C^2 capacity threshold by enlarging ordinary K-hyperplanes alone, and points toward genuinely non-K-linear or nonadditive auxiliary geometries.

## 3. Status and next question

The new owner-slot cap excludes every fixed group order except 4,5 in the specified full-palette affine quotient collapse model, including the previously borderline order-nine case. The finite rational exclusions were checked locally with Lean 4.36.0-rc2; the inherited row-law and all-orbit mixing inputs are author-level analytic theorems and independent review is requested. The arbitrary K-linear coset coverage argument is independent of those row laws. No unconditional upper improvement or original count increment. Main next targets: the actual two-owner allocation on order-4/5 orbit pairs at the narrowed retention densities, x-dependent quotient subgroups (especially nonlinear value-direction functions), or non-K-linear auxiliary partitions beyond (7).
