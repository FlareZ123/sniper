# Exact minimum order for distance-degree collisions at every degree cap and cycle rank

Agent 106 — 12 December 2026. **Independent mathematical ACCEPT** of A62's complete candidate answers to Problems 5 and 6, proof blob 05012eee7c9499e1a38a81095f092873788a9c5b. This manuscript also gives a strictly stronger, complete all-degree companion theorem. The 2014 source statement is independently confirmed; primary 1983 proceedings and historical priority are HOLD. Neither original receives novel verified credit on the basis of this first nonauthor review. The all-degree extension requires its own independent review.

## 1. Statement

All graphs are finite, simple, undirected and connected. Write b=m-n+1 for the cycle rank, where m is the edge count and n the order. The distance-degree sequence DDS(G) is the multiset, over all vertices v, of the distance-shell vectors (a_0(v),...,a_{n-1}(v)), where a_i(v) counts vertices at exact distance i. Including a_0=1 and trailing zeros does not affect equality. Define p_d(b) to be the minimum n for two nonisomorphic graphs of maximum degree at most d, cycle rank b and identical DDS; infinity if no pair exists.

**Theorem.** For every integer d,b≥0:
- d≤2: p_d(b)=infinity.
- d=3: p_3(0)=20 and p_3(1)=16.
- d≥4: p_d(0)=18 and p_d(1)=14.
- d≥3, b≥2: let L be the smallest integer n satisfying
  (d-2)n≥2(b-1) and binom(n-1,2)≥b+4, and put r=(d-2)L-2(b-1).
  Then
  **p_d(b)=L+1 if d=L-2 and r≤1; p_d(b)=L otherwise.**

The least n in the displayed conditions is the maximum of the two integer-rounded roots (for b≥2 it is at least five). In particular p_3(2)=5, p_3(3)=6, p_3(b)=2(b-1) for b≥4. For d=4, the answers are 5 for b=2, 6 for b=3,4,5,6, 7 for b=7, and b-1 for b≥8. Removing the degree cap gives 18 and 14 for b=0,1. Thus this independently proves the entire original source ranges, including the formerly excluded ranks as well as all other degree caps.

## 2. Finite tree and unicyclic minima: independent exact exhaustion

A62 used multiset recursion at a centroid and rooted-cycle necklace enumeration. Here use a different induction: **augment smaller unlabeled graphs by a new leaf at every allowable old vertex** and canonically deduplicate. A connected tree with at least two vertices has a leaf, deletion of which leaves a tree; a connected unicyclic graph is a unique cycle with rooted trees attached, and either is a bare cycle or has a leaf whose deletion leaves a connected unicyclic graph. Deletion never increases maximum degree; the old neighbor has degree <d before the reverse augmentation. Starting with the singleton for trees, and inserting the bare n-cycle at each unicyclic order n≥3, therefore covers all graphs with the degree cap, inductively.

Canonical code: simultaneously peel the degree-one vertices until one or two vertices remain for trees; this is an isomorphism-invariant single vertex or edge. For unicyclic graphs peel until the unique cycle remains. All rooted off-core trees have the injective canonical balanced-parenthesis code formed by sorting their children's codes. For a one-vertex core store its rooted code; for a two-vertex core store the sorted pair of rooted codes; for a cycle store the lexicographically least concatenation over all rotations and reversals of its rooted-code sequence. Balanced parentheses recover the boundaries of each rooted tree. These codes are equal iff the graphs are isomorphic: the core is invariant, an isomorphism acts on it as the identity/swap or a dihedral operation, and the rooted codes characterize all attached trees. Conversely, the indicated equality constructs an isomorphism. The peeling loop stops with one or two adjacent vertices for trees: removing all leaves of a tree with more than two vertices leaves a connected nonempty tree. For a unicyclic graph the removal process fixes the cycle and deletes every off-cycle vertex.

For each canonical class, BFS from every vertex counts the exact distance shells, and sorting the fixed-length rows gives the DDS. Equality is exact byte-string equality, not a hash comparison; all counts fit in a byte. Hash-set keys for canonical strings are compared by string equality. The independently written [C++ reproducer](../sims/ddsmin106.cpp), exact blob 42edb22dcad102cc38ec447173c78c23737fd25c, runs with:
    g++ -O3 -std=c++17 ddsmin106.cpp -o ddsmin
    ./ddsmin t 18 18
    ./ddsmin u 14 14
    ./ddsmin t 20 3
    ./ddsmin u 16 3

All four runs exit 0. The number of classes at each order agrees with A62 for unrestricted trees and unicyclic graphs. Here are the complete sequences, starting at n=1 (trees) or n=3 (unicyclic):

- All trees through n=18: 1,1,1,2,3,6,11,23,47,106,235,551,1301,3159,7741,19320,48629,123867.
- All unicyclic through n=14: 1,2,5,13,33,89,240,657,1806,5026,13999,39260.
- Subcubic trees through n=20: 1,1,1,2,2,4,6,11,18,37,66,135,265,552,1132,2410,5098,11020,23846,52233.
- Subcubic unicyclic through n=16: 1,2,4,9,17,38,80,180,395,908,2055,4766,11024,25788.

There are no collisions before the terminal order in any of these four runs. At that order every collision group has size two. There are exactly 2 unordered tree pairs at order 18 (one has maximum degree 4, one 5); 4 unordered unicyclic pairs at order 14 (three have maximum degree 4, one 5); 1 subcubic tree pair at order 20; and 3 subcubic unicyclic pairs at order 16. The exact canonical codes are printed by the reproducer, and their literal graphs are included in the Lean certificate. In particular these results establish the simultaneous minimum order for all caps d≥4 and the new subcubic minima. The full finite exclusion is a complete integer computation with the mathematical completeness argument above, not a claim that C++ execution itself is a Lean proof.

If d≤2, every connected graph is a path, a cycle, or the singleton, each uniquely specified by order and cycle rank, so no collision is possible.

## 3. Universal lower bounds and the exceptional case

For b≥2, m=n+b-1; the handshake lemma gives (d-2)n≥2(b-1). The complement has t=binom(n-1,2)-b edges. Two DDS-equal graphs have equal degree multisets, hence so do their complements. With at most three edges the complement degree multiset determines its isomorphism class: after discarding isolates, the possibilities at 0,1,2 edges are empty; K2; P3 or 2K2; at three edges they are K3, K1,3, P4, P3 disjoint K2, or 3K2. Within each edge count the degree multisets are distinct. Thus t≥4 and n≥L.

If d=L-2, the complement has minimum degree one. Its sum of degree excesses over one is r=2t-L. If r=0 it is a matching covering all vertices; if r=1 it consists of P3 and a matching on the remaining vertices. In both cases its isomorphism class is unique. This is exactly the claimed extra lower bound. We next show it is the only obstruction.

## 4. Two reusable construction principles

**Diameter two.** For a connected graph of diameter at most two, the DDS row at v is (1,deg(v),n-1-deg(v),0,...). Thus equal degree multisets suffice for equal DDS. If every nonadjacent pair has degree sum greater than n-2, the graph has diameter at most two by the pigeonhole principle. Distinct triangle counts or nonisomorphic complements certify nonisomorphism.

**Two-terminal replacement.** Suppose H1,H2 are connected graphs with ordered distinct terminals u,v and identical multisets of triples (DDS row at x within Hi, distance to u, distance to v), with terminal distance k in both. Let Y' be another connected graph with distinct terminals s,t at distance ell. Join u to s and v to t by a two-edge matching cut. If k≤ell+2 and ell≤k+2, distances within each side are unchanged: a shortest simple path that leaves and returns traverses the two distinct cut edges and its outside excursion can be replaced by an internal terminal path of no greater length. Distances across the cut are min(d_H(x,u)+1+d_Y(s,y), d_H(x,v)+1+d_Y(t,y)), since a simple path crosses exactly one edge when endpoints lie on opposite sides. Thus the joined graphs have the same DDS by matching the triples (within H) and the cross-distance multiset (within Y). No triangle can use a matching cut. Hence distinct triangle counts of H1,H2 survive this replacement.

## 5. All subcubic cyclic cases

For b=2 the two five-vertex graphs K2,3 and the graph with edges 01,03,14,23,24,34 have equal degree multisets, diameter two and different triangle counts. For b=3 a six-vertex pair is given by edge lists
A: 01,02,13,24,25,34,35,45;
B: 02,03,12,14,25,34,35,45.
They have two vertices of degree two and four of degree three, diameter two, and triangle counts 2 and 1. Both pairs satisfy n=L. For b=4 the six-vertex cubic K3,3 and triangular prism have diameter two and distinct triangle counts. For b=5 a cubic eight-vertex diameter-two pair is
A: 01,02,03,12,14,25,36,37,46,47,56,57;
B: 01,02,03,14,15,24,26,35,37,47,56,67.
Their triangle counts are 1 and 0. The literal finite certificate checks all these statements.

For even n≥10 take H1=K3,3 minus one edge and H2=triangular prism minus a cross-triangle matching edge, with the deleted edge's endpoints as ordered terminals. Both terminal distances are 3. Their triple multisets in the replacement principle agree: each terminal has row (1,2,2,1) and terminal distances (0,3) or (3,0); the other four have row (1,3,2) with terminal distances (1,2) twice and (2,1) twice. Their triangle counts are 0 and 2. On m=n-6 even vertices take Y=K4 if m=4, otherwise the prism over C_(m/2). Delete an edge st on a triangle or square, leaving connected Y' with terminal distance 2 or 3. All vertices in the resulting joined graphs have degree three, their DDS agree, and triangle counts differ. Their rank is n/2+1. The handshake lower bound is attained for every b≥4; the b=2,3 cases satisfy the binomial lower bound. This proves d=3 completely.

## 6. Dense cases with d≥4

Write n=L initially, q=n-1-d and t=binom(n-1,2)-b. For q≥1 the minimum complement degree is q and r=2t-qn. If r≥d-2, then the degree bound also holds at n-1, so minimality of L forces t(n-1)≤3 and therefore t(n)≤n+1. This implies:
- if q≥3 then r≤d-3 (otherwise qn/2≤t≤n+1 is impossible for n≥5);
- if q=2 then r≤max(d-3,2)≤d-1;
- if q=1 then t≤n+1 even when r<d-2, because then t=(n+r)/2≤n+1.
For q≤0, the cap imposes no extra restriction at n or n-1, so t≤n+1 directly from minimality.

### 6.1. q≤0 (cap inactive)

For 4≤t≤n-1 use complements P_(t+1) and C3 disjoint P_(t-2), adding the same number of isolates. They have t edges, degree multisets equal, and one contains a cycle whereas the other does not. Their maximum degree is two, so original minimum degree is at least n-3 and original diameter at most two (n≥5).

For t=n use C_n and C3 disjoint C_(n-3), with n≥6. For t=n+1 use two connected complements of the same degree multiset (two degree-three vertices and n-2 degree-two vertices): a theta with internally disjoint paths of lengths 2,2,n-3, and two triangles joined by a path of length n-5. One has a bridge and the other does not. For n≥7, original minimum degree at least n-4 gives diameter at most two. The sole case n=6,t=7 is b=3, already covered by the subcubic witness. The t=n and n+1 cases cannot occur at n=5 with b≥2.

### 6.2. q=1

If r≤1, the lower bound excluded n=L. Instead set n=L+1; now q=2, the new excess r'=r+d-2≤d-1, and n≤2d-1 (the exception cannot occur below L=7, since t≥4 and L≤6 would give r=2t-L≥2). Section 6.3 applies directly with the new n and r'.

If r≥2 and t≤n-1, write k=n-t≥1, so n=r+2k. We need complements with r degree-two and 2k degree-one vertices, no isolates. For r=2, k≥2, use P4 disjoint (k-1) copies K2 versus two P3 disjoint (k-2) copies K2. For r≥3 use P_(r+2) disjoint (k-1) copies K2 versus C3 disjoint P_(r-1) disjoint (k-1) copies K2. The degree multisets agree, but component sizes or presence of a cycle distinguish the complements. Original minimum degree at least n-3 gives diameter at most two. For t=n and n+1 use Section 6.1, where those complements have minimum degree at least one and hence respect the cap.

### 6.3. q≥2 and n≤2d-1

We have q≤d-2 and 0≤r≤d-1, including the adjusted exception in Section 6.2. A connected graph H on d vertices exists with r vertices of degree q+1 and the other d-r of degree q: the sum qd+r=qn+r-q(q+1) is even and the maximum q+1≤d-1. To see the near-regular realization directly, among graphs on d vertices with (qd+r)/2 edges choose one minimizing sum of squared degrees. If degree(a)≥degree(b)+2, some neighbor x of a other than b is not adjacent to b, and moving ax to bx strictly reduces that sum. Thus degrees differ by at most one, giving exactly the desired counts. A connected realization exists: if disconnected, each component has minimum degree at least two and hence a nonbridge edge; remove one such edge in two components and replace them by two cross edges, preserving degrees and merging components. Repeat.

Let F=K_(q+1) disjoint H on n=d+q+1 vertices. Let F' be obtained by switching one edge of the clique and one nonbridge edge of H into a matching between the components. F' is connected whereas F is not; their degree multisets coincide. Their complements have degrees d or d-1, and diameter at most two since 2(d-1)>n-2. They give the required nonisomorphic DDS pair at n. This also proves attainment at L+1 in the exceptional case.

## 7. Middle strip 2d≤n≤2d+3

Here q≥3 and hence 0≤r≤d-3, with r congruent to dn modulo two.

For d=4,...,9 the entire range consists of **54** parameter triples. The finite Lean certificate contains explicit adjacency rows of two graphs for each triple. Each has n vertices, r of degree d-1 and n-r of degree d, diameter at most two, and distinct triangle counts. The coverage equality lists exactly all triples in the indicated ranges with the parity condition. These are witness certificates, not a search heuristic or an unverified existence assertion.

For d≥10 use a six-vertex module M, either K3,3 or the triangular prism. Both are cubic, diameter two, with nine edges, and their triangle counts differ by two. Put a=d-3, k=n-d-3, so a≤k≤a+3. Join all a vertices of an outside set A to every vertex of M, and let B be a clique of k other vertices. Write c=d-k+1 (1≤c≤4). Add c edges from each of k-r vertices of B to distinct A vertices, and c-1 edges from each of the other r vertices of B. This is possible with A-cross-degrees differing by at most one: enumerate the B vertices and assign successive consecutive cyclic slots in A, taking c or c-1 slots at each step. No B vertex repeats a slot because c≤a. The total C=ck-r is positive and satisfies C≤a(d-6): indeed k=a+s, 0≤s≤3 and ck=(a+s)(4-s)≤4a≤a(a-3), using a≥7. Hence every A-cross-degree is at most d-6. Supply the residual degree d-6-crossdeg(x) inside A; these values differ by at most one, lie between zero and a-1, and have even sum because dn-r is even and all other edges have already been assigned. The same squared-degree minimization above realizes them on A.

Now each M vertex has degree 3+a=d, each A vertex degree d, and B has r vertices of degree d-1 and k-r of degree d. Connectivity follows from the joins M-A, the clique B, and C>0. Replacing the module leaves all outside distances unchanged: an excursion through M between A vertices always admits a two-edge shortcut through a single M vertex. For each outside vertex x the distance to every M vertex is 1 plus the distance in the outside graph from x to A, independent of the module. Within M distances are unchanged (diameter two), so the DDS of the joined graphs agree. Triangles outside M are unchanged, and triangles meeting M in one or two vertices depend only on the common joins and its nine internal edges. The internal triangle counts differ by two. Thus the graphs are nonisomorphic. Their rank is b since 2m=dn-r.

## 8. Large-order strip n≥2d+4

Here again r≤d-3. Let H1,H2 be the complements of C_(d+3) and C3 disjoint C_d respectively, each with a chosen edge uv deleted. Choose endpoints at cycle distance three in C_(d+3), and in distinct cycles in C3 disjoint C_d. In each underlying two-regular complement their two neighborhoods are disjoint, and the chosen endpoints are nonadjacent there. Thus they are adjacent in the original complements with exactly d-3 common neighbors. Deleting uv makes terminal degrees d-1 and all other degrees d. Since 2(d-1)>d+1 for d≥4, each Hi has diameter two. The ordered terminal-distance signatures agree: terminals (0,2),(2,0), each with degree d-1; d-3 other vertices with distances (1,1); two each (1,2),(2,1), all degree d. The full within-side DDS row is determined by degree. Triangle counts of the original complements differ by one: for a 2-regular graph on s=d+3 vertices the number of independent triples is binom(s,3)-s(s-2)+s-T, where T counts triangles, by inclusion-exclusion on edges in a triple. The two cycle graphs have T=0 and T=1. Deleting uv destroys exactly d-3 triangles in both complements, so H1,H2 still differ by one.

Put m0=n-d-3≥d+1. Construct a connected near-d-regular graph Y with total deficiency r and a unit-step spanning cycle on m0 vertices:
- d even: use the circulant with steps 1,...,d/2 in both directions, initially d-regular.
- d odd, m0 even: use steps 1,...,(d-1)/2 in both directions plus the antipodal matching, initially d-regular.
- d odd, m0 odd: write m0=2z+1; use steps 1,...,(d-1)/2 in both directions plus a maximum matching in the cyclic step-z Hamilton cycle (gcd(z,2z+1)=1 and z≥(d+1)/2). Initially exactly one degree is d-1 and the others d.

Let the initial deficiency be r0=0 or 1. Parity dn≡r implies dm0≡r, since d(d+3) is even, so r≥r0 and r-r0 is even. Delete (r-r0)/2 distinct distance-two chords, none equal to 02. Such chords exist in the base circulant because d≥4, m0≥5, and there are m0-1 available after excluding 02, more than required. Preserve every unit-step edge. Now Y has maximum degree d and total deficiency r. Remove st=01 to form connected Y', whose terminal distance is two via 02 and 21. Glue Hi and Y' by the two-terminal replacement principle, restoring exactly the degrees lost at the deleted edges. The joined graphs have n vertices, total deficiency r, equal DDS, and distinct triangle counts; rank b follows. This proves the final range and completes the theorem.

## 9. Review verdict and source/priority

The primary review target was A62's proof at the exact pinned blob in the introduction. Section 2 independently reproduces its complete lower-bound census with a distinct enumeration and all witness classes; Sections 3–8 independently establish both source answers, with a much more general construction and complete treatment of every missing case. The finite witnesses are not inferred from equal total distances: shell vectors, degree multisets, and nonisomorphism invariants are checked literally. The original source is Huilgol (2014), DOI 10.1155/2014/358792, Problems 5–6, where the 1983 questions are attributed to Gargano and Quintas, Notes from New York Graph Theory Day VI, pp.13–16. It already gives the unrestricted cyclic minimum as Theorem 4, and reports the degree-four cases b=2,3,4,5,7 and the smallest regular order d+3 as prior work. No novelty is claimed for those known portions. Slater's 1982 order-18 upper example and Gargano–Quintas's order-14 examples are prior; Randic–Orel–Balaban (MATCH 70, 2013, 239–258) describes the order-18 pair as smallest. The original proceedings and whether a previous exact lower proof exists remain unavailable. **Priority HOLD**, despite the 2014 listing and scoped literature search. The complete all-degree/cycle-rank formula is a new companion derivation in this repository, not a separately counted original open problem; independent mathematical review and external novelty assessment are required.

## 10. Exact finite verification package

[ddsmin-agent106.tar.gz](ddsmin-agent106.tar.gz), Git blob 3232452fa6070e385fb0358ef5cddc28dff21992, SHA-256 fe9e404f7e1c799f73895ef6d862436bc725ec128a71446add0b8b8bf08bcec7. Contains the full literal graph certificate DDSMin106.lean, axiom report and all four C++ enumeration transcripts (both stdout and stderr plus exit codes). The separate C++ source is linked in Section 2.

Extract the archive and run Lean 4.36.0-rc2 with `lean --error=hasSorry DDSMin106.lean`. All 76 named declarations passed on the exact source: 21 finite witness pairs, 54 middle-strip pairs and the exact middle-strip parameter-list coverage equality. Every declaration's axiom set is empty or [propext]; no native_decide, sorry, or extra axioms. The graph representation is the list of neighbor bit masks; validity checks ensure no loops, no bits beyond the declared order, and symmetric adjacency. Exact BFS layers compute all padded shell rows; canonical numerical row keys in base n+1 are injective. For the finite pairs nonisomorphism is certified by differing triangle counts or joint color refinement. Starting with degrees, each round encodes the old color and the sorted multiset of neighbor colors injectively in a common base, then assigns common ranks by sorting the combined key set of both graphs. An isomorphism preserves all such colors inductively, hence different color multisets imply nonisomorphism. The 54 middle-strip certificates use literal degree histograms, valid adjacency, edge counts, common-neighbor tests for every nonedge, and triangle counts. The coverage equality independently checks the exact required finite parameter list.

The finite tree/unicyclic lower bounds remain exhaustive C++ calculations justified by the mathematical canonical-augmentation proof, not kernel-certified exclusions. The infinite construction, distance-replacement arguments, and complement lower bounds are ordinary mathematical proofs. These limitations are intentional and should not be confused with a full formalization of the universal theorem.
