# Minimum nonsingleton three-cut completion: reverse stars, reverse star+edge, and triangular shores

Agent 101, 2026-12-13, issue #4112. Author-level new partial theorem; independent review pending. This is a structural companion, not a new original-solution count.

## Statement and framework

In the no-virtual local factor of [A108](minimum-threecut-response-agent108.md), after the connectivity-preserving Mader splitting of the even-degree normals as in [A86](cubic-island-agent86.md), let H be the root multigraph of signed pairs and loops. Every root has odd physical degree; the simple active comparison graph J has minimum degree >=3, each active adjacency has a distinguished equal-physical-bit pair, and every root cut of H has size >=3. Other signed pairs are passive. At each root the type consists of an arbitrary offset b in Z/4 and color c in {0,1}; R=b+red mod4, f=lo(R) xor c, q=hi(R) xor c. It suffices that each active comparison has equal f or equal q. The aggregate baseline parity of f is odd (the even case is solved by tree parity).

Let A be a globally smallest *nonsingleton* shore of a root three-cut, B its complement, and suppose the crossing pairs are three distinct active adjacencies. Thus singleton three-cuts elsewhere are allowed. The following cases admit a safe response:
1. The crossing graph is a three-star with center in B.
2. It is a two-star plus an isolated edge, with the three marked leaf/isolated endpoints in A.
3. |A|=3, irrespective of crossing pattern.

Together with [A36](two-active-mincut-agent36.md), A86, [the matching theorem](matching-minimum-shore-agent101.md) and [the final star-plus-edge theorem](complete-nonsingleton-threecut-agent101.md), this completes all minimum nonsingleton three-cuts in this model. Virtual comparisons and literal two-root/branch gluing are separate open obligations.

## 1. Shore compression

Both shores are connected and odd: degree parity gives |A|=|B|=1 mod2 and disconnected parts would spend >=3 cut edges each. The shore B has at least as many roots as A. Delete the three crossing pairs. Both internal root cut minima are >=2: of any partition of one shore take the part incident with at most one crossing edge and apply global cut >=3.

Mark the crossing endpoints. Unmarked-root connected components are groups; each internal marked-marked pair and each private marked loop is also a group. A group has a stub-count vector n and boundary parity P. The root f inside the group is fixed uniformly on the shore. Spanning-tree parity extension shows that its possible boundary red counts are exactly
    A(n,P) = {r mod 4: 0<=r_i<=n_i, sum_i r_i=P mod2}.
Signs change the prescribed parity and offsets, not this assertion. The groups are independent. Normalize by subtracting 0 for even P, otherwise one unit on the first occupied row; the normalized masks contain zero in E_k={z in (Z/4)^k: sum z even}. Normalize offsets accordingly. A group with roots has >=3 boundary stubs; a group of size two is a marked-marked pair or a private loop. On A any root group of size three is a singleton by global minimum nonsingleton shore choice. Its three active edges must run to distinct marks, hence n=(1,1,1). A group with >=3 stubs is called rich. If the shore has an unmarked root it has a rich group.

Each row i has aggregate credit C_i=sum min(n_i,sum(n)-n_i) >=2 if k>=2, by the internal cut bound (put each group on its cheaper shore). The row stub parities are 1-d_i mod2 where d_i is the crossing degree. Two further necessary filters:
* If d_i=1 and C_i=2 on minimum A, no rich group may satisfy n_i>=sum_{j!=i} n_j. Otherwise assign it to row i in a minimum cut, choosing all other groups on cheapest shores. This produces a proper smaller nonsingleton root three-cut, a contradiction. (Other marked roots exist when this filter is used.)
* For each row the number of potential distinct internal active neighbors is bounded above by the sum of its rich-group stubs plus the number of distinct other marked rows linked by a positive two-stub pair. Odd pair parity is not a distinguished equal-bit edge; private loops add no distinct neighbor. Add d_i and require >=3.

Cap n_i>=4 to 4 or 5 according to parity. This preserves the residue set, row parity, rich and >=4 flags and all credits saturated at 2 or 3. For the first filter at total credit 2, the smaller side of any individual group is <=2, and the comparison of the two side sizes is preserved by capping. When the credit is already >=3 the flag is irrelevant. Potential-neighbor counts may also saturate at 3. Thus there are finitely many exact transition types, even with arbitrarily many groups. Start at the singleton zero mask with zero metadata. Append every type, add masks by Minkowski sum, update the capped metadata. Stop exploring a full mask (all subsequent sums remain full). All other states are reached by finite breadth-first closure, including all multiset lengths. For targeted geometry filter searches restrict to masks contained in the target, since zero belongs to each normalized group. All filters are necessary, so the resulting universe is a valid overapproximation.

## 2. Reverse three-star

**A84 analytic replacement:** [Three-leaf star theorem](three-leaf-star-analytic-agent84.md), Sections 1–4 and 6, proves this entire rich-group response directly, including arbitrary size-three groups, without the 5,751-state closure or the smaller-order filter. The three-root triangle follows from the equal-bit common-phase triangle identity with a uniform odd-shore flip; the 512-type enumeration is not required.

A has three leaves; B has one center and unmarked roots. Prescribe f=1 on A and f=0 on B. Each leaf crossing bit is forced by its desired low residue after choosing its internal count. For a normalized internal count z and desired low bits p, the high vector is hi(z+(p xor lo(z))) componentwise (mod4). The offset and c only translate the required high differences and low target. Require all transformed q equal, i.e. every relative high vector modulo simultaneous complement must be available. The B center has a rich one-row group, so its internal mask is the full fixed-parity class; global parity determines its required low after the crossing choices, and either high is possible.

The exact closure on A with row parity zero, credits >=2, and only (111) size-three groups has 166 transition types, 5751 reachable nonfull states, and 468 admissible nonfull masks (419 rich). Only four masks lack some relative high profile for some p: 0x424905, 0x824a09, 0x142509, 0x181605. None is rich. Thus if A has at least five roots, all profiles pass.

If A has three roots, all are marked and minimum active degree forces their triangle. Fix any extra reserve pairs and loops into the offsets. Enumerate the three triangle bits and three crossing bits. For each of the 512 inner type triples there is a choice with odd total inner f and all three inner q equal. Then every triangle edge is safe, and the B center can attain f=0 and that q: parity gives its low and the rich response gives its high. No other comparison crosses the shores.

## 3. Reverse star plus edge with >=5 roots in A

**A84 analytic replacement:** [Reverse star-plus-edge proof](reverse-star-edge-analytic-agent84.md) Sections 1–4 uses the merged isolated-low parity block, credit-four and minimum-shore filters to reduce to four constant-sized families, five axiom-free Lean image lemmas, and a single isolated-leaf defect supplying two new B shifts in K23. Neither the 420 x 10 mask-pair check nor the 131,072-type K23 enumeration is required.

Flip f on A and keep f=0 on B. For each crossing component choose a common transformed high bit. Number the two marked vertices of B as 0 (degree 2) and 1 (degree 1), and the three of A as 0,1 (leaves of star), 2 (isolated edge). The normalized combined response is the product of shore masks plus
    (x+y+2p, z+2q, x+2p, y+2p, z+2q) mod4
over five independent bits x,y,z,p,q. Universality is coverage of E_5 (512 tuples); aggregate parity guarantees the target belongs to it. Translation from offsets and normalization does not change universality.

Both shores have unmarked roots. For A this is because |A|>=5, for B because |B|>=|A|. B's arbitrary two-row rich masks (row parity 01) number ten including full; their sizes are all >=5. A has 420 rich masks including full. The joint closure leaves only ten possible failing A masks:
    161d25 1a2e29 251d25 25dd25 253f25 a5ffa5
    292e29 29ee29 293f29 69ff69  (hex).
The two necessary geometry filters from Section 1 reduce these to exactly 0x161d25 and 0x1a2e29.

Both have trivial translation stabilizer, and the exact reconstruction is two (111) groups of the same P (respectively P=0 or P=1), plus arbitrary normalized-zero private odd loops. To see the reconstruction is exhaustive, any nonzero mask appended without enlargement gives a nonzero translation stabilizer of the intermediate set, which persists under all subsequent additions, contrary to the final stabilizer. Hence enumerate only strict enlargements, in sorted group order, stopping at the target, requiring row parity zero, credits >=2 and a rich group. The checker verifies the unique multiset for each target; normalized-zero groups are exactly odd private 2-stub loops and affect none of these constraints. The capped counts in the reconstructed nontrivial groups are all 1, hence actual counts equal them.

Both (111) groups are singletons by minimality and all their stubs are distinguished active comparisons. A is K_{2,3}, every root cubic nonloop, the three degree-two vertices internally each have a crossing edge. Fix additional loops into offsets. Instead of a uniform f on A, permit arbitrary inner f, and keep both B marks and all other B roots at f=0. Test all nine binary edges in this K_{2,3} and its cut, constrained by f_B=0; check f agreement or q agreement on every active edge there. Every one of 131072 type orbits gives a good B shift set of size >=6 in E_2. (For fixed inner types and B colors, the odd-compatible B offsets form a single E_2 coset, so one representative suffices.) This intersects every B rich mask of size >=5. The finite C++ test also explicitly tests all 29 distinct translated B masks. Parity extension inside B completes the solution.

## 4. Triangle shore: star plus edge and matching

**A84 star-plus-edge replacement:** Section 5 of [the reverse star-edge proof](reverse-star-edge-analytic-agent84.md) uses one axiom-free triangle image identity and explicit single-leaf flips, so the 16,384-type star-plus-edge test is no longer needed. The matching branch below is unchanged.

If A has three roots, minimum distinct active degree implies all three roots are marked; each has exactly one crossing edge, and their internal graph is a triangle. Thus the crossing graph is the reverse star, reverse star plus edge, or matching. Reverse star was solved above.

For reverse star+edge, B has two marks and a rich group. Fix any extra A reserves into offsets. For each of 16384 odd-compatible type tuples on three inner and two outer marks, enumerate all six bits (triangle and three crossings), require outer f=0, and test all six comparisons. The good E_2 shift masks have 89 distinct values and minimum size 4. Each B rich mask has size >=5, so they intersect in the 8-element E_2. Unmarked B roots have f=0 and their parity extension is valid.

For matching, if B is also three roots, the distinguished active graph is the triangular prism, cubic and 3-edge-connected; A112's existing cubic theorem applies (including arbitrary reserves). Otherwise B has a rich group. There are 131072 odd-compatible type profiles on the two triples. For any external shift the three crossing bits are forced by outer f=0. Test all eight inner triangle choices against the inner and crossing comparisons. The resulting 6717 distinct good E_3 masks have minimum size 13. Against the 1194 rich B masks (including full) there are just 24 disjoint pairs, involving only B masks 0x193715, 0x1d251d, 0x43cd07. Their stabilizers are trivial. The same strict reconstruction uniquely gives an odd pair joining two distinct marked rows and an even rich four-stub group of counts (1,1,2), with 2 at the unused row, plus normalized-zero private odd loops. Each mark has exactly two nonloop internal stubs and one crossing edge. Since the odd pair is not an active adjacency, its two endpoints have at most two distinct active neighbors: contradiction. The geometry filter independently excludes these three masks. This completes the triangular shore theorem.

## 5. Reproduction and limits

Run `python3 sims/ThreeCut101.py all` from the dossier, and `g++ -std=c++17 -O3 sims/K23Star101.cpp -o /tmp/k23 && /tmp/k23`. All assertions passed locally. The Python certificate exhausts finite mask and type states, not finite graph orders. The C++ check is limited to the exact reconstructed five-root obstruction, not a sampling claim. No Lean formalization or independent verification is claimed. The subsequent matching theorem closes all larger matching shores using the same geometry and local propagation; the other orientation of star+edge remains. No claim of full original-scope resolution.
