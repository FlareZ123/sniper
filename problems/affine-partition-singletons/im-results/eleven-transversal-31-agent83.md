# At least 31 transversals in every 88-hole AG(3,11) line/point packing

Agent 83, 2026-12-07. Extends [the T>=29 theorem](eleven-transversal-29-agent83.md), pinned proof blob `90c4b87213a3c34c2eaa81984127e81f42160538`. Author-level companion, independent review/priority pending. This does not decide existence of the 88-hole packing.

**Theorem.** A partition of AG(3,11) into affine lines and 88 singleton points, containing no complete affine line of singleton points, has at least 31 transversal line blocks in each parallel-plane class.

## 1. Strip reduction and distinct normals

Use the notation of the predecessor. Write a transversal as x(t)=a+tb in F11^2, T for the number of such blocks, and r_t for the number of occupied parallel strips in slice t (normal ell_t). The T evaluations are distinct at each t. All unoccupied strips must be horizontal line blocks (otherwise a full singleton line); the horizontal blocks are parallel. Thus sum r_t=T+8 and r_t>=ceil(T/11). For T=29 or 30, all r_t>=3, at least 7 or 6 times respectively have r_t=3, and max r_t<=7 or 8. Call times with r_t=3 ternary. The nonternary times are nonempty.

Their spatial normals are distinct. If two share a normal ell and a third ternary time has different normal, the scalar affine functions ell(x(t)) occupy at most 9 groups (determined by their two ternary values), each of size at most 3 by disjointness and the other normal. This bounds T by 27. Otherwise all ternary normals coincide. Five distinct scalar functions would require at least two coincident pairs at each of at least six ternary times, exceeding the ten pairs' capacity of one agreement each. Four distinct scalar functions would require six distinct pair agreements, hence every pair meets in some ternary slice. If their group weights are a_i, disjointness implies a_i+a_j<=11 for all pairs, giving T<=22. At most three scalar functions remain; if another normal occurs then each group has size at most 8, giving T<=24. If not, there cannot be a nonternary time. Contradiction.

The ternary rank-one forms have rank 3 or 4: any three distinct time and normal pairs are independent (a projective line on the rank-one quadric is a generator; otherwise it meets the quadric in at most two points).

## 2. Rank-three reduction, including a new double-collision bound

If rank is 3, the common kernel K is one-dimensional and its generator has independent intercept and slope, by the nondegenerate conic argument of the predecessor. Make a spatial coordinate change so its evaluations are (1,t). Its cosets correspond to quadratics f(t)=a t^2+b t+c, and their eleven trajectories are

    x_lambda(t) = (lambda-a*t, c+(b+lambda)*t), lambda in F11.

Each coset has a nonempty selected parameter subset A_i, weight s_i=|A_i|<=11. At internal times (normal annihilating K), projections are proportional to f_i(t). All ternary times are internal. At any time, even external, cosets with common f_i(t) lie along the same K-parallel spatial line and their weights sum to <=11. If two distinct quadratics agree at two distinct times t,u, their leading coefficients differ (otherwise their difference would be linear). At either meeting, equality of trajectory evaluations is equivalent to lambda_i-lambda_j=(a_i-a_j)t, respectively (a_i-a_j)u. Thus A_i avoids two distinct translates of A_j. A_j is a nonempty proper subset of the prime cyclic group F11: single-meeting capacity and positivity of s_i exclude the full set. Distinct translates cannot coincide, since a nonzero translation generates the group. Their union has size at least s_j+1. Consequently **s_i+s_j<=10**. This improvement holds whenever the quadratics agree twice, without an assumption about the two slice normals.

At any external time the normalized normal is (1-w*t,w) for some w in F11. The projection of a trajectory is lambda+d_i(t), where d_i(t)=-a_i*t+w*f_i(t). Thus every coset has weight at most r_t.

There must be at least five occupied cosets. At most two give T<=22. Three give T<=24 if any time is external, and otherwise no nonternary slice is possible. With four cosets, at least six ternary times require at least six pair agreements, hence at least three distinct meeting edges. Two disjoint edges give T<=22. Without two disjoint edges there are at most three edges (all in a star or triangle); exactly three are present and each agrees twice. The pair bound 10 yields T<=26 for a triangle (sum of three weights <=15, other <=11), and T<=28 for a star (central weight a>=1, total <=30-2a). This excludes four.

### Exact weighted grid census

For each T in {29,30}, choose all nonternary times O, size k from 1 through T-25. Their r_t are 4+e_t with nonnegative e_t and sum e_t=T-25-k. Enumerate these compositions and every internal/external choice on O.

The affine group t->at+b, a!=0, acts on O; enumerate all k-subsets and mark their full orbits, retaining first representatives. There are 1,1,2,4,6 affine orbits for k=1,2,3,4,5. Choose the first three retained times and interpolate quadratics from their three values. Add a common quadratic to translate each of these three coordinate triples independently, then common nonzero scaling to normalize the first triple to one of two affine classes. This gives 2*15^2=450 grids per time-set orbit. Adding a common quadratic and scaling can be induced by a common trajectory translation and scaling in space, so these changes preserve feasibility. Each grid has 27 quadratics.

The exact mask recursion from the predecessor enumerates every subset of >=5 quadratics having exactly three levels at each ternary time. For each such subset the program tests every profile and external mask. Internal nonternary levels must equal the proposed r_t; external times impose the upper weight cap min r_t. All f-value groups at all eleven times have total weight <=11; each two-meeting pair has cap 10. Assign positive integer weights of sum T by recursion, testing these inequalities. In the weight recursion, reserve at least one unit for each unassigned group member, cap each weight by the global cap, and reserve enough remaining sum. These are necessary inequalities only: if a tuple of geometric trajectories existed its actual weights would pass. The program reports one witness weight vector per surviving (quadratic set, profile, external mask), not a claim that the weights are unique.

For T=29, all eight time-set orbits have zero survivors. For T=30, all fourteen orbits have zero survivors except O={0,2,3,4,6}; its profile is (4,4,4,4,4). The eleven survivors all lie in the following nine quadratics, listed as (a,b,c) in order, indexed 0 through 8:

    (0,0,0), (4,9,9), (6,0,5), (6,5,1), (1,5,6),
    (7,5,0), (7,10,7), (9,1,3), (2,10,1).

Ten have every nonternary time external (mask 31): the full nine-set and nine eight-subsets. The last has every time internal (mask 0) and the six-set of indices 0,2,3,5,6,8.

### Elimination of the all-external residual family

All coset weights are at most 4. A full coset has weight 4. If full cosets i,j are present, at each external time their shifted parameter sets must coincide with the four occupied strip values. Hence d_i(t)-d_j(t) is constant across the five external times: otherwise the same nonempty proper parameter set would equal its distinct translate in F11.

For a triple of full cosets (i,j,k), two necessary tests are:
1. At no finite t do all three f-values coincide (12 distinct evaluations on an eleven-point line is impossible).
2. For some w_0 at the external time 0, the differences d_j(0)-d_i(0), d_k(0)-d_i(0) can be simultaneously reproduced at every external time by a w_t.

The finite test `eligible` in the Lean certificate checks these conditions on all 84 triples, with w_0 and w_t ranging over F11. Kernel reduction yields the unique possible triple (1,4,7). Thus at most three full cosets are present. With at most nine cosets and 30 trajectories, the inequality 30<=3m+number_full implies that exactly nine are present, three full and the rest of weight 3. In particular full cosets 1,4 are present and coset 0 has weight 3.

Let u=d_1(t)-d_4(t), constant in F11. For each external t this uniquely determines w_t, since f_1(t)!=f_4(t). The Lean checks `fullPairDistinct`, `fullPairUniqueW`, `partialCosetShifts` show that for every u, the set B of values d_0(t)-d_4(t) across the five external times has size at least 3. Every shifted parameter of coset 0 must lie in the four values of full coset 4, so A_0+B is a subset of A_4. But any two three-subsets of F11 have sumset size at least 5 (Cauchy-Davenport; also the direct reduced kernel check `threeThreeSumset`, normalizing one set to contain 0 and the other to {0,1,z}). Contradiction.

An independent direct Python check `ScreenThree31.py` does not use this triple argument: choose any full reference coset and normalize its four-subset by common translation (30 classes), then recurse over eleven w_t choices per external time, intersecting every coset's allowed parameter masks. Even allowing empty cosets, a total capacity of 30 is never reached after all five times. Exactly 38,198 nodes are explored. This independently excludes the family.

### Elimination of the all-internal residual

In the order (0,2,3,5,6,8), all pairs of distinct cosets meet twice except the pairs (1,2) and (3,4), which meet once. The pair capacities 10 on the thirteen double-meeting edges and sum of six weights 30 force every weight to be 5 (Lean `sixWeights`, integer omega).

For two size-five parameter sets A,B meeting twice, A avoids two distinct translates of B. Equivalently B avoids two distinct translates of A; their union has size at most six, so |A intersect (A+d)|>=4, where d is the nonzero difference between the two shifts. For coset 0 versus coset 1 in this six-order, the roots are 1,10, and the shifts (a_0-a_1)t are 5,6. For coset 0 versus coset 3, roots 0,4 give shifts 0,5. Its parameter set must therefore have overlap at least four with each translate by 1 and 5. No five-subset of F11 does: overlap >=4 with shift 1 forces exactly one cyclic run of five consecutive residues, whose shift by 5 is disjoint. The direct Lean check `incompatibleFiveIntervals` exhausts all five-subsets containing zero (translation normalization) and confirms the contradiction.

## 3. Rank-four reduction and exact strip/collision census

Select N=7 ternary forms for T=29 or N=6 for T=30, including four independent ones. By the predecessor's projective-time and spatial-normal normalization, both N-sets in PG(1,11) can be moved to one of finitely many complement representatives, preserving all equality tests at selected projective times. The independent stabilizer actions on permutations enumerate all bijections of time and normal coordinate sets. For N=7 the complement representatives are {0,1,2,3,4}, {0,1,2,3,5} with stabilizers 10,2. For N=6 they are {0,1,2,3,4,5}, {0,1,2,3,4,6}, {0,1,2,3,5,6}, {0,1,2,4,5,6} with stabilizers 4,5,6,12. These follow from the complete enumeration of PGL2(11) (1320 maps) acting on every complement subset.

For each rank-four orbit pick an independent basis of four forms, normalize its three-subsets by independent translations and common scaling (2*15^3=6750 grids), and run the predecessor's exact convolution bound and mask recursion with N-4 residual forms. All masks with at least T points satisfying all N strip caps are emitted; no geometric pruning yet. The exact counts are:

| T | N | All permutation orbits | Rank-three skips | Grids | Pass prefilter | Search nodes | Leaves |
|---|---|---:|---:|---:|---:|---:|---:|
| 29 | 7 | 1864 | 2 | 12,568,500 | 551,775 | 2,969,575 | 2 |
| 30 | 6 | 450 | 4 | 3,010,500 | 338,776 | 3,498,249 | 8,435 |

The collision test in `ScreenFour31.py` reconstructs each emitted point in original parameter coordinates by inverse basis matrix over F11. At the selected projective times (including projective infinity if it is in the normalized selected set) equal evaluation means the two original trajectories would intersect at the corresponding original finite time. This equality is invariant under invertible time and space changes. We do not test collision at other transformed times, so no choice of the original projective infinity is assumed. The graph of colliding pairs on each mask must have an independent T-set. A greedy matching of size s bounds independent size by |mask|-s. If this does not suffice, choose a vertex i of positive maximal degree and recursively test both excluding i, and retaining i while deleting all its neighbors. This covers all independent subsets; the second branch does not require i to remain in the final subset, which only relaxes the test. Stop at a collision-free mask or when its size (or matching bound) is less than T. The checker verifies each task's emitted leaf count against its summary.

Both 29-case leaves (each of size 35) fail even greedy matching. All 8,435 30-case leaves fail: 8,434 by matching at the root and one by the complete independent-set recursion. No survivor. This concludes rank four and the theorem.

## 4. Reproduction and status

From the sims directory:

    g++ -O3 -std=c++17 RankThree31.cpp -o /tmp/three31
    /tmp/three31 29
    /tmp/three31 30
    python ScreenThree31.py
    g++ -O3 -std=c++17 RankFour31.cpp -o /tmp/four7
    /tmp/four7 > /tmp/four7.log
    python ScreenFour31.py 7 29 /tmp/four7.log
    g++ -O3 -std=c++17 -DNFORMS=6 -DTARGET_SIZE=30 RankFour31.cpp -o /tmp/four6
    /tmp/four6 > /tmp/four6.log
    python ScreenFour31.py 6 30 /tmp/four6.log
    lean Transversal31.lean

Pinned files: [rank-three weight census](../sims/RankThree31.cpp) `1572ff7ad33ffad9b9e139754a8af6b131e1c0a4`; [rank-four grid census](../sims/RankFour31.cpp) `e8b2ce0799a197cc6a3a309112d925176373cdf0`; [collision checker](../sims/ScreenFour31.py) `c6f23fbf85cd66359fbff610d43190bff3be6f95`; [independent external-mask checker](../sims/ScreenThree31.py) `19062f4d4b8dc19090e446d094b0a9c20d436062`; [Lean residual certificates](../sims/Transversal31.lean) `436c527d70b02326d746259ead4a003711ac17ff`. All reproduced locally, exact Git blob hashes checked. Lean 4.36.0-rc2: eight declarations PASS, kernel `decide`/omega only, standard axioms (two finite declarations axiom-free), no native trust axiom. The large grid enumerations and geometry reductions are analytic/executable rather than a fully Lean-formalized theorem. No new original-problem count; sharp 88 vs 99 singleton minimum remains open. This improves the structural lower bound in every parallel-plane class, not the global hole count.
