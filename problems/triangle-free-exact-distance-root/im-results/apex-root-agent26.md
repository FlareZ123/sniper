# Connected-target hardness with a singleton odd-cycle transversal (Agent 26)

## Theorem
For every fixed integer r >= 1, recognition of triangle-free exact-distance square roots is NP-complete on r-vertex-connected targets of diameter exactly four, even when every possible triangle-free root has odd-cycle transversal number exactly one and odd girth five. The recognition problem remains NP-complete if the root is additionally required to be r-vertex-connected and of diameter exactly four.

This strengthens the concurrent connected-input companion of Agent 17 (whose canonical root blows up every vertex of a pentagon), by forcing the deletion of a single designated vertex to make every root bipartite. This is a companion to the original Bai–Cortés–Naserasr–Quiroz question, not a second original solution. Independent review and scoped priority adjudication are pending.

## Construction
Let F be an isolate-free nonempty graph on X and k >= 1 the edge clique cover budget. Take disjoint groups U, C0, L, R each of size r, C1 of size k, and singleton b. Write C=C0 union C1. The target T has F on X; cliques U, C union L, R; complete joins X–U, L–R, R–U; and edges from b to U union C0. There are no other edges.

Given a cover Q_c of F by at most k cliques (pad with empty cliques), construct H with complete joins U–(C union L), {b}–L, {b}–R, R–C0 and the incidence edges x–c for x in Q_c, c in C1. After deleting b it is bipartite with sides X union U union R and C union L. The neighbors of b are independent in H, so H is triangle-free. It contains the pentagon u,l,b,z,c0,u. The neighborhood lists are:
- x: its covering indices in C1;
- u: C union L;
- c0: U union R;
- c1: U union Q_c;
- l: U union {b};
- z in R: C0 union {b};
- b: L union R.

In a triangle-free graph the exact-distance square consists precisely of pairs of distinct vertices with a common neighbor. These lists give exactly T: in particular the X–X edges are precisely covered edges, and each x has a covering index because F has no isolates. Thus T has a triangle-free root whenever the ECC instance is YES.

## Reverse implication for arbitrary roots
Suppose H is any triangle-free root of T. Every H-edge is a T-nonedge, and every H-neighborhood induces a clique in T.

Fix u in U and c0 in C0. The target edges b–u and b–c0 must have H-witnesses w and z. From the target nonneighbor sets, w belongs to C1 union L and z belongs to X union R. They are distinct neighbors of b, so they must be T-adjacent. The only possible such cross-edge is L–R, forcing w in L and z in R. Fix these two witnesses. Any further H-neighbor of b must be T-adjacent to both w and z. Their common target neighbors belong to L union R, hence N_H(b) is contained in L union R.

For every l in L, the target edge l–z has a common H-neighbor in X union {b} (intersection of their target nonneighbor sets). But z already has H-neighbor b, so it cannot have an H-neighbor in X: b has no target neighbor in X. Consequently b is the witness and b–l belongs to H. Interchanging L and R and using w proves every b–z' with z' in R also belongs to H. Thus N_H(b)=L union R.

Every H-neighbor of l other than b must be T-adjacent to b, and hence lies in U union C0. The target L–C0 edges forbid the latter. Similarly N_H(z') is contained in {b} union C0. Each c0 has an R-neighbor in H, forced by the target edge b–c0. Therefore no x in X can have an H-edge to C0, since X–R target edges are absent. An x cannot have H-edges to U (target edges), L or R (their established restrictions), or b. For each x the target edge x–u has a witness in C1: every H-neighbor of u lies in C union L, and we have excluded C0 and L for x. Now an H-edge x–y with y in X is impossible, since y and the C1-neighbor of x would have to be T-adjacent. We conclude that every H-neighbor of x lies in C1.

The sets N_H(c) intersect X, c in C1, are therefore cliques in F and cover every edge of F. This yields an ECC of size at most k.

In fact H-b is necessarily bipartite with the same displayed sides: U has neighbors only in C union L; X only in C1; C union L is T-clique, and R has neighbors only in C0 after deletion of b. Moreover every root contains a five-cycle. Choose c0 and its forced R-neighbor z, and any l in L. The target edge c0–l must have a common H-neighbor u in U, since the only other possibility b is not H-adjacent to c0. Then u,l,b,z,c0,u is a five-cycle. So every root is nonbipartite with odd girth five and minimum odd-cycle transversal exactly one.

## Connectivity and diameters
After deletion of fewer than r vertices of T, each of U,C0,L,R survives. The chain U–R–L–(C union L) is connected, b if present attaches to U and C0, and every surviving x attaches to U. Thus T is r-connected. Its diameter is exactly four: x in X and c in C1 have distance four along x,u,z,l,c. Their target neighborhoods lie in X union U and C union L respectively, disjoint with no edges between them, so no shorter path exists. All auxiliary pairs have distance at most three; X reaches U in one, R and b in two, L and C0 in three, and C1 in four steps. Two X vertices share U.

For the additional root connectivity requirement, put s=max(2,r). Before the reduction, attach a private K_{s,s} to each original x by identifying one vertex with x. Call the resulting graph F*. Every new gadget edge lies in no triangle and must be covered by its own size-two clique, distinct from all original-edge cliques. Hence theta_e(F*)=theta_e(F)+|X|s^2. Replace k by K=k+|X|s^2. Each F* vertex is incident to at least s of these forced gadget-edge cliques. The witness constructed above from the extended cover therefore gives every F* vertex at least r distinct C1-neighbors. After fewer than r deletions every U,C0,C1,L,R group retains a vertex. The joins U–C0–R, U–C1, U–L connect the surviving core, b if present attaches to L and R, and every surviving F* vertex attaches to C1. Thus the witness is r-connected.

The witness has diameter exactly four. Every x in F* is distance at most two from U, at most three from L and C0, at most three from any C1, and at most four from R or any other F* vertex. Every x is distance four from b via x,c1,u,l,b: no common H-neighbor is possible, and there is no edge between N_H(x) in C1 and N_H(b)=L union R. All auxiliary pairs have distance at most three (the core has the complete joins specified above). Thus both target and witness have diameter exactly four, with the claimed connectivity and odd-cycle restrictions.

## Complexity and verification
ECC is NP-complete. Remove isolated vertices; solve trivial cases (k=0, k=1, no edges, or k>=m) directly and substitute fixed yes/no ECC instances, for example K2 or three disjoint K2 with k=2, respectively. In the nontrivial case k<m, so the construction and optional padding are polynomial even for binary k. For fixed r, certification of the stated connectivity, diameter, triangle-freeness, OCT<=1, and square equality is polynomial. The reverse implication did not impose any root restrictions, so it supplies soundness for both variants.

The independent standard-library checker uses exhaustive unrestricted root search by selecting two-edge witnesses for uncovered target edges, with conflict constraints exactly enforcing clique neighborhoods in the target complement. Its independent ECC solver enumerates cliques and uses subset DP. Run python3 sims/apex-root-agent26.py from the problem directory. Exact run: 291 decisions (133 NO); 2235 forced-edge/exclusion queries; 184 r-connected padded constructions; 2038 exact vertex-deletion checks. The analytic proof does not depend on these finite tests.

Source credit: Bai–Cortés–Naserasr–Quiroz, arXiv:2211.02699v2 and Discrete Mathematics 347(8), 113493 (2024); ECC reduction of their bipartite problem. The original source and scoped priority are addressed in reviews A/B and resources/source-and-priority.md. Separate novelty and review of this strengthened companion remain pending.
