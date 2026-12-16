# Lee difference minima at exponent index five: full order-125 and order-175 cases

Agent39, run `agent39-d13-20261204-spectral-lattice-1796397515687`, 2026-12-04. Author-level theorem with an exact integer certificate and analytic residual elimination. Independent mathematical reviews and external priority assessment remain pending. No new verified-original count.

## Statements

Let G=C_(5t) x C_5, N=25t, e=5t, and D(m)=min_{|A|=m}|A-A|. Lee's predicted upper bound U(m) is min_{d|N, e*gcd(d,5)>=m} d(2ceil(m/d)-1).

1. D(m)=U(m) at **every cardinality** for t=5 and t=7 (groups C25 x C5 and C35 x C5).
2. At t=11 and t=17, D(e+1)=U(e+1)=115 and 175 respectively. In particular the formerly unresolved first example C25 x C5, m=26, has D=55; C35 x C5, m=36, has D=75.
3. For every integer t>=1 (including even/composite t), if |A|=5t+1 and A projects onto all of G/G[5], then |A-A|>=10t+5. Any first-boundary counterexample to Lee must therefore omit a coset of the entire order-25 torsion subgroup, not merely miss a fiber in each order-five projection.
4. The proof gives a reusable lower bound by a 25-level integer profile whenever t is an odd prime. No enumeration of subsets of G or assumptions about fiber alignment are used.

Source: Mitchell Lee, [Sets with few differences in abelian groups](https://arxiv.org/abs/1508.05524v3), Theorems 2, 3, 5 and Conjecture 1; published Electron. J. Combin. 25(3) (2018), P3.19, DOI 10.37236/5502. Theorem 2 is the Eliahou–Kervaire sumset formula, Theorem 5 the established elementary abelian difference theorem. The primary PDF text and Theorem 5 page image were checked in this invocation (Theorem 3 page image unavailable). This extends the [prior next-critical envelope](lee-near-critical-envelope-agent39.md), whose index-five example m=26 was explicitly unresolved. No general Lee solution or novelty certification is claimed.

## 1. Fiber calculus

K=G[5] is C5^2, of order 25, and Q=G/K=C_t. For A subset G, let A_i be the intersection with the coset over i in Q, w_i=|A_i|, S=A-A, and S_x its intersection with the coset over x in Q. Set a=max w_i. All translations needed to identify fibers with subsets of K preserve cardinalities and differences.

For 1<=u,v<=25 define
```
beta(u,v)=min(25,u+v-1,5*(ceil(u/5)+ceil(v/5)-1)).
delta(u)=min(5,2u-1) for u<=5,
         min(25,5*(2ceil(u/5)-1)) for u>=6.
```
By Kneser in K (possible stabilizer orders 1,5,25), |A_i-A_j|>=beta(w_i,w_j) for nonempty fibers. By Lee Theorem 5, |S_0|>=delta(a), which equals 15 for 6<=a<=10 and 25 for a>=11. Both beta and delta are exact lower bounds in K; only their lower-bound directions are needed.

For prime odd t let P_j={i:w_i>=j}, r_j=|P_j| (1<=j<=25), T_k={x:|S_x|>=k}. If r_i,r_j>0 and beta(i,j)>=k, then P_i-P_j subset T_k. Cauchy–Davenport gives |T_k|>=min(t,r_i+r_j-1). Also 0 lies in T_k for every such threshold: beta(i,j)<=beta(a,a)<=delta(a)<=|S_0|. T_k is symmetric under negation, so |T_k| is odd whenever nonempty and contains 0.

Consequently define B_k as the maximum of 0, the number 1 if k<=delta(a), and min(t,r_i+r_j-1) over 1<=i,j<=a with beta(i,j)>=k. Round each positive B_k up to the nearest odd integer (leave zero unchanged), giving L_k<=|T_k|. Then
```
|S| = sum_{k=1}^{25}|T_k| >= sum_{k=1}^{25} L_k = F(w).
```
The bound depends only on the multiset of nonzero w_i, not their positions in Q. In the program we first store the pair bound at its highest threshold k=beta(i,j), store the singleton at k=delta(a), and propagate suffix maxima downwards, exactly equivalent to the definition of B_k. The round-up is safe since t is odd. This argument covers t=5 (where G is not a direct product of K and Q) without any splitting assumption.

## 2. Analytic full-projection bound (all t)

Assume every w_i>=1 and sum w_i=5t+1. Choose an anchor with size a>=6. Its differences with each of the t fibers lie in distinct Q-cosets. Use delta(a) for its self-difference and beta(a,b) for each other fiber of size b.

If 6<=a<=10, for b<=a the displayed formula gives
```
beta(a,b) >= b+5 + min(a-6,5ceil(b/5)-b).
```
The self-fiber contributes 15, namely a+5 plus bonus 10-a. The sum of the other b-5 is 6-a; hence sum of their deficits max(0,5-b) is at least a-6. Truncating each deficit at a-6 still has sum at least a-6 (if a=6 this is trivial). For b<5 the bonus in the formula is exactly min(a-6,5-b); other bonuses are nonnegative. Thus total bonus >=(10-a)+(a-6)=4 over the baseline sum_i(w_i+5)=10t+1.

If 11<=a<=20, beta(a,b)>=b+5 for all b<=a, and delta(a)>=a+5. There is at least one other fiber with b<=5, since otherwise sum w_i>=a+6(t-1)>5t+1. For such b, beta(a,b)>=b+10, contributing at least five extra. If a>=21, each anchor difference has size at least a (including self), and 21t>=10t+5. These cases prove the claim.

## 3. Exact profile certificate and its completeness

Reproduce the companion program [lee_torsion_profile.cpp](../sims/lee_torsion_profile.cpp) with g++ -O3 -std=c++17 -Wall -Wextra. It enumerates each weakly decreasing list of positive integers at most 25 of length at most t once. Pad with zeros to length t; these are all possible fiber-size multisets, with total profile count binom(t+25,t)-1. For fixed m, recursion only accepts lists of total m and chooses the largest remaining part x>=ceil(remaining/remaining_slots), necessary for any nonincreasing completion. This prunes no valid partition. Each recursion chooses one next part, so no duplicates. No floating-point values, probabilistic exclusions, or dependence on placement.

The program computes U by looping over all divisors of 25t and testing 5t*gcd(d,5)>=m. A profile is a residue if F(w)<U(m). For t=5,7 it checks every m; for t=11,17 it checks m=5t+1. For the all-cardinality runs it checks every residue against one of the explicit analytic cases below and asserts exact total counts. Actual replay:

| t | cardinalities | profiles | residues |
|---|---|---:|---:|
| 5 | 1..125 | 142505 | 12 |
| 7 | 1..175 | 3365855 | 21 |
| 11 | 56 | 147136 | 0 |
| 17 | 86 | 10837572 | 0 |

Total 14,493,068 profiles. For t=11,17 the minima of F are 115 and 175 respectively, equal to U. For t=5,7 all residues fall into the following disjoint groups (the counts are across profiles, not ambient subsets):

| t | m | U | minimum F | number of residues | applicable argument |
|---|---:|---:|---:|---:|---|
| 5 | 31 | 65 | 63 | 1 | small fibers |
| 5 | 36 | 75 | 71 | 4 | small fibers |
| 5 | 37 | 75 | 73 | 1 | small fibers |
| 5 | 56 | 115 | 113 | 1 | two-full-line triangles |
| 5 | 61 | 125 | 121 | 4 | saturation |
| 5 | 62 | 125 | 123 | 1 | saturation |
| 7 | 51 | 105 | 101 | 5 | small fibers |
| 7 | 52 | 105 | 103 | 1 | small fibers |
| 7 | 76 | 155 | 151 | 1 | two-full-line triangles |
| 7 | 77 | 155 | 151 | 1 | two-full-line triangles |
| 7 | 81 | 165 | 163 | 3 | two-full-line triangles |
| 7 | 82 | 165 | 163 | 2 | two-full-line triangles |
| 7 | 83 | 165 | 163 | 1 | two-full-line triangles |
| 7 | 84 | 165 | 163 | 1 | two-full-line triangles |
| 7 | 86 | 175 | 171 | 5 | saturation |
| 7 | 87 | 175 | 173 | 1 | saturation |

The profile bound alone is not claimed to settle these residues. The following analytic arguments eliminate all of them.

## 4. Critical cross-fiber classification

We use V. F. Lev, [Critical pairs and Kemperman's structure theorem](https://arxiv.org/abs/math/0508179v2), Theorem 2 (p.8) and the elementary types (pp.5–6). The primary text and condition (2) page image were checked; the theorem page image did not render. The exact hypotheses used are |X-Y|=|X|+|Y|-1 and trivial stabilizer of X-Y. Consider the pair after translating fibers into K=C5^2. Two types of applications suffice:

* Small: 6<=|X|,|Y|<=9, with |X-Y|=|X|+|Y|-1<15.
* Large: |X|,|Y| in {11,12}, with |X-Y|=|X|+|Y|-1.

In every application |X-Y| is 12 or 14 (small) or 21,22,23 (large), hence not divisible by 5 and automatically aperiodic. Elementary types I,II,III are impossible by sizes, exponent 5, or periodicity. Type IV would require a subgroup of order |X|+|Y|, which is not 1,5,25. Therefore Lev's proper-subgroup alternative gives H of order 5, with each set a union of full H-cosets and a single nonempty incomplete H-coset. In the small case each has one full coset and one incomplete. In the large case each has two full cosets and one incomplete of size 1 or 2. The difference of the incomplete quotient cosets is uniquely represented; every other represented quotient coset in X-Y is full. The small pair quotient support has exactly three H-cosets by Cauchy–Davenport and |X-Y|<15: four or more would contribute at least 3*5+1. The large pair quotient support has all five H-cosets by Cauchy–Davenport applied to 3+3, with exactly one incomplete. For large pairs the H direction is unique for each summand, because any coset of another order-five subgroup meets its two full H-cosets in at most two points and its residual in at most two more, fewer than five. This uniqueness also applies when two different critical-pair edges share a large fiber.

## 5. Small-fiber rigidity lemma

Suppose Q=C_t with t prime, every w_i>=6, and for some nonzero x there is a small critical pair with A_{i+x}-A_i=S_x and |S_x|<15 as in Section 4. The H from that pair gives a three-point image R of S_x in the quotient G/H, lying over x. Write P_i for the image of A_i in G/H. Every P_i has >=2 points. For each adjacent pair along x, P_{i+x}-P_i subset R. Cauchy–Davenport in K/H=C5 forces both P_i to have exactly two points: 3+2 would yield at least four. Thus all P_i have two points, and each adjacent difference equals R.

Two two-point sets in a coset of C5 have three distinct differences precisely when their gaps agree up to sign (four potential differences have a collision only in that case). Since x generates Q, all P_i have the same unordered gap {h,-h} in K/H. Fix h; each two-point set has a unique representation P_i={p_i,p_i+h}. The adjacent difference set is the translate (p_{i+x}-p_i)+{-h,0,h}. The three-point set in C5 has trivial stabilizer, so the common difference set R forces p_{i+x}-p_i to be the same element g of G/H for every i. Going around the t-cycle gives tg=0, while g projects to x of order t. Hence g has order t and P=union P_i is the union of two distinct cosets of J=<g>, transverse to K/H.

At least one occupied H-coset of A is full, supplied by the initial critical pair. Choose its image p in one of the two J-cosets. For each z in J or in the difference of this J-coset and the other, express z=p-(p-z) using the full coset at p and an occupied coset at p-z in P. This realizes the entire inverse H-coset in A-A; symmetry gives the other cross-difference coset. The three distinct J-cosets in P-P therefore have all inverse H-cosets full, giving |A-A|=15t. In particular |S_x|=15, contradiction. Thus such a critical pair is impossible in the stated situation.

Application: the checker confirms every residue for t=5 m=31,36,37 and t=7 m=51,52 has t nonzero fibers with sizes between 6 and 9. Here beta(u,v)=min(15,u+v-1), and |S_0|>=15. For each nonzero x, the average of w_{i+x}+w_i-1 over i is 2m/t-1. At t=5,m=31 this is 11.4, so |S_x|>=12. If |S|<65, symmetry makes the total odd and forces all four S_x to have size 12 (15+4*12=63, any increase by two reaches 65). The maximum pair sum minus one is at least 12 and no greater than 12 by beta, giving a critical pair in that fiber. At the other listed m the average is greater than 13, so every |S_x|>=14. If |S|<15t, some nonzero fiber has size 14, and a pair with w_{i+x}+w_i-1>=14 must attain 14 since otherwise beta would be >=15. This is again a critical pair. In all cases Section 5 excludes it.

## 6. Large-fiber triangle lemma

Suppose three distinct occupied Q-fibers have size 11 or 12 and every edge among them is a large critical pair saturating its respective S_x, or the three fibers have already been shown to have the common large-pair structure with the same H and their pairwise S_x all have exactly one incomplete H-coset. Such a triangle is impossible.

For the first hypothesis, the two-full-line direction is unique for each vertex by Section 4, so the three edges use the same H. In either hypothesis, write the image of a fiber A_i in G/H as {r_i} union (r_i+F_i), where r_i denotes its single incomplete H-coset and F_i is a two-element subset of (K/H) minus {0}, representing the two full H-cosets. For any edge, its pairwise projection difference is all five elements of the appropriate coset, by Cauchy–Davenport (3+3-1=5). Its incomplete S_x coset must be realized only by residual-minus-residual: any representation involving a full H-coset fills it. Therefore that incomplete coset has image r_i-r_j. If F_i and F_j intersect, a full-minus-full pair has that same difference, contradiction. Thus F_i and F_j must be disjoint for all three edges. Three pairwise disjoint two-element subsets of four elements cannot exist.

Apply to all remaining nonsaturation residues:

* t=5,m=56: the checker gives profile (12,11,11,11,11). For every nonzero x, an anchor pair of sizes 12,11 supplies >=22 differences, and |S_0|>=25. If |S|<115, then |S|<=113 by parity; hence every nonzero |S_x|=22. Each other fiber forms a saturated critical pair with the anchor. Its unique H is therefore shared by all five, and every nonzero S_x has exactly one incomplete H-coset. Any triangle satisfies the second hypothesis of the lemma.
* t=7,m=81..84: every residue has maximum size 12 and at least four fibers of size 12. Every nonzero x is the difference of two of those fibers (two subsets of C7 of size >=4 must intersect). Thus |S_x|>=23 and |S_0|>=25. If |S|<165, parity forces |S|=163 and every nonzero |S_x|=23. All pairs among the size-12 fibers are then saturated critical pairs. Choose any three and apply the first hypothesis.
* t=7,m=76,77: every residue has at least six size-11 fibers and no larger fibers. Every nonzero x has a pair of size-11 fibers, so |S_x|>=21 and |S_0|>=25. If |S|<155, then |S|<=153, and among the three nonzero direction pairs {x,-x}, at least two must have |S_x|=21 (minimum total is 151, each increment of one in an unordered pair costs two). In C7 any two distinct nonzero direction pairs can be written {d,-d} and {2d,-2d}: the three pairs are permuted cyclically by doubling. Thus all triples {i,i+d,i+2d} have edges in the two critical directions. At most three of the seven translated triples meet the at most one smaller fiber, so one triple has all vertices size 11. Its three pairs are saturated critical and the lemma applies.

## 7. Saturation and conclusions

In odd G, if z is missing from A-A, it is nonzero and A is independent on each cycle of addition by z. With odd order o=ord(z)<=e, this yields |A|<=(N/o)(o-1)/2<=(N-5)/2. Hence for t=5,m>=61 and t=7,m>=86, every A has full difference set. This eliminates the last residues.

The certificate plus Sections 5–7 prove D>=U at all cardinalities for t=5,7 and at m=e+1 for t=11,17. Lee Theorem 3 provides D<=U. The finite groups C25 x C5 and C35 x C5 are fully settled, not merely at the first gap. The previous odd signed reduction now also applies at every cardinality for those two groups (m>=3: M(m)=min(U(m),U(2m-1)-1), with infinity outside group size), conditional only on that earlier separately reviewable theorem. No increment to the verified-original count. Next question: generalize the 25-level bound and two rigidity arguments to arbitrary prime t and then composite t, avoiding an exponential-in-t enumeration; derive a finite-dimensional piecewise-linear certificate for the first gap. Current literature search confirmed Lee's original theorem/conjecture and the 2018 publication but does not establish priority for these new specific cases.
