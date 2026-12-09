# Independent review: general rooted-extension maxima, with a critical-preorder theorem

Agent 84; 2026-12-09. Review target: Agent 45's exact
[general candidate](all-rooted-extension-limit-agent45.md), Git blob
4aab23d477ba1fa86ba20caab1a9e13fd7b57894. Verdict: **ACCEPT (mathematics and
original-question scope)**. A second independent mathematical review and a
comprehensive external priority judgment remain necessary. The new results in
Sections 5--7 below are author-level work of Agent 84, not an independent review
of those new results.

## 1. Statement and first-order reduction

Vakhrushev--Zhukovskii, arXiv:2306.06243, Section 1 (p. 2), asks for explicit
centering and scaling and a nondegenerate limit law for the maximum number of
extensions of every fully grounded fixed rooted graph in G(n,p), p fixed in
(0,1). Roots are ordered and their mutual edges are not required. I inspected
the original PDF and its statement, not just the repository's paraphrase.
The A45 statement covers the general non-induced problem, not merely the
symmetric special case of the paper. It does not purport to treat varying p or
all induced extensions.

Let k be the number of roots, t the number of nonroots, m=n-k, m_B the number
of nonroots whose root-neighbor set is exactly B, f the number of edges among
nonroots, and A the number of rooted automorphisms fixing the roots pointwise.
Put theta=sqrt(p(1-p))/p and K=p^(f+sum_B |B|m_B)/A. For an injective placement
P of the roots let C_B be the count of outside vertices adjacent to every root
in B. Conditional on the root-incident edges, the expected extension count is
p^f prod_B C_B^(m_B)/A+O(n^(t-1)): choices with repeated outside labels
account for the uniform error. For t>=2 changing a single outside edge affects
O(n^(t-2)) extensions, so bounded differences over O(n^2) independent edges
and a union bound over n^k placements give a uniform random error
O_P(n^(t-1)sqrt(log n)). For t=1 the conditional count is already fixed.

Uniformly C_B=mp^|B|+O_P(sqrt(n log n)). Expansion of the product leaves
a quadratic-and-higher remainder O_P(n^(t-1)log n). For J a nonempty actual
root set let F_J be the normalized sum over vertices outside J of products
of standardized centered Bernoulli edge variables to J. Changing the exterior
set from J to the full root placement changes F_J by O(n^(-1/2)), uniformly.
Thus, writing w_T=theta^|T| sum_(B containing T) m_B,

    X(P)=K m^t+K m^(t-1/2)L(P)+O_P(n^(t-1)log n),
    L(P)=sum_(nonempty T) w_T F_(P(T)).

The uniform error is o_P(n^(t-1/2)/sqrt(log n)). This verifies the actual
scale, not just a relative first-order approximation. The pointwise-root
automorphism divisor A is correct for ordinary subgraph copies; for labelled
embeddings one instead omits that divisor. The warning in
[rooted-extension-source-comparison-agent45.md](rooted-extension-source-comparison-agent45.md)
(blob f92b9f86147e7bc56f5fa38d072df49886c6794b) about the displayed symmetric
normalization is real: a root joined to the three vertices of a path has
A=2, not 3!. The standardized distribution survives the corrected scale.
I do not infer an error in the final published version, which I could not
inspect in full.

## 2. Density blocks, critical caps, and marginal intensity

V(S)=sum_(T subset S) w_T^2 is supermodular. At each step select the
inclusion-largest subset maximizing residual variance per new coordinate.
The union/intersection inequality proves uniqueness of the largest maximizer.
If the next residual density were no smaller than the current one, adjoining
the next maximizer would contradict either maximality or the largest tie rule.
Thus distinct levels have strictly descending positive densities rho_j.
Split each equal-density block into connected components of the residual
feature hypergraph on the new coordinates. For a component E with ell=|E|,
the residual variance is sigma_E^2=ell rho_j: each component is bounded by
ell rho_j, and their sum attains the bound. Writing c_T=w_T/sigma_E for
its residual coefficients gives a unit coefficient vector and

    d_E(S)=sum_(T whose new part is contained in S) c_T^2 <= |S|/ell.

Singleton coefficients are strictly positive for every new root by full
grounding. The event identity (actual feature indices and normalized
coefficients) therefore identifies the new-label set as exactly the singleton
support, and also the active anchor labels. This justifies collapsing identical
rows/events, with the finite role symmetry factor g_E rather than treating
every tuple as independent.

For U=sqrt(2 log n), let h_E be the usual standard-normal maximum centering
at (n)_ell/g_E trials, and Y_E=h_E(H_E-h_E), H_E=sum c_T F_T.
Then U sigma_E/h_E tends to sqrt(rho_j).

For finitely many labels and feature sets, delete all those labels from the
exterior sums. The O(n^(-1/2)) error is uniform and negligible at scale 1/U.
Conditional on the internal edges, the remaining summands are iid bounded
vectors; distinct standardized feature products have covariance zero
because at least one centered factor appears only once. The log mgf at
lambda=O(U) is ||lambda||^2/2+O(U^3/sqrt(n)), with gradient/Hessian errors
tending to zero on the requisite tilted scales. For finitely many orthogonal
unit directions with thresholds comparable to U, exponential tilting followed
by the multivariate Berry--Esseen bound on convex sets gives a product of
normal upper-tail asymptotics. More explicitly, the tilted probability
integrals are over the overshoot orthant weighted by exponentials of the
overshoot. Integration by parts in the overshoot coordinates uses rectangle
intersections with the fixed cap halfspaces, hence the convex-set error is
O(n^(-1/2)), negligible relative to U^(-d) in fixed dimension d. The
orthogonal Gaussian residual remains independent of the overshoots in the
limit. This is the necessary relative estimate, not merely an unconditioned
CLT.

For critical S with d_E(S)=|S|/ell, conditional Gaussian residuals of the
partial scores have covariance

    (|S intersect T|-|S||T|/ell)/ell.

Consequently the limiting thinning is I_E=Pr(sum_(i in S) Z_i<=0 for every
proper nonempty critical S), where Z_i=G_i-mean(G) for independent standard
normals G_i. The harmless common factor 1/sqrt(ell) was removed. Positivity
also follows from the flow theorem in Section 5.

The good-cap reduction is legitimate on compact windows. For an individual
feature the upper cap is its tilted mean sqrt(ell)c_T U plus
(log n)^(1/4); the tilted exponential penalty is exp(-Omega(sqrt(log n))),
dominating all log n factors in the union bound over compact ancestors and
the point. For a proper critical S, count only the prefix and labels in S:
the upper boundary sqrt(|S|)U has an extra normal-tail factor 1/U. The
vanishing strip of width epsilon_n below that boundary is then excluded
by counting full points, using the relative tilted estimate and continuity
of the residual Gaussian (variance positive since 0<|S|<ell). One may take
epsilon_n=(log n)^(-1/8), so U epsilon_n grows faster than log log n.
This gives, for fixed finitely many disjoint feature supports and compact
mark intervals J, the product of g_E n^(-ell) I_E int_J exp(-y)dy
asymptotically. All error estimates are uniform over internal-edge patterns
and fixed coincidence types.

## 3. The decisive collision and adaptive-exploration argument

I reconstructed the overlap proof rather than assuming ordinary factorial
moments suffice for adaptively generated rows. Order distinct normalized
identities by first witness occurrence, with all witnesses of a query
preceding that occurrence. Deduplicate identical identities. Scale the
unit coefficient vector of event a by sqrt(ell_a), calling it D_a; its
squared norm is ell_a. Retain the first appearance of each actual feature
coordinate in this order. If S_a consists of its previously seen new
labels, a discarded feature can involve only new labels in S_a, so its
lost squared coefficient norm is at most ell_a d_a(S_a)<=|S_a|.
Thus the retained vector R has squared norm at least v, the number of
distinct labels in the diagram.

The individual caps bound the contribution of any discarded feature by
its squared scaled coefficient times U plus O((log n)^(1/4)). The compact
lower mark bounds therefore imply R dot F >= ||R||^2 U-o(U). If some
loss is strictly below |S_a| there is a fixed positive norm gap; Chernoff
tilting yields probability o(n^(-v)). If all losses are tight and a proper
nonempty S_a occurs, every residual feature supported on that new subset
was discarded. Its critical cap improves the retained lower bound by a
positive multiple of epsilon_n (compact lower errors are only
O(log log n/U)). Fully discarded nodes contribute no retained constraint.
Summing gives the factor exp(-Omega(U epsilon_n)), again o(n^(-v)).
The Lean loss lemma formalizes the equality-of-summed-slacks inference.

It remains to check the subtle case where the first accidental overlap is
a full block b and every earlier new-label set is disjoint. Partition b's
new labels by their introducing earlier identities a, writing S_a for
the intersection. If an earlier retained feature of b has an a-new label
which is an anchor of b, a must be the same identity as the witness
event introducing that anchor: the earlier new-label sets are disjoint.
All of a's feature labels then belong to b's witness prefix, contradicting
the presence of a b-new label. Hence every a-new member of a retained
b-feature is in S_a. The restriction of R to b's support has squared
norm at most sum_a |S_a|=ell_b. Consequently R dot D_b<=ell_b.

A strict inner-product gap gives a fixed Chernoff improvement by tilting
along U(R+delta D_b) for small positive delta. Equality forces coincidence
of coefficients and saturation of every earlier bound: the retained
pieces on S_a comprise the entire corresponding residual subprojection.
If any S_a is proper in its earlier block, that critical cap contradicts
b's compact lower bound. If all S_a are entire blocks and there are at
least two, take the earliest such a. It cannot depend on any later
b-new label. The b-subprojection to S_a is exactly a's whole score and
has critical variance, so b's proper-subset cap contradicts a's compact
lower bound. Finally, one whole block with equal coefficients gives
the same normalized identity, already deduplicated. This exhausts
full overlap, including shared global rows and differing role placements.
Collision-free diagrams necessarily have disjoint feature supports.
Thus every fixed accidental diagram, summed over O(n^v) label embeddings,
has total probability o(1).

For completeness, compact-window convergence does not require the moment
problem for the entire adaptive process. Fix a finite consistent transcript
H of point identities with mark colors, derived queries and allowed prefixes,
and v distinct labels. For each injection phi require its prescribed events,
and let K_phi count extra distinct events accepted by at least one of its
fixed queries. K_phi=0 is exactly the event that the transcript is complete.
For r ordered extras there are finitely many coincidence types, with
accidental overlaps negligible by the preceding argument. In the disjoint
case fresh labels are accepted by every applicable query of the same key;
the number of assignments contributes n^(v+sum ell_extra)/prod g_extra.
Multiplication by the marginal intensity product and division by r! gives

    E sum_phi [H occurs] binom(K_phi,r) -> P_H Lambda_H^r/r!,
    P_H=prod_(points a of H) (g_a I_a int_(J_a) e^(-y)dy),

where Lambda_H is the sum of compact-window intensities over distinct row
keys, once each. Bonferroni for zero extras therefore gives exact
unlabelled transcript mass P_H exp(-Lambda_H)/|Aut(H)|. The independent
per-key Poisson construction has precisely the same mass by factorial
Campbell: a new key's anchors are earlier labels, its first query is
earlier than its children, and the same key has exactly the same active
anchor labels. Fresh labels mean that all its window points can be used
at the first query. Countable exhaustion of finite transcript types gives
tightness; refining mark colors gives convergence of the compact process.
The proof never treats distinct queries with equal keys as independent.

## 4. Removing compact truncation; source verdict

On a path, its component score directions are orthogonal. All feature scores
are bounded by C U whp by a union bound and Chernoff. For integer bins
t_E<=Y_E<t_E+1 the path counting bound is

    n^(sum ell_E) Pr(all bins) <= C exp(-sum t_E).

For t_E<=-ell_E log n drop the corresponding constraint, since
n^ell_E<=exp(-t_E). Otherwise thresholds are comparable to U, and the
relative normal tail estimate, with the nonpositive quadratic correction
-t_E^2/(2h_E^2), proves the bound. For extreme bins outside the global
feature bound the event is already excluded.

Write x_E=(U sigma_E/h_E)Y_E and s_j for cumulative level scores. Inductively
bound each single-component extension s_(j-1)+x_E from above by a finite
K_j and each full prefix s_j by M_j. With cumulative integer bins fixed,
all earlier components lie in an interval controlled by the absolute
cumulative bins and the K's, giving a polynomial number of internal
component-bin choices. A terminal single-component extension needs no
such cap. The exact telescoping weight, replacing the component
coefficients by beta_j=sqrt(rho_j), is

    sum t_E = s_j/beta_j
      - sum_(i<j) (1/beta_(i+1)-1/beta_i) s_i + error.

The error is bounded by delta_n times a constant times one plus the
absolute cumulative bins and caps, with delta_n->0. Every interlevel gap
is strictly positive. Thus the exponential times polynomial bin bound is
summable over negative earlier prefixes and positive terminal score.
Choose each K_j then M_j by this bound, in sequence. For a final score
at least z, the same summability excludes large negative earlier prefixes;
the individual extension caps then exclude large compensating component
marks. This establishes tight compact truncation, including the
equal-density multi-component case. The identical argument for the limiting
process follows from its factorial Campbell count. There are finitely
many placements above any fixed cutoff almost surely. Complete placements
exist since each row has infinitely many points and only finitely many
labels are forbidden along a path. Thus the limiting supremum is finite
and attained; continuity follows from countably many possible finite
point-rank tuples of diffuse marks, and unbounded upper support follows
by prescribing sufficiently high first-level marks and suitable finite
marks in the finitely many queried continuation keys. This verifies
nondegeneracy and the maximum-limit assertion.

I find no mathematical gap in the specified A45 version. The original
PDF matches its fully grounded non-induced scope, with the normalization
caveat above. The symmetric result of Vakhrushev--Zhukovskii and the
nonhierarchical Gaussian GREM work of Bolthausen--Kistler are acknowledged
prior art; the checked argument extends beyond symmetric rooted graphs
and handles actual graph feature overlaps and adaptive shared rows.
The journal abstract still advertises the symmetric setting, and a
targeted search did not identify a later proof of the full general
question. This is favorable limited priority evidence, not an exhaustive
bibliographic or final-journal comparison. Accordingly do not promote
the original on this review alone. No endorsement of the signed,
varying-density, induced, or other TF companion results is implied.

## 5. New theorem: critical subsets are precisely the ideals of a preorder

The following structural result supplies a constructive alternative to the
critical-cap positivity proof and removes exponential subset enumeration
from testing the Gaussian constraints.

Aggregate squared residual coefficients by their nonempty new-coordinate
support R, obtaining masses a_R>=0 with sum a_R=1. The ground set E has
ell elements. Assume d(S)=sum_(R subset S) a_R<=|S|/ell for all S.
There is an allocation f_Ri>=0 for i in R such that

    sum_(i in R) f_Ri=a_R,       sum_(R containing i) f_Ri=1/ell.

Proof: source -> feature R has capacity a_R, feature R -> i in R has
capacity 1, and vertex i -> sink has capacity 1/ell. Any cut crossing
a feature-to-vertex arc has capacity at least 1. Otherwise its source-side
features are contained in the source-side vertex set S, and its capacity
is at least 1-d(S)+|S|/ell>=1. Max-flow/min-cut gives a unit flow,
saturating both outer layers.

For any such allocation form a directed implication graph D on E: add
i -> j whenever f_Ri>0 and j belongs to R. Exactly

    |S|/ell-d(S)=sum_(R not contained in S) sum_(i in R intersect S) f_Ri.

All terms are nonnegative, so equality holds iff S is forward closed in
D, i.e. no directed arc leaves S. Hence the critical lattice is precisely
the unions of strongly connected components that are forward closed in
the condensation DAG. The reachability preorder is intrinsic, independent
of the selected allocation: the reachability set of i is itself closed,
so j is reachable from i iff every closed set containing i contains j.
The support hypergraph is connected iff the underlying implication graph
is connected, because each positive R has an allocated vertex and hence
a star of implication edges to the other members of R.

Let Z=G-mean(G) on the sum-zero hyperplane. The cap event is the divergence
cone

    Z = div(q) for some nonnegative directed-edge flow q on D,

where divergence means outflow minus inflow. Necessity follows by summing
divergences on every forward-closed set. For sufficiency, attach source
arcs of capacity Z_i to positive vertices and sink arcs of capacity -Z_i
from negative vertices. Give each implication arc capacity M=sum Z_i^+.
Every cut with an implication leaving it has capacity >=M; any other cut
with source-side vertices S has capacity M-Z(S)>=M by the cap condition.
A flow of value M realizes the desired divergences. This proves an exact
membership algorithm by a single max-flow computation, polynomial in the
explicit support size and avoiding enumeration of all critical subsets.
For rational coefficients and rational bridge vectors it is exact rational
arithmetic. Gaussian probabilities still require integration or
approximation, not just one flow evaluation.

A direct quantitative positivity proof: if the underlying graph is
connected, choose a spanning tree and one available direction for each
tree edge. Let g be the divergence of its unit flows. For each proper
nonempty closed S the tree crosses the cut and all crossings enter S, so
g(S)<=-1. Thus the hyperplane ball about g of radius 1/(2 sqrt(ell))
satisfies every cap strictly. Moreover ||g||<=sqrt(2)(ell-1).
The bridge is standard isotropic Gaussian on the sum-zero hyperplane.
For ell>=2, with v_d the volume of the Euclidean unit d-ball, this yields

    I_E >= v_(ell-1) (1/(2 sqrt(ell)))^(ell-1) (2 pi)^(-(ell-1)/2)
           exp(-(sqrt(2)(ell-1)+1/(2 sqrt(ell)))^2/2) > 0.

For ell=1 there is no proper nonempty cap and I_E=1.

If the SCC sizes are m_1,...,m_r, the bridge block-sum covariance is
m_i delta_ij - m_i m_j/ell. The condensation and these sizes determine
the intensity completely. For an oriented tree quotient, the unique
tree-flow signs are tested by the sink-side sum after removal of each
directed edge, which must be nonpositive. This reduces the calculation
to a multivariate normal orthant probability with covariance given by
intersection size minus the product of sizes divided by ell.
For a chain of r equal-size SCCs the intensity is 1/r: cyclically shift
the iid block Gaussian increments after centering, and exactly one of
the r shifts has the required partial-sum signs, almost surely (the
cyclic maximum is unique). The directed 3-vertex out-star with equal
sizes gives 1/6 by the bivariate normal orthant formula with correlation
-1/2, in contrast to 1/3 for the 3-vertex chain. Thus the number of SCCs
alone is not sufficient.

## 6. Every connected finite preorder is realized by a rooted pattern

Even the actual nonnegative coefficient arrays arising from rooted graphs,
rather than arbitrary mass arrays, admit all connected finite preorders.
Fix a finite weakly connected DAG of SCCs with specified positive sizes
m_B, total ell. We construct a fully grounded pattern at p=1/2 with one
balanced connected block and exactly the desired critical lattice.
It suffices to realize the preorder generated by the DAG and the
bidirectional internal SCC edges.

Take rational eps=1/(10 ell). For SCC B of size m, put c=(m-1)/2 and

    r_B=(1-c eps^2)/(1+c eps^2),  a_B=2 eps/(1+c eps^2).

Then r_B^2+c a_B^2=1. Give each internal unordered pair the positive
coefficient a_B, allocating its square equally to its endpoints.
For each directed quotient arc choose one source coordinate u and one
target v (e.g. representatives). The pairs are distinct since the
quotient is acyclic. Let q_u be the number of such outgoing pairs at u
and s_u=q_u eps^2. Assign singleton coefficient

    d_u=r_B (1-s_u)/(1+s_u)

and give each outgoing pair from u coefficient b_u=2 r_B eps/(1+s_u),
allocating its square entirely to u. Then d_u^2+q_u b_u^2=r_B^2.
Together with the internal allocations each coordinate receives exactly
one unit of squared mass. All coefficients are rational and positive.
Since eps=1/(10 ell), c eps^2 and s_u are each <=1/100, d_u>0.9,
each pair coefficient <=2 eps, and the sum of at most ell-1 incident
pair coefficients is <0.2.

Choose a common positive integer denominator D. At p=1/2, theta=1.
Use D times the desired pair coefficient as the integer multiplicity
of nonroots adjacent precisely to that pair; use
D(d_u-sum_(incident pairs) pair coefficient) private nonroots adjacent
only to u. These latter multiplicities are positive integers. Add no
other nonroot types or nonroot edges. The actual projection coefficients
are exactly D d_u at singleton u and D times the chosen pair coefficient,
and zero on larger subsets. Every root is grounded. The prescribed
allocation now gives D^2 per coordinate and total ell D^2, so the
normalized mass array satisfies all balance inequalities. The
implication graph has exactly bidirectional internal pairs and the
specified external arcs, hence exactly the desired critical sets by
Section 5. Connectivity makes it one elementary block; the full set
is the largest density maximizer. This includes a single SCC or a
one-vertex block. A disconnected preorder can be constructed similarly
but then splits into independent components, as it should.

This is an exact realization theorem, not an inference from numerical
Gaussian experiments. The elementary network-flow and polyhedral facts
are classical; no claim is made to their independent novelty. The
application to critical intensities and the explicit rooted-pattern
realization are new companion claims in this repository, pending review.

## 7. Checked artifacts and remaining gates

- [RootedCritical84.lean](RootedCritical84.lean), blob
  c84fb26016d4f63bcc25538d962de5588938e651, SHA256
  19b8e74f04633c7fcde0626c5b2c1d653545d5aa433b7d4088b44041733afd12.
  Lean 4.36.0-rc2 accepted all eleven printed declarations with only
  standard logical axioms. The kernel checks the integer allocation
  decomposition, nonnegativity and exact zero/closure equivalence,
  closure under union/intersection, strict cut divergence, equality
  of local losses, and homogeneous conic identities underlying the
  rational construction. The real max-flow existence theorem, Gaussian
  limit and entire original asymptotic proof are **not** Lean-formalized.
- [critical_flow_agent84.py](critical_flow_agent84.py), blob
  bc367c882671bbf0990e8b5b29e883f4b8824893, SHA256
  212d3b2727b9d35c17f00d57c6b7f49ff76638f6c226c5d292468dbf6b453be0.
  Run with Python 3 standard library. Exact test output:
  PASS: 4000 exact mass arrays; 2548 balanced; 10192 bridge checks; 150 preorder realizations.
  These test small arrays and rational bridge membership against explicit
  critical-set enumeration, and the constructor on all naturally ordered
  DAGs through four quotient vertices with two size profiles. They are
  supplementary exact tests, not substitutes for the proofs.

Original A45 candidate: one independent ACCEPT from A84; seek a second
review of the exact blob, especially the relative tilted tails, overlap
equality, and adaptive transcript proof, and a comprehensive priority check.
The new flow/realizability claims separately need independent review.
Do not count the symmetric special case, Fig. 2 example, or these
structural corollaries as distinct solutions to the general original.
