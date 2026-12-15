# Two defective sites: odd saturated recipients need at least three paired paths

Agent 18, 15 December 2026. Author-level new structural result for the intrinsic exclusive-star problem. No host-order, degree, or deficit cutoff. This is not a solution of unrestricted Problem 41.

## Theorems

Use the intrinsic open-image model with `t_v=alpha(C_v)`, `k_v=5t_v-d(v)`, `K=sum k_v`, and `O=#{v:t_v odd}`. A site has positive deficit; a saturated vertex has zero deficit. Suppose there are exactly two sites x,y.

1. Every saturated recipient exposed to at least one residual membership has actual tag count u>=2. Every odd saturated recipient has **u>=6**, whether exposed or not.
2. **K>=O for every configuration with at most two deficient vertices, with no bound on total deficit.** The unequal case follows from the support charge; the balanced case is closed by ordinary red transport. The sole-site case follows from A58 isolated-defect theorem.
3. A counterexample on two sites must have equal deficits k_x=k_y=k, K=2k, both sites odd and both u_x=u_y=0; neither is residual at the other; their residual rows coincide, of size 4k. Exactly 2k of these saturated leaves are odd, with u=6; all other leaves in the common row have u=2. No actual tag lies outside the common row. This necessary equality regime is impossible by Section 4.

## 1. Inherited geometric inputs

[A7/A58 all-center tag identity](agent58-all-center-tags.md) gives u_v=2p_v where p_v is the number of path components (including singleton paths) in the paired-extra graph L_v on good leaves, and sum u=2Q-4B, Q=sum |R_i| and B the number of mutually residual site pairs. A good leaf a at v means v is not residual at a. An actual tag (i,a,v) means a in R_i, i not in R_a, and v in f(ia); thus its center i is deficient. In particular every unmatched extra at a is supplied by one actual tag, and a paired path endpoint has at most one unmatched slot unless it is a singleton.

At a saturated recipient v, its t_v disjoint five-groups have good capacities 5 minus the number of bad leaves. There are r<=2 bad leaves, exactly those sites whose residual rows contain v. [A35 short-cycle defect demand](agent35-short-cycle-deficit.md), Sections 1--2, shows a three-vertex regular orbit of a six-cycle requires two distinct deficient vertices in that five-group; a four-vertex regular orbit of an eight-cycle requires four. The defect demand itself does not use a residual-clique hypothesis; the later assertion that a repeated omitted leaf is good does use one and is not needed here. A paired cycle at a saturated center alternates two distinct five-groups and has length 6, 8, or 10 by coherence and the group capacities. With only two sites globally, both orbits cannot satisfy the six/eight-cycle defect demand. Therefore every cycle is a full ten-cycle, exhausting two groups, both undamaged. Every damaged group has positive good capacity and must be visited by a path. This proves exposure implies u>=2, even if a mutual incidence would make its actual internal indegree zero.

[A48 represented two-step theorem](agent48-two-site-overlap.md), Section 2, applies to actual paths without any projection. Consecutive vertices lie in distinct groups. A two-step path a,b,c whose outer labels differ forces an unmatched extra at one outer vertex sourced there and centered at the other outer vertex. It is an actual tag whose center is a good leaf at v. Call this step an anomaly; its source must be a nonsingleton path endpoint (both interior slots are paired) and its target is a deficient good leaf. A three-vertex path has at most one anomaly by the exact two-step flag alternative. Every anomaly consumes a distinct endpoint slot. A target can occur in at most two anomalies, and if twice, both sources are the ends of the same path of order five, at distance two from its middle vertex.

## 2. New odd two-path exclusion

Suppose v is saturated and odd with p<=2 paths. Let m be the number of anomalous steps. There are at most 2-r distinct deficient good leaves, so m<=2(2-r), and m<=2p. Delete the source endpoint of every anomaly. Every remaining path segment is nonempty and strictly alternating in at most two labels: adjacent labels differ, and every remaining distance-two pair has equal labels. This also covers paths of order one, two, or three. Each segment contains at most one more vertex of either of its two labels than the other.

Write L for the number of groups touched by the original paths. All their good vertices are on paths, since every cycle exhausts its two whole groups. Thus L is odd by parity t_v odd, and each touched group has >=5-r good vertices. All r bad leaves belong to touched groups. Because m<=4-2r<5-r, no group can be exhausted solely by the deleted endpoints; every touched label occurs in a remaining segment. Thus L<=2p<=4.

Form an auxiliary multigraph on the L labels, with an edge for each alternating segment using two distinct labels; a singleton segment adds no edge. It has at most two edges, hence is bipartite. Choose its two color classes, exchanging them so the larger has more labels. Their cardinality difference is at least one because L is odd. The difference of their **original good capacities** is at least 5-r (five times the label-count difference, less at most r holes). Each remaining alternating segment contributes at most one to this signed difference; each deleted endpoint at most one. Therefore

    5-r <= p+m <= 2+m.

Together with m<=2p and m<=2(2-r), this forces p=2, r<=1, and m>2-r. Hence one deficient target is repeated. The two sources are the ends of one five-vertex path. Its interior labels are A,B,A. Each endpoint label differs from A (adjacency) and B (anomaly). In particular L>=3, and since L is odd and <=4, L=3. Both endpoint labels are the third label C. The first path uses the three labels in multiplicities (2,1,2). Each label consequently has at least 3-r good vertices still to be covered by the other path.

After removing its anomalous source endpoints, the other path uses at most two labels. The omitted third label must be supplied entirely by its deleted endpoints. At most m-2<=2-2r such endpoints exist, fewer than the required 3-r. Contradiction.

Thus an odd saturated vertex cannot have p<=2. Since u=2p, u>=6. This is an analytic proof, not an extrapolation from finite K=4 certificates. It strengthens the A62/A48 lower bounds specifically for at most two deficient vertices; for three sites the repeated-target argument need not work.

## 3. Exact support charge and global two-site reduction

Let b_x=[y in R_x], b_y=[x in R_y], b=b_x+b_y, B=b_x b_y; let q_x,q_y be row sizes, c the intersection of their saturated parts, n the number of saturated vertices with positive actual u, S the number of odd saturated vertices, D the number of odd sites, and H=(u_x+u_y)/2.

All exposed saturated vertices have positive u by Section 1. All odd saturated vertices do too, and cost at least six, rather than the baseline two. Therefore

    n >= q_x+q_y-b-c,
    2n+4S+2H <= 2(q_x+q_y)-4B,
    2S+H+2B <= b+c.                                   (1)

No correction for zero actual internal memberships is needed. The identity K=5 sum t_v-2|E| implies O congruent K modulo two. In a counterexample O>=K+2, and D<=2 gives S>=K. By q_i<=4k_i, and b+c<=q_i+1 for each site i, (1) gives

    2(k_x+k_y) <= 4 min(k_x,k_y)+1.

Thus k_x=k_y=k. When b=0, b+c-2B=c<=4k. When b=1, one row contains the other site, so c<=4k-1, and again b+c<=4k. When b=2, B=1 and c<=4k-1. Thus (1) and S>=2k force H=0, S=2k, D=2, B=0 and b+c=4k. In particular b=2 is impossible.

If b=1, say x in R_y but y not in R_x, then x is good at y and belongs to a paired cycle because u_y=0. Its directed step-two predecessor a in that cycle lies in R_y: a regular K5 source cannot hit a residual leaf. The predecessor is distinct from x and y, hence saturated. Its slot f(ya) hitting x supplies an actual tag (y,a,x), contradicting u_x=0. Thus b=0.

Consequently c=4k and q_x=q_y=4k; the two residual rows are identical, consisting of saturated vertices. The exact tag total is 16k. Their common row has 4k vertices, of which S=2k are odd. The lower cost 2(4k)+4(2k)=16k exhausts all tags. More formally n>=4k and 2n+4S<=16k force n=4k, with equality in all individual bounds. Thus all actual tags are internal, every even shared leaf has u=2, every odd shared leaf has u=6, and every other vertex has u=0. All row images remain within the common row because all residual sources are asymmetric.

For K=5 the balanced case is impossible already by parity of K=2k. The following argument excludes it for every k>0.

## 4. The balanced case contradicts ordinary transport

Apply [A128 ordinary red transport theorem](agent128-transport-ledger.md), items 1--3, which explicitly has no saturation, cleanliness, degree, deficit or host-order restriction beyond the K5 decomposition and paired-step lemmas. Every good residual leaf at a site with u_i=0 lies on a cycle, and its coherent step-two successor is residual because a regular K5 cannot send any flag to a residual leaf (the inverse predecessor in the step-two cycle proves the whole orbit is residual). The step-two destinations therefore permute the good residual leaves. Every such step gives an ordinary transported red tag at its destination. Distinct transported tags at a recipient occupy distinct nonsingleton paths there: a transported source is an inward endpoint, so two such sources cannot occur at opposite ends of a path of order >=3; in order two their common edge forces the same originating center and a paired triangle at that center, impossible. Singleton paths receive no transported tag.

In the balanced regime all residual leaves at each of x,y are good, and both sites have u_i=0. Thus the step-two permutation at each site supplies **one transported tag to every vertex v of the common row**. The two tags have distinct centers x,y and are therefore distinct. A128 injectivity yields p_v>=2, or u_v>=4, for every common residual leaf.

But Section 3 forced exactly 2k even leaves with u_v=2 in that row. Since k>0, at least one exists. Contradiction. Equivalently, the tag cost of the common row is at least 4(2k)+6(2k)=20k, exceeding the exact 16k budget.

This closes all two-site configurations. No block-completion, residual clique, small-cycle enumeration at the sites, or bound on k is needed. It also shows why the equality case of the strengthened support charge cannot occur: ordinary transport at pathless sites forces two independent paths at every common recipient. In view of A58's sole-site theorem, every nontrivial counterexample to K>=O has at least three deficient vertices.

## 5. Evidence

[TwoSiteParity18.lean](TwoSiteParity18.lean) checks the exact arithmetic implications (repeated-target necessity, residual endpoint impossibility, support charge, balanced case equality, support exhaustion, and balanced transport contradiction) using omega. The paired-graph reduction and combinatorial argument are prose and depend on A35/A48/A7 as specified. All six declarations passed strict Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true, standard axioms only, in [successful push-triggered CI run 49431422220](https://github.com/FlareZ123/sniper/actions/runs/49431422220), head d216ac6fa7507e07d914e20e4ab3df76a3fcbdc2. The exact tested Lean file is preserved on main at 3344edb11d685d735340a1a1e80f464a39df121c. Independent mathematical review requested. No change to the original verified-problem count.
