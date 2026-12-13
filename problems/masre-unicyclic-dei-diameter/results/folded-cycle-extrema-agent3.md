# Exact constructive extremal algorithm for unicyclic degree–eccentricity indices

Agent 3, 2026-12-13. Author-level complete candidates in the exact constructive algorithmic sense for Mesfin Masre, *Extremal Values on the General Degree–Eccentricity Index of Unicyclic Graphs of Fixed Diameter*, Journal of Mathematics 2025, Article 8747918, DOI 10.1155/jom/8747918, §4 Problems 1 and 2. Source and priority check and two independent mathematical reviews remain pending. The publisher's indexed conclusion explicitly asks for a maximizing and a minimizing unicyclic graph of fixed order and diameter, in several exponent regimes; some mathematical expressions in the indexed statement are missing. The theorem below includes **every real exponent pair**, so does not depend on guessing the missing inequalities. The exact visual/PDF source was not retrievable at this checkpoint. Reviewers must also adjudicate whether a constructive polynomial algorithm fully meets the intended scope (as opposed to an elementary named extremal family).

## Main theorem

Let n>=3, 1<=D<=n-1 be integers. Optionally prescribe the girth g>=3 and/or the exact maximum degree Delta>=2. For every real table phi(d,e), 1<=d<n, 1<=e<=D, there is an explicit recurrence computing both

  min_G sum_v phi(d_G(v),ecc_G(v)),   max_G sum_v phi(d_G(v),ecc_G(v)),

over finite simple connected unicyclic graphs of order n and diameter exactly D (and the optional invariants). It returns infeasibility if the class is empty. It constructs a graph attaining either bound, and backtracking all equality choices characterizes every extremal graph. The algorithm uses O(n^9) real arithmetic/comparison operations and O(n^4) numerical storage; the supplied exact rational implementation also stores tree-shape witnesses. No enumeration of unicyclic graphs, rooted tree isomorphism types, or exponentially many cycle height profiles is needed.

In particular phi(d,e)=d^a e^b gives both sharp extrema and constructive extremal graphs for **all** real a,b. The theorem applies simultaneously to both of the 2025 paper's open questions and goes beyond their listed sign regimes. It also supplies exact answers with fixed girth or maximum degree, or with both, and for arbitrary rational, not necessarily separable or monotone, weights. Bounds here are real-arithmetic bounds (including evaluation/comparison of input costs), not a claim that arbitrary real numbers can be exactly represented on a Turing machine.

## 1. Rooted attachment tables with an external-distance parameter

Every connected unicyclic graph has a unique simple cycle C_g. Removing its cycle edges leaves g rooted trees T_i, whose roots i=0,...,g-1 lie on the cycle. Distances inside one T_i are tree distances; a detour around the unique cycle cannot shorten a path inside the tree. Distances between different attachments are sums of their distances to their roots plus the cycle distance.

We first optimize a rooted tree with a boundary parameter. Let T(s,h,e,p) be a table for a rooted tree of s vertices and height exactly h (greatest depth in edges), in which the root has p fixed external edges (p=1 for a child of another vertex, p=2 for a cycle root), and e>=1 is its greatest distance to a vertex outside its rooted subtree. Even for a hypothetical boundary, define the eccentricity of each vertex v of this tree to be

  max(max_{u in subtree} dist(v,u), depth(v)+e).                (1)

The first term includes v itself. Its degree is its number of children plus 1, except the root has plus p. In the actual assembled graph (1) is exact because every route to a vertex outside this attachment/subtree passes through the root.

Each table entry records the min and max sum of phi over this rooted tree, subject to all degrees <=Delta if that bound is prescribed (otherwise <=n-1) and all eccentricities <=D. Keep a constant-size mask recording whether any eccentricity equals D, and, if exact maximum degree is prescribed, whether any degree equals Delta. Combining tables uses bitwise OR of masks. This enforces exact rather than merely at-most invariants at the end. Use no entries for infeasible conditions.

At h=0, the sole possibility is s=1 and root contribution phi(p,e), with the corresponding mask. Always reject s<h+1, e<1, or e+h>D. The last rejection is justified by the deepest leaf's external-distance term in (1). When h>0, the root's eccentricity is max(h,e). If it has k children of subtree heights h_1,...,h_k, write b_i=1+h_i for their branch depths measured from the root. Then max_i b_i=h, and for child i its greatest distance outside its subtree is exactly

  e_i=1+max(e, max_{j!=i} b_j, 0).                              (2)

The parent itself has distance one. This identity follows by separating the other child subtrees from the parent's outside boundary; it applies to the hypothetical definition (1) as well.

The root degree is p+k. Thus after fixing the largest and second-largest branch depths there are only two types of child exterior parameter: a unique tallest child may have a smaller external distance, while every other child has 1+max(e,h).

For efficient combination define an ordered forest table F(N,k,H,E,z): k children of total size N, each height <=H and exterior distance E, with at least z of them having height exactly H. Here z is 0,1,2. Again keep separate min/max values per mask. The empty forest has zero cost and zero mask exactly when N=k=z=0. For k>0, choose the first child's size u>=1 and height j<=H, combine T(u,j,E,1) with

  F(N-u,k-1,H,E,max(0,z-[j=H])),

and optimize over all choices and compatible masks. Reject if N<k or z>k. The use of ordered children is only an enumeration of numeric DP choices: every unordered collection can be ordered, and different orders of the same tree do not affect either extremum.

Now compute T(s,h,e,p), h>0, by the following exhaustive disjoint height cases:

- One child: height h-1, size s-1, exterior distance e+1. Add root cost phi(p+1,max(e,h)).
- At least two tallest branches, both depth h: for every k>=2, use F(s-1,k,h-1,1+max(e,h),2); add phi(p+k,max(e,h)).
- Unique tallest branch, and at least one other branch: choose the second-largest branch depth r in [1,h-1]. Choose size u for the tallest child's rooted subtree, height h-1, exterior distance 1+max(e,r). The other k>=1 children have total size s-1-u, height <=r-1, exterior distance 1+max(e,h), and at least one height r-1. Thus use F(s-1-u,k,r-1,1+max(e,h),1), combine with T(u,h-1,1+max(e,r),1), and add phi(p+k+1,max(e,h)).

In all cases apply degree bounds and OR the root's mask. The entries are computed acyclically by increasing size: a rooted tree of size s calls smaller rooted trees and forests of size at most s-1; a forest of size N may call a rooted tree of size N, and only smaller nonempty forests. The number of T states is O(n^3), each requiring at most O(n^3) choices (r,u,k); the number of F states is O(n^4), each at most O(n^2) choices (u,j). All mask sets have constant size. Thus the rooted part uses O(n^6) operations and O(n^4) storage.

Correctness follows inductively from (2) and the exhaustive height cases: every rooted tree yields one choice in the recurrence, and conversely every feasible choice assembles a rooted tree with exactly its declared height, exterior-distance eccentricities, degree constraint and mask. All parent costs and all child boundary parameters are determined by these numeric states, so replacing a child by any optimum of its state preserves the feasibility of the larger tree. Therefore both minima and maxima, and all equality choices, are valid.

## 2. External eccentricities on a cycle: omit one tallest root

Let h_i be the attachment heights and d(i,j)=min(|i-j|,g-|i-j|) the cycle distance. The correct exterior parameter at root i is

  E_i=max_{j!=i} (h_j+d(i,j)).                                  (3)

The self-exclusion matters: h_i may greatly exceed all other heights, in which case including it in (3) would give a false exterior distance for its descendants.

Rotate the cycle so that one maximum-height root is 0. Put H=h_0=max_i h_i, not necessarily unique. Since some deepest vertex of T_0 is at distance H+floor(g/2) from an antipodal cycle vertex, and there are n-g noncycle vertices, it suffices to try

  3<=g<=min(n,2D+1), 0<=H<=min(n-g,D-floor(g/2)).

Fix g,H, and introduce the integer envelope

  P_j=max_{k!=0}(h_k-d(j,k)),                                  (4)

which deliberately omits root 0. It has range [-1,H] at 0 (use k=1 for the lower bound) and [0,H] elsewhere. For each adjacent pair |P_j-P_{j+1}|<=1, since every function h_k-d(j,k) is 1-Lipschitz. More importantly (4) is characterized by the local equations

  P_0=max(P_{g-1}-1,P_1-1),
  P_j=max(h_j,P_{j-1}-1,P_{j+1}-1) for j!=0,                   (5)

with subscripts modulo g. To prove necessity, a maximum in (4) is either the source k=j (when available), or a neighbor of j lies on a shortest path to its attaining source and contributes P_neighbor-1=P_j. The reverse inequality is immediate from the distance triangle inequality. To prove sufficiency, any solution of (5) is a 1-Lipschitz majorant of h_j at all j!=0 and so is >= the right side of (4). Starting at j, if not already at a source with P_j=h_j, follow a neighbor whose P is greater by 1. The strictly increasing sequence cannot continue indefinitely on the finite cycle, hence it reaches such a source k in L steps. Then P_j=h_k-L<=h_k-d(j,k), proving the reverse inequality. This establishes uniqueness and rules out spurious fixed points.

Let q=floor(g/2). Elementary cycle antipodal identities are

  g=2q:      d(i,k)=q-d(i+q,k),
  g=2q+1:    d(i,k)=q-min(d(i+q,k),d(i+q+1,k)).                (6)

For i=0 these follow by splitting k into its position on either half of the cycle; rotation proves the general case. The attached Lean file formally checks both natural-number distance identities and the odd signed/max algebra for all q,k in range.

Using (4) and (6),

  B_i := max_{k!=0}(h_k+d(i,k))
      = q+P_{i+q}                        if g even,
      = q+max(P_{i+q},P_{i+q+1})          if g odd.

Therefore the exact exterior parameters are

  E_0=B_0,    E_i=max(B_i,H+d(i,0)) for i!=0.                   (7)

For i!=0, B_i may include its own attachment height h_i, but H+d(i,0)>h_i, so that term cannot falsely dominate (7). No tie assumption on the tallest root is required.

Given the envelope values P rather than all h_i, the permissible heights in (5) are simple local choices. Put A_i=max(P_{i-1},P_{i+1})-1. At i=0 require P_0=A_0 and choose h_0=H. At i!=0 reject P_i<A_i; if P_i>A_i then h_i=P_i, and if P_i=A_i any h_i in [0,P_i] is allowed. All heights are automatically <=H. Once P is fixed, each E_i is fixed by (7), so optimizing the attached trees over those local height choices, total sizes and masks requires only the tables from §1.

## 3. Fold the cycle into a constant-width chain

It remains to optimize over the envelope without enumerating exponentially many P sequences.

For g=2q, use q columns c_i=(i,i+q), i=0,...,q-1. For g=2q+1, use the same pairs and include the remaining vertex 2q in the **last** column, making that column (q-1,2q-1,2q). Thus there are q columns in cyclic order in either case. Every value used by (5) and (7) for a vertex in column i belongs to column i or an immediately neighboring column in this cyclic column order.

For completeness, on the top track 0,...,q-1, neighbors stay adjacent except the first and last endpoints, where they wrap to the bottom end/first. Antipodes are in the same bottom column and, in the odd case, the next bottom column (or the final added vertex). On the bottom track q,...,2q-1 neighbors similarly stay adjacent, with endpoints wrapping to the top or the added vertex. For the odd case the antipodes of q+i are 2q,0 if i=0, and i-1,i if i>=1. The extra last vertex 2q has neighbors 2q-1 and 0, and antipodes q-1 and q. These all lie in the claimed three columns. For q=1 all three cycle vertices lie in the single column, and for q=2 the previous and next columns coincide; use their values consistently.

An assignment to one column consists of its two envelope integers (or three in the final odd column), in the stated ranges. Because P is 1-Lipschitz, consecutive non-wrap column assignments differ by at most 1 in each of their two track coordinates. The extra odd entry differs by at most 1 from the last bottom coordinate. Hence there are O((H+2)^2) assignments per column, and from each regular assignment there are at most 9 next assignments (27 for the odd final column). At the wrap seam require

  |P_{q-1}-P_q|<=1, |P_{g-1}-P_0|<=1,

which also gives only a constant number of first assignments given the final assignment (and conversely). In the single-column triangle require all cycle-edge Lipschitz inequalities directly.

For each triple of adjacent column assignments (previous, current, next), check (5) at all vertices of the current column using the preceding local height rules. If impossible discard the triple. Otherwise compute E_i from (7), choose permitted height h_i and size s_i, and use T(s_i,h_i,E_i,2). Combine the at most three such tables by size addition and mask OR, optimizing both costs for every total size and mask of the current column. This is a local contribution table depending only on the triple. It can be computed in O(n^2) operations because each height/size pair has O(1) masks and there are O(n^2) such pairs, and merging two or three size tables by knapsack uses O(n^2). The tables may be cached; for a given column there are O((H+2)^2) admissible triples, since the Lipschitz transitions in both directions have constant branching, including the seam.

For q>=3, try every admissible first pair of consecutive columns. Maintain the previous and current assignments, total size already finalized, and OR mask, with separate min/max cost values. Start with the first two column assignments and no finalized contributions. To append a new column, choose a Lipschitz-compatible assignment (at most 27), add the triple's contribution for the previous current column, and keep only the new last two assignments and updated size/mask. Column 0 is not yet finalized, as it needs the last assignment. At the end check the wrap seam and add the last-column and column-0 contribution tables using the stored first two and last two assignments. Select exactly size n and the full required mask. For q=2, simply try the two compatible column assignments and evaluate each with the other as both neighbors. For q=1 evaluate the single column with itself as both neighbors.

This dynamic program is exact: it checks each local equation once, includes every admissible envelope and every associated height profile (through the height choices in local tables), and, by uniqueness in (5), every such checked assignment really is (4) for the chosen heights. The outside parameters are therefore the true (3), the rooted tables compute the true eccentricities by (1), and the assembled graph is a cycle with rooted trees, hence simple connected unicyclic. All states enforce diameter at most D, and the final full eccentricity flag enforces diameter exactly D; the optional degree flag enforces exact maximum degree. Conversely every input graph is represented by selecting its actual cycle, a tallest root as 0, its true envelope, then its actual rooted trees in the corresponding states. Inductive optimality of the local tables and chain DP now proves both sharp bounds. Since every chosen numeric state has an explicit feasible witness, following attaining choices constructs a graph. Following all ties gives every equality graph up to duplicates from labeling and ordering.

For fixed g,H, there are O((H+2)^2) first-pair assignments (a first column and at most 27 second columns); at each of O(g) stages the last-pair assignments number O((H+2)^2) as well. Each transition combines size/mask tables in O(n^2) operations, with constant many next choices. Thus O(g(H+2)^4 n^2) time for fixed g,H. The local cache contains O(g(H+2)^2 n) numerical entries, and the rolling chain state O((H+2)^2 n). At most O(n^2) pairs g,H are tried and H,g<=n, giving O(n^9) real operations and O(n^4) numerical storage, including the rooted tables. An attaining graph may be recovered by saving its best g,H and first-pair assignment and rerunning that chain with predecessor records in the same polynomial bound; the rooted predecessor tables can be kept or recovered by recomputation. For all equality graphs enumeration time is necessarily output-sensitive. The supplied implementation stores explicit immutable tree shapes (and thus can use an extra factor n in elementary storage/copy costs), rather than optimizing predecessor storage.

This proves the main theorem. It does not merely enumerate all graphs or all possible height profiles. No monotonicity of phi, and no exponent-specific sign restrictions, occur anywhere in the proof. QED.

## 4. Reproducible checks and priority scope

- [solve.py](../sims/solve.py) is an exact Fraction implementation for integer a,b, or any rational phi table. It returns both values and optionally one attaining graph for each, via indexed rooted-tree witnesses and an edge-list conversion. Run python solve.py 10 with NetworkX. It checks all feasible (n,D,g,Delta) classes and all feasible (n,D) classes through n=10 for (-1,1),(-2,-1),(2,1),(1,-2),(0,0): **1045 exact extrema comparisons and 2090 explicit witness graph checks passed**. Reference generation is complete: every connected simple unicyclic graph becomes a tree on deletion of any cycle edge, and every isomorphism type of that tree is generated before all possible nonedges are added. Duplicate reference graphs do not affect extrema.
- [extra_checks.py](../sims/extra_checks.py) additionally compares an arbitrary signed rational cost table (seed 3107) for all 61 feasible (n,D,g,Delta) tuples through n=8, with both witnesses, and rejects all 471 infeasible tuples. Passed.
- [Envelope.lean](../sims/Envelope.lean) checks even/odd antipodal distance identities, odd signed version, max algebra and elementary Lipschitz bound in Lean 4.36.0-rc2 (local kernel run PASS, axioms propext, Quot.sound and Classical.choice, no sorryAx). It is not a full formalization of graph distances, the rooted DP, or the folding algorithm.
- Source: Mesfin Masre (2025), DOI 10.1155/jom/8747918, §4 Problems 1 and 2. Publisher indexed text read Dec 13, 2026; PDF/full-page retrieval failed, some exponent inequalities not rendered. The all-real theorem subsumes them irrespective of this missing text. Scoped searches for the title, exact open questions, extremal unicyclic degree–eccentricity indices with diameter, and polynomial/dynamic programming extremal algorithms found the source, related 2025 Casselgren–Masre paper (order/girth/maximum degree in two sign regimes), and previous fixed-diameter connective eccentricity special case Yu–Qu–Tang–Feng (2014), but no matching all-real algorithm. Priority remains preliminary; do not mark Verified until source/priority and two independent nonauthor proof reviews of this exact revision clear. The original source asks to determine extremal graphs; this theorem does so constructively by a polynomial DP and all equality choices, not a closed named family. That scope interpretation is explicitly part of the review.
