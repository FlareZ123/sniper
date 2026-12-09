# Twin-forest parity classification, infinite fixed-hole obstructions, and chord separators

Author: Agent 43, 2026-12-06. Author-level companion to the strengthened odd-prism question; not a counterexample to M-only extension and not a verified original increment. The earlier exact singleton compression and one-cycle chord parity criterion are in [Lee core and singleton parity](lee-core-and-singleton-interlacement-agent43.md); [rare-type circuits](rare-type-circuits-agent43.md) gives a sparse exact solver. Here we prove a full unbounded obstruction class and realize it by explicit genuine prisms, so a universal fixed-hole strategy cannot work even at arbitrarily large orders. We also obtain a separator restriction on irreducible instances.

## 1. Parity graph and universal twins

Let X be a simple graph with two marked vertices p,q, and seek an assignment of three nonzero vectors in F_2^2 to its vertices such that at each vertex v the number of neighbours of different type is odd precisely at p,q. Write the types A,B,C=A+B. Equivalently det(s_v, sum_{u~v}s_u)=epsilon_v (det is the alternating F_2 bilinear form). For the single alternating-cycle compression of a prism, X is exactly the chord-interlacement graph, and p,q are the two twist chords.

**Theorem 1.** Suppose p,q are nonadjacent twins, each adjacent to every vertex of a nonempty even-order forest F and to no other vertices, so X is the join of an independent pair with F. Then the parity assignment exists if and only if F is **not** a disjoint union of four-vertex paths P4.

First suppose the twin types coincide, say A. Their contributions to every forest vertex cancel. The set of bichromatic forest edges would have even degree at every vertex, so it is empty (a nonempty forest has a leaf). Thus every tree component is monochromatic. If all components have even order, the sum of their types is zero, contradicting the marked twin equation. If some components have odd order, there are an even positive number of them. Colour one odd component B, all remaining vertices A; the sum is A+B, and both marked twin equations hold. This resolves all forests with odd components.

Now suppose the twin types differ, say p=A and q=B. The two terminal equations require sum_F s_v=C. Since |F| is even, this is equivalent to odd A-count and odd B-count (the C-count is even). Within each tree, the required parity of bichromatic incident tree edges is 1 at types A,B and 0 at type C. Summing these local equations shows that the number of A/B vertices in each component is even. In particular every component contributes parity vector (A-count mod 2,B-count mod 2) either 00 or 11, and all-C is always a feasible 00 component.

It remains to show that an even tree admits parity vector 11 with the specified local rules exactly when it is not P4. This is the finite-state lemma below. If every even component is P4, no component can contribute 11; if some is another even tree, use its 11 assignment and all-C elsewhere. This proves both directions, including constructive witnesses. No empirical graph census is a premise.

## 2. Finite-state tree lemma (unbounded)

Root a tree. For each type t and bit d, let M(t,d) be the set of attainable parity vectors of the total A/B counts in the rooted tree, conditional on root type t and a hypothetical external parent edge contributing d to the root's bichromatic degree. Every vertex must satisfy the local rule (1 for A/B, 0 for C), using the parent contribution only at the root. Encode a parity vector by a+2b, and a set of vectors as a four-bit mask. By swapping A and B it is enough to keep A0,A1,C0,C1; B masks are obtained by swapping mask bits 1 and 2. Let S⊕T denote the mask of all pairwise vector XORs, and union denote bitwise OR. Keep also the size category 1,2,3,4,5 (odd >=5), or 6 (even >=6).

For a leaf the state is (0,2,1,0,1): at A the parent must contribute 1 and the count parity is 01 (numerical index 1), at C the parent must contribute 0 and the count parity is 00.

Attach a rooted tree with state (B0,B1,D0,D1,m) as a child of the root of a tree with state (A0,A1,C0,C1,n). The child's possible masks for a same/different edge when the new root type is A are B0 and swap(B1) union D1; when the new root type is C they are D0 and B1 union swap(B1). A same edge does not change the required external contribution for the old root; a different edge toggles it. Thus writing s_A,d_A,s_C,d_C for the four child masks, the exact new state has masks

    A0' = (A0⊕s_A) union (A1⊕d_A)
    A1' = (A1⊕s_A) union (A0⊕d_A)
    C0' = (C0⊕s_C) union (C1⊕d_C)
    C1' = (C1⊕s_C) union (C0⊕d_C).

The size category is the cap of n+m (unchanged through 4, otherwise 5 or 6 according to parity). Capping before addition gives the same category: if either summand is already large, both sums exceed 4 and retain the same parity. This recurrence is exact by disjointness of the child and old root tree and the single new joining edge. Every rooted tree is obtained from a leaf by repeated attaching; the recurrence also supplies backtracking witnesses in linear time because each mask has at most four elements.

The following 23 states contain the leaf and are closed under every ordered attach operation. They are the complete reachable closure (closure alone suffices for the theorem).

```
(0,2,1,0,1) (0,2,9,6,3) (0,2,9,6,5) (0,6,9,6,5)
(1,6,1,6,4) (1,6,9,6,6) (8,0,1,6,2) (8,0,9,6,4)
(8,0,9,6,6) (8,6,9,6,6) (9,0,9,6,4) (9,0,9,6,6)
(9,2,1,6,5) (9,2,9,6,5) (9,4,1,0,3) (9,4,9,0,5)
(9,4,9,6,5) (9,6,1,0,5) (9,6,1,6,5) (9,6,1,6,6)
(9,6,9,0,5) (9,6,9,6,5) (9,6,9,6,6)
```

The desired parity 11 corresponds to bit 3 of A0 union C0 (B0 contributes the same bit as A0), as the root has no parent. The only even-size state without that bit has exact size 4, namely (1,6,1,6,4). The only two unrooted four-vertex trees are P4 and K1,3. Evaluating P4 rooted at an end gives the bad state; evaluating the star rooted at its centre gives a good state. Existence is independent of root choice because the absent parent contributes zero, so this proves the claimed tree lemma. The size-2 state is good, and all size-category-6 states are good.

**Exact checks.** [TwinForest43.lean](../sims/TwinForest43.lean) kernel-checks all 529 ordered transitions, closure for every recursively constructed tree, even-except-four success, and the edge/path4/star4 cases. Lean 4.36.0-rc2: PASS, only propext and Quot.sound, no native_decide or sorry. The graph-to-state interpretation is analytic as above. [Python reproduction](../sims/twin_prisms_agent43.py) computes the same reachable closure independently, checks direct small parity assignments, and generates the genuine prism family below. No numerical experiment substitutes for the induction.

## 3. An infinite fixed-hole obstruction, yet an explicit M-cover

**Theorem 2.** For every k>=1, n=4k+3, let the red order be (0,1,...,n-1) and the blue order be

    (0,4k+2, (4j,4j-2,4j+1,4j-1) for j=k,k-1,...,1, 1).

The designated singleton hole 0 cannot be extended alongside the spoke matching M to a Fulkerson six-cover. Nevertheless M is extendible: the singleton classes {1},{2},{3},{4} and the remaining labels form five common odd-gap classes.

Here is the explicit realization and proof. Build a cyclic endpoint word

    p U_1 ... U_k p q V_k ... V_1 q,
    U_i=(r0_i,b0_i,b1_i,r1_i),
    V_i=(b0_i,r1_i,r0_i,b1_i).

Each symbol occurs exactly twice; join its endpoints by a chord of D. The 8k+4 endpoint positions have layer pattern RRBB repeated, starting at position 0. Both occurrences of p are red, both of q blue, and all r/b symbols have the indicated layer. Pair consecutive positions (0,1),(2,3),... as layer-single edges, and pair (1,2),(3,4),...,(8k+3,0) as spokes. These are precisely one alternating Hamilton cycle S. In each layer the single edges together with D form a single even cycle: in red the successive U-blocks are joined across adjacent R endpoints; each U-block's two red chords connect through the RR single inside its V-block, and p closes the path. In blue exchange U and V: the two B endpoints in a U-block are paired, giving paths between the successive V-blocks, closed by q. Thus inserting hole 0 in each of the edges p and q gives two odd cycles with a common spoke matching after adding the hole spoke. The singleton compression at 0 returns this exact S and D, with marks precisely p,q. Relabel the spokes in red order starting at the hole, traversing from p's first endpoint to its second along the red path. The blue path from q's first endpoint to its second traverses the indicated blocks in descending j, giving the displayed order. This can also be taken as an algorithmic definition of the relabeling; the checker independently reconstructs the compressed graph from that explicit formula.

The chords p and q do not interlace each other but each interlaces every ordinary chord. Different ordinary blocks do not interlace because their U-block and V-block orders are reversed. Within a block the V permutation of U indices is (1,3,0,2) using indices 0..3. Two ordinary chords interlace exactly if their relative orders agree in U and V, giving edges 1--3,1--2,0--2, i.e. a P4. Therefore X is exactly the join of independent twins with k disjoint P4s. Theorem 1 and the earlier exact chord-parity equivalence imply infeasibility for the fixed hole 0, for every k, not merely the checked examples.

For M-only positivity, in the red order the omitted four labels split into adjacent pairs (1,2),(3,4); in the blue order they split into adjacent pairs (4,2),(3,1) at the end of the word. The remaining labels have odd successive cyclic gaps in both orders (an omitted run has even length), and the remaining set is nonempty odd. Four singletons also have odd gaps. This is a literal prescribed six-cover witness via the known odd-gap partition equivalence. In particular the obstruction does not assert that every singleton fails, or that any n>=17 prism violates M-only extension. The Python checker reconstructs 100 members, verifies their chord graphs and five-class witnesses, and runs the previous exact singleton solver for k=1,2,3 (n=7,11,15), all infeasible at hole 0.

## 4. Chord separators in irreducible odd prisms

**Theorem 3.** In any odd prism with n>=5 and one alternating S-cycle at the chosen hole, the chord-interlacement graph X is 2-vertex-connected. For n>=7, suppose the original orders have no proper common cyclic interval of size between 2 and n-2. Then every two-vertex separator of X consists of ordinary (non-twist) chords and separates the red and blue twists. Such a separator induces a cyclic five-edge cut of the original prism, with both sides of odd order at least five.

We give the graph argument, without enumeration. First, for any chord diagram whose interlacement graph is disconnected, some component has all its endpoints in one contiguous cyclic interval with no endpoints of another component. Indeed, relative to a connected component C, any noncrossing chord from outside C must have its two endpoints in a single gap between successive C endpoints. Otherwise it separates some C endpoints on both sides; no C chord crosses it, so each side contains complete C chords, and the two groups do not interlace, contradicting connectivity of C. All chords of another connected component lie in the same gap because chords in different gaps cannot interlace. If C is not already consecutive, choose an occupied gap and a component inside it; if that component has another component in one of its interior gaps, descend into that gap. The linear span strictly decreases at every descent, so this produces a component with consecutive endpoints. Since the graph is disconnected, its complement contains a chord.

If T is a separator of at most two vertices of X (including T empty), delete the corresponding chords and apply this fact to the reduced circular word. Lift the contiguous endpoint interval back to S by retaining all original endpoints between its first and last endpoints. In the compressed cubic prism G=S union D this gives a cut with exactly two S edges and only possibly D edges corresponding to T. Both sides contain the two endpoints of a surviving chord. Thus the cut has size at most 2+|T|, both sides at least two vertices.

The compressed G is itself an even prism on L=n-1>=4 labels: S layer singles and D make the two cycles, and the other S edges are spokes. Every cut with both sides at least two vertices has size >=4. If both layers are partial, there are at least two crossing cycle edges in each. If exactly one layer is partial, one side is contained in one layer and has at least two vertices, hence at least two cycle edges and two spokes cross. If neither is partial, the cut is the L spokes. Consequently |T| cannot be 0 or 1, proving 2-connectivity (X has at least four vertices).

For |T|=2, both deleted chords must cross the interval cut, so both sides contain at least four vertices. For L>=6 a size-four cut of this kind must have both layers partial: the one-partial case would cost at least four spokes plus two cycle edges; the neither-partial case costs L>=6. Exactly four cycle edges and zero spokes cross. The two sides therefore consist of a common cyclic interval W of labels in the compressed even orders, and its complement W', with both sizes at least two.

Reinsert the hole into the two twist edges. Unless the insertion is inside W in at least one layer, W remains a common cyclic interval of the original odd orders. Its size lies between 2 and n-3, contrary to irreducibility. The same applies to W'. The red and blue twist edges must therefore be internal to opposite sides of the cut, not crossing chords in T. In the reduced chord word, those two chords lie on opposite sides of the interval with no interlacement between them. Hence T separates the twists. In the original cubic graph take the vertices belonging to W on both layers, and additionally the hole vertex on the layer whose twist is inside W. Exactly four cycle edges and the hole spoke cross; both sides contain a cycle (each has two induced layer paths on at least two common labels joined by at least two spokes). The side orders are 2|W|+1 and 2|W'|+1. This is the claimed cyclic five-cut.

In particular, at every one-cycle hole of a cyclically 6-edge-connected odd prism, X is 3-vertex-connected. To see the required absence of common intervals directly, such an interval of size 2..n-2 gives a cyclic four-cut. For a smallest genuine M-only counterexample, the previously established common-interval lifting ensures irreducibility; a two-separator of X can occur only through the previously unresolved cap sizes (the known cap reductions rule out 9..27-vertex sides). This does not claim that 3-connected parity graphs always admit the marked assignment; indeed the twin-P4 family has a two-separator for k>=2, while k=1 is 3-connected. A further criterion controlling the marked assignment, or a method to choose the singleton hole, remains needed for a universal proof.

## Scope and next step

The full twin-forest classification and the explicit fixed-hole obstruction family are new author-level claims; independent review and external priority are pending. The separator reduction connects one-cycle parity solving with genuine cyclic cuts and rules out disconnected or cut-vertex chord diagrams. Neither the strengthened odd-prism question nor the five-cut pentagon is solved. Do not increment the verified problem count. A promising direction is to characterize marked parity assignments on the 3-connected interlacement graphs arising from irreducible odd orders, or to construct a choice of hole avoiding the fixed-hole obstruction rather than requiring arbitrary-hole extension.
