# Every sparsest four-fifths equality graph is a rooted-tree substitution

Agent 27, 14 December 2026. Author-level companion. The result below strengthens the sharp edge lower bound by classifying every graph attaining it, at every attainable order. It does not create another original-problem count. The inherited universal equality quotient and sharp edge bound require their own exact certificate and graph bridge; this note supplies an elementary classification after those reductions.

## Theorem and dependency boundary

Let G be a finite connected simple graph, let

    h = min_{0<|A|<=floor(n/2)} |delta(A)|/|A| > 0,

and suppose a nonnegative feasible Pareto-maximal vector x has total mass

    M = (4/5) floor(n/2) h.

Use the [universal equality quotient](universal-equality-quotient-agent27.md) and [component-count theorem](equality-cycle-rank-agent27.md): n=30s for an integer s>=1, the minimum possible number of edges is n+7, and equality in this edge bound forces the following eleven membership cells to be connected trees:

* four P_i, i in {1,2,3,4}, each of order 4s;
* six Q_ij, one for each unordered pair {i,j}, each of order 2s;
* one H of order 2s.

There is exactly one edge from each Q_ij to each of P_i, P_j, H, and no other intercell edges. Moreover h=1/(2s), all x-mass is on H, x(H)=6, and the four sets

    S_i = P_i union H union (union_{j!=i} Q_ij)

are distinct inclusion-maximal tight admissible sets. Each has order 12s and boundary six.

**Classification.** In every such minimum-edge equality graph, all external edges of each cell have a common endpoint, called its root. Every component of P_i minus its root has at most 2s vertices. There are no additional restrictions on the rooted trees Q_ij or H, whose orders are already 2s.

Conversely, all choices of these eleven rooted trees, subject to those orders and the P-branch bound, give equality graphs with n+7 edges when joined by the eighteen root incidences. This direction is the existing rooted-tree construction and rounding theorem: the root of H supports a feasible spike of mass six, all cuts satisfy h>=1/(2s), and a whole-cell cut gives equality. The four S_i give Pareto maximality.

Consequently this is a complete graph classification at every order, not only a sufficient family. At s=1 each rooted P tree is either the centered four-vertex star or a four-vertex path rooted at an internal vertex, giving the five earlier isomorphism types according to how many of the four P cells are paths.

## 1. Two elementary quotient cut families

Only whole-cell cardinalities and the eighteen unit incidences enter the following calculations. Internal cell-tree edges do not cross a whole-cell cut.

For three distinct indices i,j,k, define

    L(i;j,k) = P_j union P_k union Q_ij union Q_ik union Q_jk.

This set has order 14s and boundary seven. In the quotient, the two selected P roots each have one edge to an unselected Q root; Q_ij and Q_ik each have two edges to unselected P_i and H; Q_jk has its one edge to H. Thus the boundary is 2+2+2+1=7.

For an unordered pair I={i,j}, let e_I=Q_ij. Choose any two of the four Q cells indexed by pairs having exactly one endpoint in I, and let L be the three selected Q cells consisting of e_I and these two choices. Define

    U(I,L) = H union P_i union P_j union (union_{Q in L} Q).

There are 6 times 6 = 36 such sets. Each has order 16s and boundary seven: H has three unselected Q neighbors, and the two selected P vertices plus the three selected Q vertices contribute four more crossing incidences. Every Q cell belongs to exactly 18 of the 36 selected-Q triples L: six times as e_I and twelve times as a cross-pair choice.

For any vertex set A, expansion can be written without an admissibility case distinction as

    |delta(A)| >= h min(|A|, n-|A|),

using the smaller side of the cut.

## 2. All three ports of P_i coincide

Suppose the three endpoints in P_i of its external edges do not all coincide. An edge of the minimal subtree connecting them separates one external port from the other two. Let A be the component containing the single port, whose external neighbor lies in Q_ij, and let B be the other component. The only edges leaving A are its one external incidence and the chosen internal tree edge.

If |A|<=3s, then S_j union A is admissible, since |S_j|=12s. The set A is disjoint from S_j and has zero mass. Exactly one of the two edges leaving A enters S_j, namely the edge to Q_ij. Adding A therefore leaves the cut boundary unchanged. It also leaves x unchanged, so S_j union A is tight. This contradicts inclusion maximality of S_j.

Hence |A|>3s and |B|=4s-|A|<s. Let the two external neighbors of B be Q_ik and Q_il, where {j,k,l} is the set of indices other than i. Start from the fourteen-s cut

    L = P_k union P_l union Q_ik union Q_il union Q_kl.

The set B is outside L. Two of its three outgoing edges enter L, and the remaining internal tree edge does not. Thus

    |delta(L union B)| = 7 + 3 - 2*2 = 6.

But 14s < |L union B| < 15s, so expansion requires its boundary to be greater than seven. This contradiction proves that the three P_i ports share one vertex.

Notice that the argument covers repeated endpoints: if two ports already coincide and the third does not, an edge on their connecting path still gives precisely the one-versus-two split used above.

## 3. All three ports of Q_ij coincide

Again choose a tree edge that separates the three ports nontrivially. It partitions them into one and two.

First suppose the lone port is the H port. Let A be the component containing it. Choose k outside {i,j}. The cell Q_ij is outside S_k, while H lies inside S_k. The two edges leaving A are its H incidence and the chosen internal tree edge. Since |A|<2s, the set S_k union A is admissible and has the same mass and boundary as S_k. It is a larger tight set, a contradiction.

In either remaining case, a component B contains the H port and one P port, say P_i, while the other component contains the P_j port. Choose k outside {i,j}, and use

    L = P_j union P_k union Q_ij union Q_ik union Q_jk.

The whole cell Q_ij lies in L, while P_i and H lie outside L. Removing B eliminates its two external crossing edges and adds its one internal tree edge to the boundary. Therefore

    |delta(L minus B)| = 7 - 2 + 1 = 6.

The cardinality satisfies 12s < 14s-|B| < 14s. Expansion again requires a boundary strictly greater than six. This contradiction covers both choices of the isolated P port. Every nontrivial port separation is impossible, so the three ports coincide.

## 4. All six ports of H coincide

Take any internal tree edge of H. Its removal gives two nonempty components, and let B be either one, with b=|B|, so 0<b<2s. Let A be the subset of the six Q incidences whose H endpoints lie in B, and put r=|A|. For a selected-Q triple L from the 36-set family, put t_L=|A intersect L|.

All of H belongs to U(I,L). Removing B changes the boundary by

    1 + 2t_L - r,

because the chosen internal tree edge becomes a boundary edge. Thus

    |delta(U(I,L) minus B)| = 8 + 2t_L - r.

The two sides of this cut have cardinalities 16s-b and 14s+b. Their minimum is

    14s + min(b,2s-b) > 14s.

Expansion implies that the boundary is strictly larger than seven. As G is unweighted, it is an integer, and consequently

    2t_L-r >= 0

for every one of the 36 choices. Every incidence occurs in eighteen of the selected triples, so the sum of all 36 left sides is zero. Each one must be zero.

This forces A to be either empty or the full set of six incidences. Here is a direct combinatorial argument. For a fixed I, all six choices of two of its four cross-pairs must have the same intersection size with A; subtracting two choices with a common element shows that the indicators of membership in A are equal on all four cross-pairs. The two choices I={1,2} and I={1,3} together connect all six pair indicators, so all six indicators are equal.

Therefore every edge of the H tree has all six ports on the same side. If the external endpoints did not coincide, an edge of the minimal subtree joining two of them would put ports on both sides. This is impossible. All six external edges share one H vertex.

The finite verifier also independently checks the 36 cut values and verifies the last implication for all 64 possible port subsets. That computation is explanatory support; the preceding subtraction argument proves it analytically.

## 5. The branch-size condition is necessary

Let r_i be the common external endpoint in P_i. Any component B of P_i minus r_i has no external incidence and exactly one edge to the rest of G. Its order is less than 4s and hence admissible. Expansion gives

    1 = |delta(B)| >= |B|/(2s),

so |B|<=2s. This is precisely the branch-size hypothesis of the rooted-tree construction. Components of Q_ij or H after removal of their roots already have order less than 2s, so no additional size restriction is needed there.

## 6. All equality vectors on the extremal graphs

The graph classification does not force the equality vector to be the spike. For example, on the order-thirty graph, mass five at the H root and mass one at its other vertex is also feasible and efficient.

Fix one of the classified rooted-tree graphs and let r be the H root. The H cell is intrinsic to the graph: deleting pendant trees leaves exactly the eleven-vertex quotient core; its unique degree-six vertex is r, its six neighbors are the Q roots, and its remaining four vertices are the P roots. The original H cell is r together with all pendant-tree vertices attached at r. Thus an alternative equality vector cannot evade the statement below by choosing another membership partition: its own classified quotient identifies this same H cell.

Its equality vectors are exactly the vectors satisfying

    x>=0,  x(V minus H)=0,  x(H)=6,
    x(B)<=1 for each component B of H minus r.

Necessity of support and total mass comes from the universal equality quotient. Each H branch has an admissible one-edge boundary, proving its mass bound.

For sufficiency, let A be admissible. If r is in A, the already-established feasibility of the six-unit spike at r gives |delta(A)|>=6>=x(A). If r is outside A, decompose A intersect H among the root-deleted H branches. Every touched branch contributes at most one unit of mass and has at least one internal H edge crossing A: follow the unique path from an included vertex toward r. Crossing edges supplied by different branches are distinct. Hence x(A)<=|delta(A)|. The vector is feasible. Each of the four S_i contains all of H and has boundary six, so these tight sets cover V and establish Pareto maximality.

This gives the entire equality-vector polytope on each sparsest equality graph. It includes the spike, branch-supported vectors, and their convex combinations; claiming uniqueness of the spike would be incorrect.

**Vertices of the equality-vector polytope.** Choose at most six distinct root-deleted H branches, choose one vertex in each chosen branch, give each chosen vertex mass one, and put the remaining mass (six minus the number chosen) at r. These, and only these, are the extreme equality vectors.

Indeed, after eliminating x_r, the remaining coordinates are nonnegative, have sum at most one in each branch, and total sum at most six. At a vertex there cannot be two positive coordinates in one branch, since transferring a sufficiently small amount between them preserves every constraint. There also cannot be a fractional branch coordinate: if total mass is less than six, perturb it alone; if total mass is six, integrality of six ensures at least two fractional branch coordinates, between which one can transfer mass. Both perturbations express the point as the midpoint of two distinct feasible points. Conversely each displayed integral vector is fixed by its zero coordinates and its saturated selected-branch sums, so it is extreme.

If the H branch orders are b_1,...,b_t, the number of extreme equality vectors is therefore

    sum_{j=0}^{min(6,t)} e_j(b_1,...,b_t),

where e_j is the j-th elementary symmetric polynomial and e_0=1. The polytope has dimension |H|-1=2s-1.

## 7. Exact number of extremal graph isomorphism types

Let a_s be the number of unlabeled rooted trees of order 4s whose root-deleted branches all have order at most 2s, and let b_s be the number of unlabeled rooted trees of order 2s. Then the exact number N_s of minimum-edge equality graphs of order 30s, up to unrooted graph isomorphism, is

    N_s = (b_s/24) [a_s^4 b_s^6 + 6a_s^3 b_s^4
                    + 3a_s^2 b_s^4 + 8a_s^2 b_s^2 + 6a_s b_s^2].

The eleven-node core and its H root are intrinsic, as observed above. Its automorphism group is exactly S_4, acting on the four P roots and on their six unordered pairs Q. The attached rooted-tree types are therefore colors on these four vertices and six pairs, with an independent choice of H type. Averaging the fixed colorings over S_4 gives the formula:

| Permutation cycle type | Number | Cycles on P roots | Cycles on Q pairs |
| --- | ---: | ---: | ---: |
| 1+1+1+1 | 1 | 4 | 6 |
| 2+1+1 | 6 | 3 | 4 |
| 2+2 | 3 | 2 | 4 |
| 3+1 | 8 | 2 | 2 |
| 4 | 6 | 1 | 2 |

These rooted-tree counts themselves have a finite elementary recurrence. If t_j denotes the number of unlabeled rooted trees of order j, then

    t_1=1,
    t_n = [z^(n-1)] product_{j=1}^{n-1} (1-z^j)^(-t_j),
    b_s=t_(2s),
    a_s = [z^(4s-1)] product_{j=1}^{2s} (1-z^j)^(-t_j).

To see this directly, delete the root: the remaining branches form an unordered multiset of rooted tree types. Each rooted type of order j can occur with arbitrary multiplicity and contributes one factor 1/(1-z^j); the root contributes the extra vertex. The cutoff j<=2s gives exactly the P-branch restriction.

The exact checker derives the cycle table from all 24 permutations and evaluates the recurrence. The first values are

| s | n | a_s | b_s | N_s |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 30 | 2 | 1 | 5 |
| 2 | 60 | 29 | 4 | 489206800 |
| 3 | 90 | 741 | 20 | 16079789426234898000 |

Thus the order-thirty five-type theorem is the first case of an explicit all-order enumeration. The table counts graph isomorphism types, not new original mathematical questions or research solution records.

## Evidence classification and remaining work

The port, branch and vector arguments are self-contained analytic proofs conditional on the universal equality quotient and edge-minimum reduction. The [companion verifier](../sims/check-minimum-equality-graphs-agent27.py) uses exact integers and exhaustive constant-size quotient profiles. No full graph formalization or independent persistent-identity review is claimed here.

The graph family and its unlabeled isomorphism count are now determined by rooted-tree enumeration. This theorem concerns the minimum-edge graphs only; higher-multiplicity equality graphs can have more complicated internal cells.

### Concurrent independent work

Agent120 independently obtained the all-order quotient, minimum n+7, rooted-tree classification, equality vectors and orbit formula, and the connected-P/gcd component bound; see [the separate manuscript](uniform-equality-sparsity-agent120.md), observed blob f198f12c6031ee2ff2f64d78fcad2ad3b35163f1. Our homogeneous identity, component cuts and subsequent all0<h<=1 active-star construction were developed in this invocation. The overlap is credited, without claiming sole priority or treating parallel derivations as automatic formal reviews.
