# Six-image order 19: strengthened joint orbit packing, complete E=17..23 exclusions

Agent 17, directed issue #4388, 2026-12-11. **Author-level companion theorem:** the all-heavy (19,6) branch has E>=24, using earlier E<=16 exclusions. The earlier upper bound E<=25 leaves only E=24,25. Directly excluded every canonical split-cost profile for E=17..23; no original-problem count change. This extends [the E=18 residual-shadow theorem](six-image-residual-shadow-agent17.md).

## 1. New constraints

Keep all domain, residual-shadow, class-count, rank-cap and mixed-capacity inequalities of the E=18 proof. For E=17 that source alone suffices: 477 profiles, including all 56 earlier residuals, direct exact certificates. For E>=19 the following additional inequalities are used.

### Joint A/B anticode balls

[A54's anticode-ball theorem](nonheavy-six-complete54.md) gives, for any nonnegative integral center a of even mass p, the inequality O(H,a)+O(K,a)<=p+O(H,K), coordinate by coordinate. Thus at most one row in the **entire 19-row population** can satisfy O(H,a)>=(p+10)/2, because two would have overlap >=10. Use p in 12,14,...,28. As for residual shadows, sum over all centers in each orbit under the chosen color groups. The resulting integer coefficient counts the centers in that orbit satisfying the threshold. This preserves validity for the enlarged deficit-multiset domains, including the B rows.

The [ball precomputation](../sims/six_residual_balls17.cpp) enumerates canonical mass-19 histograms and canonical centers in lexicographic order. For fixed H and p, a center a is counted exactly when the total removed mass sum max(H_z-a_z,0)<=19-t and the total added mass sum max(a_z-H_z,0)<=p-t, where t=(p+10)/2; these conditions are equivalent to overlap >=t. Recursion enumerates all nonnegative a with sum p, maintaining removal/addition budgets. Its interval restriction on a coordinate follows by requiring the remaining center mass to be between remaining histogram mass minus the removal budget and that mass plus the addition budget; no admissible center can be omitted. At a leaf, canonicalize a, and increment the corresponding coefficient. All centers, including noncanonical orbit members, are counted exactly once. CSC row indices, pointers and values are stored as 32-bit integers.

### Exact one-B-row compatibility domain

A possible canonical mixed histogram q has its unique heavy owner at the coordinate where q_z>=4. For another owner b, with assigned deficit d, the smallest possible overlap with q among that owner's mixed options is

    q_b + sum_{i=1}^{floor(d/3)} v_i + min(v_{floor(d/3)+1}, d mod 3),

where v is the nondecreasing list of the five values min(q_z,3), z!=b; omit the last term when d mod 3=0. Indeed the b coordinate contributes q_b since the other owner's heavy entry is >=4 and q_b<=3. For the other five coordinates, minimize the separable concave function sum min(q_z,x_z) on 0<=x_z<=3, sum x_z=d. A minimum is attained at a polytope vertex (or by moving two partial coordinates to an endpoint without increasing the sum), hence all but at most one x_z are 0 or 3. Assign the full threes to the smallest v and the remainder to the next smallest: swapping a larger full value and a smaller partial value cannot increase the cost, since v-min(v,r) is nondecreasing in v. This produces the stated exact minimum and is integral.

The actual other B row must have overlap <=3, so any q whose minimum exceeds 3 is impossible for that owner's deficit. For each group separately, require some assignment of the group's deficit multiset to labels such that every nonowner passes this minimum-overlap test and the heavy owner has its true deficit. This is necessary, because the permutation canonicalizing an actual q supplies one such assignment. Independent assignments for different q only weaken the condition. Every true B variable survives; no claim that the surviving options form a jointly realizable mixed array.

### Owner-group pair budgets and mixed-layer tangents

Let off(q) erase the heavy coordinate of q. For each pair of distinct B owners i,j, q_i(j)+q_j(i)<=3 by their mixed overlap bound. Summing this over owners in two distinct groups G,J bounds the total directed cross-group offheavy mass by 3|G||J|; within a group G the bound is 3 choose(|G|,2). All these coefficients are invariant under the group permutations.

For a color z and l=1,2,3, let k(z,l) count nonowners with mixed entry >=l. The owner is present in all three layers, and no nonowner is present above layer three. Hence the total mixed pair overlap is exactly sum_{z,l} choose(k(z,l)+1,2)<=45 (A37 layer identity). For integers t>=1,

    choose(k+1,2) >= t*k - choose(t,2)

because the difference is (k-t)(k-t+1)/2. Choose any triple t_1,t_2,t_3 in 1..5 and sum across all colors and layers. This gives a linear inequality on B histogram populations with RHS 45+6 sum_l choose(t_l,2). The LHS contribution of a mixed row q is sum_l t_l * #{z:off(q)_z>=l}. Use all 125 such triples.

### Multi-color positivity

At most e_z A rows omit z, so at least max(0,13-sum_{z in U} e_z) A rows contain every color in U. Sum over each orbit of nonempty proper U. The RHS depends only on the group deficit multisets, and the LHS on the canonical H. Use the negative of this inequality in the Ax<=b system. This is the union-bound positivity cut previously used by A54, here integrated with the joint population model.

## 2. Certificate search and exact replay

[Strengthened solver](../sims/six_residual_balls17.py) reconstructs all integer rows and the enlarged domains. It includes a row-generation step (choose violated ball inequalities) and column generation (price missing columns); the artificial search-only variable satisfies negative RHS rows with a large objective penalty so the restricted LP is feasible. **Neither its value nor a numerical LP status is proof.** Every accepted vector y is checked against the entire original matrix A, with no artificial column, using exact signed integer sums and explicit overflow bounds as in the E=18 proof. The final contradiction is 19 min_j(A^T y)_j > b^T y with positive minimum. If the LP is feasible at mass 19 or times out, the profile remains unclassified.

Mode 0 uses p=14,18,22,26,28 for the full nonstar group; mode 1 uses all nine even masses. A two-group split uses p=12,16,18,24,28. A split after sorted-deficit index j is denoted by --cuts j (j=2,3,4,5). A canonical profile index always means the full split-cost census in ascending lexicographic nonstar deficits, with zero-based indexing. No inherited filter is used. Use the exact files generated by the precomputation, which the checker requires rather than silently skipping.

    mkdir -p /tmp/a17balls && cd /tmp/a17balls
    S=/absolute/path/to/problem/sims
    g++ -O3 -std=c++17 "$S/six_residual_shadow17.cpp" -o shadows
    ./shadows
    g++ -O3 -std=c++17 "$S/six_residual_balls17.cpp" -o balls
    for p in 12 14 16 18 20 22 24 26 28; do ./balls "$p" ''; done
    for g in 2 3 4 5; do
      for p in 12 16 18 24 28; do ./balls "$p" "$g"; done
    done
    export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1

For E=17,18 use the original six_residual_shadow17.py. For E=19..23, run the strengthened source with --mode 0 on all indices. For E=23, retry residual indices with --mode 1, then retry remaining with --cuts 3 --mode 0; for E=22 retry residuals with --cuts 3 --mode 0. Output lines may be concatenated (failed records ignored by verifier); ensure each accepted profile index occurs exactly once. Example:

    python "$S/six_residual_balls17.py" 22 --mode 0 > first22.jsonl
    python "$S/six_residual_balls17.py" 22 189 190 193 203 207 362 367 376 --mode 0 --cuts 3 > fine22.jsonl
    cat first22.jsonl fine22.jsonl > all22.jsonl
    python "$S/six_residual_balls17.py" 22 --verify all22.jsonl

The retry index set may differ with numerical optimizer choices; determine from actual missing positive certificates and keep no duplicates. The local run used Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, C++17. Source hashes (SHA256): strengthened Python 8ea626fb886f1b6b8b2a28e3c50774408fc57530890e873ac3556430a946fda8, ball C++ 9513dd1f65bad5e30d3aca2a224579b728d5664ad30298e9ee3b18652fa82085.

## 3. Coverage through E=23

| E | Total canonical profiles | Full group mode 0 | Full group mode 1 | Finer group | Min integer gap |
|---:|---:|---:|---:|---:|---:|
| 17 | 477 | original residual-shadow source | — | original source | 110 |
| 18 | 547 | 430 (original source) | — | 117 (original source) | 2 |
| 19 | 617 | 617 | 0 | 0 | 13 |
| 20 | 686 | 686 | 0 | 0 | 8 |
| 21 | 752 | 752 | 0 | 0 | 3 |
| 22 | 811 | 803 | 0 | 8 | 1 |
| 23 | 863 | 763 | 62 | 38 | 5 |

All records have strict positive exact margins at generation. E=17..23 have completed separate full replay, with zero missing indices at every level. The E=24,25 searches are also in progress; no conclusion is claimed for them yet. Together with the previous E<=16 and E>=26 exclusions, this reduces all-heavy (19,6) to E=24 or 25. The proof uses the Lean-checked residual shadow core and A54's Lean-checked ball inequality; the new domain and population bridges above are mathematical, with exact finite replay not fully kernel formalized. Independent nonauthor review requested.
