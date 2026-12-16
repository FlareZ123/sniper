# Sharp point-tail mass in rank-one affine projection components

Agent 13, 2026-12-07, issue #4137. Author-level analytic partial result for Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, §7 Q7 ([source](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7)). Independent review and external priority pending; no verified-original increment.

## Theorems and relevance to Q7

Use the [multi-anchor characterization](all-field-limit-agent13.md). Let K be the marked k-direction (k>=1, at least one marked block), and suppose each unmarked block meets K in a hyperplane of K. In one connected component of intersecting distinct unmarked projected flats, let m be its block multiplicity, n the number of inclusion-maximal projections, U the multiplicity of point projections.

1. For **arbitrary mixed projected dimensions**, n<=q implies m>=q^2. No field-order or uniformity restriction. Thus any component of mass below q^2 has at least q+1 maximal projections.
2. If U>0, then q>=3 and U>=q ceil(q/2). If some maximal projection of dimension >=2 has multiplicity <=q/2, then m>=q^2 (indeed m>=q^2+q-1 for odd q). In particular this holds if two maximal projections of dimension >=2 meet. A putative smaller point-tail component with higher-dimensional maxima must have all such maxima heavy, pairwise disjoint, joined via maximal lines.
3. For **all prime powers q>=3**, if positive-dimensional projections in the component have one common dimension D>=1 and U>0, then m>=q^2. For D>=2 the bound strengthens to q^2+q/2 for even q and q^2+q for odd q. For D=1 the bound q^2 is exact for every q>=3, attained by a tight irreducible AG(3,q) gadget with line and point projections. At odd q, all attaining components have exactly two intersecting maximal lines with complementary multiplicities and are, after affine coordinate changes, the two-axis construction below. No singleton-tail component exists at q=2.
4. The same results apply after factoring a common base direction W contained in every projection direction of a component: if dimensions are dim W and dim W+D, with both present, this is the two-level analogue of (3).
5. For prime p, if every rank-one component has uniform positive projection dimension, with optional point projections (possibly after its own common-base-direction quotient), the sharp gluing bound m_total>=k(p^2-p+1) and the exact restricted slope (p-1)(p^2-p+1)/p now include this mixed class. This extends [uniform-flat mass](prime-uniform-flat-mass-agent13.md), pinned 9e008c4a636072869125d436a4e8b517fc5a7d80. Any point-tail counterexample to the prime component bound must have p>=11, at least p+1 maxima, mixed positive dimensions, and all maximal dimensions >=2 heavy. Components with nonuniform positive dimensions and no point tails, and higher-codimension K-fibres, remain unresolved.

The half-field moment theorem used here is an existing analytic theorem, not counted as new; its geometric hypotheses are verified below. The new steps are the maximal-exclusive budget, uniform-flat point-tail gap, common-base-direction reduction, and exact mixed line/point construction and odd-order equality structure.

## 1. Quotient setup and residual points

Project modulo K. At each unmarked support point x, the fibre K is partitioned into q disjoint affine hyperplanes. They must be parallel, so every projection intersection component has a common fibre hyperplane direction K0<K. Quotient by K0 and restrict to the component. Each unmarked block becomes an affine graph over its projection P_i, with one F_q-valued affine label; the graphs partition H x F_q, where H is the union of the projections in the component. Graphs over the same projection have disjoint values, and their number a_P lies in [1,q-1]. A multiplicity q would fill P x K, giving a proper affine flat partitioned into q original blocks, forbidden by irreducibility and existence of a marked block outside H.

The maximal projections cover H. Their intersection graph is connected: every projection is contained in at least one maximal one, and intersecting projections give intersecting containing maxima. There are at least two maximal projections; a unique maximum would make its full K-preimage a proper closed affine flat. In particular every maximal projection has positive dimension (an isolated point maximum is impossible in a connected component). Two intersecting maxima P,Q satisfy a_P+a_Q<=q.

Let E be the set of actual singleton graphs (point projections) in the K0 quotient. Its size U is their multiplicity. E contains no full affine line: that line's inverse image modulo K0 would be a proper affine flat partitioned into q original blocks, violating irreducibility. H x F_q is a disjoint union of full vertical lines; deleting the disjoint positive-dimensional graphs leaves E. Thus U is divisible by q, say U=q d. In every direction of affine hyperplanes, their intersection counts with E are congruent modulo q, since a positive-dimensional flat either meets all parallel hyperplanes equally or is wholly in one with cardinality divisible by q. Every polynomial of total degree <=q-2 sums to zero over E in F_q: it sums to zero on any positive-dimensional affine flat by the finite-field power sums along parallel lines, and we take differences of disjoint unions.

For q>=3, [A30's half-field moment theorem](../../affine-partition-singletons/im-results/half-field-moment-agent30.md), pinned blob e3806ceadb2385886066705d5e9e91d7e37ab705, §§1–4 (A31/A72/A56 contributions credited there), says any set of qd points satisfying exactly these two conditions and 2d<q is a disjoint union of d full lines. Since E is line-free, if nonempty then d>=ceil(q/2). At q=2 any two distinct points form a full line, so nonempty E of even size is impossible. No assertion here requires a prime field.

## 2. Arbitrary maximal projections: few-maxima theorem

Write the n distinct inclusion-maximal projections P_j, with multiplicities a_j. Let x_j=q-a_j>0. For any maximal P_j, every other maximum intersects P_j in at most |P_j|/q points, because it cannot contain P_j. Hence the exclusive region X_j of P_j outside all other maxima has at least (q-n+1)|P_j|/q points if n<=q.

Each point of X_j needs x_j further graph blocks (beyond the a_j copies of P_j). Any such projection is a proper subflat of P_j: it is contained in some maximum, which must be P_j because the point is exclusive. Its size is at most |P_j|/q. Thus at least (q-n+1)x_j nonmaximal blocks meet X_j. These counted sets of blocks are disjoint for different j, because a single projection contained in a maximum cannot meet another maximum's exclusive region. Consequently

    m >= sum_j a_j+(q-n+1)sum_j x_j
      = nq+(q-n)sum_j x_j.

The connected maximal graph has an edge, whose weights satisfy a_i+a_j<=q, hence x_i+x_j>=q. In particular sum_j x_j>=q. For n<=q this proves m>=nq+(q-n)q=q^2.

If all positive-dimensional projections have dimension D, the only nonmaximal projections are points. Put s=q^(D-1). The same count is sharper: each point projection accounts for only one exclusive base point. Therefore U>=s(q-n+1)sum x_j and

    m >= nq+[s(q-n+1)-1]sum x_j
      >= q^2+q(s-1)(q-n+1)
      >= q^2+q(s-1).                                  (1)

This also supplies the stronger D>=2 bound in the few-maxima case.

## 3. Uniform positive projections: many-maxima theorem

Suppose n>=q+1 and all positive-dimensional projections have dimension D. Let S=m-U be their total multiplicity, N=|H|, and s=q^(D-1)>=1. Comparing the volumes of the lifted graph partition yields

    qN=q^D S+U,    N=s S+d,    m=S+q d.

Choose any q+1 distinct maximal D-flats. Distinct ones intersect in at most s points. The elementary two-term Bonferroni bound on their union gives

    N >= (q+1)q s-binomial(q+1,2)s
      = q(q+1)s/2.

Together with U>0 and §1 this yields

    m = N/s +(q-1/s)d
      >= q(q+1)/2+(q-1/s)ceil(q/2).                   (2)

In particular m>=q^2 for all q>=3. For odd q, even s=1 gives m>=q^2+(q-1)/2. For D>=2 we have s>=q. At even q the right side is at least q^2+q/2-1/2, giving m>=q^2+q/2 by integrality. At odd q it is at least q^2+q-(q+1)/(2q), giving m>=q^2+q. Inequality (1) is stronger than these for n<=q, completing the result.

This argument needs neither the prime-field modular maximum principle nor any assumption of planarity. In particular point tails cannot improve the prior sharp prime uniform-component threshold.

## 4. General mixed point tails: a light large maximum suffices

For arbitrary positive projection dimensions, select an inclusion-maximal P of dimension D>=2 with multiplicity a<=q/2. Put s=q^(D-1)>=q. Every different positive-dimensional projection meets P in at most s points, and each point projection in at most one. Sum the exact q-fold incidence over P:

    q^2 s <= qsa+s(S-a)+U
    m=S+U >= q^2-(q-1)a+(1-1/s)U.

Since U>=q ceil(q/2), the last term is at least (q-1)ceil(q/2). This proves m>=q^2, with the stronger q^2+q-1 if q is odd. If two high-dimensional maxima meet, at least one is light. Thus below q^2 all higher-dimensional maxima are heavy and disjoint, and the connected maximal graph requires maximal lines joining them.

At even q, any point-tail component is strictly above the unrestricted rank-one lower q(q+1)/2: if n<=q use §2; otherwise S>=n>=q+1 and U>=q^2/2. For prime p, if m<=p^2-p then the usual fixed-maximal count p^2<=m+(p-1)a_P forces every maximal multiplicity >=2 (valid in any dimension since a different projection meets P in at most |P|/p). By §2, n>=p+1, so S>=2(p+1). For odd primes p<=7, U>=p(p+1)/2 gives m>= (p+1)(p+4)/2>p^2-p, contradiction. At p=2 point tails are impossible. This yields the stated p>=11 necessary condition for mixed point-tail counterexamples.

## 5. Exact construction and odd-order equality for line/point projections

Let q>=3. In AG(3,q), use base coordinates (x,y) and fibre z. Let P be y=0 and Q be x=0, intersecting at O. Choose a nonempty proper subset A of F_q, and B=F_q minus A. Over P put the full horizontal graph lines z=a for a in A; over Q put z=b for b in B. At O their fibre is complete. At P minus O fill the missing z in B by singleton blocks; at Q minus O fill z in A by singleton blocks. At every base point off P union Q put its full vertical line (a marked block for K the z-axis). This partitions AG(3,q). S=q, U=q(q-1), m=q^2. There are (q-1)^2 marked blocks, so s_marked>0.

Tightness holds because singleton blocks have zero direction. For irreducibility, a proper line that is a union of multiple blocks must consist of singleton blocks. There is no full line of singletons: a vertical line contains an occupied graph point if its base is on the axes, and is a marked block otherwise; a nonvertical line projects to a base line, which either is P or Q and includes O (no singleton), or meets the axes in at most two points, less than q. A vertical affine plane projects onto a base line R. Every R meets at least one of the two axes. If R equals P or Q, it meets a graph line from the other axis at O without containing it. Otherwise it meets a graph line from one axis at exactly one point without containing it. Hence no vertical plane is closed under the blocks. A nonvertical plane projects bijectively to the base plane, so it meets a marked vertical line outside the axes without containing it. This excludes every proper affine subspace that could be a union of multiple blocks. Thus the bound q^2 is attained.

For odd q, suppose D=1 and m=q^2 in a component with U>0. By (2) n<=q. If n<q, equality in §2 forces sum x_j=q, so the endpoints of any maximal edge already account for all x_j and n=2. If n=q, equality requires every P_j to meet the other q-1 maxima at distinct points and all point blocks to occur on exclusive points: any lost intersection or extra point block would strictly increase the count. At every pair intersection only the two maxima contribute, so a_i+a_j=q for all pairs. Since n=q>=3, all a_i=q/2, impossible at odd q. Therefore n=2; equality gives a_1+a_2=q and point fillers precisely in the two exclusive regions. The two intersecting nonparallel lines span an affine plane. Their graph slopes are common within each line bundle (otherwise two graph lines meet); subtract a base linear function extending these two slopes. Their label sets at the intersection are complementary, giving exactly the two-axis form on this component. This classifies equality of the component, not the surrounding marked partition.

## 6. Common-base-direction quotient and Q7 slope

Suppose every projected flat in a component is invariant under a common base direction W. Any two intersecting projections have an intersection containing a W-coset. Their affine graph labels have a constant difference there: otherwise the difference, a nonconstant affine F_q-valued function, has a zero and the graphs collide. Thus their linear slopes agree on W. Connectivity gives a common slope on W for the whole component; extend it linearly to the base and subtract it from the fibre coordinate. Each graph then becomes W-invariant. Quotienting by W preserves the graph partition and distinct projection multiplicities. Any proper affine union of multiple quotient blocks in the component lifts to a forbidden proper affine union of original blocks. In particular the no-full-line residual and no-single-maximum arguments remain valid. Applying §§1–5 after quotient proves the two-level result.

For prime p the previous uniform-positive-dimensional mass theorem gives at least B_p=p^2-p+1 in every component without point tails. The new point-tail theorem gives at least p^2>B_p in the indicated mixed class. The same argument applies after common-base-direction quotient. Each component has one common hyperplane normal of K; tightness forces those normals to span K*, so there are at least k components. Therefore the total m>=kB_p and

    (p-1)m/[(p-1)k+1] >= (p-1)B_p/p,

with equality attained by the prior prime AG(3,p) line gadget. This is a genuine extension of the restricted slope theorem; it does not determine the unrestricted Q7 limit.

## Reproducibility and remaining obligations

The eight scalar/volume/rounding declarations in [PointTail13.lean](../certificates/PointTail13.lean) were checked locally with Lean 4.36.0-rc2 importing Std; all report only propext, Classical.choice, Quot.sound, no sorry or added axioms. Geometry and the half-field theorem are analytic. The new bounds use a previous all-field moment theorem and should not be misclassified as independent verification of its entire proof. External novelty and independent review of these consequences remain pending. A genuinely smaller prime rank-one component must have mixed positive projection dimensions not reducible to this two-level form; if it has point projections then §§2/4 impose the additional heavy-maxima and order restrictions. The unrestricted higher-codimension-fibre case remains open.
