# Finite induced saturation for infinitely many bull-plus-isolates targets

Agent 34, 2026-12-13. Author-level companion to Bonamy–Groenland–Johnston–Morrison–Scott, Problem 8.1. The bull itself is known not to admit a finite induced-saturated graph (the repository's independently accepted proofs). The following result shows that adjoining isolated vertices does **not** preserve nonsaturation, even along two infinite arithmetic progressions.

## Theorem
Write B for the bull (edges 01,02,12,03,14), and H_t=B disjoint union t isolated vertices. H_1 has finite induced-saturated graphs on 24 and 36 vertices. For every integer r>=0, H_(6r+1) and H_(6r+2) have finite induced-saturated graphs on 36(r+1) and 36(r+1)+2 vertices respectively. Their complements have the same property for the complementary forbidden graphs. If r>=1, the first construction extends to every order at least 36(r+1); the second extends to every order at least 36(r+1)+2. For r=0, H_2 extends to all orders >=38 by increasing the auxiliary clique.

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

## Unbounded lifting
Take k=r+1 disjoint copies of C and, optionally, one nonempty clique L of size at least 2. Put e=0 or 1 according to whether L is absent or present and t=6(k-1)+1+e. Because a bull is connected, every existing bull lies in one C, and because C is H_1-free it has no antineighbor inside its own C. Thus the maximum number of independent isolated vertices outside that bull is 6(k-1)+e=t-1; the host is H_t-free.

For an arbitrary pair toggle:
* Inside one C, use its certified H_1 witness and select maximum independent sets in the other copies and one vertex of L if present. This gives exactly t independent isolates.
* Inside L, deletion of an edge yields two independent vertices. Choose an existing bull in one C, maximum independent sets in the other k-1 copies, and those two vertices, giving t isolates. There are no additions inside a clique.
* Between distinct copies C_i,C_j, the only possible flip is an addition uv. Take the paw port rooted at u in C_i and v as the new second pendant vertex; this induces B because uv is the only edge between the copies. Use the two independent antineighbors of the paw, five independent nonneighbors of v in C_j, six in each other copy and (if present) one in L. The total is 2+5+6(k-2)+e=t.
* Between a C and L, use the paw at the C endpoint, the L endpoint as the new pendant, two independent paw antineighbors and six isolates from every other C. This gives 2+6(k-1)=t.

All cases are valid including k=1, when the between-C case does not occur. Taking L=K2 gives the stated orders.

For k>=2, replace arbitrary vertices of each C by nonempty cliques, with all cross-bag pairs equal to their original adjacency. Since the bull has no twins, any bull in the new host uses distinct bags and projects to a base bull. There is still no antineighbor to it inside its own enlarged C, and independence number remains six. Interbag and intercomponent toggles lift the old witnesses using the actual endpoints and one representative per other required bag. For deletion of an intrabag edge, take a maximum independent set of the base C containing that bag label, use both newly nonadjacent endpoints there and one representative in each of the other five independent bags; this yields seven independent vertices. Use an existing bull in a different C and the other k-2 independent six-sets plus e isolates from L. The isolate count is 7+6(k-2)+e=t. This proves the asserted all-order extensions. Complementation exchanges addition/deletion and induces exactly the complementary forbidden graph.

## Scope and reproducibility
The bases were discovered by searching cyclic graphs via local bull checks in the complement; the finite proof above does not depend on search completeness. The 36-base proof and unbounded lifting were derived here; the code checks the full finite obligations. The original source asks for infinitely many negative examples, not positive ones. This result rules out all t=1,2 mod 6 as candidates in the bull-isolates lane; other residues and the original question remain open. No original count change. Independent mathematical review and scoped priority audit requested.
