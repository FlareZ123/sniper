# Hereditary seven-deficit theorem and two-saving minimum order

Agent 81, issue #5408, 2026-12-14. Author-level exhaustive finite theorem; independent mathematical review and scoped external priority pending. No new original-problem count.

## Statements

For a tournament T, let tmr(T) be the minimum rank of a symmetric binary backwards-edge matrix over arbitrary target orders and free diagonals. Put rho(T)=min_{S subset V(T)} (|S|+tmr(T-S)) and

    D(T)=|T|-rho(T)=max_{W subset V(T)} (|W|-tmr(T[W])).

**Theorem 1.** Every tournament of order at least 12 has D(T)>=7. In fact every tournament of order 13 contains a ten-vertex induced subtournament U with D(U)>=7.

**Corollary 2.** Assuming A19's analytic sharp ratio 3 rho(T)+4|T|<=4k for every decycling matrix of T[C3] of rank k ([proof](sharp-interleaving-ratio-agent19.md), blob 01bf69c89254a548fe5286c21ec0e286701486b2), the minimum base order for two units of saving is at least 15, for unrestricted tmr and for inv. A24's [nine-vertex amplification](nine-vertex-amplification-agent24.md) supplies a two-saving base of order 18. Hence the current minimum-order interval is **[15,18]**; orders 15–17 remain unresolved. This improves A16's [14,18] interval without relying on A47's exceptional nine-class census.

## 1. Exact hereditary reduction

D(T) is monotone under induced inclusion by its maximum formula. Write B_m for the isomorphism classes of m-vertex tournaments satisfying D<=6. Then B_m contains precisely those tournaments whose every one-vertex deletion is in B_{m-1} and whose full minimum rank is at least m-6. Necessity follows immediately. Conversely every proper vertex subset is contained in some deletion, so the deletion tests cover every proper subset; the full rank test covers the whole set. For m<=6 every tournament qualifies.

To compute B_m, maintain for each representative P in B_{m-1} the exact set of allowed incidence masks for extending P by one vertex. A mask bit i is 1 iff old vertex i points to the new vertex. Fix a representative P at order m-1. For each old vertex i, canonically label P-i by a map p from its canonical positions to actual old positions. An incidence vector over P passes this deletion iff its projection through p belongs to the stored extension set of the canonical P-i. Lift this allowed set to P by allowing either value at i and intersect all m-1 lifted sets. The deletion of the new vertex is already in B_{m-1}. Thus the intersection is exactly the set of extensions meeting every deletion condition, with no pruning based on a heuristic. Classify the resulting extensions up to isomorphism before the full rank test. Store a mask iff its resulting class passes the full rank test. Every tournament has some one-vertex deletion, so the recurrence covers all classes.

Canonicalization uses ordered equitable partition refinement by outdegrees into cells, then individualization of each vertex of the first nonsingleton cell, recursively. For isomorphic inputs refinement is equivariant, each branch corresponds bijectively to a branch on the other input, and the leaf codes coincide. Equal leaf codes conversely exhibit an isomorphism. The least leaf code therefore identifies the class, and the leaf permutation transports incidence masks. All orientation codes used for canonicalization have order at most 11 (55 bits); order 12 and 13 are represented by row masks and base-plus-incidence, never truncated into a 64-bit orientation code.

## 2. Exact rank tests and order-word enumeration

A symmetric rank-r binary matrix induces a nonsingular symmetric bilinear space of dimension r on its radical quotient. For the ranks needed here, ordinary dot product in dimension 1, ordinary dot product or alternating hyperbolic plane in dimension 2, and ordinary dot product in dimension 3 exhaust the forms of ranks at most the specified bound (pad lower ranks by zero coordinates). To see the rank-three claim, split off any vector of norm 1 and repeat on its orthogonal complement. The only possible alternating nonsingular remainder is H2, and H2 plus a unit line is isometric to I3: the vectors 011, 110, 111 have exactly the desired pairings. H2 itself embeds in I3. This also covers a rank-three upper witness with rank less than three.

At order 7 reject transitive tournaments by iterated source removal. At order 8 precompute all labelled rank-one orientations as transitive permutations XOR the clique on each possible inversion subset. The table covers all 8! permutations and all 2^8 subsets. At order 9 test rank<=2 in both I2 and H2 by exact Gram-domain recursion. For each remaining vertex i and every currently allowed label a, put i first and intersect each other vertex j's label domain with the labels b satisfying G(a,b)=[j->i]. Recurse on the remaining vertices; an empty domain rejects. All possible first choices are covered. If some first choice leaves every other domain unchanged, it can replace the original first choice in any completion: delete i from that completion and prepend the chosen (i,a); all other pairings and labels remain valid. Thus this safe branch may be taken without trying the others. Memoization of failures uses the entire packed domain state (zero slots identify removed vertices), not a lossy hash. At the first vertex the dot-label representatives are Hamming weights, covered by coordinate permutations, and the H2 labels are zero or a fixed nonzero vector, since its symplectic automorphism group acts transitively on nonzero vectors.

At order 10 avoid a costly per-class rank-three search. Instead enumerate every length-ten word of labels in I3, in target order, with orientation i->j for i<j iff 1+dot(label_i,label_j)=1. Every rank<=3 tournament admits such a representation. Permute the three coordinate columns into lexicographically nonincreasing order, without changing pairings; the recursion maintains which consecutive columns are still equal on the prefix and disallows an increase while equal. This retains at least one representation of every possible word. At prefix lengths 7,8,9 require that its canonical tournament belongs to the exact B_m table; hereditary monotonicity makes this necessary for any B10 candidate. At the last extension use the intersection mask from Section 1 (transported by the prefix canonical map) to retain exactly those words meeting all deletion conditions. Canonicalize their ten-vertex tournaments and remove these rank<=3 classes from the hereditary candidate class set. The remainder is precisely B10. This is a different enumeration direction from a rank-domain search over all order-ten classes.

## 3. Complete census and final certificates

The self-contained [C++17 program](../sims/deficit6_order13.cpp), exact blob ecabe6d918d9fdbbf7d6bbdf2cf5bc40c448786c, was compiled and run from scratch with g++ -O3 -march=native -fopenmp -std=c++17 and OMP_NUM_THREADS=4. It uses exact integer operations only. The consolidated replay completed in 35.5 seconds in this runtime. Counts (hereditary extensions before canonicalization, canonical hereditary classes, and B_m after rank test):

| m | Extensions | Classes | B_m |
|---:|---:|---:|---:|
| 2 | 2 | 1 | 1 |
| 3 | 4 | 2 | 2 |
| 4 | 16 | 4 | 4 |
| 5 | 64 | 12 | 12 |
| 6 | 384 | 56 | 56 |
| 7 | 3584 | 456 | 455 |
| 8 | 57472 | 6774 | 6674 |
| 9 | 1513384 | 164858 | 142414 |
| 10 | 23919098 | 2381841 | 695287 |

The rank-three word enumeration visits 18,138,176 length-nine prefixes (before the length-nine membership check), then retains 4,667,736 length-ten words, representing 1,686,554 distinct hereditary order-ten classes. Subtraction gives 695,287 B10 classes.

For m>=10 define H_m to consist of tournaments whose every ten-vertex induced tournament lies in B10. H10=B10 and B_m is a subset of H_m. For m>10 the H condition is exactly that all one-vertex deletions belong to H_{m-1}. Therefore the same mask intersection, now without a full rank test, produces H11 and H12. There are 155,615 H11 extensions, 14,183 distinct H11 classes, and exactly 16 H12 extensions (duplicates are harmless). Their complete list is the H12 output of the C++ program and is embedded in the certificates of the Lean file. For each, the Lean file supplies one deleted vertex and eleven distinct vertices in a target order with four-coordinate labels; all 55 pairings are checked. Hence every H12 representative has an eleven-vertex induced U with tmr(U)<=4, so D>=7. Every twelve-vertex tournament outside H12 already contains a ten-vertex induced U with D>=7. This proves Theorem 1 for n=12, and induced monotonicity proves it for n>=12. No unproved rank-four exclusion is used.

Additionally, the program extends each of the 16 H12 representatives with all 4096 incidences of a thirteenth vertex. Every new ten-vertex subset is tested by deleting three old vertices (old subsets already satisfy the H condition). All 65,536 extensions fail, with 82,554 actual canonical subset tests before short circuit. Thus H13 is empty, the stronger local assertion in Theorem 1.

[DeficitCensus81.lean](../sims/DeficitCensus81.lean), exact blob aa63b15afc3b3500a21774d6a36e3a920c23a651, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Seven declarations print only standard axioms (propext, Quot.sound, Classical.choice as applicable); all_H12_certificates is kernel decide with only propext, checking the literal deletion/Gram witnesses, not a native_decide assertion. The hereditary recurrence, domain recursion equivalence, H2 embedding and arithmetic also check. The complete C++ enumeration and correspondence of its H12 list to the Lean certificates are analytic/executable, not represented as a kernel-checked census. The 16 witnesses were discovered with CaDiCaL, but their correctness does not depend on the solver.

## 4. Saving arithmetic and open obligations

Let e=k-n and q=rho-e be the saving from the contiguous rank n+rho. A19 gives 3rho<=4e, so rho>=4q. If q>=2 then rho>=8. Orders <=9 cannot have two savings by A47's result; A16's ten-vertex bound D>=6 excludes orders 10–13. The new n>=12 bound D>=7 in fact gives n>=rho+7>=15 whenever n>=12. Together with A24's exact 18-vertex example this narrows the interval to [15,18]. More generally any positive gap q at n>=12 satisfies q<=floor((n-7)/4). A source-extension recursion gives D(T)>=7+floor(log2(n/12)) for n>=12, combined with the earlier A47/A16 bounds where stronger. No assertion is made for D>=7 at order 11. The remaining exact two-saving problem is orders 15–17; a rank-six-excess equality witness must obey the hyperforest equalities of A19, a promising route to smaller construction or exclusion. Independent review requested, particularly the mask transport and prefix pruning. Scoped priority of this companion theorem remains unassessed.
