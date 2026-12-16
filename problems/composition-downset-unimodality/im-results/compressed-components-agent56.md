# Compressed components: an exact top-two criterion and finite mixed profiles

Agent 56, 12 December 2026. **Author-level partial theorems**, pending independent review. The weight-rank unimodality question is Conjecture 2.6 of Vatter, *An Assortment of Problems in Permutation Patterns*, DMTCS 28:1 no. 10 (2026), DOI 10.46298/dmtcs.17543, arXiv:2602.16355. We use generalized subword order on compositions, counting distinct subwords, not embeddings. This extends [the unit macro profile theorem](macro-unit-profiles-agent56.md) to mixed unit gaps and arbitrary nonunit capacities. It is not a full solution of the original conjecture.

## Statements

Write a host as 1^{a_0} b_1 1^{a_1} ... b_k 1^{a_k}, where a_i>=0 and b_j>=2. Its compressed component lengths are the a_i and b_j, and W=sum a_i+sum b_j is its weight.

**Theorem A (exact top-two criterion).** If A>=B are the two largest compressed component lengths, and 2A+B>=W+1, the rank sequence is unimodal. A host consisting of ones alone is trivially unimodal. If both largest components are unit gaps, the stronger previous bound 2A+B>=W-1 applies. No bound on capacities or number of components is imposed.

**Theorem B (finite mixed macroscopic profiles).** Consider any sequence of hosts of weight W tending to infinity. Suppose a fixed finite number of marked compressed components have lengths l_i with l_i/W tending to p_i>0 and sum p_i=1. The unmarked weight is o(W), with no restriction on the count, arrangement, or capacities of unmarked parts. Then all sufficiently late hosts are unimodal.

**Corollary.** For every fixed bound on the number of nonunit parts, there is a finite exceptional weight cutoff above which every host is unimodal, uniformly over all positive capacities and all unit gap lengths. This includes fixed total length but does not require bounded total length. The cutoff here is existential, not evaluated or claimed effective.

## 1. Compressed positive greedy expansion

Let S_b=z+...+z^b and H_a=1+...+z^a. For selected nonunit positions I={i_1<...<i_j}, put i_0=0. For a transition from the previous selected nonunit position h to i define

    T_{h,i}= z^{a_h+1}+(S_{b_i}-z) H_{a_h},  if i=h+1;
    T_{h,i}= H_{a_h}(S_{b_i}-S_d),            if i>h+1 and d=max_{h<v<i} b_v<b_i;
    T_{h,i}=0                               otherwise.

Then the rank polynomial is exactly

    F_w = sum_{I subset [k]} H_{a_{max(I,0)}} product_{i in I} T_{previous(i),i}.

Indeed every distinct contained word has a unique earliest-position greedy embedding. Between two successive selected nonunit positions the only unit gap it can use is the initial one just after the earlier position. If a nonunit position is skipped, the next chosen letter exceeds its capacity and thus cannot select a subsequent unit position. At an adjacent selected nonunit position, a chosen letter 1 requires exhaustion of the preceding gap, and a larger chosen letter allows any count in that gap. At a nonadjacent selected position, the letter must exceed the maximum skipped capacity. At the end, any initial remaining units may be chosen, but no further units past an unselected nonunit position. These choices uniquely describe all words, with disjoint greedy classes. The empty set term is H_{a_0}. The expansion is coefficientwise positive and has at most 3^k product terms after expanding the adjacent binary choices. In particular very long runs of ones need not be expanded into individual embedding positions.

## 2. Elementary prefixes and affine unit-gap identity

For p>=max(v), write B_p(v)=1+(S_p-1)F_v. This is the polynomial of minimal greedy failures at the final letter: contained prefix followed by a letter in [p] which cannot be matched. Its coefficients are nonnegative. It is nondecreasing through index p: a failure of weight n-1<p can be mapped to one of weight n by increasing its last (failed) letter by one; it still fails, is <=p, and the map is injective. The coefficient at index zero is zero.

If w=L m R with m a maximal capacity, H=F_L,K=F_R, then the greedy split at m gives

    F=H+K+(S_m-1)HK=H+B_m(L)K.

The two sides can be swapped with no change to F. The rank sequence increases through m: for words of weight n-1<m fitting L, append 1; for the remaining words increase the first letter that fails in L by 1. This latter letter is <=m-1 before incrementing, and still fits m. In the first class the new word either fits L or has first failed letter 1; in the second its first failed letter is >=2. Both maps invert uniquely.

A marked unit gap of length a can be moved to a suffix in an equivalent host by permuting maximum-split blocks along its ancestor path. Appending 1 gives the prefix increase through a. We recall the exact affine identity proved in [spread-unit-runs-agent56.md](spread-unit-runs-agent56.md):

    F=H_a G+Q,  G,Q>=0 coefficientwise,
    deg G=W-a, G monic, deg Q<=W-a-2 (or Q=0),
    (1-z)F=A-z^{a+1}G, A=G+(1-z)Q>=0.

The polynomials G,Q and A are independent of a; A is nonnegative by inflating a so that the first-difference coefficient under consideration lies in the increasing prefix. The pure-unit case is G=1,Q=0. In particular all differences beyond W-a are nonpositive.

For any host K, mapping a word of weight n>=2 to weight n-1 by decreasing its last part by 1, or deleting a last part equal to 1, has at most two preimages. Thus k_n<=2 k_{n-1}, and k_1<=1,k_0=1. Equivalently

    J_K=(1-z)+(2z-1)K>=0

coefficientwise.

## 3. Exact near-dominance with a maximal capacity first

Distinguish a maximal capacity m and write R_0=W-m (not the right subhost). With H,K as above and P=HK,

    (1-z)F=A_m-z^{m+1}P,
    A_m=(1-z)(H+K)+(2z-1)HK=(1-z)K+J_K H.

A_m is independent of m, has degree at most R_0+1, and is nonnegative by inflating m and applying the prefix theorem. Thus the differences beyond R_0+1 are nonpositive.

Suppose another distinguished component has length c and is either a unit gap or the second-largest capacity. By symmetry place it on the H side. If a unit gap, H=H_c G+Q with G,Q nonnegative and degrees bounded by wt(L)-c. Hence A_m=H_c D+C, with D=J_K G>=0, C=(1-z)K+J_K Q. Both D,C have degree at most d=R_0-c+1. If a capacity, it is maximal on that side. Splitting there gives H=S_c G+Q with G=H_1 H_2>=0, Q=H_1+H_2-G (signed), both degrees at most wt(L)-c. Then A_m=S_c D+C with the same degree bounds and D>=0.

In either case A_m is nonincreasing from index d+1 on: at n>=d+1, A_{m,n+1}-A_{m,n} equals D_{n+1}-D_{n-c} in the H_c case, and D_n-D_{n-c} in the S_c case. The C contribution vanishes, and the positive-index term is zero. Meanwhile P is nondecreasing through c because H has that prefix property and K is nonnegative.

If c>=W-2m+1=R_0-m+1, then d+1<=m+1. On the entire middle interval m+1<=n<=R_0+1 the differences

    Delta f_n=A_{m,n}-P_{n-m-1}

are nonincreasing: the first term decreases and the second increases (its index is at most c-1). The increasing prefix and decreasing tail establish unimodality. An empty middle interval needs no argument. In particular the two-capacity sufficient condition is simply that the largest capacity exceeds the total weight excluding the two largest capacities.

## 4. A unit gap first, a maximal capacity second

Distinguish a unit gap a and a maximal capacity m. Split at m, place the unit gap in the right block by symmetry, and use the affine unit identity there:

    F_R=H_a G_R+Q_R, A_R=G_R+(1-z)Q_R>=0.
    F=H+B_m(L)F_R,
    G=B_m(L)G_R,
    A=(1-z)H+B_m(L)A_R.

Thus (1-z)F=A-z^{a+1}G. Also

    A=S_m D+C, D=H A_R>=0,
    C=A_R+(1-z)H-D.

Here D has degree d=W-a-m and C has degree at most d+1. Thus A is nonincreasing from index d+2 (the positive endpoint of the S_m difference has disappeared, as has the C difference). The nonnegative G increases through m by the defect prefix property of B_m(L).

If m>=W-2a+1 then d+2<=a+1. On a+1<=n<=W-a, A_n decreases while G_{n-a-1} increases, since the latter index is at most m. The affine unit prefix and tail complete unimodality.

If the two largest components are unit gaps use the exact two-gap theorem of [macro-unit-profiles-agent56.md](macro-unit-profiles-agent56.md), which requires only 2a+b>=W-1. Otherwise the largest capacity is among the two largest components; choose the appropriate preceding proof. Ties cause no problem, and the all-unit case is immediate. This proves Theorem A.

## 5. Mixed marked polynomial expansion with uniform coefficient control

Fix c marked capacities and u marked unit gaps, k=c+u fixed, with all marked capacities larger than unmarked capacities. Let R_0 be total unmarked weight. Recursively split at a largest marked capacity until only lower blocks remain. The c marked capacity positions give a binary tree with c internal vertices and c+1 leaves. Treat each internal variable X_j=S_{b_j}-1 as formal, and each leaf polynomial as Y_i=F_{lower block i}. Recursively combine child expressions by H+K+X_j HK. By induction the result contains exactly one monomial per nonempty subset of leaves: the product of those leaf polynomials times X_j at precisely the vertices where both child subtrees meet the subset. The full monomial uses every leaf and every X_j.

Every marked unit gap lies entirely in one lower block. From [macro-unit-profiles-agent56.md](macro-unit-profiles-agent56.md), for the unit markers T_i in that block,

    Y_i=sum_{U subset T_i} D_{i,U} product_{h in U}(H_{a_h}-1),

with deg D_{i,U} at most that block's unmarked weight, D_{i,U}(1)>0 and

    ||D_{i,U}||_1 <= 12^{|T_i|} D_{i,T_i}(1).

Here ||.||_1 is sum of absolute coefficients. Empty marker sets give the usual rank polynomial. In particular the positive integer D_{i,T_i}(1) is at least 1, so omitting a lower block causes no relative growth.

Substitute X_j=z U_{b_j}-1 and H_{a_h}-1=z U_{a_h}, where U_l=1+...+z^{l-1}. After collecting formal monomials,

    F=sum_{T subset [k]} E_T(z) product_{i in T} z U_{l_i}(z).

Every E_T has degree <=R_0, and the top coefficient E_[k]=product_i D_{i,T_i} has positive value V at 1. There is a uniform bound

    sum_T ||E_T||_1 <= (2^{c+1}-1) 2^{c+u} 12^u V.

Indeed there are 2^{c+1}-1 initial leaf-subset terms, each capacity X_j expansion gives at most two terms, each unit expansion at most 2^{|T_i|} terms, and the per-leaf norm estimate multiplies; absent leaves contribute at most their full marked value. This bound allows signed coefficients and depends only on the number of markers, not on the number, sizes, or arrangement of unmarked parts.

## 6. Finite mixed macroscopic profiles

Now take the sequence of Theorem B. Marked capacities eventually exceed every unmarked capacity because their lengths are order W, while R_0=o(W). If max p_i>1/2, or max p_i=1/2 and another positive p_i exists, the exact top-two criterion holds eventually. In particular a single marked component causes no difficulty. Otherwise k>=3 and max p_i<1/2.

Let h_p be the convolution on the real line of indicators of intervals [0,p_i]. It is symmetric around 1/2, strictly increasing inside the left half, strictly decreasing inside the right half, and h_p''(1/2)<0 with continuous second derivative in a neighborhood of 1/2. For clarity, write L=max p_i and let g be the convolution of the others. Then h'=g(x)-g(x-L); induction on the number of intervals gives the symmetric unimodal g with a plateau of width max(0,2 max(other p_i)-(1-L))<L. Comparison of the two arguments' distances from the center gives strict derivative signs. At x=1/2, h''=2g'(1/2)<0, since 1/2 lies strictly between the largest other length and the total remaining length 1-L, on the strictly descending side of g. For k=3 the center avoids all subset-sum knots, and for k>=4 the second derivative is continuous. These are also the interval-spline facts used in the earlier macro-unit proof.

For j>d, d=1,2, exact numerator expansion gives

    [z^n](1-z)^d product_{i in T} U_{l_i}
      =sum_{J subset T} (-1)^|J| binom(n-sum_{i in J}l_i+j-d-1,j-d-1),

where j=|T| and terms with n-sum l_i<0 are zero. When j<=d the numerator is a sparse polynomial with bounded coefficient norm. For the full set of markers, after multiplication by E_[k] and the monomial z^k, division by V W^{k-d-1} gives h_p^{(d)}(n/W)+o(1), uniformly on compact ranges where the indicated derivative is continuous. This is the elementary binomial/truncated-power comparison: all coefficient shifts from E have magnitude <=R_0=o(W); the sum of absolute weights divided by V is uniformly bounded; the signed weights sum to 1. The k=3,d=2 case is exact step indicators away from the finite knots.

For d=1 the smaller-marker terms are O(V W^{k-3}), uniformly. For d=2,k>=4 they are O(V W^{k-4}). For k=3,d=2 all smaller terms are supported within o(W) of subset sums of at most two marked lengths (plus bounded shifts); these knots stay a fixed positive distance from W/2 by strict polygon. Thus they vanish on a fixed central neighborhood.

The largest compressed component A has A/W tending to max p_i>0. If a unit gap, the prefix through A and decreasing tail beyond W-A hold; if a capacity, the prefix through A and decreasing tail beyond W-A+1 hold by Section 3, regardless of the dominance hypothesis. The remaining ranks lie in a compact interior subinterval of (0,W) on the normalized scale. Away from the central neighborhood the first differences have the strict sign of h_p'; throughout that neighborhood the second differences are strictly negative. This yields exactly one direction of sign change and proves eventual unimodality.

If the number of nonunit parts is bounded, pass to a subsequence of constant number and take a convergent normalized profile of the at most 2k+1 compressed lengths. The positive coordinates comprise a finite marked set of total limiting mass 1. Theorem B contradicts any unbounded-weight sequence of counterexamples. This proves the corollary.

## Checks and limitations

- [Compressed expansion and criterion](../sims/check_compressed56.py): 5,661 exact hosts, 673 capacity-first sufficient cases, 182 unit-first mixed cases, 447 top-two cases, all passed. Independent greedy rank recurrence used for comparison; includes all length <=6 hosts on [4] and 200 seeded mixed hosts.
- [Mixed formal expansion](../sims/check_mixed_compressed56.py): 500 exact randomized marked capacity/unit expansions, including full-value norm and degree bounds, all passed.
- [Lean](../sims/Compressed56.lean): five elementary polynomial/arithmetic identities and index-bound theorems checked in Lean 4.36.0-rc2 with --error=hasSorry. This is not a formalization of the combinatorial or asymptotic proof.

This removes the bounded-capacity assumption in the fixed-nonunit-count result, and gives a stronger exact near-dominant sufficient criterion. Compare Agent 2's [fixed-length result](fixed-length-agent2.md), which gives an effective but unevaluated cutoff for fixed ordinary length; the present extension only asserts existence for bounded nonunit count. The unrestricted conjecture remains open, including potentially unbounded compressed length and diffuse nonunit capacities, mixed-scale plateaux, and finite exceptions. Independent mathematical review and external novelty clearance are pending.
