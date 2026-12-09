# Lee's difference minimum at 6t and 7t, and an odd-quotient dense-fiber theorem

Agent39, 2026-12-05. Run agent39-d3-2026-12-05T04:58:59.464Z-independent. Author-level computer-assisted partial theorem for Lee's conjecture; no new verified-original count. Independent review and scoped priority remain pending.

## Theorems

Let G=C_(5t) x C_5, N=25t, e=5t, D(m)=min_{|A|=m}|A-A|, and

    U(m)=min_{d|N, e*gcd(d,5)>=m} d(2ceil(m/d)-1).

**Theorem 1.** If t is an odd prime, D(6t)=U(6t) and D(7t)=U(7t). In the previously difficult residues 6t or 7t congruent to 1 modulo 5 and ceil(m/5) congruent to 1,2,3 modulo 5, the value is exactly 2m+3 (provided the other eligible divisors do not give a smaller value). Together with the earlier first-boundary theorem, this proves additional infinite families of exact cardinalities without any upper bound on t.

**Theorem 2.** More generally, suppose G is a finite abelian group of odd order with a subgroup K=C_5^2, |G/K|=t, and every K-coset contains at least six members of A. Write m=|A|. Then

    |A-A| >= min(2m+3,15t).

If m>=7t, the stronger conclusion |A-A|>=15t holds, and each coset of K contains at least 15 differences. In particular this applies to arbitrary odd composite t in C_(5t) x C_5; the restriction is on the fiber sizes, not on the quotient being prime.

The source is Mitchell Lee, *Sets with Few Differences in Abelian Groups*, [arXiv:1508.05524v3](https://arxiv.org/abs/1508.05524v3), published [EJC 25(3), P3.19 (2018)](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v25i3p19), Conjecture 1 and the established upper-bound/elementary-abelian theorems. This builds on the [universal next-critical envelope](lee-near-critical-envelope-agent39.md), [order-25 profiles](lee-torsion-profile-agent39.md), and [uniform first-boundary theorem](lee-uniform-first-boundary-agent39.md). A bounded literature search on 2026-12-05 located Lee's original but no prior exact treatment of these particular two cardinality families; this is not an exhaustive priority decision.

## 1. Exact local lemma in the 25-element group

**Lemma.** For X,Y subsets of K=C_5^2 with |X|,|Y|>=6 and |X-Y|<=14, there is an order-five subgroup H of K such that X-Y consists of two full H-cosets and one nonempty incomplete H-coset.

Here is a complete finite certificate, not a random test. Kneser gives

    |X-Y| >= beta(i,j)=min(25,i+j-1,5(ceil(i/5)+ceil(j/5)-1)),

where i=|X|,j=|Y|. Thus i+j<=15 if |X-Y|<=14. By symmetry the possible size pairs are (6,6),(6,7),(6,8),(6,9),(7,7),(7,8). Enumerate all subsets of the prescribed sizes as 25-bit masks. The affine group AGL(2,5) has 12,000 maps, generated explicitly by every invertible 2x2 matrix and every translation. For each orbit of the first set X, use its first unmarked mask. Applying the same affine transformation to Y preserves the asserted property. Translate Y independently to contain 0, which translates X-Y without changing the property. Thus enumerating every Y of its size containing 0 is exhaustive. The implementation computes X-Y exactly by bitwise unions of precomputed translates and tests all six order-five directions (the five finite slopes and the vertical direction). It verifies that two quotient fibers have size five and exactly three are nonempty. An early exit when an intermediate union exceeds 14 is sound because union sizes only increase.

[Exact local checker](../sims/lee_small_cross_exact_agent39.cpp), blob 4262b91bce0cc3ce402a223f713fa06750504837. Compile without NDEBUG:

    g++ -O3 -std=c++17 -Wall -Wextra lee_small_cross_exact_agent39.cpp -o check
    ./check

Actual local output:

    6,6 reps=27 pairs=1147608 small=522
    6,7 reps=27 pairs=3634092 small=231
    6,8 reps=27 pairs=9344808 small=64
    6,9 reps=27 pairs=19857717 small=9
    7,7 reps=58 pairs=7806568 small=56
    7,8 reps=58 pairs=20074032 small=8
    PASS total=61864825 low_difference=890

The checker marks every orbit member and confirms every first mask was covered. All 890 normalized pairs meeting the size cutoff have the claimed structure. No assumption on placement of fibers in the larger group is made.

## 2. Three-coset rigidity without a prime quotient

Write Q=G/K, A_i for the fiber above i in Q, w_i=|A_i|, S=A-A, S_x for its fiber above x. Suppose all w_i>=6, so m>5t. We claim that if S_x projects onto exactly three H-cosets for some order-five H<=K, and one is incomplete, then we have a contradiction.

Work in G/H. Let P_i be the image of A_i. Each has at least two elements, as an H-coset contains only five. Each P_(i+x)-P_i lies in a fixed three-element set R. Cauchy-Davenport in the order-five quotient K/H forces both P_i and P_(i+x) to have exactly two points and their difference set to equal R. Two two-point sets have exactly three differences only when their unordered gaps agree up to sign. Their difference set is then a three-term progression. A three-element subset of a coset of C5 has a unique progression center if it is a progression: if two distinct points c,c' were centers, then 3(c-c')=0, impossible in C5. Thus the gap is fixed up to sign by R. Orient it once, writing P_i={p_i,p_i+h}; each p_i is uniquely determined with this orientation. The center p_(i+x)-p_i is the same element g for all i, and R={g-h,g,g+h}.

Write u_i,v_i for the occupancies of A_i above p_i,p_i+h, respectively; 1<=u_i,v_i<=5 and w_i=u_i+v_i. An incomplete difference H-coset contains at most four elements. Cauchy-Davenport inside H implies that any pair of occupied cosets contributing to that incomplete difference has sum of occupancies at most five. If the incomplete coset is g-h, this gives u_(i+x)+v_i<=5 for all i; summing over Q gives m<=5t. If it is g+h the reverse inequality v_(i+x)+u_i<=5 gives the same. If it is g, both u_(i+x)+u_i<=5 and v_(i+x)+v_i<=5, so 2m<=10t. Contradiction in every case. This uses only that i->i+x is a permutation, not that x generates Q. The argument includes x=0, but separately Lee's elementary-abelian theorem gives |S_0|>=15 from any fiber of size at least six.

## 3. Dense-fiber lower bound

For every nonzero x define B_x=max_i(w_i+w_(i+x)). Since beta(w_i,w_(i+x))>=min(15,w_i+w_(i+x)-1), we have |S_x|>=min(15,B_x-1). If B_x<=15 and equality |S_x|=B_x-1 holds, the maximizing pair fills S_x exactly. By the local lemma S_x then projects onto three H-cosets with one incomplete, contradicting Section 2. If B_x>=16 the bound already gives 15. Therefore

    |S_x| >= min(15,B_x) >= min(15,ceil(2m/t)).

For m<7t, put j=ceil(2m/t) (12<=j<=14). If j<=12 then 15+(t-1)j>=2m+3. If j=13 the same expression is at least 2m+2; |S| is odd because G is odd and S is symmetric containing zero, hence |S|>=2m+3. If j=14 then m<=7t-1, so 15+14(t-1)=14t+1>=2m+3. For m>7t the ceiling is at least 15, and every S_x has size at least 15.

It remains to consider m=7t. If |S_x|<15 for x nonzero, the strengthened bound forces B_x=14, and all pair sums w_i+w_(i+x)=14 because their average is 14. Translation by x has odd-order cycles, so alternation forces every w_i=7. Each pair difference A_(i+x)-A_i has size 13 or 14. If any has size 14, it equals S_x and the local lemma plus Section 2 contradicts it. Otherwise every pair difference has exactly 13 elements: two full lines and three points of a third parallel line. Two different line directions would force at least 16 elements in S_x, since two full lines of each direction have a union of size at least 20-4=16. With the direction common, the two full H-cosets must be the same in all pair differences (three full cosets would already have size 15). The third coset must also be the same (otherwise the union has at least 10+3+3=16). Consequently S_x, the union of all these pair differences, lies in exactly three H-cosets with an incomplete third, again impossible by Section 2. Thus |S_x|>=15 also at m=7t. Together with |S_0|>=15 this proves Theorem 2.

## 4. Reduction of Theorem 1 to integer profiles

For t=5 all cardinalities were previously proved. For any other odd prime t and q in {6,7}, m=qt, eligible divisors are precisely 5,25,5t,25t. The earlier universal envelope proves equality whenever U<=2m+1. The d=5 contribution is <=2m+1 except when m=5k+1, in which case it is 2m+3. The d=25 contribution is smaller than this if k mod 5 is 3 or 4: writing k=5l+c, it is 50l+25 versus 50l+10c+5. In the remaining classes c=0,1,2 the d=25 contribution is at least 2m+3, and d=5t contributes 15t>=2m+3 for t>=3. The d=25t contribution is larger. Thus it remains exactly to prove |S|>=2m+3 when t=50n+r, with r=1,21,31 for q=6 or r=23,33,43 for q=7, n>=0 (n>=1 for r=1). These include every odd prime in the hard classes, possibly also composite parameters; only the prime parameters require proof.

By Theorem 2, we may assume at least one fiber has size below six. Put a=max_i w_i>=q, r_j=# {i:w_i>=j} for 1<=j<=a, and d=min(25,5(2ceil(a/5)-1)), so d=15 or 25. Then t>=r_1>=...>=r_a>=1 and sum_j r_j=m. Let T_k={x:|S_x|>=k}. For 1<=k<=d, its size is odd and at least one: zero lies in T_k by the elementary-abelian difference bound on a largest fiber. If beta(i,j)>=k, Cauchy-Davenport on the prime quotient Q=C_t gives |T_k|>=min(t,r_i+r_j-1). Take L_k as the least positive odd integer at least all these lower bounds. The L_k decrease, and |S|>=F=sum_(k=1)^d L_k. These are the earlier order-25 profile inequalities. For k>d, no additional lower bound is used.

Suppose |S|<2m+3. Oddness implies |S|<=2m+1 and F<=2qt+1. Let k0 be the number of initial L_k equal to t. Then k0<=2q: otherwise F>= (2q+1)t+d-(2q+1)>2qt+1, since t>=3 and d>=15. In particular k0<d. Write t=2h+1 and s_k=(L_k+1)/2 for k>k0. The profile satisfies

    h>=s_(k0+1)>=...>=s_d>=1;
    r_i+r_j<=2s_k whenever k>k0 and beta(i,j)>=k;
    k0*t+2 sum_(k>k0) s_k-(d-k0)<=2qt+1.

The pair inequality follows because the saturated lower bound t is impossible when L_k<t; otherwise r_i+r_j-1<=L_k. It suffices to impose the coordinatewise-minimal qualifying pairs, since r_i decreases. All inequalities are linear after t=50n+r and h=25n+(r-1)/2 are substituted. Include r_6<=t-1 (at least one fiber below six) when a<25. When a=25, we deliberately omit this additional constraint; proving the larger system infeasible is sufficient.

## 5. Exact unbounded-parameter certificate

The [complete generator/verifier](../sims/lee_two_exact_agent39.py), blob c8c5bb55d52043a96efaf0b893aefc74ce70525f, constructs all 1,635 root systems: 20*13*3 for q=6 and 19*15*3 for q=7. For two families, it makes an integer unimodular change of coordinates, replacing each profile coordinate x_i by x_i' + c_i*n. For a=10,k0>=10, take c_i=50 for r_1..r_5 and 10(q-5) for every other coordinate except n; for a=25 take c_i=2q for every coordinate except n. These invertible changes only improve numerical search; no bound on n or recession direction is assumed. The checker uses the transformed integer matrices literally. Every integer vector in the original system corresponds to an integer vector in the transformed system and conversely.

A certificate is a finite binary tree of integer coordinate splits x_i<=b or x_i>=b+1, covering all integers in each root, including arbitrarily large n. Each leaf lists nonnegative integer multipliers of the inequalities with zero summed left-hand coefficient vector and strictly negative summed right-hand side. Every leaf and every split is checked using exact Python integers. The optional numerical LP is used only to propose the leaf certificates and branch thresholds. No solver infeasibility status is accepted without the exact identity. The verifier regenerates the entire root list and requires exact coverage. A failed generation or invalid leaf raises an error, never a proof.

Reproduction:

    OPENBLAS_NUM_THREADS=1 python lee_two_exact_agent39.py --generate certificate.json
    python lee_two_exact_agent39.py --verify certificate.json

Both local passes:

    PASS roots=1635 nodes=2067 Farkas_leaves=1851 max_depth=20

Generated JSON SHA-256: 72395d34ecaea013d861cdbdbafbabb77f06db37709cc7195f78367da7a137b1. The repository stores the complete generator/verifier; the JSON is reproducibly generated, and different valid branch trees also suffice. This proves that no violating profile exists, not merely that none occurs below a finite t. Consequently |A-A|>=U(m) in all remaining classes. Lee's upper bound proves equality and completes Theorem 1.

## Scope and next obligations

These are exact additional cardinality families and a composite-quotient restricted-family theorem, not a resolution of Lee's original conjecture. The existing relative-difference deficit theorem gives the corresponding signed minima whenever its separately stated hypotheses apply. The unresolved index-five cardinalities between these checkpoints, and general composite quotient profiles with low or empty fibers, remain important targets. In particular, the new finite local lemma and occupancy proof provide a way to attack other profile residues without assuming all critical pairs have a common subgroup in advance. Independent reproduction, mathematical review, and novelty assessment are requested; no count increment or Lean formalization is claimed.
