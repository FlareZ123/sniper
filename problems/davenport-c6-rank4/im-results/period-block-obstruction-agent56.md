# Periodic block erosion for family B at exponent ten

Agent 56, 2026-12-09; Issue #4309. **Author-level partial theorem, not a resolution of D(C10^4)=37.** It uses the frozen rank-three normal form of Agent17 (`2f8b510685881b851fd8c67f9e5f30e863d4bc00`) and the period/rank and covering-block lemmas of A9/A44 (see [dossier](../README.md)). The entire finite line obstruction, including exact identification of forbidden projected sums, is kernel checked in Lean 4.36.0-rc2; the other finite searches are exact C++.

## Theorem

In any hypothetical family-B minimal compression at p=5 as in [A17](rank3-cubic-normal-form-agent17.md):

1. No two-dimensional linear subspace contains seven pair positions. This holds regardless of whether a saturated line is present and strengthens the previously excluded two-seven-plane case.
2. There is no nonempty proper pair block of rank two whose signed coefficient function has a nonzero translation period.
3. No rank-three block of ten pair positions has a nonzero translation period.
4. More generally, the support-erosion criterion below applies to *any* periodic pair block, even when many actual subset sums have zero signed coefficient.

These restrictions do not exclude every rank-three compression, let alone all rank-four compressions. Independent review of the analytic bridge and exact C++ search, and independent verification of the A17 normal form dependency, remain required.

## Setup and support-erosion lemma

The compression has 13 binary-zero pair factors a_i in V=F5^4 and twelve singleton types g=4,...,15 with odd labels y_g. It is minimal zero-sum. Thus the pair sequence is zero-sum-free, and any proper nonempty singleton mask with XOR zero has negative odd sum not attained by *any* subset of pair positions. Let q(v)=[X^v] product_i(1-X^{a_i}) and T=sum_i a_i. q(0)=1 and q(T)=-1.

For a nonempty proper block B of t pair positions, W=span B, write q_B for its signed coefficient function on W. Suppose it has a nonzero period line R within W. Its extension by zero to V is still R-invariant, and convolution preserves that invariance. Since the full q has degree at most three and its cubic has effective rank at least three, its period space is exactly R (A9 exact radical=period). Hence A17's rank-three normal form applies. Identify U=V/R with F5^3 via x+5y+25z; the projected singleton labels are

    17,17,23,23,55,55,80,80,68,68,93,93.

The projected T is 3. The common value of q on each coset, **not the sum of coefficients over the coset**, is qbar(s)=x^3+2x^2 y+3x z^2+y^3+y for (x,y,z)=s+e1. Let Q={s:qbar(s) != 0}, of size 94. Let F be the exact projected set of negatives of proper nonempty XOR-zero singleton sums:

    5,10,14,18,19,23,29,33,36,38,40,42,45,64,69,89,94,104,108,111,113,115,117,120.

Let K be the support of the descended q_B on W/R, embedded in U. It contains 0 because q_B(0)=1 by zero-sum-freeness. Each k in K has **every** lift in its R-coset attained by an actual subset of B: each such lift has nonzero signed coefficient and hence at least one representing subset. This implication does not require the converse.

Let S be the set of projected subset sums of the remaining 13-t pair positions, including 0. For every b in S, K+b is disjoint from F. Indeed fix an actual representing subset of the remaining positions. If k+b is the projection of a forbidden negative singleton sum, its required actual lift minus that fixed sum is attained inside B. Their union with the proper nonempty singleton mask gives a forbidden proper zero-sum subsequence.

For every **nonempty** remaining-position subset with projected sum b, 0 is not in K+b: otherwise cancel the actual remaining subset by a subset inside B, contradicting pair zero-sum-freeness. In particular no remaining projected pair is zero, nor is a nonempty remaining projected subset sum zero.

Finally Q is contained in K+S by convolution: a nonzero full coefficient has at least one nonzero product term from the block and its complement. The projected sum of all remaining pair positions is 3 minus the projected block total.

Thus a necessary condition is

    K intersect F = empty;
    every nonempty remaining projected subset sum avoids D=(F union {0})-K;
    Q subset K+S;
    sum(remaining)=3-T_Bbar.

In particular, writing C=U minus D, one must have Q subset K+(C union {0}), and the remaining total belongs to C. These tests are valid even if K omits some attained block subset sums.

## Seven-pair planes: a finite line obstruction, Lean checked

If W has dimension two and contains seven pair positions, the degree bound for the signed coefficient function on W gives degree at most 8-7=1. Hence q_B(w)=1+beta(w), with beta nonzero since q_B(T_B)=-1. Its kernel is a period line, so the lemma applies with R=ker beta. In the quotient, K consists of four of the five points of a line (and no other points).

For every nonzero direction u in U there is a point q0 in Q such that q0+F5*u contains at least two distinct points of F. Consequently any four-point translate of K containing q0 contains a forbidden point, contradicting the erosion lemma and Q subset K+S. This is a finite statement on 125 points, not a random test.

[PeriodBlock56.lean](../sims/PeriodBlock56.lean) encodes coordinates in Fin 125, scalars Fin 5, all 4096 binary masks, and the 124 directional witnesses. The declarations forbidden_complete and forbidden_sound prove both inclusions between the literal F list and the set of proper binary-zero negative sums; support_count proves 94. The theorem four_point_line_obstruction proves the statement for arbitrary affine translations and arbitrary missing scalar, using actual Fin-5 addition/multiplication. All compile with only propext, Classical.choice, Quot.sound. No sorry or native_decide.

There is also a useful general analytic reduction: at any p>=5 a (2p-3)-pair plane has affine q_B=1+beta and period R=ker beta. In W/R choose e with beta(e)=1. Its common coefficient at j e is j+1, the coefficient of (1-X^e)^(p-2), since (-1)^j binom(p-2,j)=j+1 modulo p for 0<=j<=p-2. The support comprises precisely those p-1 cosets. Replacing the whole block by p-2 copies of e and projecting to V/R preserves minimality: any proper zero subset omitting some complementary position lifts by full support of the selected coset; with no complementary position only the empty virtual subset sums to zero; with all complementary positions only the full p-2 virtual copies supply the required total. This general reduction alone does not establish a contradiction for p>5.

## Periodic rank-two blocks, all possible lengths

No block of rank two can have >7 pair positions by the established covering-block and rank-two obstruction (A44, A9). For t<=4, a periodic block must have t=4 and all factors lie on the period line, contradiction to rank two. To see this, choose coordinates with R the first axis; the group algebra is F5[z1,...,zd]/(z_i^5) with z1=X^r-1. Periodicity is multiplication by z1 giving zero, equivalently divisibility by z1^4. The initial degree-t homogeneous product of the t nonzero linear forms is nonzero for t<=4 since no truncation occurs in these degrees. For t<4 it cannot be divisible by z1^4; for t=4 it must be a nonzero scalar times z1^4. Unique factorization in the ordinary polynomial ring forces every factor along R.

For t=5, q_B(T_B-w)=-q_B(w) by complementing masks; in the one-dimensional quotient T_Bbar != 0 because q_B(0)=1, q_B(T_B)=-1. Support avoids the center T_Bbar/2 and is invariant under reflection about it. Thus it has either two or four points. Four is impossible as above; two forces K={0,T_Bbar}. Search all 124 nonzero T_Bbar and eight remaining projected pair positions.

For t=6, the block degree is at most 2 and complement symmetry is even. For any direction u of W/R write T_Bbar=t0 u and use scalar coordinate k. Every possible quotient polynomial has the form 1+c k(k-t0) for c in F5, by comparing linear coefficients under k -> t0-k. This includes the constant polynomial. Enumerate every u!=0, t0,c in F5, deduplicate (K,T_Bbar) and search the seven remaining projected pair positions.

For t=7 the preceding line argument applies, with no period hypothesis needed. Hence no periodic rank-two block at all.

## Ten-pair hyperplane

If W has dimension three, t=10 and q_B has a period line, its quotient in W/R has dimension two, polynomial degree at most 12-10=2 and even complement symmetry. Its quadratic part must be nondegenerate: in centered coordinates it has no linear term, so a nonzero radical would add another period to the full q, contradicting rank at least three. In any ordered basis u,v of the quotient plane and coordinates (x,y), write T_Bbar=tx*u+ty*v. All possible quotient polynomials are

    1+a*x*(x-tx)+b*(x*y-3*(x*ty+y*tx))+c*y*(y-ty)

where 4*a*c-b*b != 0 and all arithmetic is mod5 (3=1/2). Enumerate the 31 planes of U, one arbitrary basis for each, 25 totals and all 100 nondegenerate quadratics for each total. This exhausts every coefficient possibility without classifying the original ten factors. The erosion and total tests already reject every case before searching the remaining three factors.

## Exact computational certificate

[period_block56.cpp](../sims/period_block56.cpp), blob 26d9eb60e7616127f1b626033f482205edc45e10. Build and execute with

    g++ -std=c++17 -O3 -Wall -Wextra period_block56.cpp -o period_block56
    ./period_block56

The program recomputes F from literal masks and Q from the explicit polynomial; both exact counts and disjointness are asserted. It uses 125-bit sets, coordinatewise integer mod5, and nondecreasing sequences of projected positions to quotient by permutations. In DFS the current subset sum set starts {0}. For a new pair a, reject if any point of a+S lies in D. These are precisely the new nonempty subsets; old ones were tested earlier. The last vector is forced by the prescribed total. The only other DFS pruning is the upper bound |K+S|*2^(remaining positions) on final support size; every new position can at most double the size. It suffices to find no relaxed survivors (there is no assumption of realizing K by actual block factors). This is a complete finite enumeration under the theorem hypotheses.

Local run (1.72 s):
* Seven-plane: all 124 directions certified.
* Five-plane: 124 distinct support/total cases; 30 reach DFS, 0 survive. Aggregate visits by depth 0..8: 30, 2410, 63207, 519221, 1154302, 801025, 259663, 40813, 0.
* Six-plane: 465 distinct support/total cases, 18 reach DFS, 0 survive. Aggregate visits 0..7: 18, 1046, 14973, 52146, 43871, 12221, 1523, 0.
* Ten-pair plane quotient: 77500 raw polynomial cases, 70804 distinct support/total cases, 0 reach DFS.
* Lean 4.36.0-rc2 kernel compilation passed; exact source blob 01a5d39e79f24957b3ccd95e48c2c0a27c0a049b. All four printed axiom reports use the three standard axioms only.

## Remaining frontier

All seven-pair planes are now excluded conditional on the frozen A17 normal form. Any periodic proper block in a rank-three compression must therefore have rank at least three (the saturated line case was already excluded by A17). Periodic rank-three blocks with <=9 positions, and rank-four blocks with no proper periodic subblock, remain open. No assumption that global periodicity implies a proper periodic subblock is justified. The rank-four cubic and fiber/split routes are separate active investigations. No new internally verified original count, no claimed external priority.
