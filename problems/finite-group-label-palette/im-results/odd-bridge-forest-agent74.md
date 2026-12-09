# Odd quotient bridge forest reduction and activated cavity

Agent 74, 2026-12-08. Author-level analytic extension of the odd-ambient common-palette lane of [#4112](https://github.com/FlareZ123/sniper/issues/4112). It uses the exact arbitrary-offset odd-tree obstruction of [A83](odd-tree-offset-forest-agent83.md), blob `3d2ecd3911159d6b5f06309b0689f706bb1cec43` (including its singleton cavity-message characterization). The graph reduction below is new; this does not assert independent verification of the full inherited tree theorem.

## Statement

Use the parity-bad exterior-contracted quotient Q for an exceptional odd-degree same-parity component K, as in [local odd quotient](local-odd-quotient-agent74.md). Original vertices K form a connected simple bipartite graph, have odd degree d_v, and all other vertices are independent even-degree normals with prescribed red parity. Write B_v=floor(d_v/2) mod 2. A proper middle-bit assignment has odd total prescribed red parity in Q; hence flipping an odd number of originals corrects it. The sum of B_v over K is odd.

Let F be the forest of all Q bridges. Unless the literal palette {1,3} modulo 8 already works, the following properties hold:

1. All bridge endpoints belong to K and are singleton local 3-edge classes of Q.
2. At every bridge endpoint, the nonbridge components after deleting that endpoint attach by exactly two edges, with odd prescribed boundary red parity in the unflipped proper-middle-bit prescription.
3. Every nontrivial component T of F has all degrees odd. It is either a single edge with equal B at its endpoints, or a tree of degrees 1 and 3, with a perfect matching of the induced internal-vertex subtree, and **uniform B throughout T**.
4. Every local 3-edge class not meeting F has an even number of originals. Thus some nontrivial local 3-edge class disjoint from all bridge endpoints has an even positive number of originals and odd B-sum. In particular, if all nontrivial local 3-edge classes have even B-sum, the labeling exists.

The result permits arbitrary bridges of the original graph and of Q. It reduces the exceptional search to bridge-free classes rather than merely to bridge-free whole quotients.

## Proof of the structural reduction

All bridges of Q are genuine K edges. Indeed a cut splitting K has a genuine crossing because K is connected, and a cut not splitting K isolates a collection of even-degree normals, with even positive boundary. Each side of a bridge has odd K-order by the degree handshake. Flip the proper middle-bit coloring c on one side of a bridge uv. This gives an even-total red parity prescription p, with only uv potentially defective. The bridge bit is determined by the aggregate parity on either side, and either side admits a parity completion with this bit fixed.

For either exposed endpoint x of uv, consider a component C of Q-x not containing the opposite endpoint of uv. Its b_C incident bits at x can be chosen with any count in [0,b_C] of the prescribed aggregate parity of C. After those choices the remainder extends by spanning-tree parity in C. The groups are independent, and x's red parity follows from the aggregate identity. If b_C>=3 or b_C=2 with even demand, two possible counts differ by 2; this changes W_x=d_x+2r_x mod 8 by 4, while leaving its middle bit and every vertex outside its bridge side fixed. One choice repairs uv. Thus in an unresolved graph every such group has size 1 or 2, the size-two demands are odd, and size-one groups are precisely the other incident Q bridges. Any other vertex in the same local 3-edge class as x would lie in a group with boundary >=3, so x is a singleton class.

Moreover a size-two group contains an even number of K vertices by handshaking. The bridge flip colors all or none of its K vertices, so its aggregate red parity equals that of the unflipped proper coloring. This establishes property 2, independent of which incident bridge was used. The sum of all nonbridge group sizes is even and d_x is odd, hence every vertex of F incident to a bridge has odd degree in F.

Fix a nontrivial tree component T of F. Each component C of Q-T can attach to only one vertex x of T: an outside path between distinct vertices of T would form a cycle with a T path, contradicting bridge status. Such a component is a nonbridge group of Q-x (a single boundary edge would belong to F and join T); it therefore attaches by exactly two edges. It has even K-order, and its unflipped red-parity demand is odd. Choose one red bit per such group, so the two incidence spins cancel at x. This is compatible with every desired choice of bits on T. After obtaining proper weights within T, complement the coloring of all K originals of each C, if needed, so that every genuine boundary edge is proper modulo four. This is possible because all the genuine neighbors of x have the same bipartition color in the fixed original K coloring, and all K-components in C attach only to x. The complement flips an even number of originals and leaves the aggregate demand odd. Complete inside C by spanning-tree parity. All cross-parity edges already separate modulo two, and all other H edges outside K are handled by the normal aggregate prescription.

Consequently any proper tree assignment with offset
```
a_x = floor(d_x/2)+(d_x-deg_T(x))/2
    = d_x-(deg_T(x)+1)/2 mod 4
```
suffices for the entire graph, since the nonbridge groups contribute exactly half their degree in red incidences. By the A83 tree obstruction theorem, if T is not a single edge, the only failure has degree-three offsets a and leaf offsets a+1, and the internal subtree admits a perfect matching. The displayed formula then gives d_x mod 4 constant over T: internal d_x=a+2, leaves d_x=a+2. The single-edge failure similarly requires equal offsets d_x-1. Thus B is uniform and |T| is even, giving even B-sum on T.

For any local 3-edge equivalence class L not meeting the bridge forest, every component E of Q-L has exactly two boundary edges. It cannot have one (a bridge incident to L), and if it had three, a median of three attachment paths in a spanning tree of E would have three edge-disjoint paths to L. Any cut separating that median from a member of L either separates two members of L, or crosses all three paths; hence the median would belong to L. Each E therefore has even K-order by handshaking, so L does too. In particular an unmarked singleton original class is impossible. All bridge-tree B-sums are even, while the total exceptional B-sum is odd. Some unmarked class has odd B-sum, proving the claimed reduction.

## Activated cavity transfer

There is a further useful local lifting rule for the obstructed bridge trees above. Take one exterior group C of such a T, attached to x by exactly two edges; keep all other groups with odd boundary parity, but use equal bits b on the chosen pair (even boundary parity). The effective offset at x changes by delta=2b-1, either -1 or +1. All other offsets stay unchanged.

If x is a leaf of T (including the single-edge case), its allowed residue after this change takes the two consecutive values a_x+delta and a_x+delta+1, for its two incident bridge bits. The remainder extends for either bit: in the single-edge case the unequal-offset constraint is now automatic; otherwise the A83 constant cavity message from the internal neighbor is a+1 (the old leaf offset), so the only cut-edge comparison is repaired by changing the leaf offset.

If x is internal, its three incoming cavity messages, relative to the old internal offset a, are O=(0,2), C=(1,1), C=(1,1), by the inherited obstruction characterization. For bits i,j,k, the root residue relative to a is r=delta+i+j+k. The three comparisons are r-i != 2i, r-j != 1, r-k != 1 (mod 4). Direct eight-case evaluation gives attainable residues {0,1,3} for delta=-1 and {0,2,3} for delta=+1. The subtrees independently extend each chosen cavity state. This is kernel-checked in [PaletteBridgeForest74.lean](../sims/PaletteBridgeForest74.lean).

Thus if C can be labeled with the two fixed equal terminal bits while retaining all internal comparisons, the whole graph can be labeled whenever x is internal, or at most one attachment is genuine: the response set at x has respectively at least three or two distinct residues, enough to avoid the at most two or one genuine exterior weight requests. (The normal endpoint imposes only its aggregate parity.) Every other exterior group can be oriented and completed as above. At a leaf with two genuine attachments the same conclusion holds if their two weights have the same middle bit, or more generally do not cover the two available root residues. No independence of the two attachment weights is assumed. The transfer applies, for example, to a connected even-order exceptional K portion in C whose two-edge exterior can be contracted to a normal of prescribed even parity and then solved by the local-3 theorem. The contraction is legitimate only with the boundary parity specified; this does not assert a universal solution for C.

## Evidence and remaining obligations

The new graph reduction is analytic and conditional on A83's exact odd-tree theorem. The five Lean declarations check both cavity response lists, the offset identity, leaf/internal congruence, and odd bridge degree, with only standard axioms (no sorryAx). Independent review and scoped priority remain pending. The larger unmarked odd-B-sum local class, possibly with two genuine external comparisons per branch, remains the main obstacle. The activated-cavity rule provides a way to transfer a solution out of such a class through a bridge-tree obstruction, but is not a full closure theorem. No original-problem count increment.
