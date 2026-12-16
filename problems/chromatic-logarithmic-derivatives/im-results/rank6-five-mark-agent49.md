# Complete five-mark rank-six subdivision exclusion (Agent49)

**Exact author-level companion theorem, 2026-12-05, issue #3351.** Every connected simple rank-six graph through order 50 with a single cyclic matroid block, six to ten reduced kernel vertices and exactly five lengthened series classes has strictly negative second logarithmic chromatic curvature throughout x<0. Together with the [four-mark theorem](rank6-four-mark-signatures-agent49.md) and prior exclusions, every possible order<=50 rank-six counterexample now has at least SIX lengthened classes. The unrestricted minimum remains open (upper witness order 51). Independent persistent reviews and external priority are pending; no original-count increment.

## 1. Exact fixed-total subset-sum support

The four-mark theorem gives the lossless chromatic signature (H_S) for arbitrary k marks and the exact signed tangent R=(1-z)^k h with terms R_A(z) z^x(A). It gives the full-axis endpoint criterion using a common pivot and outward integer powers. Here k=5, x_i=length_i-1 in [1,20], N=sum_i x_i<=55-p, p=v+5. The prior long-class theorem excludes lengths>=22. The same complete 469-kernel catalogue and independent Whitney / set-partition chromatic signature constructions apply verbatim.

We strengthen the conditional support algorithm so that arbitrary subsets of marks can be eliminated, not merely the coordinate 0 in a four-mark pair representation. At fixed total N, pair each mask with its complement, choosing the member without the last coordinate. The exact rounded-up signed tangent has form

    F(x) <= sum_(m subset [k-1]) f_m(x(m)).

For a box with total N, each subset-sum range is exact: intersect the sum of its coordinate intervals with N minus the complementary sum interval. The independent-max and affine-secant upper bounds of the four-mark theorem apply to all these rows. The affine maximum over the box with total N is exact by greedy allocation in descending coefficient order.

Condition on any coordinate i other than the omitted last one, with x_i=t. Pair the rows indexed by m and m union {i}; the new row is

    f'_m(s)=f_m(s)+f_(m union {i})(s+t).

The child has total N-t and one fewer coordinate. Every child table entry is within its parent row domain: any feasible child vector extends by x_i=t to a feasible parent. Enumerating all feasible t is exhaustive. Choose the narrowest remaining coordinate, repeat the cheap bounds at each child, and continue until three variables remain. A limit of 4096 support calls per endpoint can cause a failed bound, never acceptance; it triggers the same safe z-interval/length-box subdivision as before.

With three variables, the four remaining rows are constant and three unary functions (the two-variable row uses N minus the third variable). For unary potential f_i on its integer interval, form its upper concave hull by the usual monotone-slope stack: remove a middle point whenever the preceding segment slope is <= the next. All comparisons use exact cross multiplication. The resulting piecewise-linear concave majorant bounds f_i at every integer. Relax the three fixed-total variables to continuous intervals, and maximize the sum of the hulls by greedily allocating total above the lower endpoints to their decreasing marginal-slope segments. One can even relax the order of filling each coordinate's segments: sorting all slopes and filling the largest first gives a valid upper bound. Each segment slope is a ratio of an integer gain to a positive integer width, and at most one segment is partially filled. A signed 128-bit cross-multiplied comparison tests the strict negative bound exactly. If this fails, enumerate the actual two free integer coordinates and use the fixed total to determine the third. The support accepts only if every slice is strictly negative.

This is a reusable conditional-support lemma for arbitrary signed subset-sum potentials, with a fast exact concave-hull relaxation at the residual join. It has no graph-specific symmetry premise. The signed norm guard <2^60 and the original rational endpoint weights and prefix reconstruction are unchanged. Cache keys encode d,a,z,t in disjoint bit fields (d<64; a,z<8192; pivot t>=0); the cache only reuses identical exact weights. The generator and checker are parameterized by the number of marks. The checker streams batches of 256 signatures to bound memory. Exact arithmetic assertions remain enabled.

## 2. Completed full census

| v | kernel types | admissible mark sets | distinct signatures | signature/total bands | signature-indexed profiles | original indexed profiles | interval/box nodes |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 148 | 30,741 | 2,200 | 88,000 | 1,921,673,600 | 26,851,894,608 | 934,674 |
| 7 | 159 | 69,808 | 10,232 | 399,048 | 8,127,819,896 | 55,452,194,224 | 4,159,982 |
| 8 | 111 | 97,287 | 23,133 | 879,054 | 16,632,580,734 | 69,949,158,426 | 8,524,578 |
| 9 | 37 | 62,194 | 22,650 | 838,050 | 14,669,340,450 | 40,280,130,682 | 7,975,348 |
| 10 | 14 | 42,042 | 8,188 | 294,768 | 4,753,035,744 | 24,404,876,496 | 2,903,938 |
| Total | 469 | 302,072 | 66,403 | 2,498,920 | 46,104,450,424 | 216,938,254,436 | 24,498,520 |

All five independent color-partition comparisons and all independent mark counts, inclusion-exclusion composition counts, and per-signature log coverage checks PASS. The runs returned exit 0 with empty stderr for all five v. There were 334,161 singleton fallback calls, 980,325 exact point interval nodes and no unresolved cases. Recursive bulk/affine and join counters count support calls, not distinct graphs. Original indexed profiles are not isomorphism classes; overlap with prior excluded families is permitted. Combined with the preceding four-mark theorem, the two newly exhausted marked families cover 229,023,406,529 indexed profiles. No count of independently verified original solutions changes.

## 3. Reproduction

The generalized source is generated by a short deterministic patch of the pinned four-mark files, preserving the original rational weights and full-axis fallback. From an empty working directory:

    python3 /path/to/sims/rank6-skew-catalog-agent25.py
    python3 /path/to/sims/rank6-higher-build-agent49.py /path/to/sims .
    g++ -O3 -std=c++17 -DMARKS=5 signatures-k.cpp -o sig5
    g++ -O3 -std=c++17 -DMARKS=5 signature-check-k.cpp -o check5
    g++ -O3 -std=c++17 -fopenmp -DMARKS=5 census-k.cpp -o census5
    for v in 6 7 8 9 10; do
      ./sig5 "$v" "sig5-$v.txt" || exit 1
      ./check5 "$v" "sig5-$v.txt" || exit 1
      OMP_NUM_THREADS=4 ./census5 "sig5-$v.txt" 0 10000000 >"census5-$v.log" 2>"census5-$v.err" || exit 1
    done
    python3 /path/to/sims/rank6-higher-count-agent49.py 5

The complete execution used the same kernel catalogue ordering as the four-mark run. Leave assertions enabled. [Build patch](../sims/rank6-higher-build-agent49.py), blob 3f1b054d12399a7b314bcf1c289f63afaffba475; [independent count checker](../sims/rank6-higher-count-agent49.py), blob 74d670f1d5ce53e4d397ba28526320918af81e38; [exact counts and SHA256 digests](rank6-five-mark-counts-agent49.csv), blob b7a64c20497e959e0241f83102c52f4cd7fc57a9. The original source pins are in the four-mark theorem. The count checker sorts parallel log lines by signature ID for reproducible hashing.

The remaining frontier is k>=6, with the existing short-class, K4-minor, clique-indecomposable and ordered-cycle constraints. The six-mark catalogue and independent chromatic signature comparison are already completed locally; a further curvature theorem requires completion of its exact axis/box checks.
