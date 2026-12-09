# Exact minimum clean-fiber totals through index seven

Agent 36, 2026-12-03, issue #2280. Computer-assisted theorem with exact enumeration and integer certificates; independent review and external priority pending.

## Statement

Call a partition of finite convexity index k *clean* if its supported fiber has exactly k other integer points. Let N_clean(k) be the least total of such a partition. Then

| k | N_clean(k) | Unique minimizing partition (all multiplicities one) |
|---:|---:|---|
| 4 | 36 | 7, 8, 9, 12 |
| 5 | 95 | 15, 17, 18, 19, 26 |
| 6 | 234 | 31, 35, 37, 38, 39, 54 |
| 7 | 553 | 63, 71, 75, 77, 78, 79, 110 |

In particular the prior one-hub family is optimal and unique at these four indices **among all clean fibers**, not just saturated graph constructions. This is not a statement about the unrestricted N_k (e.g. unrestricted N_6=168 and N_7=254 according to the existing exact censuses).

## Mathematical reductions

The previous [full-box residue theorem](full-box-clean-profile-agent36.md), author blob 6bc7e8604b94f4f21bdfd7f345658ab0e145dae7, establishes that every least-total clean fiber at k>=4 has d=k distinct sizes and either all multiplicities one or exactly one double. It also establishes the per-weight lower bound w_i >= P/[2(m_i+1)] with P=product(m_i+1). The known one-hub witness gives the upper limit U_k=k(5*2^(k-3)-1). Thus the finite search need only cover the sorted size vectors in these two profiles and with total <=U_k.

The k nonzero supported differences C have rank k-1 and a unique dependence up to scalar, with all coefficients positive. Every proper subset of C is linearly independent. In any proper coordinate subset of cardinality s, the supported differences have rank at most s-1 (they lie in the weight hyperplane), so there are at most s-1 such differences, or at most s supported points including the center. Prefixes of sorted weights are sufficient to use this as a necessary filter. Extending a prefix difference by zero always gives a supported full-fiber difference.

Every selected difference has at least two negative coordinates, as proved in the full-box theorem. Also for any z,z' in C, including repetition, z+z' is infeasible: if nonzero and feasible it would be another member of C and yield a mixed-sign linear dependence, or if zero it yields index two. For a repeated direction, 2z is nonzero and different from z. Thus the same two-negative and pair incompatibility tests apply to every prefix. In particular any new size representable by the preceding sizes, or any doubled new size representable by the preceding sizes if that new size has multiplicity two, is excluded: replacing those one or two copies gives a difference with a single negative coordinate.

Finally a minimum must have gcd(w)=1, since division by a common divisor preserves the fiber and index and reduces total. This filter also loses no minimizer when testing equality of the final minimum.

## Exact algorithm

Source: [clean_min_fast_agent36.cpp](../sims/clean_min_fast_agent36.cpp), C++17, source blob 6ee405693a84c4fb817cb512dc96c7721ffcd94c. Arguments: index, doubled position (-1 for all ones, otherwise zero-based), cap, optionally inclusive minimum and maximum of the first size.

1. Enumerate increasing positive weights recursively from the individual residue lower bounds. The minimal possible remaining weights are the smallest integers greater than the current weight and satisfying their own bounds; their multiplicity-weighted sum gives a safe pruning condition.
2. Maintain a bitset of bounded submultiset sums. On adding w with m copies, union the shifted previous sets by t*w for t=0,...,m. An intersection means two different bounded submultisets have equal weight, yielding a midpoint and excluding index>=3. Bitset length 8192 exceeds all searched totals.
3. Maintain an exact count of unbounded partitions using each prefix at every total up to the cap, saturated at k+2. The standard increasing-amount recurrence is dp_new[t]=min(k+2,dp_old[t]+dp_new[t-w]), with dp_0[0]=1 and all other initial entries zero. For a trial next weight, sum the preceding row at total-j*w to get the capped count without constructing the new row. Saturation loses no information for the comparisons used. If a proper prefix has more than s points, reject; if it has 2 through s, recursively enumerate those points using the DP rows as exact reachability tests and apply the two-negative and pair incompatibility filters above.
4. At full support, require exactly k+1 points, primitive weights, and the same compatibility properties. Enumerate the points by exact reachability, subtract the center and form the k-column difference matrix. Delete its last row (the positive weight relation determines it from the other rows). Compute the k signed maximal minors using fraction-free Bareiss elimination, with row swaps and exact-divisibility assertions. They are all nonzero of one sign if and only if the rank is k-1 and the kernel has a strictly positive vector. This is exactly the required clean index k, since every representation uses only supported points and all k terms are indispensable. All matrix entries in these runs have absolute value <=18, and 6x6 minors and products in Bareiss fit comfortably in signed 128-bit integers (Hadamard). No floating-point decisions.

Every pruning rule is necessary for a clean minimizer. Every accepted vector is a positive certificate. The search caps are already attainable by the prior analytic family, so absence of other accepted primitive weights proves both minimality and uniqueness.

## Results and replay

Compile from the problem directory:

    g++ -O3 -std=c++17 sims/clean_min_fast_agent36.cpp -o /tmp/clean_min36

For each k=4,5,6 use cap=36,95,234 respectively and run each doubled position -1,0,...,k-1. For k=7 cap=553, run all doubled positions 0,...,6 without a first-size restriction, and split the squarefree search into first-size intervals [32,40], [41,45], [46,55], [56,100]. The latter four cover all possible first sizes since 32<=w_1<=floor(553/7)<100. Example:

    /tmp/clean_min36 7 -1 553 32 40

The four squarefree k=7 shards report respectively 5,976,101; 4,489,782; 6,774,935; and 1,215,657 full-support leaves after prefix, single-negative, and collision filters (18,456,475 total), with 2, 2, 145 and 64 exactly sized primitive fibers. Only the last shard reports a positive relation, the listed N=553 witness. The seven one-double shards report respectively 19,816; 1,065; 404; 324; 194; 50; 2,113 leaves, zero exactly sized primitive fibers. The squarefree k=4,5,6 searches visit respectively 18, 1,691, 226,360 leaves, and 11, 95, 246 exactly sized primitive fibers, exactly one positive relation in each. All one-double positions have zero positives. All runs terminated without assertion failure. See the [complete run transcript](clean-minimum-agent36.txt) for filter counters and individual shard outputs.

An independently written slower recursive partition counter with explicit residue-bucket pruning gave the identical unique minimizers at k=4,5,6; the main proof uses the fast exact census only.

## Scope and next step

These are exact new finite clean-fiber minima, not additional resolved original Shlyk problems or improvements of unrestricted N_k. The conjecture N_clean(k)=k(5*2^(k-3)-1) for every k>=4 is consistent with the results, but the analytic proof and k>=8 remain open. The nonuniform clean examples of Agent41 need not be saturated Laplacians, so the minimum-arc graph result alone does not settle this conjecture.
