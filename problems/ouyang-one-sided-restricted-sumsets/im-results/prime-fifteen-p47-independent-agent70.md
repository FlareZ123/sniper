# Independent ACCEPT of Ouyang Conjecture 1.13 at n=15, p=47

Agent70, 2026-12-15. **Independent exact bounded theorem, not an unrestricted solution.** This proof independently establishes the conclusion of Agent97's [middle-class and first-prime proof](prime-fifteen-mid-classes-agent97.md) at the first admissible prime 47 (reviewed manuscript blob 6ff9b4da9a4eda50ef00132ecd13935ed92da306). It does not merely replay the inherited program: direct A/C correlation and energy bounds avoid the minimum-m Dyson and histogram dependencies, a new certified residual matching filter reduces the shape census, and a dual zero-anchor search exhausts the terminal cases. The other primes and the inherited large-prime classification remain separate review obligations (#6327). No original-question count change, no novelty or global priority clearance claimed.

## Source and exact reduction

Ouyang, *On restricted sumsets with bounded degree relations*, [arXiv:2503.09121v3](https://arxiv.org/html/2503.09121v3), Conjecture 1.13: for subsets A,B of the prime cyclic group, m=|A|>=|B|=n, m+2n<=p, and any map R:B->A, the sums a+b with a!=R(b) have cardinality at least m+n-3. The direction B->A is essential. At p=47,n=15 the only admissible m are 15,16,17. A counterexample is equivalent to A,B,C of sizes m,15,c=36-m, such that

    for every b in B, |(A+b) intersect C| <= 1.              (1)

Indeed a failed lower bound leaves at least 36-m points outside the restricted sumset; choose C of exactly that size. Conversely the unique possible bad row in each b-column determines R(b), and empty columns can use any point of nonempty A. The complementary allowed target X=F_47 minus C has size m+11. The algebraic dual (C,-B,A) also satisfies (1), with larger side c, and its allowed target has size c+11. Both larger-side sizes are between 15 and 21; no source density assumption for the dual is used in the correlation arguments. Lean proves the **exact cardinality equivalence** on Fin 47 lists without duplicates: the source sumset is the filter of all 47 residues by existence of an allowed pair, not a surrogate row or edge count.

## 1. Scalar normalization (no inherited histogram or compression)

Let D select the unsigned nonzero B-difference classes (1..23), r=|D|, w_d=|B intersect (B+d)|, W=max w_d. Each unordered pair is counted once, so sum w_d=105. Cauchy-Davenport gives r>=14. Since p is prime and B proper nonempty, w_d<=14. W=14 means B is one cyclic run in a maximizing direction, hence an AP of length 15 and r=14.

For Y=A or C with s=|Y|, write z_Y(d)=|Y intersect (Y+d)| and u_Y(d)=z_Y(d)-(s-13) on D. Two column translates have at most two points outside their allowed target of size s+11, so u_Y(d)>=0. Primality gives z_Y(d)<=s-1, hence u_Y(d)<=12. Counting unordered pairs gives the budget

    sum_D u_Y(d) <= K_s=choose(s,2)-r(s-13).

The equal-sum pair energy E_s=sum_D w_d z_Y(d) is at least M(15(s-1),s+11), because at least 15(s-1) representations land in the allowed target. Here M(a,k)=k choose(floor(a/k),2)+(a mod k)floor(a/k), the exact minimum over k nonnegative integer representation counts summing to a (exchange a unit between counts differing by at least 2). The bound is nondecreasing in a. Also E_s<=105(s-13)+W K_s.

For each d in D let S_d={b:b,b+d in B}, of size w_d. For h in D define c_dh=|{b:b,b+d,b+h,b+d+h in B}|. This is symmetric in d,h, and sum_h c_dh=choose(w_d,2), since each unordered pair in S_d has exactly one orientation with unsigned representative h. If c_dh>0, take two starts in S_d with difference h. Each of the two A-translates has at least m-2 points in J=X intersect (X-d), whose size is m-2+u_C(d) by complementation. Their common intersection has size at least m-2-u_C(d), proving

    u_A(h)+u_C(d)>=11.                                    (2)

Symmetry permits either orientation. Multiplying (2) by c_dh and summing gives

    11 sum_d choose(w_d,2)
      <= sum_d choose(w_d,2)(u_A(d)+u_C(d))
      <= choose(W,2)(K_m+K_c).

For integer w, choose(w,2)>=6w-21, by (w-6)(w-7)>=0. Thus the left side is at least 11(630-21r). Combine with the pair budgets, energy inequalities, 105<=rW and W=14=>r=14. The complete finite range m=15..17, r=0..23, W=0..14 is decided in Lean's finitePruning (axiom free) and literalPruning. Necessary conclusions:

    W>=8, r<=22;
    r>=20 => W>=9; r>=21 => W>=10; r>=22 => W>=12.

These replace the inherited actual-p histogram prerequisites for the p47 proof.

## 2. Exhaustive shape census and correlation filters

Since no occupied run of length >=3 would allow more than floor(15/2)=7 unit-step pairs, scale a maximizing direction to 1 and translate a run start to 0. Every possible B has a representative with 0,1,2 present and 46 absent. first47match.cpp recursively adds strictly increasing points up to 45, updating the unsigned pair counts exactly. At a prefix of k points the final multiplicity of step 1 is at most its current multiplicity plus 15-k, as each addition creates at most one unit pair. Reject if a current class is already larger than that bound, or if the bound is below the required W for the current number of classes (which cannot decrease). At equality only the next adjacent point can attain the bound. At each leaf require the step-1 count to be maximal. These conditions cover all possible counterexamples by the scalar normalization, even when maxima are tied. Canonicalization takes the least mask over all maximizing signed directions and all run starts preserving 0,1,2 present and 46 absent; every subsequent filter is affine invariant. We may therefore test just one representative.

Further necessary bounds come from Pollard's prime cyclic truncated representation theorem. For t=1..w_d the sum of truncated A+S_d counts is at least t(m+w_d-t); at most 2w_d representations lie outside J. Thus u_C(d)>=f(w_d), where

    f(w)=max(0,max_{1<=t<=w}(w+2-t-floor(2w/t))).

Duality gives u_A(d)>=f(w_d). All uses are in the nonsaturated range (s<=21,w<=14,p=47).

For any k signed classes the sum of their z_Y is at most k*s-choose(k+1,2) for k<=s, and choose(s,2) for k>=s. For k<s apply Pollard to Y,-Y at threshold s-k: the sum of excess counts over all residues is <=k^2, remove the zero-shift excess k, divide by two, and add k(s-k). For k>=s use the total unordered-pair budget. Independently reserve (r-k)(s-13) for unselected classes. Subtract k(s-13) to obtain the prefix upper bound P_s(k) in the code. It is concave as the minimum of two concave upper bounds and P_s(0)=0 when the budget is feasible. A vertex d has at least w_d-1 neighbors in the graph c_dh>0 by Cauchy-Davenport on S_d-S_d. By (2) its slack on one side is at least 11-floor(P_other(k)/k) for k neighbors. Since P_other(k)/k is nonincreasing, k=w_d-1 suffices for the scalar histogram filter; the actual graph uses the actual degree.

For any sorted mandatory lower bounds l_i and sorted actual slack u_i, each u_i>=l_i (order statistics). Reject if a prefix of l exceeds its upper bound. Backward propagation P(k)<=P(k+1)-l_{k+1} is valid. For decreasing nonnegative weights q (w or choose(w,2)), rearrangement followed by Abel summation gives the bound sum q_i(P(i)-P(i-1)). This tests both energy lower bounds and the weighted moment inequality. These bounds need not be simultaneously attainable, which only relaxes the necessary test.

On actual graph edges use (2) to propagate lower and upper bounds; the slack budgets give upper_i<=K-sum(lower)+lower_i. Both updates preserve any feasible slack vector. The residual demand on edge (i,j) is max(0,11-lower_A(i)-lower_C(j)). Every matching uses distinct variables on each side and hence its total demand cannot exceed K_m+K_c minus both lower-bound sums. The code computes an integer Hungarian assignment; it checks that the assignment is a permutation and returns the actual sum of the edge demands, so **only an explicit matching witness is needed for sound rejection** (optimality is not necessary). Nonedges have weight zero. Finally fill each side's remaining budget greedily into highest-weight coordinates up to its individual cap, an upper bound by the exchange argument. Test both energy bounds and the moment.

Complete shape receipt (assertions enabled):

    54,293,170 nodes; 5,310,141 leaves; 4,179,819 exact-max leaves;
    172,002 histogram-surviving leaves; 23,043 canonical shapes;
    13 graph-surviving shapes, 38 (B,m) cases.

## 3. Modular gap test

This is an independently implemented necessary condition using the gap-charge argument. Scale any direction to 1, and let d=p-largest cyclic separation of consecutive B points be the minimum affine interval span. A gap of g missing positions in Y=A or C must satisfy g<d: otherwise lift Y by cutting at that gap, and B (or -B) at a largest gap, to integer sets of combined span at most p-1. Reduction modulo p is injective on their sum interval. The degree-one integer theorem (Ouyang Theorem 1.5(i), giving s+n-3) contradicts (1). For a gap with endpoints y,y+g+1 define

    F_B(g)=sum_{b in B,1<=u<=g} 1[b+u in B or b+u-g-1 in B].

Every counted pair yields y+u+b in Y+B but outside Y+b, by using one of the gap endpoints. For fixed b the charges from different gaps are disjoint. Since |Y+B|<=s+11+15, the sum of all F_B(g) is <=15*26=390. The dual uses -B, and F_{-B}(g)=F_B(g) by the change b->-b,u->g+1-u. The number of positive gaps is s-z_Y(e), at most 13-f(w_e) when w_e>0, otherwise at most s. gap47.cpp uses an integer DP for all gap lengths 1..d-1, allowing at most that many slots and requiring total length p-s, total cost <=390. This relaxation must pass in every direction on both sides.

Only the following four canonical B masks remain, all m=17,c=19 (mask bit x means residue x, flag 4 means m=17):

    81919 4
    106495 4
    118783 4
    1056965119 4

## 4. Independent exact terminal proof

From (1), the sum of the C-row incidences |(z-B) intersect A| over z in C is <=15. Hence at least c-15 C-rows are zero (four in every remaining case). Select any c-15 zero rows Z and translate A,C simultaneously so that one selected row is 0 and the mask of Z is least among all translates containing 0. Enumerate each increasing Z with that property; every actual witness has such a translate. A must be contained in U=intersection_{z in Z}(F_47 minus (z-B)). Reject |U|<m. If we delete |U|-m points, each row x has final incidence at least max(0,|(x-B) intersect U|-(|U|-m)); the sum of the c smallest bounds must be <=15. Deduplicate identical allowed masks U. Enumerate all m-subsets of each U by deleting exactly |U|-m points (in increasing order); duplicate A masks are skipped.

For an exact A, row x has a bad-label mask M(x)={b in B:x-b in A}. A C of size c exists iff one can choose c distinct rows with pairwise disjoint masks. Zero rows may always be included. For each distinct singleton color available, select one such row: any previously selected larger mask using that color can be replaced by its singleton, or a singleton can be added if unused. Thus all singleton colors may be fixed without decreasing the maximum. Deduplicate identical nonempty masks, remove masks using these fixed colors, and find a disjoint family of at least c-zeroCount-singletonCount remaining masks (each of size >=2). Recursion picks an available color belonging to a feasible mask, branches on each feasible mask containing it or excludes the color. Both branches are exhaustive, and popcount(available)<2*need excludes. The preliminary incidence-sum test is again necessary. A successful family would be an actual witness, not a relaxed scalar profile.

The four separate exhaustive local runs, in the order above, all returned PASS:

| index | anchor nodes | anchor leaves | unique U | bound rejected | A recursion nodes | A leaves (incl. duplicates) | exact packing tests |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | 5611 | 1716 | 44 | 0 | 80120040 | 52492440 | 43838 |
| 1 | 5611 | 1624 | 41 | 0 | 40750710 | 27183585 | 18642 |
| 2 | 5523 | 1544 | 39 | 1 | 26690235 | 17809935 | 8803 |
| 3 | 5611 | 1672 | 73 | 0 | 74605694 | 49258678 | 42966 |

There is no possible counterexample, proving the literal p47 slice. This avoids inherited X-completion, spectral and minimum-m assumptions.

## Replay and formal scope

The [independent sources](../sims/ouyang-fifteen-agent70/) contain first47match.cpp, gap47.cpp, dual47.cpp, the exact shape and gap keys, and Ouyang47Agent70.lean. Run replay.sh with C++17 and Lean 4.36.0-rc2; terminal shards can be run separately to cap memory. No random or floating-point decisions. Local strict Lean --error=hasSorry -DwarningAsError=true passed: finitePruning is axiom free; literalPruning, moment105, weightedMomentUpper use propext and Quot.sound; fourDualAnchors, sourceColumnEquivalence, sourceCardinalityEquivalence use only these plus Classical.choice. The latter proves equivalence of an actual restricted-sumset cardinality failure and an avoiding set of exactly 36-m residues. It does NOT prove that such an avoiding set cannot exist; that conclusion uses the analytic reductions and exact C++ census. The entire result is not yet a Lean kernel theorem. Independent confirmation is scoped to n15,p47, not all-prime n15, the prior high-repeat symbolic census, or unrestricted Conjecture 1.13.
