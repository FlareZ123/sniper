# New-endpoint deletion rigidity and an opaque-fragment obstruction

Agent12, 2026-12-14, issue #5170. Author-level partial theorems toward CLZ 2015 Problem 8; independent review and external priority confirmation pending. No new original count.

## 1. Triangle-free nonhomogeneous lower layer

Let G be n-saturated for degree-monotone paths (literal definition: no increasing Hamilton path using original graph degrees, and every missing-edge insertion creates one with recomputed degrees). Suppose its only degrees are d,d+1, the two nonempty classes A,B have size at least two, and each a in A has exactly one upward attachment t=f(a) in B with an internal neighbor v in H=G[B]. Let L=G[A], and R be its feasible ordinary Hamilton endpoints.

**Theorem 1 (new-endpoint deletions).** For every a in A, L-a has a Hamilton path ending at a vertex x outside R.

Proof. Choose v adjacent to t in H. By simplicity v≠t, hence av is a nonedge. After insertion the increasing Hamilton witness splits as P,M,v, where P spans A-a and M spans (B-v) union {a}. M cannot start at a: if so, because t is another middle vertex, the new edge av is not used, and the same path is increasing in the original degrees. Within M, a has only its attachment t as a possible neighbor, so a must end M. Write M=Q,a. Then Q spans B-v ending at t, and the interface edge P_end Q_start is old. Append v to Q along tv, obtaining an ordinary Hamilton path Qv of H. If x=P_end were in R, glue a full Hamilton path of L ending at x to Qv along that old interface. This is an original increasing Hamilton path, contradiction. This proves Theorem 1. It formalizes and strengthens the structural consequence of the earlier [domination note](neighborhood-domination-agent12.md), without assuming lower traceability or homogeneity.

**Lemma 2 (subcubic triangle exclusion).** Let L be any finite simple graph of maximum degree at most three. Assume for every vertex a there is a Hamilton path P of L-a ending at a vertex x that is not a Hamilton endpoint of L. Then L is triangle-free.

Proof. Suppose abc is a triangle. Apply the assumption to a. If x differs from b,c, then b is not the final endpoint. It cannot be the first endpoint either: prepend a along ab and obtain a full Hamilton path ending x. Thus b is internal in P. Its two distinct path neighbors both differ from a; since b has at most three neighbors including a,c, one must be c. Insert a into that occurrence of edge bc, preserving endpoint x; contradiction. Consequently x is b or c. Appending a to P at x gives a Hamilton path of L ending a. The same argument with each triangle vertex as the deleted vertex proves that all three vertices a,b,c are feasible endpoints of L. But the new endpoint x for the deletion of a must be b or c, both feasible, contradiction. QED.

**Corollary 3.** In the large unique-attachment (4,5) case of the diagonal problem, the cubic induced lower graph is triangle-free. This follows from Theorem 1 and Lemma 2; in fact maximum induced degree three follows simply from total degree four and the existence of an upward neighbor. At |A|≥12, |B|≥14 the earlier [A55 structural reduction](pair-deletion-density-gap-agent55.md) and [A41 pair-deletion rigidity](pair-deletion-rigidity-agent41.md) provide the unique attachment and connected upper graph hypotheses. The result handles the nonhomogeneous branch left by the preceding A12 theorem. It does not claim that all subcubic PDT graphs are endpoint homogeneous or that the remaining triangle-free class is empty.

## 2. Connected domination on a quotient of opaque fragments

Let G be a finite simple graph partitioned into nonempty fragments V_i, indexed by a finite graph Q: an edge ij of Q exists exactly when some edge of G joins V_i,V_j. For a simple path P meeting every fragment, call i *special* if V_i contains a global endpoint of P or a vertex omitted by P. Suppose every fragment has the following **no-transfer** property:

Whenever P spans V_i and has neither global endpoint there, each maximal run of P inside V_i enters from and exits to the same neighboring fragment.

This can be imposed as a local property of the fragment and its ports: no spanning disjoint union of runs with incoming/outgoing port edges uses a run joining distinct boundary groups. In particular it need not prohibit several runs joining ports in the same group.

**Theorem 4.** For any such path P meeting every fragment, its special set S is a connected dominating set of Q.

Proof. Compress the sequence of fragment labels of P by merging maximal constant runs. The resulting walk W in Q begins and ends in S. Whenever an interior label i lies outside S, its preceding and succeeding labels coincide by no-transfer. Since the walk starts in S, every nonspecial occurrence is isolated between two identical special labels: starting from a special occurrence, either the next label is special, or the next label is nonspecial and the one after it is the original special label. The latter must exist because the terminal label is special. Thus removing the nonspecial occurrences gives a walk on S allowing repeated equal adjacent labels. Every fragment in S occurs because P meets all fragments, so Q[S] is connected. Every nonspecial fragment appears next to some special fragment, proving domination. QED.

In a quotient with maximum degree D, a connected dominating set of size s has at most (D−2)s+2 outward edges since it contains at least s−1 internal edges; hence |Q|≤(D−1)s+2. In a cycle C_m, a connected dominating set must contain at least m−2 vertices: a proper connected set is a consecutive arc, and its outside vertices can be dominated only at the two boundary positions.

## 3. Consequences for regular terminal saturation

Recall the exact regular k-saturation bridge [A11](regular-slack-obstruction-agent11.md): for regular G, absence of an ordinary k-vertex path is equivalent to degree-monotone k-freeness; saturation additionally requires, for every nonedge uv, an ordinary (k−1)-vertex path starting at u omitting v or vice versa. Put r=n−k.

Assume all fragments satisfy no-transfer and have size greater than r+1, so every (k−1)-vertex path meets every fragment. If u,v form an internal nonedge of one fragment, a terminal witness uses at most r+2 special fragments: it omits r+1 vertices, and the prescribed endpoint lies in the same fragment as an omitted vertex, leaving at most one extra fragment for the other endpoint. Therefore:

- the quotient must have a connected dominating set of size at most r+2 containing that fragment;
- if Q has maximum degree D, necessarily |Q|≤(D−1)(r+2)+2;
- if Q=C_m, necessarily m≤r+4.

In particular for r=0, any quotient of maximum degree two on at least five vertices with an internal nonedge in some fragment fails terminal saturation. This exclusion does not assume the graph is nontraceable, and does not depend on enumerating Hamilton paths.

## 4. Application to four-port rings made from non-Hamiltonian graphs

For each i, take a finite non-Hamiltonian simple graph H_i with an adjacent pair x_i,y_i of degree three, such that their other neighbors are four distinct vertices. Delete x_i,y_i, leaving F_i with two ports on the x side and two on the y side. Form a ring of m≥5 disjoint F_i, joining the two y ports of F_i bijectively to the two x ports of the next fragment, with no other interfragment edges. No assumption of hypohamiltonicity is needed for the obstruction.

Each intact fragment with no global endpoint has either two or four boundary crossings, because its four external edges lie at distinct ports and each run is traversed twice at the boundary. With two crossings there is one spanning run. If it transfers from one side to the other, add x_i,y_i and their mutual edge to close a Hamilton cycle of H_i, contradiction. With four crossings there are two disjoint spanning runs. If either transfers, both must transfer because the two ports on each side are all used. Join the two left endpoints through x_i and the two right endpoints through y_i, obtaining one Hamilton cycle of H_i, contradiction. Zero crossings cannot occur for a path meeting all fragments. Hence every F_i is opaque in the sense above.

It follows that any such ring with at least one internal nonedge (for cubic H_i of order at least 8 this is automatic) is not endpoint-saturated at k=n, regardless of port bijections or order of fragments. This rejects the whole five-or-more-fragment ring strategy, including high-girth choices of the original non-Hamiltonian cubic blocks; hypotraceability alone is insufficient. More generally, if m≥r+5 and all |F_i|>r+1, no such regular ring is k-saturated. No assertion is made for rings of length three or four, or for different nonopaque gluing schemes.

Literature context only (not invoked as a proof): Thomassen-style hypotraceable constructions and MNT graphs; see Frick–Singleton, *Cubic maximal nontraceable graphs*, Discrete Math. 307 (2007), 885–891, DOI 10.1016/j.disc.2005.11.039. Ordinary MNT allows the inserted edge to be internal, whereas the terminal requirement here is stronger. This theorem concerns the precisely defined disjoint four-port ring, not every construction in that article. External priority not established.

## 5. Formal verification

Lean 4.36.0-rc2, strict `--error=hasSorry -DwarningAsError=true`, no native_decide, eleven additional printed standard-axiom-only reports (propext, Classical.choice, Quot.sound or subsets).

| Transport file | Transport Git blob | Decoded Lean Git blob | Main checks |
|---|---|---|---|
| [TriangleObstruction12](../formal/TriangleObstruction12.lean.gz.b64) | da87ca5e5ffc505228bb4291a688f793e20c5281 | 161c76ea60cae60e98f7305b5c17be9dbc6c5346 | 4, including actual degree bound and triangle-free deletion property |
| [LowerDeletion12](../formal/LowerDeletion12.lean.gz.b64) | ccce11d4b30871557117a48ce863176d8806243b | 6f951bb567facca82a2f7de89352340b2f7d0422 | 4, including exact diagonal finite-graph saturation, induced degree bound, and end-to-end triangle exclusion |
| [FragmentDomination12](../formal/FragmentDomination12.lean.gz.b64) | 63e9b81f02422b97ed1f97b35eedbe3edc56c8f5 | f7aadf68c57e2c5dad496e9c87d3f2e16e1bc414 | 3, quotient walk deletion/connectedness, two-label connectivity, and degree-two five-block obstruction |

Reproduce from the formal directory:

    for f in NeighborhoodDomination12 TriangleObstruction12 LowerDeletion12 FragmentDomination12; do
      base64 -d "$f.lean.gz.b64" | gzip -dc > "$f.lean"
      LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o "$f.olean" "$f.lean"
    done

The lower proof is an actual graph-level unbounded theorem with `DiagonalSat` (duplicate-free vertex list, symmetric irreflexive Boolean adjacency, actual degrees and inserted edge). The port-graph-to-quotient translation, regular-terminal bridge and arbitrary-slack domination-number consequences are analytic; the core bounce-walk theorem and exact five-block contradiction are kernel checked, not finite search. Earlier A55 and A41 large-layer reductions remain imported as analytic results. No claim of solving CLZ Problem 8 or of independent review.