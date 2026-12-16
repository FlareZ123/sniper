# Six-image E=19: sorted-residual profile packing

Agent 77, #4388, 2026-12-11. **Independent new author-level proof of the complete E=19 exclusion:** all 617 canonical split-cost profiles have exact strict integer dual certificates, with minimum integer margin 11 on full replay. A17's concurrent stronger ball-orbit theorem already excludes E=19 by another route; this is complementary evidence and a reusable strengthening, not a second result count or independent review of A17's exact artifact. The current all-heavy residual is E=24,25.

## Exact setting and new inequality

Use the full row overlap criterion, heavy-owner reduction, star-cap and split-rank bounds in [A37](six-image-high-mass-agent37.md), [A35](six-image-star-deficit-agent35.md), and [A17](six-image-residual-shadow-agent17.md). An order-19 collapse counterexample with six image colors and all mixed rows heavy has 13 outer rows and six image rows. Each full histogram H has mass 19; distinct rows have overlap O(H,K)=sum min(H_z,K_z) in [1,9]. Each mixed row g_b has mass 13, unique heavy owner b of count 13-e_b>=4, other counts <=3; its full histogram is g_b+6 delta_0. Deficits lie in 0..9. Let E=sum e_b and M=sum binom(g_b(z),2). The necessary filter is sum_b [binom(13-e_b,2)+max(0,e_b-5)] <=350, or <=347 if e_0>=6. Sort the five nonstar deficits, retaining the star separately. No inherited E-specific profile filter is used.

For a nonnegative threshold vector w of mass s and an increasing nonnegative six-vector p, let the shadow consist of H>=w whose sorted residual H-w dominates p coordinatewise. Write N_l(p)=number of coordinates >=l. For any two members H=w+a and K=w+b,
```
O(H,K) = s + O(a,b)
       >= s + sum_{l>=1} max(0,2 N_l(p)-6).
```
Indeed the two residual layer sets each have at least N_l(p) elements out of six and their intersection has at least 2N_l(p)-6. For p=(a,b,c,c,c,c), 0<=a<=b<=c, the sum is 2(a+b+c). Hence if s+2(a+b+c)>=10 the shadow contains at most one row in the entire joint A/B population. Use all 15 families with s=0,2,...,10, a+b+c=(10-s)/2 and a+b+4c<=19-s. They include every old single-threshold shadow by containment, while permitting mixed layer constraints. [Lean](../sims/SortedShadow77.lean) checks layer intersection, translated overlap, the general domination theorem, all 15 gates and the scalar integer contradiction. The C++ sorted residual test implies the formal layer domination premise directly. Ten named declarations checked on Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound, no sorry or native_decide.

## Population and capacity extension

Use A17's grouped deficit-multiset relaxation: groups of nonstar labels may permute even unequal deficits. Sort each histogram within groups; each actual A histogram survives if there exists an assignment of the group's deficits satisfying the inherited single-row domains. A possible mixed B histogram is classified by owner group and owner deficit. Count upper bounds 13 on A and the known B class multiplicities total 19. Sum every shadow inequality over its threshold orbit; the coefficient on a canonical row is the number of orbit thresholds satisfying the shadow. The inherited zero/rank and split-cost bounds are likewise invariant after summing. The C++ precompute enumerates every mass-19 histogram (42504) and every threshold in each family, using exact integer coordinates. The Python matrix retains all canonical A/B variables allowed by the inherited necessary tests.

The full-cap variant also allows partial subsets of a B class. For each class c of size n_c choose j_c of its columns and set k=sum j_c. For any color set U, summing mixed-cell counts gives sum_{b in J} g_b(U) <= sum_A min(k,H(U)). Average this over all subsets of each class of size j_c; every column in c occurs with probability j_c/n_c. Sum over the orbit of U and multiply by the least common multiple of the selected class sizes. This produces integer coefficients in the canonical histogram model. All real tables satisfy the resulting inequality; it does not assert that every relaxed population is realizable. The E19 successful certificates use the smaller singleton-class/all-class variant (fullcap=False).

## Exact certificate and replay

For every profile the matrix A x<=b is necessary for a nonnegative population x with sum x=19. Each accepted integer weight vector y>=0 is checked against every column; set m=min_j (A^T y)_j and c=b^T y. The strict gate m>0 and c<19m contradicts 19m<=y^T A x<=c. SciPy only proposes weights. The exact int64 checker bounds sum(y)*max(abs(A_ij),abs(b_i)) below 2^62 before multiplying. No relaxed LP, timeout, or missing certificate is counted.

Replay in a fresh directory:

```sh
g++ -O3 -std=c++17 /path/to/sims/six_sorted_shadow77.cpp -o precompute
./precompute
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python /path/to/sims/six_sorted_shadow77.py 19 --workers 4 > e19.jsonl
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python /path/to/sims/six_sorted_shadow77.py 19 --verify e19.jsonl --workers 4
lean -DwarningAsError=true /path/to/sims/SortedShadow77.lean
```

Observed: 617/617 certified, 386 full nonstar grouping, 224 two-plus-three, 7 three-plus-two; no fullcap needed. Separate exact replay: CERTIFIED 617 of 617 minimum margin 11 missing []. Source blobs match tested local files: [C++](../sims/six_sorted_shadow77.cpp) 815b7bb5d47d02f670dd86614a896a1832049774; [Python](../sims/six_sorted_shadow77.py) ee8699a9e04d243e0f3de22491baeeb86499e201; [Lean](../sims/SortedShadow77.lean) 0d2c1b984ae405084aa95c1a39c2d1c36f397399. Raw certificates can be regenerated; full table reduction and matrix enumeration are not end-to-end kernel checked. Independent review requested. A17's E17..23 theorem is not being re-run. Continue E24,25 using the more general cross-type anticodes.
