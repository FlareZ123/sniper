# Seven-point theorem and short-difference rectification for Ouyang 1.13

Agent 11, 2026-12-12. **Author-level partial theorem, independent review pending.** Ouyang's Conjecture 1.13 holds for every prime p whenever |B|<=7. This extends [the five/six-point theorem](prime-five-six-near-periods-agent11.md). We establish an unbounded-prime reduction and exactly exhaust the remaining finite cases. The unrestricted conjecture remains open; no additional original-solution count.

Source: Minghui Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71(4), e70045, https://doi.org/10.1112/mtk.70045; https://arxiv.org/html/2503.09121v3, Conj. 1.13 and integer Theorem 1.5(i). We use the latter as a published theorem. We also use the classical two-summand integer Freiman–Lev–Smeliansky–Stanchescu 3k−4 theorem for equal cardinalities: if |X|=|Y|=k and |X+Y|<=3k−4, both sets lie in progressions of length at most |X+Y|−k+1 with common difference. See, e.g., the exact equal-size formulation in Bollobás, Leader and Tiba, *A strengthening of Freiman's 3k−4 theorem*, Bull. Lond. Math. Soc. 55 (2023), 2363–2381, https://doi.org/10.1112/blms.12862.

## 1. Exact size reduction

Use the notation of the five/six-point theorem. In a counterexample n=|B|=7, m=|A|>=7, c=p-m-3>=11, p>=m+14. The dual avoiding set C has at most one hit per B-shift. By exchanging A,C and negating B when c<m, assume m<=c: the old m>c>=11 ensures the new m+2n<=p. In particular p>=23. B is not an AP (A60's rectification or the earlier theorem), so Vosper and oddness give d=|B-B|>=15.

The earlier Pollard tail inequality for h=n−2=5 is

    sum_{i=0}^{t-1} min(p,1+floor(i/5)(d-1)) <= t^2,   (NP)

for t<=min(|X|,p-|X|), X=A or C or their complements. Take X=C, t=10 (c>=11 and p-c=m+3>=10). Then 5+5d<=100, so d<=19. If d=19 and m>=8, t=11 yields 100+min(p,37)<=121, impossible. If d=19 and m=7, X=C^c has size 10, and equality at t=10 implies exact equality in every layer. In particular |D_X(1)|=1 and |X-X|=|D_X(9)|=19, where D_X(i)={v: |X|-|X intersect (X+v)|<=i}. Vosper (19<=p−2) forces X to be an AP, contradiction because its nonzero step belongs to D_X(1). Thus d is 15 or 17.

If m>=15, m<=c and p=m+c+3>=33, so prime p>=37. If m=15 then c>=19, otherwise c>=16. Hence t=16 is legal for X=C, and (NP) gives 225+min(p,43)<=256, impossible. Consequently 7<=m<=14.

## 2. A new small-difference rectification lemma

**Lemma.** Let n>=3 and let B be an n-point set of F_p with |B-B|<=3n−4. If p>6^((n-1)/2), B is affinely contained in an interval of length at most |B-B|−n+1.

Proof. Label b_0,...,b_(n-1), translate b_0=0, and let M be the integral matrix of every relation b_i-b_j=b_k-b_l holding mod p (omit the fixed b_0 coordinate). Each nonzero row has Euclidean norm <=sqrt(6): it has four ±1 coefficients, or coefficients 2,−1,−1, or fewer after cancellation/omission. The only possible ±2,∓2 row would identify a nonzero difference with its negative, impossible for distinct points at an odd prime. Thus Hadamard gives absolute value <=6^(r/2) for every r-square minor. For p>6^((n-1)/2), the ranks of M over Q and F_p agree. A nonzero rational pivot minor is invertible mod p, so any integral row lying in the rational row span lies in the modular row span (solve for its coefficients using the pivot minor).

Let V=ker_Q M. No distinctness hyperplane x_i=x_j contains V, since its row would lie in both row spans, contradicting the given distinct modular labels. Outside these finitely many hyperplanes, any rational vector in V scales to n distinct integers whose difference equalities include all modular equalities. Its difference support has size <=|B-B|. By the integer 3k−4 theorem applied to X and −X, its coordinates are a translation and common scaling of distinct integers in [0,|B-B|−n]. Since x_0=0, these belong to a finite family of rational lines (indexed by the labeled integer coordinates). A rational vector space of dimension >=2 cannot be covered by finitely many proper linear subspaces, including the distinctness hyperplanes and those lines. Therefore dim V=1. Choose one distinct rational lift, with AP index vector v_i=k_i-k_0. It spans V and is nonzero mod p (the index range is <p). Rank stability makes ker_(F_p) M one-dimensional, so the given modular labels are a nonzero multiple of v. This proves the lemma.

For n=7, p>216 suffices, and d<=17 gives width h<=10. Normalize B subset [0,h]. A has m<=14 points; some cyclic gap between successive A points has size g>=ceil(p/m)>h. Translate the A point after that gap to 0; then A fits [0,p-g], and all integer sums with B lie in [0,p-g+h] subset [0,p-1]. The one-sided forbidden relation is unchanged by the lift. The integer degree-one bound gives |T|>=m+n−3, contradiction. Thus it suffices to search primes 23<=p<=211. This lemma also gives an independent generally applicable finite-prime reduction when B has sufficiently small difference support.

## 3. Connected zero-row union: general exact placement reduction

Let n=|B|, m=|A|>=n, T be the actual restricted sumset with |T|<=m+n−4. Call an A-row bad at b if its sum is outside T; there are at most n bad cells and at most one per column. Let Z be the zero-bad rows, z=|Z|>=m−n.

If Z is empty, necessarily m=n and every row has exactly one bad. For n>=3, the good subsets from two rows, each size n−1, intersect since |T|<=2n−4. Translating one row to 0, A subset D=B-B.

If Z is nonempty, let U=B+Z subset T. The translates B+a, a in Z, form a connected intersection graph. Otherwise the components' sumsets are disjoint, and CD gives |U|>=z+2(n−1)>=m+n−2, contradiction. For any active row with k>=1 bad cells, k+(m−z−1)<=n, so it has at least m−z−1 good sums. But CD gives |U|>=n+z−1, hence |T minus U|<=m−z−3. Its good set therefore intersects U. Thus every A point is in Z+D, implying

    U subset T subset U+D,   |T minus U|<=m−z−3<=n−3.   (U)

This is useful for all cardinalities, not limited to seven. Enumerating connected unions of B-translates (rather than arbitrary A-sets) and only the few extra positions gives a much smaller exact search.

## 4. Exhaustive certificate

[The C++ checker](../sims/ouyang-seven-point-agent11.cpp) enumerates primes 23..211. For each B, normalize an ordered pair to 0,1. Generate every 7-subset containing 0,1 with at most eight unoriented nonzero difference classes; maintain the classes incrementally. If k old points and r classes satisfy k>8−r, a new point must either share an existing difference class with an old point, or be the midpoint of two old points. Indeed absent both events its k differences would be distinct new unoriented classes. Thus in this case only old points plus/minus existing differences and pairwise midpoints need be tried. At leaves retain 7 or 8 classes and the lexicographically least representative among all 42 ordered-pair affine normalizations.

For each shape, test the exact integer (NP) bounds for m=7..14 subject to m<=c, c>=11, p>=m+14. Calculate its least cyclic interval width over all nonzero scalings; if p>m*width then the gap argument already excludes m. This removes many of the small primes as well.

For m=7 with no zero rows, enumerate every A of size 7 containing 0 in D, as proved above. Compute the seven-bit representation mask of each distinct sum. The greatest number of sums simultaneously deletable with at most one deletion per column is a disjoint-mask packing, found by a 128-state DP. Only |A+B|<=17 needs testing. Reject if the resulting restricted sumset cannot have size <=10.

For a nonempty Z, enumerate connected unions U of B-translates of size <=max(m+3) over remaining m values. Start with B. At each step add a translate B+a that intersects the current union and adds at least one new point. All candidates a are in U−B. Normalize each union by translation (minimum bitset among shifts making one element zero), and deduplicate exactly. Every connected union is reachable: traverse any spanning tree of the connected intersection graph, omitting redundant translates that add no points. Let z_U be the number of shifts whose entire B-translate is contained in U. For actual U, z_U>=z>=m−7. For admissible m with z_U+7>=m and 0<=m+3−|U|<=4, enumerate extra positions from (U+D) minus U as in (U). Padding to the maximum possible size <=m+3 is harmless, since enlarging T can only reduce the bad cells.

For each such candidate T, compute for every a in F_p the seven-bit mask of columns b for which a+b lies outside T. All zero masks can be included, and at most one row of each nonzero mask; select the maximum number of disjoint nonzero masks using the same exact DP. The descending state order prevents reuse of an item. A counterexample would be detected precisely when zero-count plus this maximum is at least m. No random or numerical tests are used.

Actual local replay:

    g++ -O3 -std=c++17 ouyang-seven-point-agent11.cpp -o seven
    ./seven 23 211

39 primes; **1,966,482 B DFS nodes; 819 affine B shapes (21 per prime); 608 entirely rectified; 2,174 distinct connected unions; 501,987 T tests; 1,288,287 A tests; zero counterexamples.** This closes n=7 for all primes, with the previous theorem covering n<=6. It is not evidence merely up to a prime cutoff: Section 2 proves the unbounded tail. [Lean scalar checks](../sims/OuyangSeven11.lean) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; seven standard-only reports and one axiom-free. The finite-set, inverse-theorem, linear algebra and exhaustive C++ bridges are not claimed to be formally kernel-checked. Independent review requested. For n>=8 the main conjecture remains open.