# Complete exclusion of sparse B=0 masks 10, 18, 20: shared hidden-group completion (A74)

14 December 2026, #4873. **Author-level complete mask exclusions in the intrinsic K=4 four-unit branch, not a solution of unrestricted Problem 41.** Six exact projected CNFs are LRAT-refuted in Lean 4.36.0-rc2; one includes a new analytic hidden-vertex closure clause. The theorem covers arbitrary host order and local independence number. Independent graph-bridge review remains required.

## 1. Correct necessary budget

Use [A21's sparse support bounds](sparse-support-agent21.md) and [odd-site minimum](sparse-odd-minimum-agent21.md), [A35 short-cycle theorem](agent35-short-cycle-deficit.md), [A127 slot identity](agent127-slot-projection.md), [A61 clean](agent61-clean-charge-star-gap.md) and [near-clean](agent61-near-clean-star-gap.md) marks, and [A7 joint marked parity](agent7-joint-marked-star-gap.md). Four unit sites have residual K4 rows R_i. The canonical arcs are 10: 0→2,1→0; 18: 0→2,1→2; 20: 0→3,1→2. B=0. Let P be saturated recipients with positive actual tags, n=|P|; W=sites∪P. Every residual leaf lies in W, by positive internal indegree and B=0, and every image of a residual-source edge lies in W. Every other saturated vertex is even. By A33's support-four exclusion and A21, a counterexample has n=5 or 6. Every member of W has even tag count u≥2, with u≥4 at odd vertices. Let D,S be the numbers of odd sites and odd saturated recipients respectively, and U,V their respective tag sums. The exact actual-slot identity yields U+V=32, D+S≥6, U≥8+2D, V≥2n+2S.

The earlier A37 reduction mistakenly applied A35's **one-path** parity table to sites with arbitrary tag count. In particular indegree zero or one does not force an odd site to be absent: such an odd site may have two or more paths. We do not use that invalid extension. Instead the two clean rows select two distinguished saturated recipients. Since B=0, all internal memberships have positive actual indegree and c_v=u_v. At an odd saturated v, the joint marked bound is u_v≥4+2M_v; at an even saturated v, u_v≥2M_v. Consequently V≥4S+4, and 32≥12+2D+4S implies D≥2. Each clean row has at most two site-target slots (six distinct saturated pair hits), and each of the two remaining rows at most five (three saturated pair hits). Therefore U≤14 and D≤3. If D=2 then S=4, U=12,V=20 and site u is exactly 2 if even or 4 if odd. If D=3 then S=3,U=14,V=18. The latter saturates the site-target capacity in all rows. In particular for each nonclean row i with unique site leaf j, all two images of ij are other sites (the three saturated pair hits consume all permitted saturated-target slots, and if a site-source image were saturated, those slots would be additional). In mask 10 f(10)={2,3} violates regularity at 0 because 2 is residual at 0. In mask 18 f(02)={1,3}, f(12)={0,3} are reciprocal hits between regular leaves at 2, impossible. Thus D=3 only needs consideration for mask 20.

We also select a mark at any nonclean row whose unique unsaturated residual leaf has internal indegree one: A61's near-clean hypothesis holds because the reverse incidence is nonresidual. Each selected mark lies in its residual row, receives at least two actual internal tags from distinct internal-outdegree-two sources, and the same joint charge applies. In particular if u_v=2 and v is marked by row i, positive internal indegree forbids any other residual membership at v. For finite count encoding u≤8 is safe: 2|W|+2O≥30, total 32, so even the maximum single count is ≤6. All these conditions are necessary, not sufficient for realization.

## 2. Exact finite projection, not a host-order restriction

The [generator](../sims/TwoCleanSupport56Agent74.py) uses 4+n labels and shared physical-edge flags. R(a,b) records residual membership; the site-site entries are fixed by the mask and all other residual leaves are in P. E(a,b) is symmetric active adjacency. F(a,b,c) is symmetric in a,b and records c∈f(ab), excluding endpoints. Every active edge has at most two represented image endpoints; residual-source edges have exactly two. This does not force all images of regular-regular edges to be represented. Q(a,b)=E(a,b)∧¬R(a,b) means b is a regular leaf at a. Symmetric G(a,b,c) means b,c belong to the same regular five-group at a. G implies both Q, exactly one directed hit on the local pair, and transitivity; G has at most four other represented leaves per anchor. A hit from a regular leaf forces its target into that group. The projected indegree and outdegree of each regular leaf are at most two, and if it has s other represented group members, both are at least s−2 (there are only 4−s omitted members). All residual pairs conflict; clean residual rows are tournaments by A61. Every residual leaf has positive internal indegree. Thus these clauses are true on restriction of an actual host, including unrepresented image endpoints.

Tag counts are sums of F over unordered physical edges with a residual incidence; B=0 means each is counted exactly once. The Boolean variables for intrinsic odd parity are independent of group counts unless a proved implication is supplied. Section 1 gives all explicit numeric and mark constraints. Sorting the four-bit residual-membership columns of P is valid under arbitrary relabeling of the saturated recipients, and does not assume any other symmetry. The Boolean cardinality implementation uses the exact recurrence t'_j=t_j∨(x∧t_{j−1}) with a forced true literal. A satisfying assignment is only a necessary projection, not a host.

Five of the six base formulas are UNSAT. The base mask20/n6 has a satisfying projection; its image holes require a new constraint rather than an unjustified parity assignment or arbitrary host-size bound.

## 3. Shared omitted group completion

Here is the analytic implication used for a single additional clause in the sixth formula. Let W have ten represented vertices. Suppose at each a∈W there is a regular five-group with exactly four represented members H_a⊂W\{a}, hence a unique omitted vertex h_a. For any a,b∈W with b∈H_a and a∈H_b, if at most one member of f(ab) is represented then h_a=h_b: the image has two distinct endpoints, both lie in each of the two actual groups, and each group contains only one omitted member. Consequently a spanning tree of these edges forces all h_a to be a single vertex h outside W. Since all deficient sites are represented, h is saturated.

For each a choose two distinct b∈H_a for which both image endpoints of ab are represented. Then in the regular tournament at a, neither b hits h, so h hits both chosen b. Thus f(ah) is exactly this pair J_a. At saturated h each flag a→b given by J_a joins leaves in one regular five-group. If the undirected connectivity component of v in this graph on W has size five, it fills the entire regular group at h containing v.

Now suppose v∈P has two regular groups contained in W∪{h}: H_v∪{h} and a fully represented five-group, whose union is W∪{h}\{v}. For every other a∈W either v∈R_a (a bad leaf at v), or v lies in H_a or a fully represented five-group at a. Also the group at h containing v is full inside W by the preceding connectivity test. Then every good leaf a in these two groups of v has its two extra slots in W∪{h}. Consequently no paired edge crosses the boundary of this set. Every actual tag at v has a source in W, because all residual leaves lie in W. Hence every outside good leaf belongs to a paired cycle, and outside groups are all undamaged (all deficient sites are in W). The standard paired-cycle geometry at a saturated center alternates two regular group labels, using at least three leaves of each; a five-group cannot meet two cycles. So each outside cycle exhausts two full groups, and the number of outside groups is even. The two inside groups give t_v even. This contradicts odd(v). This proof imposes no bound on other host vertices or groups.

The concrete certificate is the static CERT in the generator. It specifies H_a, the spanning tree of nine missing-image edges, the pairs J_a, and v=5. The known J arcs fill the group {1,2,5,6,8} at h. At v=5 the two groups are {1,2,3,9,h} and {0,4,6,7,8}; bad leaves are 0,1,2. For all other represented good leaves their group containing v is either H_a+h or one of the recorded full groups at a=4,7. The clause is the negation of the conjunction of these concrete hypotheses, including odd(5). The checker in clause() verifies the finite group sets, spanning connectivity, and h-group size, and generates the exact premises. The SAT solver is not trusted to infer the graph-theoretic implication. This single necessary clause eliminates the last base relaxation.

## 4. Reproduction and status

From sims/ using supplied Lean 4.36.0-rc2 and CaDiCaL 2.1.2:
    
    lean --trust=0 --error=hasSorry -DwarningAsError=true -c Mask594LRAT33.c Mask594LRAT33.lean
    leanc -O2 -o Mask594LRAT33 Mask594LRAT33.c
    python3 TwoCleanSupport56Agent74.py --checker ./Mask594LRAT33 --keep

The executed six cases and exact literal CNFs:

| mask | n | vars | clauses | LRAT steps |
|---:|---:|---:|---:|---:|
|10|5|9856|32461|6490|
|10|6|14588|48074|76260|
|18|5|9856|32461|5910|
|18|6|14588|48074|98672|
|20|5|9856|32460|6784|
|20|6|14588|48074|84517|

All six passed the compiled Lean Std LRAT checker, not just solver exit codes. Manifest SHA256 **1acf5bc76871bcf5e23ad01f2316e67d31fe9262da3388ee14fd1676d59e35ce**. Together with [A33's 48 support-four refutations](two-clean-support4-agent33.md), these exclude masks 10,18,20 completely in the counterexample setting, without using the erroneous A37 fixed-degree premises. The substantive new ingredient is the omitted-group completion parity implication, which may be reused at other sparse masks. The graph-to-CNF bridge and inherited lemmas remain author-level; an independent nonauthor graph proof review is needed. No original verified-problem count change.
