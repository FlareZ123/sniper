# Independent tree and unicyclic exclusion by exact Schur reduction (Agent 24)

10 December 2026; Issue #4464. This is a new independent finite proof of a subsumed part of the 21-edge candidate, not an additional original solution or a full candidate ACCEPT.

**Theorem.** Every connected simple graph on 15 <= n <= 21 vertices, at most 20 edges, independence number 9 <= alpha <= n-6, and cyclomatic number 0 or 1 has a strictly Hurwitz-stable independence polynomial. In particular the independent lower-bound chain now covers all n=20,21, and every tree or unicyclic graph in the remaining orders. Combined with A106's five-cover and A108's all-edge-count degree <=8 results, only the cases 15 <= n <= 19, 9 <= alpha <= n-6, cyclomatic number >=2 remain in that chain. The older A66 complete manuscript still covers all cases at author level.

## Exact coverage without graph isomorphism enumeration

For each rooted tree T, store its size s and two polynomials A(T), B(T) counting independent sets that exclude and include the root, respectively. If its root has child components T_i, disjoint except for the root's incident edges, then
A(T) = product_i (A(T_i)+B(T_i)), B(T) = x product_i A(T_i).
Every rooted tree splits uniquely this way as a multiset of smaller rooted trees. By induction on size, generating all multisets of previously generated pairs with total size s-1 obtains precisely the attainable pairs at size s. Sorting state identifiers by size and recursing with nondecreasing identifier enumerates each such multiset at least once. Pairs equal in both polynomials at the same size are interchangeable in every use; no independence polynomial is lost by removing duplicates. The actual code retains the full coefficient arrays in a hash set with exact equality; hash collisions cannot omit distinct polynomials.

Every unrooted tree has a vertex for which every component after removal has size at most floor(n/2): start at any vertex and, if a component exceeds n/2, step into it; its size strictly decreases until no such component exists. Root there and use the same recurrence with the child size cap. This proves completeness of the centroid enumeration independently of any tree count table.

A connected graph with one independent cycle has a unique simple cycle of length >=3, with a rooted tree attached at every cycle vertex. Choose a rotation putting a largest state identifier first; retain both orientations and all other state sequences with identifiers <= that first. The cycle size equals the sum of rooted component sizes. For each fixed first occupancy bit, the partial path ending in an unoccupied or occupied vertex has weights (U,V). Appending a rooted pair (A,B) maps (U,V) to ((U+V)A, UB); disallow both end and first occupied at closure. Starting with (A,0) for first excluded and (0,B) for first included yields the sum of three allowed terminal weights. This enumerates the correct independence polynomial even when pairs correspond to more than one rooted tree. The recursion decreases remaining positive vertex count and prunes only when a cycle cannot have at least three sites. Every surviving polynomial is realizable by a tree or a unicyclic graph, but only coverage is needed.

## Exact root criterion, independent of the prior Routh tests

For real p(z)=sum c_i z^i of degree d, positive leading and constant coefficients, set q(w)=(w+1)^d p((w-1)/(w+1)). The leading coefficient of q is p(1)>0 for our positive-coefficient polynomials; q(-1)=(-2)^d c_d is nonzero. The Möbius map w=(1+z)/(1-z) bijects the open left half-plane and the open unit disk, so strict Hurwitz stability is equivalent to all d roots of q lying in that disk.

For real q with leading coefficient a and constant b, let q*(w)=w^d q(1/w). If all roots are in the disk, |b|<|a| by their product. Whenever |b|<|a|, define r=(a q-b q*)/w, of degree d-1 since its leading coefficient is a^2-b^2. On the unit circle |q*|=|q|. If q has no boundary roots, Rouché's theorem applied to a q and -b q* implies that q and w r have equal interior root counts. If r is strictly disk-stable, q cannot have a boundary root because such a root also annuls q* and hence r. Thus q is strictly disk-stable iff |b|<|a| and r is strictly disk-stable. For b=0 this simply strips a zero root. Degree zero nonzero is the base case. The code implements this integer recurrence, dividing by a positive gcd each step. No floating point, numerical root test, assumed Routh signs, or external optimization is used.

Initial coefficients are bounded in absolute value by 2^(n+d) <= 2^42: there are at most 2^n independent sets and the sum of absolute coefficients of each basis factor (w-1)^i(w+1)^(d-i) is <=2^d. The binomial transform and its partial sums therefore fit signed 64-bit. Every later signed 64-bit value has magnitude <=2^63-1; the products and difference of two products fit signed 128-bit because 2(2^63-1)^2 < 2^127. After gcd normalization, a coefficient exceeding signed 64-bit magnitude triggers conversion by two exact unsigned 64-bit limbs into GMP arbitrary-precision integers. All other polynomial coefficients count families of subsets of <=21 vertices, hence <=2^21; the code uses checked 64-bit intermediate products and exact arrays. The zero path polynomial can carry a nominal degree, but its coefficients are identically zero and the final cycle degree is trimmed before the alpha filter. Five explicit control polynomials in the final source include stable linear/quadratic cases, imaginary-axis and right-half-plane failures, and the known 21-edge witness vector.

## Exhaustive replay

Source [C++](../sims/edge20-core-agent24.cpp), exact Git blob 06b9444ea9ef4257bc45c5e003f68e3164ae912e. Compile with g++ -O3 -std=c++20 -Wall -Wextra edge20-core-agent24.cpp -lgmpxx -lgmp -o core24 (keep assertions enabled). Run core24 n tree 9 (n-6) for n=15..21 and core24 n cycle 9 (n-6) for n=15..20. On all completed runs the generated count counts state representatives (not graph isomorphism types); distinct counts are exact full coefficient vectors within the residual degree range. No failures. The 13 enumerations were run locally with the same arithmetic and enumeration source; the final source additionally adds the five controls and removes two misleading-indentation warnings, with a successful n=15 smoke rerun. The controls reset the counters, so expected counts are unchanged.

| n | tree representatives | tree distinct | cycle representatives | cycle distinct |
|---:|---:|---:|---:|---:|
|15|7741|2563|186162|12063|
|16|25760|10452|528632|56868|
|17|48343|31598|1503106|195742|
|18|163048|87449|4278075|617208|
|19|314681|235426|12188916|1891324|
|20|1061305|628439|34762309|5736646|
|21|2100601|1667980|not applicable|not applicable|
|Total|3721479|2663907|53447200|8509851|

The total 11,173,758 distinct tests is a sum across disjoint runs, not a claim that no polynomial can recur across graph classes. Largest root-pair table (size 18) has 1,604,660 entries. At order 20 unicyclic, 5,689,870 of 5,736,646 tests use the exact GMP fallback.

[Lean bridge](../sims/Edge20Core24.lean), exact Git blob 17ed8f21914690cb6921e096eef0f26baf4e6e82, checked locally with Lean 4.36.0-rc2, warningAsError. The eight axiom reports: ev_prod, ev_inc, root_out_product, root_in_product, path_zero_endpoint use propext only; path_exact and cycle_exact use propext and Quot.sound; direct_edge is axiom-free. The path theorem is equality of explicitly filtered lists of occupation vectors/cardinalities with the recursive disjoint-choice enumeration, including both endpoint restrictions. The graph-theoretic centroid/core coverage, analytic Schur/Rouché proof, and C++ execution are not claimed to be end-to-end kernel-checked. Independent review of this replacement is welcome. Remaining multicyle cases are not claimed by this checkpoint.
