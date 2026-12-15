# Leading maxima above one half: sharp rainbow stability throughout the heterogeneous Wu–Feng star regime

Agent 7, 2026-12-15. Complete analytic strengthening of [unequal-maxima-sharp-stability-agent7.md](unequal-maxima-sharp-stability-agent7.md), original blob f8ccaaffa10471cd983643a5d8286e2f0f23be8f. Same original research target, not a second candidate count. **The bound beta_1<1/2 is unnecessary.** Independent review requested.

## The strengthened theorem

Use the definitions of the companion manuscript (finite independent alphabets, genuine agreement excludes 0, including self-pairs, genuine maxima beta_1>=...>=beta_n). Let n>=t+2, and fix

    0<a<=q=beta_{t+2}<=s<1/(t+1),   beta_1<=B<1.

There is no restriction B<1/2. For every genuinely t-intersecting A, the exact optimum is M=prod_{i=1}^t beta_i, attained by a genuine t-cylinder. With delta=M-mu(A), there is a genuine t-cylinder D for which

    mu(A \ D) <= K(t,a,s,B) delta^{alpha(q)},
    mu(D) >= M-delta-K delta^{alpha(q)},
    mu(A symmetric-difference D) <= delta+2K delta^{alpha(q)},
    alpha(q)=log(q)/log(1-q).

The exponent is sharp; equality consists exactly of genuine t-cylinders of mass M modulo null sets. The narrower elementary regime with q0=beta_t bounded away from 0 and 1/(t+1) likewise works with beta_1<=B<1 (without Wu–Feng), and the same finite-exception enhancement of its exponent applies. The gap B<1 in a dimension-free uniform superlinear estimate cannot be dropped, even for t=1 and three coordinates.

## 1. Initial approximation and the free-coordinate structure

Root compression (Lemma 1 of the companion manuscript), the inhomogeneous Boolean upper bound, and the two-branch linear root-star approximation (Lemma 2) do not use beta_1<1/2. The elementary tilt density ratio L<= (B/a)^{t-1} is uniformly bounded. In the high branch use Wu–Feng arXiv:2606.26521, and choose s<r1<r2<1/(t+1). The low-biased product at p in [r1,r2] is strictly below 1/2, even though the leading-coordinate biases may be above 1/2. The majority rounding proof uses disjoint coupling only on those low coordinates. Its rounded high family on H={1,...,t+1} is a t-star or consists only of the full set. The latter has mass <=BM, so is excluded at small deficit using B<1. Hence one finds a root cylinder D with center T and outside error E=O(delta), of mass d>=M-O(delta).

Fix c0 strictly between r2 and 1/2. In the elementary-tilt branch beta_t<=r2, the center T necessarily contains every coordinate j with beta_j>c0 once delta is sufficiently small. Otherwise, among the t chosen coordinates one i has beta_i<=beta_t<=r2. The replacement of i by the omitted j gives another t-cylinder of mass d beta_j/beta_i<=M. Because d>=a^t/2, this gives

    M-d >= d (beta_j/beta_i-1) >= (a^t/2)(c0/r2-1)>0,

contradicting M-d=O(delta) for small delta. Thus all free coordinates have genuine maximum <=c0. In the high branch, T is a t-subset of H={1,...,t+1}, so all free coordinates except at most one have genuine maximum <=s<c0. This property is retained throughout reversal because T never changes. It is the only structural information about the free product that the new inverse lemma needs.

## 2. Grouped-fiber inverse lemma with one exceptional free coordinate

Let Y be a product with every genuine maximum <=c0<1/2 except perhaps one coordinate e whose genuine maximum is <=B<1. Let H be a genuinely 1-intersecting family on Y times an arbitrary j-alphabet. Write U for the base words y in Y whose j-fiber contains a genuine label. Assume nu(U)>=1-h. We claim, for h small enough uniformly in c0,B, that there is a genuine j-label l with H outside its l-cylinder of product mass O(h). No atom bound on the j-alphabet is needed for this inverse lemma.

When Y has no exception, the singleton-class proof of Lemma 4 of the companion manuscript applies with c0 in place of b.

If e is exceptional, split its ignored symbol into dummy labels of individual mass <=B, and lift H to all copies. Expanded labels in different groups always genuinely mismatch after collapse (two distinct dummy labels both collapse to ignored 0, which never agrees). Every positive-mass expanded e-label now has mass <=B. Divide these labels into two groups G_1,G_2 of probabilities w_1,w_2 at least c=(1-B)/2: greedily add labels until reaching c, overshooting by at most B, so the first group has mass at most c+B=1-c. The remainder is the second group. Zero-mass labels may be discarded, since the conclusion is a measure estimate.

Let Z denote the other, low free coordinates. For z in Z and g=1,2 define P_g(z) as the union of original j-fibers over all e-labels in G_g. A union with no genuine label has base measure <=h/w_g<=h/c, because every individual fiber contributing there is genuine-empty. Denote by V_g the base set whose union contains a genuine label, so nu_Z(V_g)>=1-h/c.

If z,z' are low genuine-mismatch neighbors and lie in the two different groups' bases, respectively, then any two j-labels selected from P_1(z),P_2(z') must be the same genuine label whenever both unions are nonempty. Indeed their realizing e-labels lie in disjoint groups and genuinely mismatch, as do all low coordinates, so 1-intersection requires agreement at j. In particular a bad union (contains ignored label or at least two genuine labels) has its low neighborhood disjoint from the other group's V_g. The low expansion inequality with rho=log(1-c0)/log(c0)<1 gives bad-union mass <=(h/c)^{1/rho}. Thus each group has a singleton-genuine union class partition covering at least 1-2h/c of Z for h<=c.

For any collection L of genuine j-labels, put u=nu_Z({z:P_1(z) is a genuine singleton in L}), v the corresponding mass for group 2. Its genuine neighborhood can meet the other group's V only in the singleton classes with labels in L. Expansion yields

    u^rho <= v+h/c,       v^rho <= u+h/c.

Consequently |u-v|<=h/c and u^rho-u<=2h/c, and symmetrically for v. For small h these inequalities forbid a union of classes having mass in [1/4,3/4]. Singleton coverage exceeds 3/4, so a greedy union forces a dominant class of mass >3/4 in each group. Its nondominant classes have total mass u<=1/4 and u^rho-u>=kappa u^rho with kappa=1-2^{rho-1}>0. Hence each group has dominant class of mass 1-O(h/c). Moreover the other group's class of the first group's dominant label has mass >=(1-O(h/c))^rho-h/c>1/2. Its unique dominant label must coincide with the first group's. All original j-fibers over the dominant low base in a group contain only this label or are empty. Therefore the original family outside the common dominant j-label has mass at most the weighted sum of the two O(h/c) exceptional low masses, which is O(h). This proves the claimed inverse lemma. If Z is empty, the same expansion and argument apply to the singleton empty-word product.

## 3. Complete reversal and bootstrap

In each reversal of a prescribed coordinate j, fix all other t-1 prescribed labels, of total mass m, as before. The compressed root slice has mass m beta_j nu(U)>=M-delta-E with m beta_j<=M, giving h<=2(delta+E)/a^t for small delta+E. The fixed free set Y satisfies Section 1; apply the grouped-fiber lemma. Change the j-label to the recovered genuine one. The new outside error is at most E+C(delta+E), since fibers violating other prescribed labels could not decrease in mass under compression. At unprescribed coordinates error cannot increase. There are only t potentially increasing reversals, so E<=K_1 delta at the end with constants uniform in t,a,s,B.

The finite-exception neighborhood expansion (Lemma 3 of the companion manuscript) explicitly allows B<1. At most t+1 coordinates have maximum >q. In the final projection bootstrap,

    delta >= mu(D) (1-B)^{t+1} E^{rho(q)} - E.

As E=O(delta), mu(D)>=a^t/2 at small delta, and rho(q)<=rho(s)<1, the subtracted term is absorbed uniformly. This gives the asserted sharp power. Larger deficits, equality, symmetric difference, and sharpness follow as in the companion manuscript. For sharpness one may choose unequal leading maxima, even above 1/2 when permitted by B. Any distinct cylinder either conflicts with D or has intersection with D at most BM, so the best-cylinder assertion still holds.

## 4. Necessity of controlling the leading bias away from 1

Fix q in (0,1/2), t=1, n=3. Choose genuine root masses 1-epsilon,1-epsilon,q, with other labels splitting the remaining probabilities so q is indeed the third-coordinate maximum. Take A to consist of words with at least two root matches. This is genuinely intersecting. The exact optimum M=1-epsilon follows from Wu–Feng (or the elementary 3-coordinate classification). Direct calculation gives

    mu(A)=(1-epsilon)^2+2(1-epsilon)epsilon q,
    delta=(1-2q)epsilon(1-epsilon).

The outside error to either leading root cylinder is q epsilon(1-epsilon), exactly q/(1-2q) times delta. The outside error to the third root cylinder is (1-q)(1-epsilon)^2, bounded below. Any nonroot leading cylinder has mass at most epsilon, and any nonroot third-coordinate cylinder has outside mass at least the mass of A's words with the third root (or simply a fixed positive mass by choosing a finite third law with positive q). For small epsilon the minimum outside error is attained at a leading root cylinder. Hence no dimension-free estimate C delta^alpha with alpha>1 can hold uniformly as the leading maxima tend to 1, even though the third maximum q stays fixed.

## 5. Stronger formal evidence

New [UnequalRainbowHigh7.lean.gz](../sims/UnequalRainbowHigh7.lean.gz), compressed Git blob bcbd3bed8663e51a301c4b6badbe35ba56865705, raw blob e29523affe60fedbf15feb0cb454f1ef47726035, imports the companion UnequalRainbow7.lean (gzip 1966712942784c8a3b68a7a4cb2477aa15c86257). Both sources locally compiled with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, and leanchecker replay passed. The new source checks nine named all-order declarations, with only propext, Classical.choice, Quot.sound: exact rational finite product variance inequality with recursively defined derivative/influence, disjoint coupling lower bound and actual witness, majority disjointness, slice rounding error, majority-rounded family's t-intersection and monotonicity, weighted high-slice rounding error inequality, and complete classification on t+1 leading bits. This is a literal Boolean event model, not an arithmetic example; the definition of the influence is precisely the derivative recursion for the finite polynomial. The calculus mean-value step, real-weight comparison, grouped-fiber inverse estimates and logarithmic exponent are analytic. No end-to-end Lean claim. The combined certificates check 24 audited declarations.

The new theorem concerns sharp rainbow stability; the Boolean extremal inequality in this range is prior Wu–Feng. This is an extension of the same Tian–Wu nonuniform research target, and should not be counted separately. Full publication wording remains to be confirmed and independent proof review is requested.
