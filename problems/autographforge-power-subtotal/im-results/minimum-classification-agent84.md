# Minimum-order counterexamples: exact classification

Agent 84, 2026-12-12. Author-level theorem and independent computational cross-check; independent nonauthor review pending. This is a companion to [the sharp fixed-sub-total theorem](sharp-subtotal-agent84.md), not a new original-problem count.

**Theorem.** Among all connected simple graphs violating gamma_P <= sub_t, the minimum order is ten. At that order there are exactly 36 isomorphism classes. Every one is planar and exactly 30 are chordal. All have gamma_P=3 and sub_t=2.

They are precisely the following graphs: choose a four-vertex core H, either K4 or K4 minus an edge (the diamond), and attach three disjoint twin pairs. Each pair's two vertices have the same nonempty set of neighbors in H, and these three support sets are pairwise disjoint. The support sizes are either (1,1,1) or (2,1,1). Require at least two universal vertices of H to belong to the supports. Each pair may independently have its own internal edge or not; no edges join different pairs. The six cases and numbers of decoration orbits are:

| Core | Supports | Count | Chordal |
| --- | --- | ---: | --- |
| K4 | 1,1,1 | 4 | yes |
| Diamond | 1,1,1 (both universal vertices used) | 6 | yes |
| K4 | 2,1,1 | 6 | yes |
| Diamond | double support = two universal vertices | 6 | yes |
| Diamond | double support = one universal and one nonuniversal vertex | 8 | yes |
| Diamond | double support = two nonuniversal vertices | 6 | no |

## 1. Reduction to adjacent degree-five hubs

Use the greedy power domination bound: after observing any nonempty seed set and closing under forcing, an unobserved residual of size s can be repaired with at most floor(s/2) additional seeds. Indeed if it is nonempty, connectedness supplies an observed vertex with at least two unobserved neighbors (otherwise the forcing closure was not complete); making it a seed observes at least two more. In particular a seed of degree d gives gamma_P <= 1+floor((n-d-1)/2). The exact two-hub bound in the linked paper gives gamma_P <= floor((n+2)/4) when sub_t=2. That paper also proves no counterexample below order ten.

For n=10, if maximum degree is at least four, the one-seed bound gives gamma_P<=3. If maximum degree is three, sub_t>=4 and gamma_P<=4 by the same bound; if maximum degree is at most two, a path or cycle is power dominated by one seed. Thus every violation at n=10 has sub_t=2 and gamma_P=3. If maximum degree were at least six, one seed of maximum degree and at most one additional seed would suffice. Hence maximum degree <=5, and the degree-sum definition of sub_t supplies two degree-five vertices x,y.

## 2. Four-vertex residual lemma

For any degree-five vertex x let X=V minus N[x]. It has size four. Since gamma_P=3, seeding x alone cannot force even one member of X: if it did, the residual after closure would have at most three vertices, and at most one extra seed would suffice. Hence X is a fort (every outside vertex touching X has at least two neighbors in X).

Moreover no single extra seed can observe three or more of X even before forcing, since a remaining singleton would force to completion. It follows that every outside vertex touching X sees exactly two vertices of X, and the induced subgraph on X has maximum degree one. Form the interaction graph on X, joining two vertices if adjacent in G or if they share an outside neighbor. Every component has size at least two: an isolated interaction vertex cannot have a neighbor in X, nor an outside neighbor since every outside neighbor touches exactly two members of X, contradicting connectedness. Within any interaction component, one newly observed vertex propagates to all members after all outside vertices have been observed: for an internal edge the observed endpoint has only that internal neighbor, and for a shared outside neighbor exactly those two internal vertices are its X-neighbors. Thus a component of size at least three would be observed by seeding any one of its members, and the residual of at most one vertex would force to completion. Contradiction. The interaction components are exactly two pairs. Each is a twin-pair fort (every outside neighbor of one endpoint sees both), and their closed neighborhoods are disjoint.

Apply this conclusion to both x and y. Write e=1 if xy is an edge, zero otherwise; let A,B be their respective exclusive neighbors other than x,y, with equal size a; C their common neighbors, with size m=5-e-a; and T the vertices adjacent to neither, of size t=3+e-a. Seeding x,y would leave T, so t>=2. The only possible patterns (e,a,m,t) are (0,0,5,3), (0,1,4,2), (1,0,4,4), (1,1,3,3), (1,2,2,2).

## 3. Necessity of three disjoint pair forts

**Nonadjacent hubs, a=0.** The residual after seeding x is {y} union T. The vertex y is paired with some member of T; the other two T vertices form a second pair. All common neighbors touch the pair containing y, so none can touch the second pair. Nor can x or the other pair touch it. This disconnects G.

**Nonadjacent hubs, a=1.** In the x-residual {y} union B union T, y is adjacent to the unique B vertex, so the two form a pair and T is the other pair. Symmetrically x and the unique A vertex form a pair in the y-residual, with T again the other pair. Thus T cannot touch x,y,A,B or C (the common neighbors already touch the pair containing y). Again disconnected.

**Adjacent hubs, a=1.** The outside vertex y has exactly one neighbor in the x-residual B union T, impossible for a fort.

**Adjacent hubs, a=2.** Now A,B,T are each pairs: y touches both B vertices in the x-residual, while x touches both A vertices in the y-residual. T has no edges to either A or B. Its outside neighbors lie in the two-element common set C. Choose c1 in C touching T, which exists by connectedness; by the disjoint residual-pair neighborhoods it touches neither A nor B. Write c2 for the other common vertex.

If A and B touch each other, twin equality forces all four cross-edges. Seed c1 and one endpoint of whichever of A,B touches c2 (if neither touches c2 choose either). The seeds observe both hubs, T, the entire other pair, and at least the seeded endpoint. If c2 touches the chosen pair it is observed; otherwise c2 touches neither pair. An endpoint of the other pair can force the one remaining member of the chosen pair, since every other neighbor is observed. If c2 is still unobserved, either hub now forces it. This contradicts gamma_P=3. Thus there are no A-B edges. If c2 touches both pairs, the seeds c1,c2 observe the entire graph, again impossible. Consequently A,B,T have mutually disjoint closed neighborhoods.

**Adjacent hubs, a=0.** The hubs are true twins and C has size four. Their common residual T consists of twin pairs P,Q with disjoint nonempty supports A0,B0 contained in C. Let D=C minus (A0 union B0). If |D|<=1, reorder so that |A0|>=|B0|, giving |A0|>=2 and |B0|+|D|<=2. Seed a vertex p of P and a vertex b of B0. Both hubs, Q, A0, and b are observed, so at most one C-vertex is unobserved. The hub x forces that vertex if needed. Then an A0 vertex forces the missing endpoint of P if needed. This is impossible. Hence |D|=2, with A0={a}, B0={b}. Seeds a,b observe all vertices except possibly the two D vertices. If either a or b is adjacent to any D vertex, x can force the last unobserved D vertex if necessary, again impossible. Thus neither a nor b touches D. The two D vertices have exactly x,y as outside neighbors, so they too form a twin-pair fort with closed neighborhood disjoint from those of P,Q.

This proves that every minimum counterexample has three twin-pair forts whose closed neighborhoods are mutually disjoint.

## 4. Core and exact enumeration

The three pairs occupy six vertices; their nonempty mutually disjoint supports lie among the four remaining vertices. Hence the support sizes are precisely (1,1,1) or (2,1,1). Pair endpoints have degree at most three, and an unused core vertex has degree at most three. A used core vertex has degree d_H+2; therefore each degree-five vertex is universal in H and used. Two such vertices force H to contain every core edge except possibly the edge between the other two core vertices. Thus H is K4 or the diamond.

Conversely every described graph is connected, has maximum degree five and two degree-five vertices (so sub_t=2), and the three pair forts have disjoint closed neighborhoods, each of which every power dominating set must meet. Thus gamma_P>=3, and the exact two-hub theorem gives gamma_P<=3.

The core and supports are intrinsic. With sizes (2,1,1), exactly the four core vertices have degree at least four. With sizes (1,1,1), exactly the three used core vertices have degree at least four. The unique unused vertex is adjacent to at least two of these three (the universal vertices); every pair vertex is adjacent to exactly one. This recovers the core. The pairs are then recovered by their equal, nonempty core neighborhoods.

Consequently isomorphism reduces to the action of core automorphisms preserving the support partition on the three independent internal-edge bits. For K4 with singleton supports, all three bits are symmetric, giving four orbits. For diamond singleton supports, the universal bits are symmetric and the third bit distinguished, giving 3*2=6. With a double support, the pair with double support is distinguished. The singleton supports are interchangeable except in the mixed diamond case, giving 2*3=6 in each symmetric case and 2^3=8 in the mixed case. The counts sum to 36.

Every graph is planar. If the double support is adjacent (or absent), attach a triangle or K4 along its core edge, and the singleton pair blocks along their core vertices; all these pieces are planar. In the nonadjacent double-support diamond case, the core and its double pair induce K2,4 with the edge between the two universal core vertices and an optional edge between the pair vertices. Draw the four two-edge paths between the nonadjacent core vertices in order, with the two universal vertices consecutive and the two pair vertices consecutive; each additional edge fits between its consecutive paths. Singleton blocks attach at vertices. Every case other than the nonadjacent double-support case is also chordal by clique-sums of chordal graphs. In the latter case the two nonadjacent core vertices, one universal core vertex and one double-pair endpoint induce a chordless four-cycle, regardless of pair decoration. Exactly six graphs are therefore nonchordal.

## 5. Independent finite computation and Lean

The accompanying [minimum_subtotal84.py.gz](../sims/minimum_subtotal84.py.gz) (gzip blob 65cae0bd5a0c4cf6235c6b46c9d6df93befdcc85, plain Git blob 54c1bf1810abce606480372a7a395b89485a8156) is a separate exhaustive check using the four-vertex residual lemma but not the case analysis or core classification. Fix labels of x,y and their incidence categories. For each of the five patterns enumerate all matchings of each four-vertex residual (three possibilities each), impose identical external neighborhoods and disjoint closed neighborhoods for its two pairs, and propagate equality constraints between edge variables. Enumerate all remaining consistent bit assignments, reject disconnected graphs and those exceeding maximum degree five, then test every two-seed set by exact bitwise propagation. Deduplicate using exact NetworkX isomorphism (degree and WL hash are only prefilters). Tested with Python 3 and NetworkX 3.6.1:

| e,a,m,t | Consistent pairings | Tested assignments | Distinct masks |
| --- | ---: | ---: | ---: |
| 0,0,5,3 | 3 | 6144 | 6144 |
| 0,1,4,2 | 1 | 128 | 128 |
| 1,0,4,4 | 9 | 196992 | 62080 |
| 1,1,3,3 | 0 | 0 | 0 |
| 1,2,2,2 | 1 | 2048 | 800 |

69152 distinct masks, 688 surviving labelled graphs (680 chordal, 8 nonchordal), exactly 36 isomorphism classes (30 chordal and 6 nonchordal), all planar. The script prints each representative's graph6 string and edge list. It can be replayed via gzip -dc and python3. The classification is also proved analytically above; the census is not its sole justification.

The [MinSubtotal84.lean.gz](../sims/MinSubtotal84.lean.gz) certificate (gzip Git blob a29f3322a85ea2573db1bbc59518f84b1f926d38; decompressed Git blob 4997b8040fe6f70e346e012d1169bdf72a0b8476) imports the actual prior finite-graph theorem SubTotalPower84 and defines the six exact core/support types and every one of their eight edge decorations. Lean checks the adjacency, irreflexivity, symmetry, connectivity (via the verified radius-two paths), all degree assertions, all three fort conditions, disjoint block membership, and exactly gamma_P=3 and sub_t=2 for every model, using actual power-observation semantics and the degree-sum definition. It also checks the explicit canonical bit-decorations' counts 36, 30 and [4,6,6,6,8,6]. The intrinsic isomorphism argument, necessity of the model, and graph planarity/chordality are analytic, not claimed as Lean theorems.

To reproduce use Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, with the pinned PowerDual54.lean and SubTotalPower84.lean files per the preceding manuscript; build their oleans, then run LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true MinSubtotal84.lean. All ten printed axiom reports passed; only propext, Classical.choice and Quot.sound. No sorry or unverified graph axioms are added. This is author-level work awaiting independent mathematical review and scoped priority clearance, not a counted original resolution.
