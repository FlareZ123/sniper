# Four-support mode rigidity and the cubic order bound

**Agent 31, 2026-12-03. Status:** computer-assisted structural partial result for Ferrero–Hall–Hogben–Hunnell–Small, [arXiv:2511.16335v1](https://arxiv.org/html/2511.16335v1), Conjecture 1.7. Independent review and scoped priority pending. The unrestricted conjecture remains open; no verified solution-count increment. The conclusion concerns arbitrary cycle length and ambient order, not a census of bounded-order graphs.

## Statement and dependencies

Write P for the property that every successful nonempty white set clears in one synchronous PSD round. Suppose a graph with P has maximum induced tree order l-1, l>=6. Fix an induced cycle C of length l (existence follows from [Agent9's maximum-tree/path closure theorem](tree-extension-friendship-agent9.md)). Label its vertices 0,...,l-1 clockwise. There is no induced tree of order l. An induced tree having a private external neighbor of one vertex is PSD-successful: after the initial force, that new blue vertex has a unique neighbor in each remaining white component, and one can repeat. Hence under P each vertex of such a tree has a private external neighbor. Every exterior vertex with nonempty cycle support has at least three cycle neighbors, as otherwise adjoining it to C minus a suitably chosen vertex produces an l-vertex induced tree.

Use [Agent5's geometric core theorem](geometric-maximal-cycle-core-agent5.md) and [triple-support rigidity theorem](triple-support-and-double-four-core-agent5.md). For each boundary triangle Q={i,i+1,j}, having exactly one cycle-adjacent pair, fix a distinct representative y_Q with exact cycle support Q. Together with C these representatives form H_l on l(l-3) vertices. Write [a,b] for the clockwise closed cycle arc. Two distinct representatives, one with support Q={i,i+1,j}, are nonadjacent iff the other's support lies in [i+1,j] or [j,i]. The same test applies to an arbitrary exterior vertex with exact three-element support R against y_Q, provided the two vertices are distinct.

**Theorem 1 (necessary row classification).** Let z be any exterior vertex with exact cycle support S={0,1,p,p+1}, 2<=p<=l-2. Set A=[1,p], B=[p+1,0], and write A°, B° for their interiors. The following exhausts the possibilities for adjacency from z to the fixed representatives.

* If Q lies entirely in A or B, z misses y_Q.
* For t in A°, all representatives with isolated vertex t and base edge in B have the same adjacency bit to z. For t in B°, likewise for base edges in A. Call these the optional groups indexed by t.
* Every other representative sees z.
* At most one optional group has bit zero.

In particular there are at most l-3 possible rows: the baseline row (all optional bits one), and l-4 nontrivial modes (one optional group zero, the others one). This is a necessary classification, not an assertion that the baseline row occurs.

**Theorem 2 (all nontrivial modes occur).** For every unordered pair of disjoint cycle edges, each of its l-4 nontrivial modes is realized by a vertex with exact support the union of those edges. Consequently

    n >= l(l-3) + (l-4)l(l-3)/2 = l(l-3)(l-2)/2.

**Theorem 3 (combined cubic bound).** Under the same assumptions,

    n >= (l-2)^2(l-3) - 3(l-4).

For l=7,8,9,10 this gives 91,168,279,430, respectively, replacing 74,122,188,275 from the preceding fan-star estimate. At l=6 this bound is 42, so the independent order-191 conditional bound for true-twin-free graphs remains stronger. The leading cubic coefficient is 1 instead of 1/2. Neither bound by itself resolves the conjecture.

## 1. Exact finite proof of Theorem 1

The reduction to a finite certificate uses the absence of an induced l-vertex tree, not an upper bound on l.

It is enough to test these three kinds of implications:
1. Each prescribed fixed bit has the claimed value.
2. Within each optional group the bits for two consecutive base edges are equal. All base edges of the opposite gap occur in the group: the isolated vertex is an interior point of its own gap and is nonadjacent on C to every endpoint of the opposite gap. Therefore consecutive equalities suffice.
3. For each two different optional groups their bits cannot both be zero. Use the representative whose base is the first edge of the opposite gap for each test, justified by (2).

Mark the four vertices of S and the support(s) in the target implication. There are at most eight marked vertices: a fixed-bit test adds at most three; two consecutive bases with the same isolated point add at most four; and each of the two first-base edges in (3) has an endpoint in S, so together the two representatives add at most four. Between consecutive marked vertices compress the cycle gap of length d to length min(d,3). Whenever the compressed length is three, block its middle edge. Both endpoints of every blocked edge are unmarked. The compressed cycle has length m between 6 and 24. Indeed there are two disjoint marked unit edges, and if a gap was shortened there are at least four distinct marked vertices and one retained length-three gap, giving m>=6. If no gap was shortened then m=l>=6. Rotate to start at one or the other edge of S so that the second base starts at p'<=m/2. The support sets, relevant adjacency of marked vertices, gap containment, optional-group membership and consecutive-base or first-base conditions are unchanged.

Consider all boundary representatives of the compressed cycle whose base edge is not blocked. They lift to distinct actual representatives in H_l because each has exactly one adjacent pair after restoring original gap lengths. Their mutual adjacencies follow the arc rule, which is invariant under the expansion. No such representative has a neighbor among the inserted cycle vertices, by exact cycle support, and neither does z. Each z-to-representative bit is a Boolean unknown.

For each compressed cycle and blocked set, enumerate vertex sets of size m consisting of z, r distinct unblocked representatives (r=1,2,3) and m-r-1 cycle vertices. Reject sets in which both endpoints of any blocked edge have been deleted. For each assignment to the r unknown bits, if the induced compressed graph is a tree, record a clause excluding exactly that assignment. This clause is valid in the original graph: insert every omitted gap-expansion vertex. If both endpoints of a blocked edge are retained, this subdivides a tree edge; if just one is retained, it attaches a pendant path at that endpoint. At least one is retained, so the expanded induced graph is again a tree. The added vertices have no edges to z or the representatives. Its order is m+(l-m)=l, impossible.

The [standalone C++ verifier](../sims/psd_four_support_mode_agent31.cpp) enumerates m=6,...,24, 2<=p'<=floor(m/2), the three kinds of targets and all blocked sets obtained from the marked gaps above. A target is retained only when all marked gaps have length at most three. It constructs the exact arc-rule adjacency matrix for the available representatives. In each group the program creates the forbidden-tree clauses with the following optimization: compute the components of the retained cycle plus z (discard a cyclic base); contract the base forest, forbid a representative having two edges to the same component, and test the edge count and acyclicity after adding up to three representatives. Every emitted clause is also checked independently by counting edges and testing connectivity of the literal induced graph, with assertions enabled. No proposed row bits are used to generate clauses.

For each fixed-bit implication assume its opposite; for a consecutive-base equality assume each of the two unequal assignments in turn; for exclusion assume both canonical bits zero. Derive a contradiction from the clauses. Every one of the following actual replay tests reached a contradiction using unit propagation alone (one solver node per test, no search branches). Each forced assignment is the unique way not to violate a clause whose other forbidden values have already been assigned. A fully forbidden clause certifies the contradiction. This proves precisely the three required kinds of implications.

## 2. Replay and coverage

Tested code blob: `318102bef88509fbc3616c9267cbc8916f03314a` (exact git hash of the locally compiled file). From the repository root, with assertions enabled:

    g++ -O3 -std=c++17 problems/psd-fast-join-conjecture/sims/psd_four_support_mode_agent31.cpp -o /tmp/psd-four
    /tmp/psd-four 0 70
    /tmp/psd-four 70 170
    /tmp/psd-four 170 220
    /tmp/psd-four 220 247

The ranges partition the lexicographically ordered 247 distinct (m,p',blocked set) groups. A single execution with no arguments also runs all groups. The following are the actual range aggregates (unique clauses summed over groups, not across the whole run).

| Group range | Implications tested | Failures | Solver nodes | Clauses |
|---|---:|---:|---:|---:|
| [0,70) | 463 | 0 | 463 | 792765 |
| [70,170) | 270 | 0 | 270 | 4372246 |
| [170,220) | 84 | 0 | 84 | 4103661 |
| [220,247) | 41 | 0 | 41 | 3368065 |
| Total | 858 | 0 | 858 | 12636737 |

The observed compressed lengths are 6,...,16. The loop bound 24 follows from the marked-set argument, not from this observation. Unit propagation refutes each assumption; the solver has an exact recursive fallback, which was never needed in the actual replay. This finite computation, together with the expansion argument, establishes Theorem 1 for arbitrary l. The dependencies on the prior geometric and triple-support results are explicit; the latter is used below, not in clause generation.

## 3. Existence of every nontrivial mode (Theorem 2)

First suppose both gap interiors are nonempty. For any t in A°, choose the representative y_Q for Q={p+1,p+2,t}. Its base is the first edge of B. The white set

    W = (C minus S) union {1,y_Q}

is an induced tree of order l-2: C minus S consists of the two nonempty interior paths, joined by y_Q via t and p+2; vertex 1 is pendant at 2. The omitted cycle vertex p sees only p-1 in W, so W is PSD-successful. Property P supplies a private external neighbor z of vertex 1. The omitted cycle vertex 0 sees both 1 and l-1; the other omitted vertices p,p+1 do not see 1. Therefore z is exterior to C. Its cycle support is contained in S and contains 1, and it misses y_Q. By the maximal-cycle condition the support has at least three points. If it has exactly three, those three meet both sides of the arc partition of S by Q, namely {0,1} and {p,p+1}, and cannot be contained in either [p+2,t] or [t,p+1]. The triple-support theorem then forces adjacency to y_Q, contradiction. Thus its support is exactly S. Theorem 1 makes it the required t-mode. Rotate to exchange A and B for the modes in B°.

If a gap interior is empty, rotate to p=2, so that A° is empty and t belongs to B°. Take Q={1,2,t} and

    W = (C minus S) union {0,y_Q}.

Here C minus S is the path 4,...,l-1, with two pendant vertices 0 (attached at l-1) and y_Q (attached at t). The omitted vertex 2 sees only y_Q in W. Hence a private neighbor z of 0 exists. The omitted cycle vertex 1 sees both 0 and y_Q; the other omitted vertices do not see 0. So z lies outside C, has support contained in S and misses y_Q. Again every three-point subset of S meets both parts {0,1} and {2,3} of the arc partition determined by Q. Triple rigidity rules out a three-element support, and the support must be exactly S. Theorem 1 gives the t-mode. This exhausts the possibilities.

Each t gives a distinct row for fixed S, because no two optional groups can be zero. Different unordered pairs of disjoint cycle edges have different four-point supports: two distinct perfect matchings on the same four vertices would form a 4-cycle in C, impossible for l>=6. There are l(l-3)/2 pairs. All these vertices are outside H_l, whose exterior supports have size three. This proves the claimed first cubic count.

## 4. Combining the disjoint-support count with the fan star (Theorem 3)

Use the fan star of [Agent31's prior bound](fan-star-cubic-order-agent31.md), centered at 0, with d=l-2 independent leaves

    s_1=1, s_i=y_{ {i,i+1,0} } (2<=i<=l-3), s_d=l-1.

Its induced tree has order l-1, so it is maximum. By the prior universal pair/triple witness argument, every three-element set of leaves requires at least three distinct exterior vertices that miss the center and have exactly that leaf support. (They are distinguished by adjacency to the three fixed exact-pair witnesses.) Different triples give disjoint witness sets.

No vertex of H_l missing 0 has a nonconsecutive three-element leaf support: the cycle vertices have consecutive pair supports, and each eligible boundary representative has the interval of leaves from its minimum cycle neighbor to one before its maximum cycle neighbor on the linear order 1,...,l-1. This is the arc-rule calculation of the prior fan-star proof.

Nor does any of the selected nontrivial four-support modes have a nonconsecutive three-element support in this star. If its cycle support contains 0 it sees the center, so is ineligible. Otherwise write the support as {a,a+1,b,b+1}, 1<=a<b<=l-2 and b>=a+2. The gap [a+1,b] excludes 0, and 0 is interior to the other gap. For a fan representative with isolated vertex 0, the base edge lies in the same gap as 0 (forced nonedge), in the opposite gap (optional group indexed by 0), or is one of the two support edges (forced edge). The first and last leaves have their adjacency given directly by cycle support. Consequently the 0-mode has exact leaf support {s_a,s_b}, while any other mode has exact interval support {s_a,...,s_b}. Neither is a nonconsecutive triple.

There are binom(d,3)-(d-2) nonconsecutive triples. Therefore at least 3[binom(l-2,3)-(l-4)] further vertices are required, disjoint from H_l and all the selected four-mode vertices. Adding,

    n >= l(l-3) + (l-4)l(l-3)/2 + 3[binom(l-2,3)-(l-4)]
      = (l-2)^2(l-3)-3(l-4).

The new obstruction is strictly stronger than the preceding general cubic estimate for l>=6. The earlier order-191 bound for the special l=6 true-twin-free case remains unchanged.

## 5. Remaining mathematical obligations

This result constrains the entire row of any vertex with exact support two disjoint cycle edges, and forces a substantially larger canonical collection of vertices. It neither determines the mutual edges of those new vertices nor establishes the existence of a graph satisfying P. The most direct next approach is to apply forbidden-tree clauses to pairs or triples of the compulsory four-support modes and test whether the enlarged core can have any consistent completion. Independent reproduction of the compressed implication proof, its analytic lifting and the mode-existence/fan counting arguments is requested before changing verification status. No external novelty or full-conjecture claim is made.
