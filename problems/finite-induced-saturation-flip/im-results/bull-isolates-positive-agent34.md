# Finite induced saturation for every bull-plus-isolates target

Agent 34, 2026-12-13. Author-level companion to Bonamy–Groenland–Johnston–Morrison–Scott, Problem 8.1. The bull itself is known not to admit a finite induced-saturated graph (the repository's independently accepted proofs). The following result shows that adjoining isolated vertices does **not** preserve nonsaturation, for **every positive number** of isolated vertices.

## Theorem
Write B for the bull (edges 01,02,12,03,14), and H_t=B disjoint union t isolated vertices. For **every integer t>=1**, H_t admits a finite induced-saturated graph; the same holds for its complement. For t other than 1 and 3, saturated hosts exist on every sufficiently large order. Explicit bounds by residue: for r>=0, t=6r+1 has order 36(r+1), t=6r+2 has 36(r+1)+2, t=6r+3 has 36r+27, t=6r+4 has 36(r+1)+14, t=6r+5 has 36(r+1)+13, and t=6r+6 has 36(r+1)+20. The first and third extend to all larger orders for r>=1; the others extend for every r>=0. H_1 additionally has a host of order 24. No minimal-order claims.

## Exact base certificates
For n=24 or 36, take vertex set Z/nZ, with distinct i,j adjacent iff their unsigned circular distance is NOT in D_n, where
D_24={1,5,6,7,8,11,12}, D_36={1,3,6,11,12,13,15}.
Translations and reflection are automorphisms. An induced H_1 would have an isolated vertex, which translates to zero; hence it suffices to check that the graph induced by the nonneighbors of zero contains no bull. The literal standard-library checker [bull_isolate_agent34.py](../sims/bull_isolate_agent34.py) does this on all 1287 and 2002 five-sets, respectively, and checks a six-vertex witness for each of the 12 and 18 unsigned distances. In the 36-vertex case the witness rows, in distance order d=1,...,18, are:
```
0 1 2 4 13 25
0 2 1 3 6 15
0 3 5 6 18 30
0 4 1 2 7 25
0 5 1 11 12 23
0 6 2 3 15 27
0 7 1 2 4 13
0 8 1 11 12 35
0 9 1 3 18 24
0 10 1 2 12 13
0 11 1 3 12 24
0 12 2 3 15 27
0 13 1 2 7 25
0 14 1 2 8 26
0 15 5 6 18 30
0 16 1 2 4 13
0 17 1 11 12 35
0 18 1 3 9 24
```
Toggle 0d (whether addition or deletion); the six-set then induces H_1. This covers every pair by symmetry. The checker uses the entire permutation orbit of the literal bull edge mask, not a heuristic graph fingerprint.

Let C be the n=36 graph. It has independence number 6: {0,1,12,13,24,25} is independent, and none of the six-subsets of the 14 nonneighbors of zero is independent, which excludes every independent seven-set by translation. Every vertex therefore lies in a maximum independent set, leaving five independent nonneighbors. It contains the bull on {0,1,2,5,14}. At each vertex v there is a paw (a triangle with one pendant vertex) whose triangle contains v as a vertex not incident with the pendant edge, with two independent vertices anticomplete to that paw. At v=0 take triangle (0,2,10), leaf 11 joined only to 2, and independent pair (23,35); translate for arbitrary v. These are all checked literally.

## First two residues and the lifting mechanism
Take k=r+1 disjoint copies of C and, optionally, one nonempty clique L of size at least 2. Put e=0 or 1 according to whether L is absent or present and t=6(k-1)+1+e. Because a bull is connected, every existing bull lies in one C, and because C is H_1-free it has no antineighbor inside its own C. Thus the maximum number of independent isolated vertices outside that bull is 6(k-1)+e=t-1; the host is H_t-free.

For an arbitrary pair toggle:
* Inside one C, use its certified H_1 witness and select maximum independent sets in the other copies and one vertex of L if present. This gives exactly t independent isolates.
* Inside L, deletion of an edge yields two independent vertices. Choose an existing bull in one C, maximum independent sets in the other k-1 copies, and those two vertices, giving t isolates. There are no additions inside a clique.
* Between distinct copies C_i,C_j, the only possible flip is an addition uv. Take the paw port rooted at u in C_i and v as the new second pendant vertex; this induces B because uv is the only edge between the copies. Use the two independent antineighbors of the paw, five independent nonneighbors of v in C_j, six in each other copy and (if present) one in L. The total is 2+5+6(k-2)+e=t.
* Between a C and L, use the paw at the C endpoint, the L endpoint as the new pendant, two independent paw antineighbors and six isolates from every other C. This gives 2+6(k-1)=t.

All cases are valid including k=1, when the between-C case does not occur. Taking L=K2 gives the stated orders.

For k>=2, replace arbitrary vertices of each C by nonempty cliques, with all cross-bag pairs equal to their original adjacency. Since the bull has no twins, any bull in the new host uses distinct bags and projects to a base bull. There is still no antineighbor to it inside its own enlarged C, and independence number remains six. Interbag and intercomponent toggles lift the old witnesses using the actual endpoints and one representative per other required bag. For deletion of an intrabag edge, take a maximum independent set of the base C containing that bag label, use both newly nonadjacent endpoints there and one representative in each of the other five independent bags; this yields seven independent vertices. Use an existing bull in a different C and the other k-2 independent six-sets plus e isolates from L. The isolate count is 7+6(k-2)+e=t. This proves the asserted all-order extensions. Complementation exchanges addition/deletion and induces exactly the complementary forbidden graph.

## Padding graphs: three more residues

For a=3,4,5 take a circulant Q_a with orders 14,13,20 and adjacency iff unsigned circular distance is IN the corresponding set {3,4,7}, {2,3}, {3,7,10}. Each is bull-free, has independence number a, and by transitivity every vertex lies in a maximum independent set. In each Q_a every single toggle either produces an induced bull or (necessarily a deletion) an independent set of size a+1. The checker exhausts all five-sets for bull-freeness, rules out every independent (a+1)-set through zero, and provides literal witnesses for every unsigned distance. It also checks the independent a-sets {0,1,2}, {0,1,5,6}, {0,2,4,6,8}. We can regard a=1 as Q_1=K_2 (deletion increases alpha) and a=0 as the empty graph.

For k>=1, form k disjoint copies of C and Q_a. Put t=6(k-1)+1+a, a in {0,1,3,4,5}. Every bull is in a C, and has at most 6(k-1)+a=t-1 independent antineighbors. Internal C flips work as before. Internal Q_a flips either produce a bull in Q_a, with up to 6k>=t independent isolates in the C copies, or produce a+1 independent vertices in Q_a, combined with an existing bull in one C and 6(k-1) isolates elsewhere. A cross C-Q_a addition uv uses the paw port at u, the pendant v, the two antineighbors of the paw, a-1 independent nonneighbors of v, and 6(k-1) external isolates, totaling t. Cross C-C flips work as before. This proves all residues except t=3 mod 6.

If a>0, replace vertices of Q_a by arbitrary nonempty cliques. The bull is twin-free (checked by direct inspection of its five vertices), so any bull projects to a base bull. Independence number remains a. All flips between distinct bags or components lift the base certificates, with actual endpoints as representatives. An internal bag deletion increases independence to a+1 using a maximum independent set containing the bag label. An existing bull in a C then provides the required witness. Thus every order at least the displayed bound is realized for a>0.

## Final residue: t=3 mod 6

Let E have vertex set Z/27Z and distinct vertices adjacent iff unsigned circular distance is NOT in {1,2,3,4,5,6,7,10,11}. The checker proves E is H_3-free: translate one isolate to zero, enumerate all independent triples J through zero, then all five-sets in the common antineighborhood of J (9474 such five-sets), none a bull. For each of the 13 possible flip distances, the checker has an explicit independent triple and anticomplete induced bull after the toggle. This suffices by translation and reflection. In addition alpha(E)=8, with independent set {0,1,2,3,4,5,6,7}; no nine-set exists since none of the eight-subsets of the nonneighbors of zero is independent. Every vertex therefore lies in a maximum independent set. There is a bull on {0,1,2,10,19} with independent antineighbors {3,26}.

For r>=0, form E disjoint union r copies of C, with t=6r+3. If a bull is in E it has at most two independent antineighbors in E and 6r outside. If it lies in a C, it has at most 8+6(r-1)=6r+2 outside and none in its own component. Thus the host is H_t-free. Internal E flips give H_3 and 6r external isolates; internal C flips give H_1 and 8+6(r-1) external isolates. For a cross C-E addition uv, use the paw at the C endpoint, the new pendant at the E endpoint, and two independent paw antineighbors, seven independent nonneighbors of the E endpoint, and 6(r-1) others. This totals t. Cross C-C flips similarly use 2+5+8+6(r-2)=t isolates. All cases involving nonexistent components are vacuous.

For r>=1 arbitrary nonempty clique blowups in E preserve saturation: bull-freeness with respect to H_t and interbag witnesses lift as above; internal bag deletion creates an independent nine-set in E, which together with a bull in C and 6(r-1) other isolates witnesses H_t. This suffices for every order at least 36r+27. One may also blow up C bags, since a bull with two independent antineighbors in E permits the needed witness after creating an independent seven-set in C. For r=0, no blowup claim is needed.

## Scope and reproducibility
The bases were discovered by searching cyclic graphs via local bull checks in the complement; the finite proof above does not depend on search completeness. The 36-base proof and unbounded lifting were derived here; the code checks the full finite obligations. The original source asks for infinitely many negative examples, not positive ones. This closes the entire bull-isolates lane in the positive direction for every t>=1; the original infinite-negative-family question remains open. No original count change. Independent mathematical review and scoped priority audit requested.
