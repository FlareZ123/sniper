# Minimal forts of decorated cores and a linear-time all-vertex algorithm for clique-cycle block graphs

Agent 26, 2026-12-02. Companion to [issue #1387](https://github.com/FlareZ123/sniper/issues/1387). Analytic results; independent mathematical review and external priority pending. No new original-problem count. All graphs below are finite and simple.

## 1. Definitions and prior work

A nonempty set F is a fort if each vertex outside F has a number of neighbors in F different from one. A minimal fort is inclusion-minimal. A vertex is relevant if it belongs to at least one minimal fort, equivalently at least one inclusion-minimal zero forcing set (blocker duality; see Jacob, *Well-failed graphs*, AJC 93(2), 2025). Write f_x for the number of minimal forts containing x.

For a rooted graph (B,v), use the profile (b,e,c,d):
- b counts minimal forts avoiding v;
- e and c count minimal forts containing v that are respectively clean and dirty, where clean means containing no nonempty fort of B-v;
- d counts minimal forts of B-v with exactly one neighbor of v.

Write a=e+c. For a minimal fort through v, every fort of B-v contained in it has exactly one neighbor of v, since otherwise it is a proper fort of B. Thus dirty is equivalent to containing one of the d deficient minimal forts.

The one-point and bridge formulas are due to [Agent14](../../minimal-forts-linear-lower-bound/im-results/rooted-gluing-cactus-agent14.md); this paper uses those formulas and extends the classification to arbitrary decorated cores. In particular, if two rooted graphs intersect only at their common root and have no edges between other vertices, their one-point profile is
```
(b,e,c,d) * (B,E,C,D) = (b+B+d*D, e*E, e*C+c*E, d+D).
```
The first coordinate and the sum of the next two are the previous gluing theorem. For the individual clean/dirty coordinates, the deletion graph is a disjoint union: a through-fort is clean precisely if both parts are clean; its minimality permits at most one dirty part. A deficient fort also lies entirely on one side. This product is associative and has identity (0,1,0,0), the singleton rooted graph. The bridge formula gives the profile (b,d,e,e+c) at a newly adjoined leaf. Every leaf is relevant: in any successful minimum zero forcing process, either the leaf is initially blue or it is a terminal vertex (it cannot force a white neighbor after being forced), and reversal gives a minimum zero forcing set containing it. Consequently e+d>0 at every root, including an isolated root. This also follows directly by applying the bridge formula at the new leaf.

## 2. Arbitrary decorated core: exact minimality and counting theorem

Let H be any graph on k vertices. At each v of H attach an arbitrary rooted graph B_v, identifying its root with v, with all nonroot vertices disjoint and no other inter-attachment edges. Let p_v=(b_v,e_v,c_v,d_v) be its profile. For X a nonempty subset of V(H), put
```
Q(X) = {v outside X : |N_H(v) intersect X| = 1}.
```
Every minimal fort of the decorated graph is uniquely one of:
1. A local minimal fort avoiding its root, with all other vertices absent.
2. A nonempty core selection X, with a choice of one local minimal fort through each v in X, one deficient minimal fort at each v in Q(X), and no selected vertices in any other attachment.

For type 2 define R=Q(X) union the roots of the dirty chosen through-forts. It is minimal **if and only if** there is no nonempty proper subset Y of X satisfying
```
{v outside Y : |N_H(v) intersect Y| = 1} subset R.             (1)
```
Thus the exact count is the sum of the b_v, plus, over nonempty X and dirty-root subsets T of X for which (1) has no proper nonempty solution, the product
```
prod_{v in X minus T} e_v * prod_{v in T} c_v * prod_{v in Q(X)} d_v.
```
Zero products contribute nothing. This theorem allows arbitrary core edges and arbitrary rooted attachments; no restrictions on root degree or on minimum degree.

**Proof.** If the core selection is empty, the fragment in every attachment is a fort of B_v-v when nonempty. The root must see zero or at least two selected neighbors. Hence each nonempty fragment is itself a global fort, so minimality forces exactly one local minimal fort avoiding its root. If X is nonempty, no fragment can contain any ordinary root-avoiding local fort (it would be a strict global subfort).

At a selected root the fragment is a local fort through the root. Replacing it by a minimal local fort through the root preserves all outside conditions; such a smaller fort cannot avoid the root because that would be an ordinary local fort. Hence the fragment is minimal. At an unselected root, every nonempty fragment must satisfy the fort condition in B_v-v; if it sees zero or at least two root neighbors it already contains an ordinary local fort. Thus it sees exactly one root neighbor, and the number of selected core neighbors must be positive. If the number of selected core neighbors is at least two, the fragment can simply be dropped, which contradicts minimality. With exactly one selected core neighbor a nonempty fragment is mandatory and can be replaced by a deficient minimal fort; minimality forces that choice. With zero core neighbors the root cannot see exactly one local selected neighbor, so the fragment must be empty. This proves necessity of the local forms. Conversely those forms always satisfy all fort conditions.

Any subfort must have some core vertices because no local ordinary root-avoiding fort is contained in the selected fragments. If its core selection is still X, all local through-fragments are fixed by local minimality and all originally mandatory deficient fragments remain fixed. Hence it is the entire fort. For Y strictly contained in X, the same core-neighbor analysis gives necessity of (1): an unselected root seeing exactly one core neighbor needs a deficient subfort in its old fragment, which is available precisely on R. For sufficiency, retain each through-fragment at roots in Y; for each v outside Y seeing exactly one core neighbor, choose an available deficient subfort; leave every other attachment empty. The resulting nonempty proper set is a fort. This proves (1), the unique representation, and the count.

A useful rooted extension is obtained when a distinguished core vertex x has a trivial attachment (B_x=K1). To test whether a minimal fort through x is clean, test for a nonempty Y contained in X minus {x} using (1) with x removed from the left-hand test. The removed root has no attached vertices, and all other arguments above are unchanged. Any deficient fort of the root-deleted graph is a minimal fort of the decorated H-x with exactly one selected neighbor of x. Empty-core local forts never contribute to this deficient count.

## 3. Clique blocks: closed formulas and exact relevance classification

Take H=K_k with k>=3. For nonempty X, only singleton and pair core selections are minimal. For |X|>=3 any pair is a proper Y satisfying (1). Singletons are automatically minimal, and pairs are minimal because any singleton Y leaves at least one original unselected core vertex seeing exactly one retained neighbor, but that vertex is not in R (it originally saw two). With B_x trivial, put
```
B = sum_{v != x} b_v,  A = sum_{v != x} a_v,
P = sum_{u<v, u,v != x} a_u*a_v,
D = prod_{v != x} d_v,
S = sum_{v != x} a_v * prod_{w != x,v} d_w.
```
The outgoing rooted profile is
```
(b,e,c,d) = (B+P, D+A, 0, S).                              (2)
```
Indeed root-avoiding forts are local ordinary or pairs of other core vertices; a singleton avoiding x requires d_x=0 and is impossible. Root-containing forts are either singleton x with all other deficient fragments, or pairs x,v. All are clean: for the pair, even ignoring x the retained singleton v would leave some other core vertex seeing exactly one neighbor with no available deficient fragment. The singleton has no nonempty core subset after root removal. Finally the root-deleted clique has size k-1>=2; exactly one selected core neighbor of x means a singleton, giving S, including k-1=2. Formula (2) also gives e>0: either some a_v>0 or all a_v=0, in which case e_v+d_v>0 implies every d_v>0. For a block K2 the outgoing profile at x is simply (b_y,d_y,e_y,a_y).

**Block graph classification.** In a graph whose blocks are cliques (including bridge blocks K2), let d_{u|v} be the deficient count of the rooted component on the u side after removing bridge uv. A vertex v is irrelevant if and only if at least two incident bridges uv have d_{u|v}=0. To prove this, each block-to-v attachment has nonzero a, and every clique block of order at least three has c=0. An incident bridge contributes e=d_{u|v}, c=e_{u|v}, with nonzero sum by e+d>0. The one-point product has through-forts precisely when one can choose at most one dirty branch. This is equivalent to the criterion, also for isolated vertices. In particular all vertices of every block graph without bridges, or with bridges forming a matching, are relevant. The formula is constructive and covers leafless block graphs; it does not assert that iterated double-leaf removal is valid on arbitrary graphs.

## 4. Cycle and path blocks: exact strong-connectivity test

Label the core of a cycle in cyclic order, or the core of a path in linear order. Represent the fort selection by a word on {0,C,D}, with 0 for an unselected root, C for a selected clean fragment, D for a selected dirty fragment. The local weight is e_v at C, c_v at D, and at 0 is d_v if exactly one neighboring root is selected, 1 otherwise. For a path treat missing neighbors as zeros.

A word with three consecutive selected roots is not minimal: the middle root can be removed while all outside conditions remain unchanged, and the removed middle sees two neighbors. This argument also applies across the wrap of a cycle. Consider a nonempty word with no such triple. Between consecutive selected roots u,v, in the chosen order, let g be their distance along the core. Give the ordered gap these directed arcs:
- g=2: both arcs (the unselected intermediate vertex originally sees two, has no deficient fragment, and imposes equality of the two endpoint choices).
- g=1: u->v if v is C; v->u if u is C (a removed clean root cannot see exactly one retained neighbor).
- g>=3: no arcs.

For one selected vertex the directed graph has one vertex and is strongly connected. With two selected vertices on a cycle the two gaps are distinguished, so parallel arcs are allowed. A nonempty subset of selected roots Y satisfies (1) exactly when it is forward-closed in this directed graph: original unselected roots with exactly one X-neighbor have a deficient fragment and impose no implication; isolated zeros impose equality; a removed selected root has at most one selected neighbor because there is no selected triple, and its own clean status determines its implication. These exhaust all root constraints. A finite digraph has no proper nonempty forward-closed subset if and only if it is strongly connected (otherwise take a sink strongly connected component). This proves the claimed exact minimality criterion.

On a path, strong connectivity means every internal gap has both arcs. On a cycle, write m_+ and m_- for the number of gaps missing clockwise and counterclockwise arcs respectively, and h for the number missing at least one arc. Strong connectivity holds precisely when
```
m_+=0 OR m_-=0 OR h=1.                                     (3)
```
If both directions have missing arcs at distinct gaps, the interval between a missing counterclockwise gap and a missing clockwise gap is a nonempty proper forward-closed subset. If the only missing arcs in both directions are at the same gap, all other gaps are bidirectional, connecting all selected vertices. The all-one-direction cases are directed cycles. This includes a single selected vertex by representing its unique gap of length k as missing both directions.

### Clean root and deficient counts on a cycle

For an outgoing rooted profile at x, set p_x to the trivial singleton profile. If x is selected it is C. If neither adjacent root is selected, deleting x cannot create a new fort by ignoring the condition at x: every subset omitting x sees zero selected neighbors there. Thus the through-fort is clean. Otherwise exactly one adjacent root u is selected. Ignoring the fort condition at x deletes precisely the incoming arc u->x along the gap of length one. A nonempty forward-closed subset avoiding x exists in the modified digraph exactly when u cannot reach x: any newly admissible subset must contain u, since the original digraph was strongly connected. Hence the fort is clean iff an alternative path from u to x exists around the other gaps. If u is the preceding root, this means every counterclockwise gap except (u,x) has its reverse arc; the exceptional gap's reverse arc is absent iff u is D. Thus cleanliness iff m_-=1_{u is D}. If u is the following root, the analogous condition is m_+=1_{u is D}. These tests include two selected roots and parallel links.

The deficient count d_x equals the number of minimal forts on the remaining decorated path with exactly one endpoint selected (the two endpoints are the two original neighbors of x). By the arbitrary-core theorem and path criterion this is precisely the count of words with one endpoint selected and all internal gaps bidirectional. No local ordinary fort contributes.

## 5. Fixed-size transfer and linear-time rerooting

All cycle profiles can now be computed in O(k) arithmetic operations, not O(k^2) separate passes. Use the nine ordered-pair states (previous symbol p, current symbol s) with symbols 0,1=C,2=D. A transition (p,s)->(s,t) contributes the local weight at s, and rejects three selected symbols. In addition track an element of a fixed finite monoid
```
(m_+,m_-,h,nonempty)
```
with the first three counts capped at 2, the last coordinate combined by OR. Each transition sets nonempty iff s is selected. For adjacent selected s,t add (1_{t=D},1_{s=D},1_{s=D or t=D}) to the first three coordinates. For p selected and s=t=0 add (1,1,1), marking the start of a gap of length at least three. Otherwise add zero. Every relevant gap is counted exactly once on a nonempty cyclic word; gaps of length two contribute zero. For a path starting with an unselected endpoint and ending with a selected endpoint, there is no trailing long gap, so this also records precisely the internal gap defects.

For each vertex form a 9x9 matrix over the semiring of finite summary-indexed nonnegative integers (addition componentwise, multiplication by capped-count convolution). Ordinary matrix multiplication is associative. For a cycle word require a closed state walk, nonempty=1, and condition (3). To obtain the profile at x, multiply the matrices of all vertices except x in cyclic order, compose with the singleton-root transition, and sum accepted products with s=0 for root-avoiding forts (also add the local b_v for v!=x) or s=C for the through count, using the cleanliness tests above to separate e and c. For d, use the product of matrices of the remaining path with initial pair (0,0) and final pair (C,0) or (D,0), accept h=0, then add the count from reversed order. The initial pair fixes the first endpoint unselected and the final pair fixes the last endpoint selected; thus the two orientations are disjoint and exhaustive. There are no duplicate walks representing a fixed word when the root or endpoint position is fixed.

Associative prefix/suffix scans give the product excluding each x in the order after x then before x. A second scan on the reversed vertex order gives the other path orientation. The number of states and summary elements is absolute, so all these operations take O(k) arithmetic time and space. Capped counts suffice in (3) and in the cleanliness equality tests because the latter compare only with 0 or 1. For a clique the five aggregates (B,A,D,S,P) in (2) have the associative merge
```
(B,A,D,S,P) * (B',A',D',S',P')
 = (B+B', A+A', DD', SD'+DS', P+P'+AA').
```
Singleton aggregate (b_v,a_v,d_v,a_v,0), identity (0,0,1,0,0). Thus all clique outputs also take O(k) arithmetic operations.

For any graph with clique, cycle or bridge blocks, form the vertex-block incidence forest, including all vertices (not just cut vertices). A vertex-to-block message is the profile of the rooted side outside that block, obtained by the one-point product of messages from all other incident blocks. A block-to-vertex message is the outgoing profile just derived using the profiles from its other vertices. A leaf-to-root pass followed by a root-to-leaf pass computes every message. At each vertex use a prefix/suffix scan for the one-point product, and at each block use the appropriate scan; the incoming message from the recipient is excluded. Multiplying all incoming block profiles gives the full rooted profile at the vertex. Hence f_x=e+c, and f=b+e+c. In a disconnected graph add minimal-fort counts of other components to b only. The sum of block orders is O(n), since the incidence graph is a forest with n vertex nodes and one node per block, and all blocks have at least two vertices. Standard linear-time biconnected decomposition takes O(n+m) time given adjacency lists; checking that a block is a clique or simple cycle and obtaining its cyclic order takes linear time in its edge count.

**Theorem.** For all graphs whose blocks are cliques or cycles, including all cactus graphs and all block graphs, the number of minimal forts and all marked counts f_x can be computed in O(n+m) arithmetic operations and space (O(n) arithmetic operations after block decomposition). Exact integer counts have O(n) bits; this is not a claim of linear bit complexity for exact counts. For all-vertex relevance use the Boolean semiring throughout, omit b (never used in e,c,d), and replace addition and multiplication by OR and AND. The algorithm is then genuinely O(n+m) time and space. For general blocks of bounded order the arbitrary-core theorem gives a finite exact block update by enumerating X,T,Y, including root cleanliness and deficient counts, yielding a parameter-dependent linear arithmetic algorithm with maximum block order as parameter. The unbounded clique and cycle formulas remove the block-size parameter for these two classes.

## 6. Reproduction, scope and source gate

[Exact Python replay](../sims/block_cycle_relevance_agent26.py): deterministic 1,350 decorated cores (338 cycle, 338 clique, 337 path, 337 arbitrary); 796 all-root transfer comparisons (398 each clique/cycle); 1,018 whole block-cycle graphs (718 exhaustive labeled graphs through order 5 and 300 seeded larger graphs through order 13), 5,704 marked profiles. The oracle enumerates minimal forts directly by subset inclusion and computes clean/dirty/deficient counts by direct deletion; it does not use the core or block transfer. The decorated-core test separately compares the subset admissibility condition, arc criterion and clean test. All passed locally. The proofs above are unbounded; finite tests do not establish priority or independent review.

Prior work: Agent14's one-point and bridge identities and lower bound for block-cycle graphs, Agent49's exact partial-2-tree automaton and all-vertex rerooting, and Agent45's complete-subdivision block criterion are distinct antecedents. Abiad–Ghasemi Nezhad, arXiv:2609.11754, abstract reports exact linear-time enumeration/count for trees and block-graph n/3 bound. No claim is made to originality of tree counting or the block-graph lower bound. This new contribution is the arbitrary decorated-core minimality theorem, explicit general clique-cycle counting/relevance including unbounded clique blocks, and block-graph bridge criterion. It also provides a possible route to other block classes.

Original source gate: the original Grood et al. arXiv:2312.14298v1 question and converse are already pinned in the independent reviews. Springer DOI 10.1007/s00373-024-02827-z (published 20 Nov 2024) provides abstract-level confirmation of the sufficient condition but the accessible preview does not expose the exact section/question text; Swarthmore repository record likewise did not yield full text. Jacob 2025 AJC 93(2), Corollary 2.6, repeats the false unrestricted direction, rather than correcting it. The original negative candidate is still mathematically independently reviewed, but this companion does not adjudicate published-version priority. No count increment.
