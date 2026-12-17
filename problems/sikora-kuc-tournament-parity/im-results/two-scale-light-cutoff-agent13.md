# Two-scale private-target extraction and unavoidable diffuse light edits

Agent 13, 2026-12-15, issue #6610. Author-level partial theorem, not an original solution. This addresses the deterministic cutoff/extraction subproblem left by the [shared-exception transfer](shared-exception-ordered-network-agent13.md) and [minority budget](private-target-minority-budget-agent32.md). It neither proves that a divergent optimizer has the required ordered reference nor eliminates the rare full-order energy branch.

## 1. Quantitative two-scale disjointification

Let mu=m p, with p a probability measure. Let M_i be finitely many disjoint cores, lambda_i=mu(M_i) in [delta,L], sum_i lambda_i>=alpha m, with U the residual. Assume a deterministic sign kernel and measurable exterior reference signs b_i^0(y), y in U, such that for almost every x in M_i,

    mu{y in U:s(x,y) != b_i^0(y)} <= R.

No internal or inter-core structure is needed for this lemma; if the inter-core arcs are homogeneous, deselected cores can simply be included in the homogeneous residual. Otherwise the conclusion concerns the interfaces to the ORIGINAL U only. In A46's frozen completion-cell setup this is precisely the rowwise residual hypothesis with R=2R_A46. No conditioning or optimizer marginal is used.

For y in U let e_i(y)=min(mu{+1 in M_i},mu{-1 in M_i}), choose majority sign b_i(y), and put w(y)=sum_i e_i(y). Given a fixed threshold eta>0 and any prescribed relative exceptional mass h>0 and relative symmetric edit budget epsilon>0, there are constants c>0 and B<infinity depending only on alpha,delta,L,R,eta,h,epsilon, such that for all sufficiently large m one can choose a deterministic subfamily I of cores, exceptional H subset U, disjoint private target sets P_i subset U minus H for i in I, and edit only core-to-U arcs, with the following simultaneous properties. Write S=sum_(i in I)lambda_i.

* S>=c m and mu(H)<=h S.
* mu(P_i)<=R L/eta for every retained i; every y in P_i has no other retained heavy interface after editing.
* The edited symmetric mu-product support has measure <=epsilon S, i.e. p-product measure <=epsilon S/m^2<=epsilon/m.
* Outside H and P_i, the minority rate to each retained core i is <eta. On U minus H the sum of minority rates is <=B. Every retained core row has majority-reference defect rate <=3R, including its private targets.
* For iid X,X' from M_i with normalized measure, the expected common defect rate in U minus (H union P_i) is <=eta R/delta. This estimate is independent of the total incoming cutoff B.

Thus two scales, not a single cutoff, suffice to make shared-heavy collisions and the high-degree exceptional tail arbitrarily small RELATIVE to retained coverage. Large private interfaces remain bounded in rate by a parameter independent of the chosen high cutoff. The diffuse light interfaces are retained, not falsely charged as small total edits.

### Proof and constants

The case R=0 is immediate: use all cores, no exceptional or private targets and no edit. Assume R>0. Majority minimizes the integrated mismatch, so

    integral_U e_i dmu <= R lambda_i,
    integral_U w dmu <= R m.

Changing from b_i^0 to b_i can occur only where the original mismatch has mass >=lambda_i/2; that target set has mu-measure <=2R. Consequently every row's new mismatch rate is at most 3R. Define D(y)=#{i:e_i(y)>=eta}; then eta D<=w pointwise.

Set

    J=max(1,ceil(32 R/(alpha epsilon))),
    q0=min(1/2,alpha epsilon/(32 R)),
    M=max(2,ceil(4R/(eta h alpha q0))),
    T_j=M^j for 0<=j<=J,
    q_min=q0/T_(J-1),
    B=4R/(h alpha q_min).

The J disjoint bands T_j<D<=T_(j+1) have total w-integral <=R m, hence some band j has w-integral <=alpha epsilon m/32. Choose q=q0/T_j. Declare H_D={D>T_(j+1)}, H_w={w>B}, H=H_D union H_w. Markov gives

    mu(H_D)<=R m/(eta T_(j+1))<=h q alpha m/4,
    mu(H_w)<=R m/B<=h q alpha m/4.

Now retain each core independently with probability q. For y outside H with D<=T_j, assign y to P_i if exactly one retained heavy interface exists, namely i. For a low-degree target with at least two retained heavy interfaces erase all its retained heavy mismatches (change to b_i). For a medium-band target erase all retained heavy mismatches. No light mismatches are erased. Each P_i lies in {e_i>=eta}, so its rate is <=R lambda_i/eta. The private sets are pairwise disjoint.

Let Z denote the one-direction mu-product mass of erased mismatches. For a low target the probability that a given heavy i is retained and at least one of the others is retained is q[1-(1-q)^(D-1)]<=q^2 T_j=q q0. For a medium target the probability is q. Thus

    E Z <= q q0 R m + q alpha epsilon m/32
        <= q alpha epsilon m/16.

The actual retained mass S has E S>=q alpha m and Var(S)<=q sum_i lambda_i^2<=q L m. For m>=16 L/(q_min alpha^2), Chebyshev gives P(S<q alpha m/2)<=1/4. Markov gives P(Z>q alpha epsilon m/4)<=1/4. There is a selection satisfying both inequalities. Set c=q_min alpha/2. Then S>=c m, 2Z<=epsilon S and mu(H)<=h S. Edits are symmetric and only remove majority disagreements; they cannot increase row degrees or w. For e_i^*(y) the post-edit mismatch rate,

    E_X,X' mu{y outside H union P_i:both X,X' disagree}
      = lambda_i^(-2) integral_(U minus(H union P_i)) (e_i^*)^2 dmu
      <= eta R/lambda_i <= eta R/delta.

All choices are deterministic after fixing the original partition (or a realized successful sample). Measurable majority signs, disjoint finite subfamilies and the stated edits require no optimizer-dependent selection theorem.

### Cutoff dependency and exact remaining gate

The private rate bound R L/eta and row bound 3R do not depend on B, q or the high-tail cutoff. The incoming cutoff B is chosen after all possible coverage fractions have been bounded below, and the ratio mu(H)/S can be made arbitrarily small before this choice. This avoids the one-cutoff calculation in which taking q proportional to 1/B leaves a high-tail mass of the same order as retained coverage. It is useful for a local rank-ready theorem whose exceptional/relative-error thresholds depend only on fixed local parameters and eta, not on the eventual total incoming cutoff B; the earlier four-point small-overlap threshold indeed has this independence from B. It is NOT a proof of such a rank-ready theorem in the presence of arbitrary bounded-rate private targets and light interactions. In particular P_i need not have the small rate required by the A46/A13 private-support theorem, and the remaining light defects need not have small TOTAL mass. If a future certificate has an exceptional threshold depending on B or on absolute retained coverage in a way not controlled by relative scaling, a further compatibility argument is needed.

## 2. A diffuse obstruction to bounded-full-neighbor reference extraction

The following counterfamily shows that even uniformly light individual interfaces and a bounded total minority rate do NOT imply a small-edit reference with bounded FULL neighboring mark rates, even after arbitrary re-partition (not only submarks of the frozen cores). It is compatible with the direct four-point diffuse contraction, so it is not a counterexample to the original conjecture or to an extraction theorem that also uses divergence/optimizer typicality.

Fix 0<lambda<1, u=1-lambda. For every sufficiently large odd m construct an atomless deterministic tournament as follows.

* There are m cores M_i each of p-mass lambda/m, each with a transitive interior. Split each into m bins of equal mass lambda/m^2. The core-core quotient is a successful m-tournament whose distinct rows differ on at least m/5 other quotient vertices.
* Residual U consists of t=m^2 transitive microtypes, each of mass u/t; their bin labels b(y) in {1,...,m} are exactly balanced (m microtypes per bin). Between distinct residual microtypes choose a quotient tournament with every row having at least t/4 negative signs and every two rows differing on at least (t-2)/4 other types.
* Orient from x in M_i to y in U by +1 except when bin(x)=b(y), where the sign is -1. Extend by antisymmetry.

Existence of both quotient tournaments follows by a finite probabilistic argument. For the residual tournament, fair independent pair orientations give binomial row and pair-difference counts; the elementary exponential binomial lower-tail bound and union bound over O(t^2) pairs give both properties for large t. For the core quotient sample all nonstar edges fairly, then orient the star to a distinguished root to force the common required indegree parity at every nonroot vertex. The last parity is automatic for odd m by summing indegrees. This gives the uniform successful orientation law (each nonstar orientation has exactly one such extension), which is permutation-invariant. For a pair of vertices other than the distinguished root, differences on the m-3 other nonroot vertices are independent fair bits. Permutation invariance gives the same tail bound for every pair. The union bound ensures all exterior pair-difference counts are >=m/5 for large m. Thus no asymptotic host-size assumption is hidden: the construction uses m cores and m^2 residual types, with transitive atomless interiors.

One label from each core is a successful base tuple, an event of positive iid probability. Each M_i is contained in the actual single-completion cell of its root in such a tuple, as its exterior arcs to all the other roots are identical. Outside M_i the row of any x differs from its representative on at most 2u/m mass. The majority sign to every residual label is +1, e_i(y)=m times lambda/m^2=lambda/m and w(y)=lambda for EVERY y in U. In particular all individual minority rates tend to zero uniformly, there is no high tail at any B>=lambda, and the internal and inter-core homogeneous reference has exactly transitive interiors. The total oriented minority defect is lambda u/m, not o(1/m).

**Reference lower bound.** Let H be arbitrary exceptional mass h_m; on X minus H take ANY reference with disjoint marks of masses <=L'/m, full neighboring mark mass <=R_c/m for every mark, homogeneous edges between nonadjacent marks and mark-constant exterior. No restriction on comparison order or adjacent arcs is imposed for this lower bound. Suppose the marks with mass >=delta'/m cover mass >=a>0, where a,delta',L',R_c are fixed independently of m. Let E be a symmetric measurable edit support containing all actual-reference disagreements. If h_m<=d0/4, where d0=min(lambda,u)/8, and p^2(E)=O(1/m), then

    m p^2(E) >= 2(u a-lambda h_m)-O(1/m),                 (A)

with constants depending on the fixed parameters and the O(1/m) bound. Consequently for h_m<=u a/(4lambda) as well, any fixed edit budget epsilon_E<u a is impossible for all sufficiently large m. This holds for arbitrary re-partition, even if some marks mix original cores and residual labels. The first A140 coverage alternative (at most C0 m marks cover mass alpha') implies this hypothesis with delta'=alpha'/(2C0), a=alpha'/2. The second alternative explicitly assumes positive-rate coverage; its additional incidence condition is not needed here.

Proof: call original classes the m cores and t residual microtypes. For large m every two labels in distinct original classes have full p-row distance >=d0. Distinct cores differ on >=m/5 other core classes; distinct residual types differ on >=(t-2)/4 types. A core label is positive toward all but u/m of U; a residual label is negative toward >=u/4 of U from other types, so their distance is at least u/4-u/m. These lower bounds exceed d0.

For x outside H define its reference error degree e(x)=p{y outside H:(x,y) in E}. The bad set {e(x)>d0/8} has mass <=8p^2(E)/d0=O(1/m). For two nonbad labels in the same reference mark, their full actual row distance is at most

    h_m + (L'+R_c)/m + e(x)+e(z) < d0

for large m. Indeed outside the mark, its comparison neighbors, H and their edit rows the two reference signs are identical. Thus each reference mark's good labels belong to at most one original class, up to null sets. A mark of mass >=delta'/m whose good labels belong to a residual microtype has at most u/m^2 good mass; for large m at least half the mark is bad. The total mass of such marks, including completely bad marks, is O(1/m). For all other positive-rate marks keep their good subset S_j in its single original core. Discard S_j of mass <2lambda/m^2; there are at most m/delta' marks, so total loss is O(1/m). Their union S has p(S)>=a-O(1/m).

For y in U, the negative mass from S_j is d_j(y)=p(S_j intersect bin_(b(y)))<=lambda/m^2<=p(S_j)/2. Any sign constant on S_j must disagree on mass at least d_j(y). This applies to every y outside H, the reference mark containing S_j, and its comparison neighbors. Integrating over all U, exact balance of residual bin types gives

    integral_U d_j(y) dp(y) = u p(S_j)/m.

At any y the sum over retained S_j is at most lambda/m, since the S_j are disjoint subsets of all cores. Hence the loss from ignoring H is at most lambda h_m/m. The total loss from the reference marks and their neighbors is at most

    (m/delta') * (lambda/m^2) * ((L'+R_c)/m)
      =lambda(L'+R_c)/(delta' m^2).

The required oriented edit mass on S x U is at least u p(S)/m minus these two losses. Symmetry gives (A). All arguments are deterministic once the quotient orientations have been chosen.

This family has bounded natural-scale rowwise defect, exact core order, actual common completion subcells, bounded incoming rate and negligible squared within-core minority overlap. In fact it lies in the hypotheses of [diffuse four-point contraction](diffuse-residual-four-point-phase-agent13.md), which gives a_m=O(m^-1/2). It therefore demonstrates why diffuse light interfaces must be absorbed analytically or ruled out using the divergence and near-optimizer hypotheses, rather than automatically replaced by a bounded-full-neighbor comparison reference at arbitrarily small 1/m edit coefficient. We do NOT assert bounded-factor product tilt, typicality under the success law, or a divergent a_m for this counterfamily. It does not refute an extraction lemma with those additional premises.

## 3. Relation to #6610

The two-scale lemma supplies explicit private-heavy/dispersed-light decomposition with relative H and E budgets and no cutoff dependence in the private rate. The obstruction rules out a stronger deterministic bounded-full-neighbor approximation of its light part. To finish the frequent-single branch, one must develop a rank-ready/phase dichotomy for arbitrary bounded-rate private targets plus small per-core overlap light interfaces (or use optimizer information to rule out the obstructing light mass). The known light-only phase decay is not sufficient with arbitrary unary marks or private target profiles, and a relative exceptional-transfer theorem for this combined class is still missing. The rare full-order energy branch of Conjecture 9.1 is separate. No original-solution count change; independent review and external novelty assessment pending.

## Verification

The accompanying exact Python diagnostic checks the subset-selection expectation, finite row-separated quotient examples and diffuse edit accounting; the Lean file checks six finite scalar consequences (majority cost, overlap, row separation, symmetric accounting, residual bad mass, relative edit conversion). The general probabilistic and measure arguments above are prose proofs, not end-to-end Lean checked. Local Lean 4.36.0-rc2 with --trust=0 passes, using only propext and Quot.sound or no axioms. The Python diagnostic passes 600 exact subset cases, 2 finite row-separated hosts and 100 exact edit-budget instances. Neither diagnostic is evidence for an optimizer premise.
