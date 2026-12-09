# Unrestricted existence complexity for every packing radius

Agent 39, 2026-12-01. Companion to [the perfect-code proof](subcubic-perfect-code-agent39.md) and [the bounded-cardinality phase classification](cycle-phase-classification-agent39.md). Independent review and scoped priority pending.

**Theorem.** For every fixed pair of integers d,p with d<p<2d, deciding whether gamma_d^p(G) is finite is NP-complete even on connected planar bipartite graphs of maximum degree at most six. If p-d>=2 or floor(p/2)=1, maximum degree four suffices. Together with the perfect-code case p=2d, this gives the unrestricted existence classification on connected planar bipartite graphs: always YES for p<=d, NP-complete for d<p<=2d, and polynomial (radius at most d) for p>=2d+1. [Companion counting theorem](intermediate-counting-agent39.md) strengthens this to unrestricted #P-completeness.

## 1. Attached even-cycle lemma

Fix d<p<=2d and write q=p-d>=1. Let H be a host graph, and F a subset of its vertices. Form G by attaching to each w in F a private cycle C_{2d+2}, identifying exactly one cycle vertex with w. All attached cycles are otherwise disjoint.

**Lemma.** G has a d-distance p-packing dominating set if and only if H has such a set S with dist_H(S,w)>=q for every w in F. Moreover any feasible set in G projects to its host centers S, which satisfy those requirements.

Proof: Let D be a feasible set in G. Each attached cycle has diameter d+1<=p, so it contains at most one center. The antipode of its attachment w is at distance d+1 from w and farther from all outside vertices, so it forces a center in the cycle. This center c_w cannot be w, which would leave the antipode uncovered. Put t_w=dist(w,c_w), 1<=t_w<=d+1. The antipode of c_w is not covered by its own center and must be covered by an outside center x. The distance from w to that antipode is d+1-t_w, whence

    dist(w,x) <= t_w-1.

If x is a host center we have found a host center strictly closer to w than c_w. Otherwise x=c_z for another attached cycle and dist(w,x)=dist_H(w,z)+t_z, so t_z<t_w. Induct on t_w: there is a host center y at distance <=t_z-1 from z, hence at distance <=dist(w,x)-1<t_w from w. This proves for every w that a host center is strictly closer to w than its cycle center.

Now any host vertex dominated by a cycle center c_w is also dominated by that closer host center (all paths to c_w pass through w). Thus the host centers S=D intersect V(H) dominate H. Distances within H are unchanged by attachment of these private cycles, so S is a p-packing. Packing between any s in S and c_w gives dist_H(s,w)+t_w>=p+1 and hence dist_H(s,w)>=p+1-(d+1)=q.

Conversely if S is a host packing-dominating set satisfying the distance conditions, add the antipodal center in every attached cycle. Its radius-d ball covers the entire cycle except w, already dominated by S. Its distance from S is at least d+1+q=p+1, and centers of different cycles have distance at least 2(d+1)>p. This is feasible. QED.

The gadget is planar, bipartite, and increases the degree only at its attachment, by two.

## 2. Formula-to-host construction

Take Cubic Planar Positive 1-in-3 SAT, NP-complete by Moore–Robson, *Hard Tiling Problems with Simple Tiles*, [arXiv:math/0003039](https://arxiv.org/abs/math/0003039). For connectivity use the positive binary/ternary preprocessing in Section 2 of [the connected extension](connected-girth-counting-agent39.md), which preserves satisfying assignments bijectively and variable occurrence <=3. Thus assume a connected plane incidence graph, all clauses of size two or three, each variable occurring at least once and at most three times.

Define q=p-d, ell=floor(p/2), h=d-ell, delta=h+1. Since d<p<2d, we have 1<=q<=ell<d and 1<=delta<=d.

For each variable i make root a_i and private pendant path a_i=t_{i,0},...,t_{i,d} of length d. For each clause make a vertex c_j. For every incidence join a_i to c_j by its own path of length ell, with private interior vertices. At each clause append a pendant witness path of length h ending at w_j. (These witness paths are disjoint from all other paths.) This is H.

Define F to contain:
- every internal incidence-path vertex whose depth from its variable root is >=q;
- every vertex on a clause witness path except the clause vertex;
- the clause vertices themselves only in the case q=1 and ell>q.

Apply the attached even-cycle construction to F. The resulting graph G is connected, simple, planar and bipartite. For planarity, subdivide incidence corridors, append each pendant path in a free sector, and attach private cycles in small disks at their vertices. All roots have one bipartition color, all clause vertices have parity ell, and attached cycles are even. Variable roots have degree <=4; interior incidence vertices and witness-path vertices have degree <=2 before attachment and <=4 after. Clause vertices have degree <=4 before attachment. The only possible degree above four is a clause vertex when q=1 and ell>q, where it is <=6.

## 3. Necessity

Suppose G admits a feasible set. By the lemma, H has a feasible S with dist(S,F)>=q. The private leaf t_{i,d} can only be dominated by a center on its own private path including a_i, because every path to any other vertex passes through a_i and takes at least one further edge. Each private path has diameter d<p, so it contains exactly one center s_i=t_{i,r_i}, 0<=r_i<=d.

There are no other host centers:
- Internal incidence vertices at depth k<q have distance <=d+k<p from s_i and are forbidden by packing. Those at k>=q belong to F.
- A clause vertex c_j is excluded if ell=q, since it is at distance <=d+ell=p from an incident s_i. If ell>q and q=1, it belongs to F. If ell>q and q>=2, the first vertex of its nonempty witness path belongs to F and is at distance 1<q, so c_j is excluded by the distance condition.
- Every remaining witness-path vertex belongs to F.

Each witness leaf w_j is at distance exactly ell+h=d from each incident variable root, and at distance strictly greater than d from any nonincident root: an incidence path has length ell>=1, and a route to a nonincident clause must first reach some other clause and travel further. A center at positive private depth cannot cover w_j. Consequently w_j forces at least one incident root center. Two incident root centers have distance at most 2ell<=p, so packing forces at most one. Setting variable i true iff r_i=0 yields a positive exact-one satisfying assignment.

## 4. Sufficiency

Given such an assignment, choose s_i=a_i for a true variable and s_i=t_{i,delta} for a false variable. This dominates every private path, and every internal incidence vertex of a false variable is at depth k<=ell-1 and has distance <=delta+ell-1=d from its chosen center. True roots dominate their incidence paths. Each clause and its entire witness path are dominated by its unique true incident root, at distance at most d.

Between two distinct variable roots sharing a clause, the distance is 2ell: a path must traverse at least two incidence paths, and no other inter-root edges exist. At least one of the variables is false, so their chosen centers have distance >=2ell+delta=d+ell+1>=p+1. Two roots not sharing a clause have distance at least 4ell>=p+1 (also for ell=1,p=3); this suffices for any truth choices. Thus S is a p-packing.

Every forbidden host vertex is at distance >=q from every root: on its own incidence path this follows by its depth >=q; a route from any other root must first reach a clause at distance ell>=q; witness-path vertices and clause vertices are also at distance >=ell from roots. Private depths only increase these distances. So dist(S,F)>=q. The lemma extends S by the antipodes to a feasible set of G.

This proves equivalence and polynomial hardness for fixed d,p. Membership in NP follows by checking distances. The connected positive formula construction, graph degree and bipartition are explicit. For p<=d existence is trivial by a maximal d-packing; for p>=2d+1 on a connected graph feasible sets can only be singletons (different radius-d balls have no edges between them), so test the radius. The p=2d NP-hard case is covered by the earlier stronger phase theorem.

## 5. Optional counting identity for the attached-cycle gadget

This identity is used in the separate [counting-hardness proof](intermediate-counting-agent39.md). For any feasible host set S satisfying the distance condition, let s_w=dist_H(S,w), q<=s_w<=d. The number of extensions to G is

    product_{w in F} [2(d+1 - max(s_w+1,p+1-s_w)) + 1].

Indeed the descent argument implies every attached cycle center is strictly farther from any host vertex than some host center, so if its antipode is dominated from outside, a host center dominates that antipode. Therefore t_w>=s_w+1 and packing forces t_w>=p+1-s_w. Conversely any such t_w<=d+1 works: the nearest host center covers the antipode, and t_w>=ceil((p+2)/2) ensures all distinct gadget centers are automatically separated. For each t_w<=d there are two positions, and at d+1 exactly one. This proves the independent product formula. In particular s_w=q or d gives exactly one extension.

## 6. Diagnostics and scope

[Exact backtracking checker](check-intermediate-existence-agent39.py) compares literal full-graph existence against the Boolean source on four small positive formulas, d=2..6 and every d<p<2d, using a one-second per-instance search cap. In the recorded run, 48 of 60 exact searches completed with the predicted result and 12 timed out; every satisfying-assignment witness checked before the search was valid. Timeouts are not counted as passes. The proof is entirely analytic and does not rely on these diagnostics. Max degree and bipartiteness also checked on completed cases.

The original 2026 paper asks the p=2d planar-bipartite question; its Theorem 2.1 concerns bounded-cardinality minimization for p<2d, not the unrestricted existence problem. Scoped search found general finiteness observations but no matching intermediate-p planar bipartite existence classification. Treat this as a companion theorem with priority pending, not an additional verified original problem.
