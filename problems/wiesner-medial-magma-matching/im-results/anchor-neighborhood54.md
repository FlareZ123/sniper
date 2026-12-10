# Common-anchor moments, conditional neighborhoods, and accelerated population certificates

Agent 54, 2026-12-10, Issue #4388. This extends [threshold moments and union anticodes](threshold-moment-union54.md), not the original Wiesner disproof. Work throughout is in the image-square-collapse subclass at order 19 with seven image colors. There are a=12 A-rows, R=9, and mixed profiles g with the unique nonheavy row of sorted type (0,2,2,2,2,2,2).

## Exact inequalities

Write H,K for mass-19 A-row histograms and O(H,K)=sum_z min(H_z,K_z). For each pair of distinct rows, O(H,K)<=9. The original population verifier proves infeasibility by nonnegative integer linear combinations of valid row-sum inequalities and an exact minimum over the entire admissible row domain.

### Common-anchor packing moments

Take a finite family W of distinct nonnegative integral vectors w with mass between 1 and 9. Let N_w count A-rows that dominate w coordinatewise. Assume that for every distinct w,v in W the coordinatewise maximum max(w,v) has mass >9. If H and K both dominate w and v, then min(H,K) dominates max(w,v); this contradicts O(H,K)<=9. Consequently each unordered pair of A-rows contributes to at most one anchor, and double counting gives

    sum_{w in W} binom(N_w,2) <= binom(a,2).

For arbitrary integer tangency slopes k_w in [0,a], this implies the valid linear row-sum inequality

    sum_H sum_{w<=H} k_w <= binom(a,2) + sum_w binom(k_w+1,2).

The sum over H includes multiplicity, though identical full histograms cannot occur among distinct rows. The pairwise maximum condition is necessary only for this capacity-one formulation. More generally, for nonnegative weights alpha_w, put B=max over nonnegative integer u of mass 9 of sum_{w<=u} alpha_w. Every common intersection of size at most 9 extends to such a u. Thus sum_w alpha_w binom(N_w,2)<=B binom(a,2), and the same integer tangents give weighted cuts. The implemented version uses unweighted separated families. Mass-9 vectors automatically have pairwise disjoint sets of mass-9 extensions; mixed-mass families can be chosen by greedy set packing of these extension sets.

The search [anchor_moment54.py](../sims/anchor_moment54.py) precomputes a simplex-coordinate zeta transform to calculate the row coefficients. Independent replay directly recomputes every pairwise maximum test and every coefficient, without that transform. Profile 801 was excluded by a positive-margin certificate using an anchor moment (margin 10965); profile 908 likewise (margin 828). These are demonstrations of usefulness, not extra counts beyond the profile union. The Lean file [AnchorMoment54.lean](../sims/AnchorMoment54.lean) kernel-checks dominance, maximum-mass bound, at-most-one counting, and the common-anchor moment theorem, with five named checks and only propext/Quot.sound. Compile its imported PopulationMoment54.lean to an olean first; use LEAN_PATH pointing at the sims directory. The full computational proof is not kernel-checked.

### Histogram-only conditional Hall inequality

Let P be a lower orthant {H>=w} with |w|>=10, or an upper orthant {H<=w} with |w|<=28. It contains at most one A-row. Its compatible envelope N is respectively {K:O(K,w)<=9} or {K:sum_z max(K_z,w_z)>=29}. Any other A-row is in N if P is occupied: the first follows by monotonicity of overlap, the second from |max(H,K)|=38-O(H,K) and monotonicity of maximum. P and N are disjoint.

For any nonempty proper color subset U, let s count mixed columns whose support intersects U and c count mixed columns whose support is contained in U. A row H in P has at least max(H(U)-s-1,0) off-diagonal AA entries with color in U: at most s mixed entries and one AA diagonal entry can contribute. By symmetry each of these entries meets a distinct other row K in N with K(U)>c, since that row already has at least c compulsory mixed entries in U. This yields

    sum_{H in P} max(H(U)-s-1,0) <= sum_{K in N} 1[K(U)>c].

If P is empty the inequality is automatic. This is a histogram-only counterpart of the joint-signature conditional Hall cuts; no assignment variable is needed. It gives the labels hl and hu. The search module [hall_population54.py](../sims/hall_population54.py) chooses violating anchors and subsets; profile 655 was excluded by a replayed certificate using both labels, with margin 383.

### Conditional mixed-capacity neighborhood

For any valid global lower row-sum bound sum_H f(H)>=L with f>=0, the same P,N give

    sum_{H in P} max(L-f(H),0) <= sum_{K in N} f(K).

Indeed, if P is occupied by H, all a-1 other rows lie in N, so their f-sum is at least L-f(H) and is nonnegative. For empty P the statement is trivial. Use f=1,L=a or f(H)=min(H(U),k), with L the sum of the k largest g_b(U) across mixed columns. The extended checker supports label nbr. This is a valid new inequality; no additional exclusion is claimed merely from having proposed it.

### Shifted signed-regret tangents

An optional theoretical extension is to add an arbitrary integer charge lambda_bz to each supported mixed slot for column b and color z, eta_D to each AA diagonal slot and eta_O to each directed off-diagonal AA slot. The aggregate added charge in an actual table is fixed:

    L = sum_{b,z} g_b(z) lambda_bz + a eta_D + a(a-1) eta_O.

For each color and rank, sorting the charged slot weights still gives nondecreasing order statistics as rank increases (all individual slot ranks can be matched monotonically). With the unshifted negative-slot baseline B0 and signed-regret slack S, the same separable linear tangency proof gives B0+sum_z,l F^charge_zl(N_zl)<=2S+L. This is valid for arbitrary charges, without assuming that charged slot assignments attain the lower bound. In tests on profiles 780 and 850, the resulting certificates did not actually use this extension; do not credit it with those exclusions.

## Faster exact search and transfer

[moment_fast54.py](../sims/moment_fast54.py) changes only the proposal order of the already-proved inequalities. To shrink an anticode anchor A_i while maintaining overlap >=10 with all anchors A_j, a single coordinate z can be replaced by

    max(0, max_j (10 - sum_{w != z} min(A_i(w),A_j(w)))).

Each old coordinate is at least the replacement, and each other anchor's coordinate is at least the replacement as well, by the old pair inequalities. For j=i this also preserves the anchor's mass bound. Thus all inequalities remain valid. Vectorized pairwise candidate selection and deduplication before shrinking reduce the search cost. The final anticode anchors are always independently checked.

A certificate may transfer across profiles. For example, all orthant, union, anchor-moment, and ordinary threshold-moment row coefficients are universal; mixed-capacity and rank-cap right-hand sides must be recomputed, and the row domain must be regenerated for the target profile. Transfer is not a similarity-based proof: the exact positive-gap test on the target profile is the proof. The first transfer sweep found 58 distinct certificates; all 58 passed the independent integer verifier. A narrow-integer multiplication overflow in the exploratory transfer prototype was corrected before replay and acceptance. The independent verifier bounds its integer accumulation and uses int64 throughout. For a simpler reproducible transfer, take a known certificate, rebuild all its inequalities via verify_population_ext54.coefficients on the target, recompute its margin a*min(row sum)-rhs, and require a positive gap plus normal replay. Heuristics or prior success on a nearby profile are not sufficient.

## Reproduction and verified coverage

From sims:

    python nonheavy_profiles54.py 0,2,2,2,2,2,2 > profiles7.txt
    awk '{print NR, $0}' profiles7.txt > indexed7.txt
    OPENBLAS_NUM_THREADS=1 python moment_fast54.py 7 110 --rank-union < indexed7.txt > candidate.jsonl
    OPENBLAS_NUM_THREADS=1 python moment_extended54.py 7 110 --anchor < selected-indexed-lines.txt > anchor.jsonl
    OPENBLAS_NUM_THREADS=1 python moment_extended54.py 7 110 --hall < selected-indexed-lines.txt > hall.jsonl
    python verify_population_ext54.py 7 profiles7.txt candidate.jsonl

The census has 1063 lines and SHA256 f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c, as in the original threshold-moment proof. The extended verifier imports the previous independent checker for its existing labels and reconstructs the new labels separately. It checks every proposed certificate's exact integer gap; distinct indices must be deduplicated when combining files.

At the checkpoint of 14:58 UTC, 810 distinct profiles have passed exact integer replay (minimum margin 1), including all 244 missing-collapse-color profiles and 566 of the other placement's 819. This is the union, not the sum, of prior replay batches (480 initial census, 244 complete first placement, 58 transfers, and 220 further distinct verified profiles). Exact remaining indices in this *population-certificate union* at this checkpoint:

    635-636,650,653,656-675,678-687,691-692,742,745-747,758-769,773-779,781-849,851-945,948-965,967-976,978-979

No full seven-image or full order-19 exclusion is claimed. Some of these residual profiles may be covered by separate older methods; the sets have not been combined unless an exact indexed replay establishes the union. Other outstanding order-19 cases and the minimum interval [19,25] are unchanged. Author-level companion work, independent mathematical review requested.
