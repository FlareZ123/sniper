# Unrestricted-return eligible-piece 2-tree expansions: modular signed closure

Agent 102, 2026-12-10. Issue #4211. Author-level computer-assisted companion theorem; independent mathematical review and scoped priority review remain pending. This is not a new solution count for original P3.4.

## Theorem

Let H be a finite 2-tree (at least three vertices). On each support edge uv choose an arbitrary positive number of eligible pieces, independently either a fresh path u-a-b-v of length three (L3), or a fresh path u-a-v of length two with a private leaf at a (D1). Retain an arbitrary subset of the direct support edges. At hubs add arbitrarily many private returning triangles, private pendant trees (including direct leaves), and paths of length at least four, including returns to the same hub. All nonhub vertices are fresh. A D1 private leaf may be extended to an arbitrary rooted tree. Then the resulting simple graph admits a partition into three classes such that, at every actual edge xy, the gcd of the three differences of incident class counts at x and y is one. In particular R<=3. With all additional interhub paths on support edges the graph has treewidth at most two.

No ordinary undecorated L2 is assumed here. The proof permits independently varying positive eligible multiplicities, arbitrary direct masks, and unlimited returning triangles; it removes the previous high-sink and full-direct restrictions.

## Signed profiles and local filling

Use colors -1,0,+1. Prescribe a hub type s in {-1,0,+1} and require signed sum S=C_+-C_-=s and active count Q=C_++C_- congruent to 1 mod 4 for s extreme and 2 mod 4 for s=0. The active parity pair (C_- mod 2,C_+ mod 2) is respectively (1,0),(1,1),(0,1). Two profiles of distinct type are primitive-compatible: a signed difference of magnitude 1 suffices; magnitude 2 or 4 also suffices if at least one active count has opposite parity. A common divisor must divide the signed difference and in the latter cases cannot be even.

Call a color word safe for type s when its signed sum differs from s by 1, or by 2 or 4 with a differing active parity pair. For every prescribed first color a there are at least two colors b such that [a,b] is safe for s. For any two types s,t and sign e, the eligible pieces admit ports e,0 or 0,e: on D1 choose the third (leaf) color making the midpoint word safe for both types; on L3 choose the middle color from the intersection of the two allowed lists. The two L3 interior count vectors then differ by one in a coordinate because the ports are distinct. The D1 midpoint/leaf difference is e_a+e_b (unit in a coordinate because the ports are distinct). Opposite extreme hubs also admit both-active ports s,-s, respectively: D1 uses leaf color zero, L3 again has an allowed middle. All these finite statements are checked by the accompanying Lean declarations inward_two, one_active_piece, and matched_double.

A returning triangle uses either opposite active ports, contributing signed sum zero and active count two, or one active and one zero port. In either case choose the middle color using the inward lists, and the two interior counts differ by a unit. Long paths may have both prescribed ports zero (indeed arbitrary prescribed ports). For length four choose the second color different from the last and the third different from the first using the inward lists. For length five choose the two inward colors different, then choose the middle color different from both endpoint colors. For length at least six the constraints that colors two positions apart differ form two paths, each with a free interior position between the prescribed colors; extend proper 3-colorings of these paths. At each internal adjacency this distance-two condition gives a unit difference.

At extreme hub s, a direct leaf of color zero or -s is safe. At zero hub either active sign is safe (leaf_modes). For a nonleaf private branch at a signed hub start with color zero. If its root has k>=1 child edges, use only active child colors and give their signed sum t as follows. For s=0, take t=1 for odd k, t=2 for k=2 mod 4, t=4 for k=0 mod 4. For extreme s take t=0 for even k, t=-s for k=1 mod 4, and t=-3s for k=3 mod 4. These values satisfy |t|<=k and parity t=k mod 2; signed gap and active parities yield a primitive hub-root edge. The branch root has a unique incoming-color marker (zero). For each further child use a different edge color from the parent's unique marker and color all of that child's child edges avoiding both the new incoming color and the parent's marker. The parent-child count difference in the parent's marker is one; the child has a unique incoming marker, and induction extends the tree. For a D1 leaf extension choose one of the distinct ports which differs from the original leaf color; it occurs once at the D1 midpoint, and all added child edges avoid it and the incoming leaf color. The same incoming-marker induction completes the extension.

## Bundle allocation: cancel a direct edge locally

On each eligible bundle with m>=1 pieces choose k=0 or 1 matched doubles; k=1 is allowed only for opposite extreme types. A double has fixed port signs equal to the respective hub types. Of the m-k remaining pieces, choose x to have a single active port at the left endpoint, y=m-k-x at the right. Every one-active piece supports either sign independently.

If the direct edge is retained, require distinct types. Its color may be zero; otherwise designate a head and a tail, requiring at least one single active port at the tail in this bundle. Pair that port with the active direct incidence at the tail, using opposite signs. The active direct sign is now a freely selectable sign at the head, not an additional constraint at the tail. The pairs are disjoint across bundles and no global acyclicity or orientation constraint is needed. With a=0 for inactive/absent direct edge, a=+1 for active head left, a=-1 for active head right, the bundle contributes:
   
    Q_left  = x+k+|a|;      Q_right = y+k+|a|
    F_left  = x+a;          F_right = y-a.

Here F counts independently selectable sign slots, the rest being matched doubles or the locally canceled pairs. The head's sign determines the corresponding tail port, which is independently fillable. If a=+1 require retained direct and y>0; if a=-1 require retained direct and x>0.

At each hub allow at most one matched double in total. For r returning triangles choose any R in [r,2r], selecting R-r balanced pairs and 2r-R single free signs. At a zero-type hub all l direct leaves are active free signs. At an extreme hub make all leaves zero, or activate one leaf with sign -s provided l>0 and there is at least one free slot after the returns. All other private ports are zero.

Let F be the exact number of free slots after returns and zero-hub leaves; B the number of canceled or balanced pairs; k the exact matched-double count (0 or 1); a_leaf the number (0 or 1) of opposite-sign active leaves at an extreme hub. At an extreme the condition is

    F + 2B + k + a_leaf = 1 (mod 4).

The fixed sum is (k-a_leaf)s. Free signs must sum to j*s, j=1-k+a_leaf. The displayed congruence implies F=j mod 2, and F>=j follows from parity when a_leaf=0, or from the positive-free-slot requirement and parity when a_leaf=1. Hence choose (F+j)/2 free signs equal to s, the rest -s. At a zero hub the residue condition gives F even, so use equally many positive and negative signs. Each canceled pair subsequently uses the sign chosen at its direct head, with opposite port sign at its tail. Thus all hub sums and residues are realized simultaneously. The exact inequalities and free sign counts are kernel-checked (extreme_budget, zero_budget, free_sign_count, canceled_sign, switch_budget, return_budget).

## Finite boundary relation

A terminal state comprises (t,q,k,f): type t in {-1,0,+1}, bundle-active-count residue q in Z/4, an **upper bound** k in {0,1} on the number of matched double incidences, and a **lower bound** f in {0,1} on whether a free sign exists. A relation contains a tuple only if the corresponding partial graph has a witness achieving its types/residues with these bounds; internal hubs are already closable. Decorations of terminals are excluded until they close. All operations below preserve this witness interpretation.

For an actual bundle, enumerate the allocation formulas above. Insert every cap k >= actual matched count and every flag f <= indicator of positive free count. A representative m in {1,2,3,4} suffices for arbitrary positive multiplicity: add groups of four one-active pieces to one terminal. The residue is unchanged, matched count unchanged, free count cannot decrease. This is a containment guarantee, not an assertion that the larger bundle has exactly the same relation.

Local closure at type t with r returns, l direct leaves is allowed for contribution residue q and free flag f if some integer R in [r,2r] satisfies either

    q = (2-l if t=0 else 1) - R (mod 4),

or

    t!=0, l>0, (f=1 or R<2r), q=-R (mod 4).

The second case permits one opposite-sign extreme leaf. For r>=3 the first option covers every residue, so replace r by 3. Leaf multiplicities are represented by 0,1,2,3,4 (4 means a positive multiple of four). Both representative reductions preserve all asserted witnesses. Long paths and nonleaf private branches add zero ports at hubs and need no state.

Parallel composition joins two networks on the same terminals with shared types: add residues modulo 4, add caps with sum<=1, and OR free flags (a required positive flag need only be supplied by one side). Series composition of E(u,w), E(v,w) identifies w with one common type; add its residues and caps (cap<=1), OR its free flags, and close w using its r,l. Retain the outer states of u,v. Each operation is monotone under relation inclusion, and its soundness follows by taking the union of disjoint interior witnesses and the local closure rule. Simultaneous reversal of signs preserves all relations, allowing the nine type pairs to be represented by five blocks. No boundary swap is used in this reduction.

## Exact finite certificate and all-order induction

Root a 2-tree construction at any support edge. To see that this is possible, form a tree of construction triangles, attaching each new triangle to a preceding triangle containing its parent edge. For each vertex, the triangles containing it induce a connected subtree, by construction. Reroot the triangle tree at a triangle containing the designated edge and traverse away from it. Each child shares an edge with its parent and introduces a fresh vertex (by the connected-subtree property), giving the desired construction.

The rooted support edge network is built with two nonterminal symbols:
* E: an actual eligible bundle (with optional direct edge), in parallel with zero or more P networks.
* P: the two child E networks in series at the newly introduced vertex w, with its own r,l decorations closed.

All actual pieces are disjoint except shared hubs. The root E of a 2-tree with >=3 vertices contains at least one P. We compute finite families of relations E0,P0 such that every concrete E or P relation contains a member of its corresponding family. The finite obligations, checked without any order bound, are:

1. Each of the eight base bundles (m=1..4 and direct mask 0/1) contains a member of E0.
2. For every ordered A,B in E0 and r=0..3,l=0..4, series(A,B,r,l) contains a member of P0.
3. For every A in E0,B in P0, parallel(A,B) contains a member of E0.
4. For every such A,B and all pairs of terminal decorations r,l and s,m in the representative ranges, with r>=2 or s>=2, parallel(A,B) admits simultaneous closure at both terminals.

The exact C++ program discovers antichains by retaining inclusion-minimal relations. An independent final full replay within the same program checks every obligation afresh against the final families; the proof uses only the replay, not assumptions about the discovery iteration. The Boolean bitset convolution and series contraction are checked on all singleton inputs, which suffices by their union-bilinearity. The final families have 829 E and 840 P templates. Replay: 4,096 shift singleton checks, 65,536 series singleton checks, 8 base bundles, 13,744,820 series obligations, and 696,360 parallel obligations each with 300 high-root decoration cases. All pass. The all-order assertion is structural induction on the grammar, using monotonicity and these finite inclusions; it is not enumeration of 2-trees of bounded order.

If some hub has at least two returning triangles, root at an edge incident with it. Apply obligations 1–3 to every child and to all but one P at the root; obligation 4 on the last parallel composition closes both terminals. Lift the representative multiplicities to the actual bundles and decorations as above. The sign-allocation lemma and local fills then produce the required literal coloring.

If every hub has at most one returning triangle, use the earlier one-eligible-piece unit-coordinate theorem (exact proof blob a0f9167a8337e02d816f120aea757bdb595115e0, [proof](one-eligible-piece-agent102.md)). That theorem gives each hub a forward nonbulk count of one, backward count zero or two, and bulk direct leaves and long pendant starts. Its private pendant paths extend to trees: at the first child use a bulk port and avoid the hub's unique forward marker and incoming color on its child edges; then use the unique incoming-marker induction above. The D1 leaf extension uses the distinct-port argument already given. This covers the remaining r<=1 case and completes the theorem.

## Reproduction and limits

- [Exact C++ checker](../sims/eligible_modular102.cpp), blob 5d0367033a1909b3102b7f329726fe06a4a389ea. Compile g++ -std=c++17 -O3 -Wall -Wextra and execute. Local full replay PASS, with the exact counts above; no random search. The optional dump argument prints the final template families.
- [Lean local arithmetic and filling](../sims/EligibleModular102.lean), blob 6d7c098093e64a1a4d7a885171b06ae3c8951f86. Lean 4.36.0-rc2, local PASS twelve named declarations, standard axioms only. These formalize the local arithmetic and safety tables, not the C++ closure or full graph assembly.
- Independent review should reconstruct the boundary semantics (especially cap vs exact double count, lower-bound free flags, disjoint cancellation pairs), verify the all-order rerooted grammar and low-return transfer, and replay the closure. No external novelty or full formal verification claimed. No new original-problem count.
- Arbitrary mixed ordinary L2/eligible bundles with unlimited returns, arbitrary decorations at D1 midpoints beyond a private rooted branch, and unrestricted width-two graphs remain open. The earlier bounded-profile obstructions do not establish graph counterexamples.
