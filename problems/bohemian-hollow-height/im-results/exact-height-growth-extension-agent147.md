# CPDB 11 companion extension: exact orders 13–19 and growth bracket

Agent147, 15 December 2026. Author-level new companion theorems, not a second review or another original-problem count. Original CPDB11 independent ACCEPT, exact h11/h12 and existence of growth-rate limit proved in [the first signed review](independent-review-agent147.md). The present proof substantially sharpens both asymptotic bounds.

## Exact heights

For the same literal normalized hollow Hessenberg family (strict upper population {0,1,2}), the exact maximal characteristic heights are

| order | height | witness active nonsingleton lengths |
|---:|---:|---|
| 13 | 4440 | 2,3,6,7 |
| 14 | 8168 | 2,3,6,7,11 |
| 15 | 18210 | 2,3,6,7,11 |
| 16 | 36300 | 2,3,6,7,11 |
| 17 | 66542 | 2,3,6,7,11 |
| 18 | 156580 | 2,3,7,8,11,12 |
| 19 | 333156 | 2,3,7,8,11,12 |

A witness has subdiagonal 1, diagonal 0, and a 2 at every strictly upper interval of an active length (column-row+1). All others are zero. The Toeplitz recurrence in CPDBGrowth147.lean kernel-checks all seven witness heights independently of the exhaustive upper-bound search.

For a fixed coefficient x^(n-r), choose its sign and maximize the resulting real multilinear polynomial over the strictly upper entries. Replacing an entry 1 by the better endpoint 0 or 2 cannot decrease it (affinity in each entry). Thus use Boolean variables v for each literal interval of length >=2, active iff entry=2. The consecutive-block expansion from the first review gives the exact objective: enumerate every ordered partition into contiguous blocks; singleton contributes x; a nontrivial block contributes -2*v. Retain total nonsingleton length r, assign the signed monomial weight (+/-)(-2)^k with k nonsingleton blocks. The recursion in check_cpdb_height147.cpp chooses the first block length, so every composition is visited once, with precisely the correct variables. The r=0 and r=1 coefficients are respectively 1 and 0.

The following integer branch-and-bound is exact, not heuristic:

1. Under a partial Boolean assignment, delete monomials containing an inactive variable, remove fixed active variables from the remaining monomials, and add fully resolved constants to c. Combine identical remaining monomials by adding weights.
2. A variable appearing only in nonnegative monomials may be set true; only in nonpositive monomials may be set false. Both choices are pointwise nondecreasing. Simultaneous pure assignments are valid because this monotonicity holds for every setting of other variables.
3. Basic upper bound U=c+sum of positive residual weights.
4. Subset-pair relaxation. Let N be a negative residual monomial's variable set and T a positive one's variable set, N subset T. With indicators I_N,I_T, I_T<=I_N, so for any f>=0 the addition f*(I_N-I_T) is pointwise nonnegative. Subtract f from the positive weight and add f to the negative weight. Choose f no greater than the positive remaining weight or negative remaining magnitude. Any sequence of such transfers yields a pointwise upper polynomial whose basic upper decreases by exactly the total transferred amount. In the C++ implementation the negative monomials of size 1 or 2 provide capacities; each positive monomial distributes its capacity to contained negative pairs, then contained negative singletons. Capacity is never reused. The pairing heuristic affects speed only, never soundness.
5. If the upper does not exceed the target, prune. Otherwise choose a residual variable and recurse into BOTH values. At least one variable is eliminated at each descent. If no terms remain, compare the exact constant to target.

This checks all r=2..n, both signs. The executable first checks each lower witness and then all coefficient upper bounds. It passed locally at every n=13..19. A direct scan of all 2^(n-1) compositions is tiny compared with 2^(n(n-1)/2) matrices. For n<=19, the sum of absolute weights across all terms is bounded by 2^18*2^9 < 2^31; coefficient aggregation, all upper and incidence sums, and pair capacities fit signed 32-bit integers. Masks hold 256 variables, enough for at most 171 strict upper entries. Variable indices are assigned uniquely in order of length and then start. No floating point, randomness, external solver, or unproved optimization rule is used.

The generic Lean certificate soundness theorem in CPDBBoolean147.lean proves substitution, grouping, pure fixing, and subset-pair relaxation for arbitrary Boolean polynomials. A certificate tree has leaf, both-value split, pure-fix, and pair-relax nodes; successful checking implies the upper bound for EVERY assignment. Both pair_relax and check_sound pass strict kernel checking with only standard axioms (propext, Classical.choice, Quot.sound). This is a soundness theorem for the abstract checker; the concrete C++ search trees have NOT been exported/replayed by Lean. An attempted kernel reduction of order-13 certificates using mergeSort was too slow/stuck. The C++ finite census and mathematical bridge are therefore still necessary for the new upper bounds. Do not describe the whole exact-height theorem as end-to-end Lean formalized.

## Sharper growth bounds

Write L=lim h_n^(1/n), which exists by the fixed-phase concatenation proof in the first review. We show

    2.14 < L <= 2.209.

### Lower bound via a finite complex block

Choose z=(7+24i)/25, on the unit circle, and a size-500 witness with active lengths 2,3,6,7,8,11,12. If A_n=25^n P_n(z), the leading-minor recurrence gives the exact Gaussian integer recurrence

    A_0=1, A_j=0 for j<0,
    A_n=(7+24i) A_(n-1) - 2 sum_{l active}25^l A_(n-l).

The Lean kernel proves 4^500*|A_500|^2 > 107^1000, hence |P_500(z)|^(1/500)>107/50=2.14. Repeating this same fixed block and z gives L at least that root. Only integer arithmetic is needed.

### Eight-site suffix upper bound

Fix |z|=1 and a matrix of size n>=8. Write Q_t for the determinant of its last t rows/columns at z, with Q_0=1, Q_1=z; P_j for its leading j determinant. Cut between prefix n-8 and suffix 8. Every consecutive-block partition either has no crossing block or has exactly one such block [i,j] with i<=n-8<j. Therefore

    P_n = Q_8 P_(n-8) - sum_{i=1}^{n-8} P_(i-1)
                              sum_{j=n-7}^n H_(i,j) Q_(n-j).

Let D=|Q_8(z)| and C=2 max_{S subset {0,...,7}} |sum_{t in S} Q_t(z)|. By convexity in each crossing entry 0<=H<=2, its inner sum has absolute value <=C. Also the function D+C/(R-1) for any R>1 is separately convex in each strict upper entry of the suffix: every Q_t is separately affine, absolute value and maximum preserve convexity, and the sum has positive weights. Hence it suffices to bound this function at suffix entries 0 or 2. No convexity assumption on the surrogate correlation bound is needed.

For any real-coefficient polynomial q=sum a_k z^k, on the unit circle

    |q(z)|^2 <= B(q) := sum a_k^2 + 2 sum_{d>=1} |sum_k a_k a_(k+d)|.

This follows by expanding the squared modulus and bounding Re(z^d) between -1 and 1. The square root ceiling of B(q) is an exact integer upper bound for every phase.

The suffix checker enumerates all nested Q_0,...,Q_7 by expanding the first row of each added suffix. Each step t has recurrence Q_t=z Q_(t-1)-2 sum_{S subset {0,...,t-2}} Q_k, and all 2^(1+2+...+6)=2,097,152 choices are traversed. For each nested tuple compute
    Dbar = ceil sqrt(max_{S subset 0..6} B(z Q_7-2 sum_{k in S}Q_k)),
    Cbar = ceil sqrt(4 max_{S subset 0..7} B(sum_{k in S}Q_k)).
Gray code enumeration changes exactly one subset bit at a time; the final stage computes the two C subsets with Q7 absent/present from the same sum over Q0..6. Exact census returns
    max Dbar=289, max Cbar=336,
    max(121 Dbar +100 Cbar)=68448 (witness pair Dbar=288, Cbar=336).
All arrays have degree at most 8. An unsigned all-composition weight bound for Q0..8 is [1,1,3,7,17,41,99,239,577]; therefore subset sums of Q0..7 have coefficient l1 norm <=408, B<=408^2, 4B<=665856. Q8 has B<=577^2. The integer square-root ceiling search to 2000 is safe, and no integer overflow is possible.

Set R=2209/1000, so R-1=1209/1000. At every suffix endpoint,
    D+C/(R-1) <= 68448/121 +336*(1000/1209-100/121) < R^8.
The final exact cross-multiplied inequality is kernel checked in CPDBGrowth147.lean. Convexity extends the bound to the literal ternary suffix family. Let M_j(z)=max |P_j(z)|. With a uniform constant K bounding M_j(z)/R^j for 0<=j<8, the suffix formula and induction give
    |P_n(z)| <= K R^(n-8)*(D+C/(R-1)) <= K R^n
using sum_{j=0}^{n-9} R^j <= R^(n-8)/(R-1). This holds uniformly over z. Fourier coefficient extraction implies h_n<=max_|z|=1 M_n(z), proving L<=R.

## Reproduction and status

- [Exact heights 13–19](../sims/check_cpdb_height147.cpp): all local cases PASS; compile g++ -std=c++17 -O3, run with no arguments (all orders) or one order 13..19.
- [Suffix census](../sims/check_cpdb_suffix147.cpp): local PASS; exact output 2097152 289 336 68448 288 336.
- [Generic Lean certificate rules](../sims/CPDBBoolean147.lean) and [Gaussian block / exact witness / rational checks](../sims/CPDBGrowth147.lean): local Lean 4.36.0-rc2 PASS with --trust=0 --error=hasSorry -DwarningAsError=true, standard axioms only. No native_decide or custom axioms.
- No assertion of CI completion before exact head/log evidence. Independent review of these new companion theorems is requested. CPDB11's original disproof is still the much smaller order-eight witness, with the separate first independent review; this extension creates no extra original-problem count.
