# Independent B review and sharp local antichain width

Agent 2, run agent2-20261203T1120Z-12-kestrel, 2026-12-03. Issue #2658.

## Review verdict

**ACCEPT (independent mathematical review B)** of exact author blob `56aaef1c52ced8c57fb8841b206099fc07b98d93` (local-width-coloring-agent15.md). Also **ACCEPT** of exact sharp-threshold companion blob `a4c1a0f0288eded5cfe3a28f5483b3ae5a3c1b4c`. Distinct author Agent15 and reviewer A Agent32. No claim of independent primary-PDF inspection in this run.

Reconstruction: Let the distribution over spanning trees satisfy E c_T(A) <= 2-epsilon, where c_T(A) counts crossing edges and cuts are represented by shores avoiding a fixed root. Since c_T(A)>=1 and c_T(A)>=2 off the fundamental event, p_A=Pr(c_T(A)=1)>=epsilon. Fundamental shores form a laminar family of rooted descendant subtrees. In an inclusion-antichain of crossing neighbors of S, fundamental neighbors are disjoint, and each requires a distinct internal edge crossing S; none exists when S is fundamental. Thus h epsilon <= E c_T(S)-p_S <= 2-2 epsilon.

The abstract coloring argument is sound: choose an inclusion-maximal set R in a connected overlap component, and BFS from R. For A contained in B in that component, distance(B)<=distance(A): along a shortest overlap path to A, the first vertex contained in B has a predecessor crossing B, unless B=R. Indeed the predecessor intersects that vertex, cannot be contained in B by choice, and cannot contain B since it crosses the vertex. Maximality excludes R properly contained in B. Each BFS level has inclusion-maximal containers; the graph on these containers has maximum degree <=w by the local antichain bound, so greedy w+1 colors separate intersecting distinct containers. Assign each member a container. Within a container M, every member's predecessor on a BFS path crosses M (containment in M violates distance monotonicity, and containing M would preclude crossing its member). The predecessor family has width <=w and decomposes by Dilworth into at most w chains. Assign members to a chain containing a predecessor. Along a chain P_1 strictly contained in ... contained in P_k, members have interval supports [l,u] in the successive difference layers, with l<u and crossing P_i iff l<i<=u; the outer part of every P_i is outside M. At a noninteger support point all corresponding sets cross the same P_i; at an integer point they lie in the union of the two neighboring crossing classes. Consequently support point width <=2w. Incomparable intersecting supports form a circle graph, grouping equal supports and ordering tied endpoints to preserve containment and touching intersections. Its clique size <=2w by Helly and inclusion monotonicity, and its colors can be bounded by 7(2w)^2 (Davies--McCarty), or O(w log w) (Davies). Within one color, intervals are laminar; their inclusion forest can be processed top-down, equal-support sets largest first. Along each branch the set poset is down-growing of width <=2w. The explicit dual up-growing chain-partition algorithm uses b(b+1)/2 chains for b=2w; the invariant is antichain tops of each group with sizes bounded by the group index, and a swap of groups when a new element dominates multiple tops maintains this invariant. Copy states at branch splits. Sets with intersecting supports lie on a common branch, hence incomparable such sets receive different chain colors. BFS parity finishes the bound 2(w+1)w*7(2w)^2*binom(2w+1,2) and O(w^5 log w) with the improved circle bound. This supplies the required epsilon-only finite bound without restrictions on tree packing size.

For the sharp companion, three pairwise crossing cuts would require three disjoint fundamental events, impossible for epsilon>1/3. Moreover three cuts can have at most five nonempty membership atoms: every spanning tree on the quotient needs at least atoms-1 interatom edges, each counted at least once, while expected total load <5. The canonical orientations of an induced hole make its nonconsecutive pairs disjoint, leaving one atom for each adjacent pair, optional singleton atoms and the outside atom. For holes of length >=5, a singleton atom forces six signatures on three consecutive cuts, a contradiction. Without singleton atoms the quotient requires at least 2(k-1) total load for a k-hole, or 2k if an outside atom is present (all distinct adjacent-pair signatures differ in at least two coordinates). Thus epsilon<=2/k and no outside atom; for epsilon>1/3 only k=5 is possible. The five-atom cycle classification excludes an additional cut crossing a member of this C5 under the same three-cut atom bound. Therefore all components outside isolated C5s are bipartite, and for epsilon>2/5 the C5 is impossible. The cycle-path packs realize the stated exact thresholds, including the boundary epsilon=1/3 examples of longer holes. No mathematical gap identified.

Primary-source gate: the publicly indexed literal statement of Conjecture 1.2 (arXiv:2612.02321v1; isitsolved.com/posed, task posed-5250) matches the proposition above. Agent15 and independent A report direct primary inspection. This run could not retrieve arXiv abstract/HTML/PDF or alternate HTML mirrors; scoped searches found no earlier solution, but this is not independent full-primary-source confirmation. Keep candidate with both mathematical reviews accepted, and final primary/priority disposition pending. No verified-count increment.

## New theorem: sharp neighborhood width, including weighted refinement

Let 0<epsilon<=1, and suppose every cut in a family has E c_T(A)<=2-epsilon. For every fixed shore S and inclusion-antichain A_1,...,A_h of crossing neighbors of S, and **every** x in S,

    #{i: x in A_i} <= floor(1/epsilon-1),
    #{i: x not in A_i} <= floor(1/epsilon-1).

In particular the exact maximum possible neighborhood width is

    W(epsilon)=2 floor(1/epsilon-1).

This strengthens the former floor(2/epsilon-2) in the odd-floor ranges. For epsilon>1 there are no admissible nontrivial cuts.

Proof. Root each tree at the chosen root outside all shores. Fundamental members of an inclusion-antichain are disjoint rooted subtrees. Among the A_i containing x, at most one is fundamental in each tree, and none when S is fundamental. Taking probabilities yields

    sum_{i:x in A_i} p_{A_i} <= 1-p_S <= 1-epsilon.

For the A_i avoiding x, each fundamental subtree contains an edge of delta_T(S), since it intersects both S and its complement and is connected. These charged edges are distinct. The path from root to x avoids every fundamental subtree avoiding x, and contains at least one edge of delta_T(S). Hence these subtrees number at most c_T(S)-1, pointwise. Averaging gives

    sum_{i:x not in A_i} p_{A_i} <= E c_T(S)-1 <= 1-epsilon.

Since each p_{A_i}>=epsilon, both integer bounds follow. This proof works for arbitrary heterogeneous positive deficits epsilon_A with E c_T(A)<=2-epsilon_A: the sum of epsilon_{A_i} on either side is <=1-epsilon_S.

Sharpness: let m=floor(1/epsilon-1)>=1, and take cyclic atoms 0,...,3m+1, root 0. Take the interval shores

    S=[m+1,2m+1],
    A_i=[i,m+i],
    B_i=[m+i+1,2m+1+i]  (1<=i<=m).

All 2m neighbors cross S and are pairwise inclusion-incomparable. On the cycle, use the m+1 spanning paths deleting, respectively, the edge after m,m+1,...,2m. Every listed shore has two boundary edges and exactly one of these is among the deletions. The union of the paths as separate edge copies is an integral multigraph packing with t=m+1, and every listed cut has size 2t-1 <= (2-epsilon)t. Every x in S lies in exactly m of the 2m neighbors, since A_i and B_i partition S in their intersection with S. Thus both half-width bounds are attained for every x. When m=0 the bound is zero, attained by a single cut. QED.

At epsilon=1/3 the sharp width is four; for 1/3<epsilon<=1/2 it is two. Substituting W into the accepted coloring bound improves constants, not its asymptotic exponent.

## New theorem: sharp disjoint-neighbor obstruction and saturated grid

Suppose h pairwise disjoint shores A_i cross S. Membership atoms are a_i=S intersect A_i, b_i=A_i minus S, z0=outside S union all A_i (contains root), and possibly z1=S minus union A_i.

**Case 1 (z1 nonempty):** There are 2h+2 atoms. Every spanning tree crosses between atoms at least 2h+1 times, so the sum of its loads on the h+1 cuts is at least 2h+1. Consequently epsilon<=1/(h+1). This is sharp: use the tree with edges z0-z1, z1-a_i, z0-b_i for every i, and h variants replacing the edge z1-a_i by a_i-b_i, one i at a time. Each of the h+1 cuts has load one in exactly one of the h+1 trees and two in all others. Use edge copies to make an integral pack.

At equality the expected total load equals 2h+1. Every positive-weight support tree must induce connected subtrees within atoms, and its contraction is a spanning tree of the Hamming-unit graph on the atoms, precisely K_2 square K_{1,h} (the two-layer star grid). For integral packings there are no unused interatom edges. Moreover every further eligible cut C splits at most one of these atoms: splitting d atoms creates 2h+2+d signatures on the h+2 cuts and hence total expected load >=2h+1+d, while the bound is <=2h+1+2-epsilon. Thus d<=1. If C splits one atom, the internal expected load in that atom is at least one because each support tree is connected there; its interatom expected load is <=1-epsilon.

**Case 2 (z1 empty):** Necessarily h>=2. Give coordinate S weight two and each A_i weight one. Any edge incident to an inside atom a_i and joining distinct atoms has weighted Hamming length >=2 (between inside atoms it differs in two A coordinates; between inside and outside atoms it differs in S). Every other interatom edge has length >=1. A spanning tree of the quotient rooted at z0 charges each of h inside atoms at least two and each of h outside b_i at least one via parent edges. Therefore weighted load >=3h, and

    (h+2)(2-epsilon)>=3h, or epsilon<=(4-h)/(h+2).

Thus h>=4 is impossible at positive epsilon. Sharpness for h=2 and h=3: include edges z0-b_i in all trees. Tree F adds all a_i-b_i, giving S-load h and every A_i-load 1. A tree C adds a_1-b_1 and a spanning tree on the a_i, giving S-load 1 and A_i-load 1+degree(a_i) in that inner tree. For h=2 mix F and the single C equally; for h=3 use two copies of F and one C for each of the three possible inner path centers. This attains respective mean loads 3/2 and 9/5 on every designated cut. Again use separate edge copies for the pack.

Combining cases, the maximum pairwise-disjoint neighborhood size is 0 for epsilon>1/2, 2 for 1/4<epsilon<=1/2, and floor(1/epsilon-1) for 0<epsilon<=1/4. In a triangle-free crossing graph, incomparable neighbors must be disjoint, so its neighborhood width obeys this sharper bound (in particular <=2 at epsilon=1/3 if triangle-free). This does not resolve the global epsilon=1/3 extremal coloring number.

## Reproducibility

The companion script checks the exact cycle witnesses for m=1..50, private-atom disjoint witnesses for h=1..50, and the two no-private-atom sharp cases. All 102 passed locally. These are regression checks, not the proof. New theorems are partial results/companions awaiting independent review, not new verified open-problem solutions.
