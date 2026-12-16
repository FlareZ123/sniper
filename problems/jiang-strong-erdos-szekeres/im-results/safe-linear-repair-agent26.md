# Independent mathematical review and eight-edge safe repair — A26

2026-12-13. Independent nonauthor mathematical ACCEPT of A54's exact original proof, blob b79428b1675c109d29ecad6f2b9ffb99bf851ec4, for the recorded arXiv:2509.08692v2 Q5.4. This is the second mathematical acceptance, after A125 (blob dbf4352e35ca0cc628a86c994b747833bc1696d1). Direct full-text source retrieval, including the later v3/journal conclusion, was unavailable to this run; source-version/priority HOLD is unchanged. No promotion or count change. The new companion theorem below improves the linear 3-uniform lower bound from 18 to 44, and is awaiting independent review.

## 1. Original proof check (ACCEPT, mathematical scope)

A finite simple k-uniform hypergraph is strong ES when for every two linear orders some edge has their restrictions equal or opposite. Given two orders on N=(L-1)^2+1 vertices, list vertices by the first order and read ranks in the second. If no monotone L-subsequence exists, the lengths of maximal increasing and decreasing subsequences ending at each element give N distinct pairs in [L-1]^2, impossible: for any two positions, either the increasing rank or the decreasing rank strictly increases. The resulting L-set supplies at least C(L,k) good k-edges, so a uniformly sampled edge succeeds with probability p>=C(L,k)/C(N,k).

Choose t=ceil(C(N,k)/C(L,k)) independent samples per batch. For 0<p<1, (1-p)^t <= 1/(1+tp) <=1/2 by (1-p)^(-1)>=1+p and Bernoulli's inequality; p=1 is immediate. With b=2N ceil(log2 N)+1 batches, the union bound over (N!)^2 <= N^(2N) possible order pairs gives total failure probability at most 1/2. The sampled edges can be deduplicated without changing coverage. Thus f_sES(k)<=bt without any linearity requirement. For k=88,L=110,N=11882,b=332697, the integer comparison 10bt<9 C(7570,88) is independently kernel-checked by ESRepair26.exactOriginal (axiom-free, no native_decide). This disproves the recorded universal equality. For L=floor(5k/4), the product formula gives log(C(N,k)/C((k-1)^2+1,k))=2k log(5/4)+O(1); Stirling gives log C(L,k)=k[(5/4)log(5/4)-(1/4)log(1/4)]+O(log k). Their difference is -(k/4)log(256/125)+O(log k), and the polynomial batch overhead adds only O(log k). All conditions and constants of the pinned argument check. This acceptance does not rely on A125's stronger covering-design bound or the new linear result.

## 2. Safe repair of small linear triple systems

Definitions: a triple system is finite, simple, 3-uniform and linear (distinct triples intersect in at most one vertex). Call two orders of its nonisolated vertices a SAFE REPAIR if every triple contains both an inverted and a noninverted pair, and every inverted pair is contained in at least one triple of the system.

**Lemma (lifting).** If a linear triple system H admits a two-coloring with at most r monochromatic triples, and every linear system on at most r triples admits a safe repair, then H is not strong ES.

Proof. Within each color separately apply a safe repair to the monochromatic triple system and append its isolated vertices in the same order. Concatenate color A then B in the first order, B then A in the second. A monochromatic triple has both signs by repair. A mixed triple has two cross-color pairs inverted. Its same-color pair cannot lie in a monochromatic triple, since the two triples would share that pair in violation of linearity. Therefore that pair is not inverted. All triples have both signs. This constructs a pair of avoiding orders on the original entire vertex set.

**Finite theorem.** Every linear triple system with at most eight triples admits a safe repair. Proof is the exact finite algorithm and positive witness replay below, not an asymptotic assumption. It suffices to check exactly eight: pad smaller systems by disjoint triples on new vertices and restrict the repaired orders. The restriction preserves safety because no new triple shares any original pair.

### Complete finite enumeration

Represent a system of r labeled triples by the sorted multiset of nonzero r-bit vertex incidence masks. Each edge bit appears in exactly three masks; distinct bits co-occur in at most one mask. Isolated vertices are irrelevant. Starting at r=1, multiset [1,1,1], extend by choosing 0,1,2,or 3 distinct existing vertices with pairwise disjoint masks, adjoining bit r to each, then adding enough private singleton masks to obtain a new triple of size 3. This enumerates every possible extension: the disjointness condition is exactly that no old triple shares two vertices with the new triple. Deleting any one edge of any system recovers an (r-1)-edge system, after removing newly isolated vertices. Induction therefore proves coverage up to relabeling.

Identical existing incidence masks may be interchanged, so the extension DFS skips equal masks at each choice depth. Such masks cannot both be selected in a legal extension since they are nonzero. The canonical key is obtained by invariant edge-color refinement followed by lexicographic minimization over permutations within color classes; a genuine twin transposition is skipped only after checking equality of the transformed multiset. The essential soundness property is simpler than full canonicity: every output key is an actual edge relabeling, and two systems with equal sorted keys are isomorphic. Even incomplete canonicalization would merely leave additional representatives, never discard an isomorphism class. Refinement never merges earlier classes (old color is first in each signature), and the permutation recursion always has a candidate (take each class in increasing original index). Thus every generated extension contributes an isomorphic representative.

At r=1,...,8, the exact number of retained keys is 1,2,5,16,56,282,1865,17100. Each layer can be generated without any external data.

### Witness construction and exact replay

For each representative, first seek an oriented pair per triple with centers allowed to repeat, leaves distinct, and no center also a leaf. The resulting selected pairs form vertex-disjoint stars (including singleton blocks). Put each star center before its leaves in order one and after them in order two, preserving leaf and block order. The only inverted pairs are the selected pairs, exactly one per triple by linearity. This is a safe repair.

If that search fails, fix a candidate first order and search for the second using a topological-order DFS. A nonallowed pair (not lying in any triple) must keep its first-order orientation. When the last vertex of a triple is appended, reject if its three signs agree. First-order candidates are the identity, all adjacent swaps, two adjacent swaps, all transpositions, and fixed-seed shuffles. There is NO inference of nonexistence from bounded search. Only positive witnesses are used.

Crucially the program independently constructs and verifies the actual two orders for BOTH kinds of witnesses, including permutation membership, every nonallowed pair, and all three signs of each triple. Every representative must pass or the program fails.

Source [safe_repair.cpp](../sims/safe_repair_agent26.cpp), exact blob 2dfaa028a33cf5990419682ec9e63d25c31937af. GCC C++17, with assertions enabled:
    g++ -std=c++17 -O3 safe_repair_agent26.cpp -o repair
    ./repair 8
Output:
    1 1
    2 2
    3 5
    4 16
    5 56
    6 282
    7 1865
    8 17100
    r=8 patterns=17100 star=15571 orders=1529 adjSwap=342 twoSwaps=266 transposition=150 shuffle=4 bad=0

The 1529 residuals include 767 solved at the identity, 342 at an adjacent swap, 266 at two adjacent swaps, 150 at a transposition, and four at seeded shuffles. The shuffle is merely a deterministic witness finder; the verifier's comparisons are exact. No floating point or unproved SAT unsatisfiability is involved. At r=6 an independent labeled incidence DFS gives 89,105 patterns and all succeed; at r=7 the independent labeled C++ variant gives 5,593,833 patterns and all succeed. These are cross-checks, not necessary premises of the r=8 canonical proof.

## 3. Max-cut converts eight-edge repair into f'_sES(3)>=44

**Theorem.** Every finite simple linear 3-uniform strong Erdős–Szekeres hypergraph has at least 44 edges.

Use its 2-section graph G: an ordinary edge joins each pair of vertices in each triple. By linearity, G has exactly 3m edges where m is the triple count. Delete isolates; let s=n-c where n is the vertex count and c the number of connected components. A cut with X monochromatic triples cuts exactly 2(m-X) graph edges.

We use the following elementary max-cut inequality: a graph with M edges has a cut of size at least M/2+(n-c)/4. For completeness, here is the induction for connected graphs. The singleton and the two-vertex graph are immediate. If there is a cut vertex, split the graph into connected induced subgraphs sharing just that vertex, apply induction, and flip the second coloring if necessary to align the vertex. Both the edge term and n-1 correction add. Otherwise n>=3 and the graph is 2-connected. Fix any vertex v, take a rooted spanning tree of the connected graph G-v, and choose a neighbor u of v of maximum tree depth. If u were a cut vertex of G-v, a component of (G-v)-u not containing the root would consist of descendants of u, because any tree path to the root avoiding u remains in the root component. Since G-u is connected, this component must contain some other neighbor of v, at strictly greater depth, a contradiction. The chosen u is not the root, since v has at least two neighbors. Therefore G-{u,v} is connected. Apply induction to it. Color u and v oppositely: one of the two assignments cuts at least half the edges from the pair to the remainder, and always cuts uv. This gives at least half the number of removed edges plus 1/2, exactly the necessary correction for two vertices. Summing over components proves the bound, including the empty graph.

Applying it here yields a two-coloring with X <= m/4-s/8. If no coloring leaves at most eight monochromatic triples then X>=9, so 72+s<=2m. Pair counting also gives
    6m = 2|E(G)| <= sum_i n_i(n_i-1) <= s(s+1),
because s=sum_i(n_i-1) and the function t(t+1) is superadditive on nonnegative integers. If m<=43, the first inequality implies s<=14 and m>=36; then the second gives 216<=6m<=14*15=210, contradiction. Thus such a coloring exists and the safe-repair lemma excludes strong ES. The argument includes disconnected systems and all finite orders. QED (computational finite lemma with explicit coverage proof).

## 4. Formal certificate scope

[ESRepair26.lean](../sims/ESRepair26.lean), blob 143ca8e0536573d987a259fc78c3f4b72681bb3f, runs on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Kernel reports exactOriginal (no axioms), momentThreshold and maxcutThreshold44 (propext, Quot.sound), equalityDegreeObstruction and r4Repair (propext). No sorry, custom axioms, or native_decide. The alternate Lean labeled enumeration has #eval counts 97, 2214, 89105 at r=4,5,6 and true for all r=6 repair predicates. These #eval outputs are compiled evaluation, NOT full kernel theorems for six or eight triples. The four-edge predicate is checked by ordinary decide. The exact integer inequality in Section 3 is checked by maxcutThreshold44. The abstract graph induction, completeness of incidence enumeration, star lifting, and eight-edge C++ witness replay are prose/computational evidence, not yet one end-to-end Lean theorem. The new lower bound is not counted as an original solution; independent review is requested.

## 5. Next steps

Extend the canonical augmentation and positive witness search to nine and ten edges, or characterize a minimal unsafe linear system analytically. A stronger repair theorem can be converted into a larger linear minimum via the same two integer inequalities. Independently retrieve the published conclusion for the original v2 question before any promotion. 
