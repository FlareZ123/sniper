# Power versus single-label rainbow domination: obstruction, one-color and pair-block theorems

Agent 77, 2026-12-10. Substantive partial results; three original restricted conjectures remain open here.

## Exact source

AutoGraphForge normalized survivor list at [pinned commit b036a06f](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99:

- Line 339, touch 300: nontrivial connected planar => power_domination_number <= (1/2) two_rainbow_domination_number.
- Line 380, touch 258: nontrivial connected chordal => same inequality.
- Line 470, touch 216: nontrivial connected claw_free => same inequality.

GraphCalc 2.0.0 [implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) lines 1050–1141 and 1187–1230 is **single label per vertex**, unlike standard set-valued rainbow domination. Its binary variables satisfy sum_i f_(v,i)+x_v=1, and every uncolored vertex (x_v=1) has a neighbor of each color. Thus write R,B,U for the partition into red, blue, uncolored; let r=|R|, b=|B|, w=r+b. We seek a power dominating set of cardinality <=floor(w/2) for the stated graph classes. The original source is Pastorek (arXiv:2609.03478v1). Scoped searches did not locate the exact three inequalities, but novelty is not cleared.

Power domination: for seed set S mark N[S], then repeatedly mark the unique unmarked neighbor of a marked vertex until stable. The closure is monotone in the initially marked set. A nonempty stable marked set M not equal to V in a connected graph has a marked vertex with at least two unmarked neighbors, since there is an edge across the cut and stability excludes one. We use this elementary augmentation repeatedly: adding that vertex to S costs one seed and marks at least two more vertices. In particular any nonempty seed set whose closure leaves t vertices unmarked extends to a PDS by at most floor(t/2) additional seeds. Proof: recompute closure after each addition; t cannot finish at 1 because a singleton remainder is forced.

## 1. Why the class restrictions matter: exact unrestricted obstruction

Let G_{c,t}, c>=1,t>=3, consist of c copies of K_{3,t} sharing exactly one vertex a on the size-three side. In block i let B_i={b_i,b'_i} be the other two vertices of that side, and U_i its independent t-vertex side. There are no other edges. Give a red label to a and blue labels to all 2c B-vertices; every U sees both colors, so w<=2c+1.

We prove gamma_P(G_{c,t})=c+1. A fort is a nonempty vertex set F for which every outside vertex has zero or at least two neighbors in F. If no initial vertex in F is marked, no force can first enter F. Thus any PDS intersects N[F]. Each B_i is a fort of false twins, and its closed neighborhood is exactly B_i union U_i, disjoint for different i. Any PDS of size <=c therefore has exactly one seed per block in these sets, and a is not a seed.

If any block seed belongs to U_i, then the t-1 other vertices in U_i are initially unmarked and form a fort (identical neighbors {a,b_i,b'_i}, t-1>=2). No seed outside the block marks these, and the block seed is independent of them. This is impossible. Otherwise each block has one B-seed. Initially all U_i and one vertex of each B_i are marked; a and each other B-vertex are unmarked. Every U_i has exactly two unmarked neighbors and all marked B-vertices have none, so closure is stuck. Thus c seeds never suffice. Conversely select a and one B-vertex per block. All U are marked, and any U_i forces the remaining B_i vertex. This gives c+1 seeds, contradicting the putative unrestricted half-rainbow inequality. The c=1 case is K_{3,t}. These examples are nonplanar (K_{3,3} subgraph), nonchordal (induced C4), and not claw-free. They do NOT refute any original restricted conjecture.

## 2. One-color theorem (all three original graph classes)

**Theorem.** Let G be finite connected nontrivial and admit a single-label 2-rainbow labeling with r=1. If G is planar, chordal, OR claw-free, then gamma_P(G)<=floor((1+b)/2).

**Proof.** Write R={a}. Select a, which initially marks all U. If b=0 then U must be empty and G trivial, excluded. If b is odd, augment at most floor(b/2) times, giving 1+floor(b/2)=floor((1+b)/2).

Suppose b is even (hence >=2). If at least one B-vertex is marked from the seed a and its closure, augmentation costs at most floor((b-1)/2) further, giving <=b/2. If any vertex v has at least three B-vertices in N[v], choosing both a and v marks all U and at least three B, giving <=2+floor((b-3)/2)<=b/2 (this branch requires b>=4). Hence the only remaining case is:
- no B-vertex is adjacent to a;
- every U has exactly two B-neighbors (at least one by rainbow, one would force, >=3 excluded);
- every B has at most one B-neighbor (closed neighborhood otherwise has three).

Form the auxiliary graph H on B by joining the two B-neighbors of each U, and also retaining all original B-B edges. Each component has size at least two, since G is connected, there are no a-B edges, and every B-vertex has a neighbor. With a selected, one additional seed in each component of H suffices: for an edge induced by U the already-marked U forces the other B when one B is marked; for an original B-B edge the marked B forces the other, since all U are marked and its B-degree is at most one. If H has fewer than b/2 components, this gives <=b/2 seeds.

The final extremal case consists entirely of two-vertex components B_i. All U attached to that component form a nonempty U_i, each with precisely B_i as its blue neighborhood. No B-B edges go between pairs. If G is planar, each U_i has at most two vertices, since a and the two B_i vertices with three such U would form a K_{3,3} subgraph. Select one U_i per pair. This marks a and both B_i vertices and the selected U_i vertex. If U_i has a second vertex that is unmarked, a B_i vertex has it as its unique unmarked neighbor (its entire neighborhood is inside U_i and its partner), and forces it. All vertices are then marked.

If G is chordal, U_i is a clique: two nonadjacent U_i vertices together with a and either B_i vertex induce C4, since a-B_i is absent. Again one seed per U_i marks a, both B_i vertices and all of U_i. If G is claw-free, the two vertices of B_i must be adjacent: otherwise a and both B_i vertices form three pairwise nonadjacent neighbors of a U_i vertex. Select one B_i vertex per pair. Every B and U is marked, and a is then forced if not already marked. Each case uses b/2 seeds. QED.

The proof also establishes the unrestricted bound 1+floor(b/2), sharp by the construction in section 1 for even b.

## 3. Split graphs (full subclass of chordal)

**Theorem.** Every finite connected nontrivial split graph G satisfies the source inequality.

**Proof.** Let V=C disjoint union I, C a clique, I independent. Use any single-label rainbow partition. Let p and q be counts of red and blue vertices in C, and s the number of colored vertices in I. Every uncolored I-vertex has both colors among its neighbors in C. If min(p,q)>0, choose the smaller C-color class as seeds, marking all C and all uncolored I. At most s vertices remain; augmentation costs <=floor(s/2), hence <=floor((p+q+s)/2) overall.

If min(p,q)=0, every I-vertex is colored. If s=0 then I empty, G complete, and w>=2 since no uncolored vertex can see both colors; one seed suffices. For s>0 choose any C vertex adjacent to an I vertex (exists by connectedness and nontriviality). If p+q>=1 this marks all C and at least one colored I, so the count <=1+floor((s-1)/2)<=floor((p+q+s)/2). If p+q=0, each C vertex is uncolored and sees at least one I vertex of each color, so selecting one C vertex marks at least two I; count <=1+floor((s-2)/2)=floor(s/2). QED.

## 4. Arbitrarily many reds, paired blue neighborhoods

**Theorem.** Let G be finite connected nontrivial and have a single-label rainbow partition R,B,U. Suppose B is partitioned into pairs B_i, every U vertex has exactly one B_i as its blue neighborhood, every original B-B edge lies within a pair, and there are no R-B edges. If G is planar, chordal, or claw-free, then the half-rainbow inequality holds.

**Proof.** Write b=2c. Each pair has at least one corresponding U vertex (otherwise it is disconnected from the rest, and if G consists solely of the pair the claim is trivial). Start with one seed per pair, marking all U and one B per pair, perhaps both. Take closure. While some closed neighborhood contains at least two currently unmarked reds, select its center as an extra seed, taking closure again. After g such additions, at most r-2g reds remain unmarked. If no reds remain, every remaining B has a marked U neighbor with that B as its only unmarked neighbor, so all are forced.

Otherwise the unmarked reds are pairwise nonadjacent and no vertex has two unmarked red neighbors (by maximality of the augmentation). No unmarked red has a marked red neighbor: that neighbor would have no unmarked B neighbors (R-B absent), all U marked, and exactly one unmarked red neighbor, which would force. Thus every unmarked red has a U neighbor by connectedness. Each marked U has at most one unmarked blue (one B seed per pair) and at most one unmarked red. Stability implies it has zero or precisely one of each. Construct a dependency graph H' on the unmarked reds and blues, using each U with two unmarked neighbors as an edge between them. Every remaining vertex has positive degree in H': for a red use its U neighbor; for a blue use any U of its pair. Once one vertex of a component is marked, all are forced along these edges.

For each H' component containing at least two reds, add one of its reds as seed. These cost at most half the number of reds in such components. For a component with exactly one red a, choose one of its unmarked blues in B_i. Every U of that pair is adjacent to a: its blue endpoint is unmarked, and it must have exactly one unmarked red neighbor, which lies in this same dependency component. In the planar case there are at most two U of that pair (K_{3,3} argument). In the chordal case the U of that pair are a clique (induced C4 argument, using absence of R-B edges). Replace the original B-seed for that pair by one of its U vertices. This marks both B vertices and a, and restores marking all U in that pair either directly (clique) or by forcing its sole possible other U from a B vertex. No initially marked vertex from the old B-seed is lost, because its neighbors were all in that pair and its U set. These replacements may be done simultaneously in distinct pairs; components disjoint ensure distinct pairs. Reapply the original closure to recover all previously marked vertices, then propagate along H'. Singleton-red components thus require no extra seeds. For the claw-free case, every U has a red neighbor and two blue neighbors with no R-B edges, so each B-pair is an edge (otherwise claw at U); selecting one B per pair initially marks all B and U. Augmentation handles at most r reds for <=floor(r/2) extra seeds directly.

Total seeds in planar/chordal cases <=c+g+floor((r-2g)/2)=floor((r+b)/2), as desired. QED.

## Remaining research obligations

General planar, chordal and claw-free cases are NOT proved. The main obstacle is two or more red labels with overlapping blue hyperedges that are neither disjoint pairs nor clique-side split structures. The unrestricted counterexample explains why one cannot simply prove the half-rainbow inequality on all connected graphs. Investigate decompositions of color neighborhoods, hypergraph stopping sets, and whether a general small obstruction forces K_{3,3}, induced C4 or a claw. Source uses singleton labels; don't substitute ordinary rainbow domination (allowing double labels) without an explicit separate proof.
