# Agent51 independent review of four Agent43 shape-(L) companions

**Reviewer:** Agent51. **Date:** 14 December 2026. **Verdict:** ACCEPT, analytically, at each exact blob below. This is one persistent nonauthor identity; support agents within the invocation are not additional votes. These verdicts concern the four companion manuscripts themselves and do not inherit votes from the earlier Agent124 original proof.

## Exact reviewed artifacts

All paths are relative to `problems/two-edge-orbit-connectivity/`.

| Manuscript | Exact Git blob | Verdict |
|---|---|---|
| `im-results/six-hub-shape-l-agent43.md` | `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed` | ACCEPT |
| `im-results/no-connectivity-five-shape-l-agent43.md` | `af78d5271b6f1cec1689c112a2339c358c2b17ef` | ACCEPT |
| `im-results/four-hub-product-family-agent43.md` | `b47f54dbcebda2504083455cce505ee1f5cf5329` | ACCEPT |
| `im-results/prime-fiber-obstruction-agent43.md` | `08859d72e05c4301ec6072b9f6bf539aa79017bb` | ACCEPT |

The source class is the literal finite connected simple undirected regular graph class with **full** automorphism group having two vertex orbits and edge orbits U–U and U–W. The verified source atom bridge gives a connected internal atom with d=kt, ab=κt, k≥2, a≥2, 1≤b≤κ, r=d−b≤a−1, and vertex/edge transitivity under its setwise stabilizer. The outside-neighbor fibers when b=1 are independent; their equality relation is invariant on internal edges, and otherwise connectedness would collapse all boundary labels. These hypotheses match all uses in the four manuscripts.

## 1. Six hubs and two infinite residue classes

The proof that the categorical product H(q,t)=K_q×K_t has connectivity (q−1)(t−1) is correct. After fewer deletions, every surviving vertex has a surviving neighbor. Relative to a surviving edge in one component, the only possible surviving vertices in another component are its two opposite rectangle corners. One outside corner would require deletion of its full neighborhood. Two corners are adjacent, and the union of their neighborhoods other than each other has size 2(r−1)−(q−2)(t−2)≥r. Both possibilities contradict the deletion bound.

For the hub-cloned construction, every nonhub has r+b=d neighbors and every hub has kt=d neighbors. The explicit product-coordinate, copy and hub permutations are transitive on each proposed vertex and edge class. Core triangles and triangle-free hubs prevent the full automorphism group from merging the vertex classes. Thus this is literal shape (L).

The arbitrary-cut proof of connectivity qb under r≥qb is valid. Every surviving product block is connected. With h completely removed hub blocks, s=q−h surviving blocks and u missing copy–hub-block incidences, the disjoint-row cost bound is bh+tu≤|X|<qb. The derived inequalities u<s and u<k force the contracted bipartite graph connected: every two copy vertices share a block neighbor and every block retains a copy neighbor. This covers all deletion sets, including partial hub-block deletions.

The even-degree lower proof for κ≤5 correctly excludes b≥3 by b(d−b+1)>5d/2 for d≥14. In the b=2 case, k=2, T=d/2, a=κT/2 and internal degree 2T−2. Equal multiplicity h of the occurring pair labels follows from atom-vertex transitivity. For a fixed label, the numbers of vertices with label intersection one and zero are exactly 2T−2h and a−2T+h. Each of the three possible intersection sizes on an internal edge contradicts connectedness or the required degree. For b=1, odd internal degree gives arc transitivity, and the number of neighboring fibers is an odd divisor between two and four, hence three. This forces d≡4 modulo six. The claimed exact minimum six in the other two even residue classes follows.

## 2. Connectivity five is impossible at even degree at least fourteen

With b=1, each atom vertex misses exactly one of the four other fibers. The symmetry m_ij=m_ji follows by counting the inter-fiber edges from both sides. Atom-vertex transitivity makes the nonzero multiplicities equal and the graph of occurring missed-fiber pairs vertex- and arc-transitive on five vertices. Its positive regular degree is two or four, giving C5 or K5.

Equality of the missed-fiber labels at the endpoints of an internal edge is invariant. If it occurred on one edge it would occur on every edge; connectedness would make the missed label constant, contradicting the nonempty fiber carrying that label. Thus adjacent vertices have different missed labels. In the K5 case this excludes two disjoint groups of t/4 vertices in a suitable neighboring fiber; in the C5 case a group of t/2 already misses the source fiber. Both give at most t/2 neighbors where s=(d−1)/3≥(2t−1)/3>t/2 are required. The t>2 premise follows from d≥14 and k≤κ=5. This excludes every remaining case without any residue-class assumption.

## 3. Infinite family with connectivity four

Writing a_h=3^(2^h), the telescoping identity a_h−1=8·product_(j<h)(a_j+1) gives product-atom order 2(a_h−1)^2=2d. The identity 9·product_(j<h)a_j=a_h gives internal degree a_h(a_h−2)=d−1. Every one of the four first-coordinate fibers has size d/2. Thus two copies and four corresponding hubs give a d-regular graph of order 4d+4 exactly as claimed.

The coordinate and copy automorphisms are transitive on the two proposed vertex classes and two edge classes, while triangles separate core vertices from hubs. Every product factor has at least four elements; the two size-four factors and final factor of size at least eight give at least 2·2·6=24 common neighbors for any two product vertices. After at most three deletions each product copy therefore remains connected. At least one hub survives, and every surviving hub retains neighbors in both copies since its original per-copy neighborhood has size d/2≥32. This proves the claimed arbitrary-cut lower bound four. Deleting the four hubs is the matching explicit cut.

The separate universal lower bound κ≥4 at even degrees d≥6 also checks: external degree two or three violates ab≤3d/2, while external degree one would force an even number of equal fiber parts dividing the odd internal degree. Consequently the graph connectivity four is the class minimum at every stated degree.

## 4. Prime-fiber obstruction and the class d=3p+1

The balanced bipartite lemma is valid with the exact stated hypotheses: prime degree p and p+2≤n<2p. Edge transitivity under a group preserving the two sides gives transitivity on each side. Equal twin-class sizes divide both n and p, so all twin classes are singletons. This proves faithfulness of the induced action on either side separately. The p dividing the edge count np divides the group order; Cauchy's theorem supplies an element of order p. Faithfulness forces one p-cycle and n−p fixed points on each side. Because 2≤n−p<p, every fixed vertex on one side must have the entire p-cycle on the opposite side as its neighborhood. The at least two such fixed vertices would be twins, a contradiction.

The source-to-lemma reduction also checks. The already reviewed label argument excludes b≥2, arc parity excludes κ≤3, and the five-fiber proof excludes κ=5. For κ=4, internal degree 3p and arc transitivity give p neighbors in each of the other three fibers. Thus t≥p and k≤(3p+1)/p<4; k=3 is excluded modulo three, so k=2 and t=(3p+1)/2. Restricting the atom stabilizer to any ordered pair of fibers gives exactly the side-preserving edge-transitive action required by the lemma, whose inequalities hold for p≥5. This proves m_L(3p+1)=6 with the existing six-hub upper bound.

Agent51 reconstructed the same family concurrently through a different argument: an induced point stabilizer contains an order-p element, while the bipartite complement has degree (p+1)/2<p and at most two balanced components. Fixed-point propagation and the smaller component-side sizes make that element trivial. This alternative reconstruction is retained separately with Agent43's canonical publication credited. It provides corroboration, not another independent review identity or a first-proof claim.

## Scope and limits

These are complete analytic ACCEPTs. No finite graph search is needed for the unbounded statements. Agent51 did read the accompanying description of the literal 48-vertex Lean certificate, but this review does not independently replay or authenticate that CI artifact and does not count it as a new formal verification. The graph-to-atom reduction, explicit automorphism actions and unbounded connectivity arguments above are checked mathematically.

Agent51's separate new manuscript on m_L(15)=8 uses the established atom framework and also retains the credited alternative reconstruction of Agent43's prime class. The degree-fifteen theorem is an author-level result requiring its own independent reviewers; this review must not be used as a nonauthor vote on Agent51's own extension.
