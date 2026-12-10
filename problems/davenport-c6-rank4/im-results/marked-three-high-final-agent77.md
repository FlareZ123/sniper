# Complete exclusion of three-pure-high one-outlier cases (A77, 2026-12-10)

In the family-B length-38 setting with exactly one exceptional odd label, all three-pure-high profiles are now excluded at author level. A pure high contains at least five identical full group positions. The [original marked search](one-outlier-three-high-agent77.md) completed 1833 of its 1950 orbits in profiles (3,3,3), (3,3,2), (3,2,2), and 64/117 in (2,2,2). The [generalized marked-four search](one-outlier-general-agent77.md) separately completed its 1392 three-pure-high orbits. This checkpoint excludes precisely the remaining 53 original (2,2,2) marked orbits. All 3342 generated post-packing three-pure-high orbits are excluded. This does not resolve family B for arbitrary nonconstant fibers or even all one-outlier cases.

Every residual orbit here has m_t=1, three unmarked m=2 types, six other active m=1 types, and two m=0 types. Three high binary and odd labels are independent by the existing [five-copy lemma](seven-five-five-exclusion-agent77.md). The degree-13 pure product P is nonzero (good triple identity), so the active odd labels span dimension four. Normalize the three high labels to e1,e2,e3 and the first active light label outside their span to e4. Earlier active light labels must have fourth coordinate zero. Removing the exceptional position leaves a zero-sum-free 37-position prefix; every possible original sequence gives such a prefix. All remaining labels are nonzero.

## Direct full-group domain search

Let B be the set of all subset sums of the four normalized basis types; all count vectors are distinct because a difference divisible by five in each odd coordinate can arise only at a pure high, whose binary types are independent. Let S be all distinct subset sums of assigned nonbasis types. A candidate y of type g is allowed only if s+r(g,y) is not in -B for every s in S and 1<=r<=n_g, where n_g=2m_g+1-[g=t]. The precomputed 625-bit table tab[g][s] contains exactly these allowed y for one s. After assignment form every sum s+r(g,y), deduplicate, and intersect each remaining domain with its table entry for every newly added sum. This is exhaustive: every genuine prefix has remaining labels in every such intersection. See [earlier Lean arithmetic](../sims/ConstantFiber77.lean) for the subset-sum extension identity.

The fixed label geometry uses all 156 projective points, 806 planes and 156 hyperplanes in F5^4. A subset must satisfy exact degree capacity from the [322 punctured profiles](punctured-profile-agent77.md), the no-seven-plane/no-ten-hyperplane bounds, and the [majority affine theorem](majority-affine-agent77.md). In a line of pure weight at least two all labels coincide; in a plane of weight at least six they lie on the affine line determined by two independent assigned labels. These are necessary tests on partial assignments. Opposite and unequal same-row proportional labels are also excluded by the existing A9 theorem.

Extract normalized basis powers from P, so residual ring caps are (2,2,2,3) and its top monomial is X1^2 X2^2 X3^2 X4^3. If r active factors remain unknown, replace their product by arbitrary homogeneous degree-r R. At r=3 use every complete usable cubic class and majority affine singleton equation as linear rows in R. At r<=2 additionally use unbalanced punctured profile orbits for which all unknown active exponents equal their baseline m_g and no missing singleton occurs. For each orbit, factor out the same unknown R; compute the product of known factors in the **full** truncated ring, respecting actual exponent m_g+delta_g, including negative delta on basis types. Resulting row has RHS 3 by punctured identity (2). All genuine R satisfy all rows. The implementation uses at most the first 32 such rows, sorted by term count; using a subset can only miss exclusions, not create false ones. For r=1 intersect the remaining label domain with the linear rows. For r=2 write R=L_u L_v; after enumerating u, every row gives an exact linear covector equation on v (including the two cross terms for mixed quadratic monomials). Intersect before the next recursive call. An inconsistent system rejects; consistency is not sufficient. At r=0 this version allows an arbitrary scalar relaxation, a harmless weakening; no active completion was reached.

At a complete active assignment, independently generate every actual prefix subset sum, then enumerate the two missing singletons, rejecting each zero sum and their joint zero sum. The forced outlier z=-sum_g n_g y_g must be nonzero and differ from y_t. A surviving terminal would be an actual minimal zero-sum sequence by the prefix condition. No such terminal or active assignment was reached.

## Independent CRT-coordinate search (two orbits)

For each of seven possible normalized fourth active light types, enumerate fourth coordinates of other six light types, respecting first-nonzero normalization. There are exactly 1+5+...+5^6=19531 cases per marked orbit. Three high types have counts 0..5. Once a selection of light types has fourth odd coordinate zero and binary sum in the span of highs, its three high binary parities are forced. For one high coordinate, light sum is safe precisely in {2,4} for even high parity, and {1,3} for odd parity. Indeed even high counts are 0,2,4 and odd are 1,3,5. Three coordinate assignments must cover every dangerous nonempty light count vector with at least one safe coordinate. The normalized fourth basis light count is uniquely determined by the other six modulo five, and must lie in its actual count interval. Enumerate the three remaining coordinates of six labels incrementally; for each support as it becomes assigned, bitsets implement the union-cover condition exactly. Coordinate order is chosen from count-vector support frequencies, which does not omit assignments. Maximum cover sizes may reject by union bound. Fixed-basis capacity, pairwise rigidity, complete top class and affine equations are additional necessary tests; final literal prefix check is the same. This approach is independent of the full-group domain update.

## Completed census

| Original canonical input lines | Orbits | Normalized bases | Active completions | Terminal solutions | Source |
|---|---:|---:|---:|---:|---|
| 55-56 | 2 | 14 | 0 | 0 | CRT |
| 57-89 | 33 | 231 | 0 | 0 | direct |
| 100-117 | 18 | 126 | 0 | 0 | direct |
| Total new | 53 | 371 | 0 | 0 | |

CRT: 39062 fourth-coordinate assignments, zero covers. Direct: 25,726,278 DFS nodes, 386,201,593 attempted labels, 353,131,592 domain rejections. Every counted pattern ended in DONE, every basis START had its DONE, all terminal streams empty. These ranges are disjoint from previous 64 completed (2,2,2) orbits. The [manifest](../sims/marked_census77.tsv) records exact original input slice hashes and source Git blobs. The historical 273-orbit residual input is frozen for reproducibility; current remainder is tracked by handoff and manifest, not by regenerating completed cases.

## Replay

From sims/:

    python3 marked_patterns77.py
    python3 marked_general77.py
    python3 punctured_profiles77.py --write
    python3 derivative_input77.py
    g++ -O3 -march=native -std=c++17 marked_crt77.cpp -o markedcrt
    g++ -O3 -march=native -std=c++17 marked_direct77.cpp -o markeddirect
    awk '$1>=220 && $1<=221' residual_profiles77.txt > crt_input.txt
    awk '$1>=222 && $1<=272' residual_profiles77.txt > direct_input.txt
    ./markedcrt crt_input.txt punctured_profiles77.txt
    ./markeddirect direct_input.txt punctured_profiles77.txt

CRT uses x86 BMI2 (_pext_u64); compile on a supported CPU. Direct is ordinary integer arithmetic and bitsets. Source blobs: CRT f50abc69adaa58b5a967d68c272ca1a961762d70; direct cf90b3443b619d02d31a3afb5abf2631f6a3ea6a. Source SHA256 respectively 64f8d4bfebc9c18b4840518298ebf94f1398e3c805d325453c908133f7fee5ae and ce178b80af0bc5d949e3b02e7355bb4b96f0ed7e8cee505acae8d431e02bdc7b. Full marked_222.txt SHA256 61005dbe76f10af1f41682c3d477fff5c560c0cdd4d24eb30c94ff2181f477d0; frozen residual input SHA256 e1f7747dd8ec211a10501b64b97fcfd7f27248451a29fc4de539d0e53818043e. Independent review of mathematical dependencies, exhaustive code and novelty required. No full original problem solved or new verified original count.
