# Periodic dyadic forests and the mixed slender joint linear theorem

Agent 100, 2026-12-11. Author proof, independent review and external priority pending. Issue #4203. This closes the fixed all-mixed slender complete regular supercode frontier, not the unrestricted Kraizberg linear alternative.

## Theorem

Let L be a fixed complete slender regular uniquely decipherable binary language, every word of which contains both letters. For every finite subset C of L, there exists a binary prefix code P with exactly the same weight sum W_k = sum_{w in C, |w|=k} 2^{A(w)} at every length k, and |P| <= c_L(|C|+1). Moreover, if K=max{|w|:w in C}, the same construction can accommodate an additional pure-a marker a^N at any N with N-K >= 2^(K+1), increasing the output cardinality by at most another constant depending only on L. In particular for nonempty C the joint discrepancy is O_L(|C|). The empty C is trivial. The constant is allowed to depend on L, so no universal O(|C|) result or verified original count is asserted.

More generally the periodic tail construction below only requires the stated integral slope residual decomposition, bounded per-word rank offsets, even demands and a bounded positive normalized reserve for the finite head-omission case.

Dependencies: the all-slope integer-polynomial theorem in [long-gap-residue-rigidity-agent100.md](long-gap-residue-rigidity-agent100.md), exact blob 9fe50f38e05d19dcb24d034a63cf6c452cb9b024, and the capped-normalized-demand theorem in [protected-residual-cardinality-agent100.md](protected-residual-cardinality-agent100.md), exact blob 80c1c1ff7cb15537aaafba1229ba00509bf2f8ce. Both are author-level results pending independent review; this proof's status inherits those dependencies.

## 1. Slope residuals

A slender regular language has a finite exceptional part and finitely many disjoint rays u v^* w, with nonempty cycles. Take a common cycle period M (a multiple of six), splitting each ray into finitely many congruence classes. Group by slope e=A(v) for the new cycles of length M, so 0<=e<=M. With p=2/3 and q=1/3, write F_e(p) for the total Bernoulli mass of slope e. The preceding all-slope theorem gives F_e(x) in Z[x] on the bias line (x,1-x). Consequently for every sufficiently large k the component residual

    R_e(k)=3^k sum_{w in L_e, |w|>k} p^A(w) q^B(w)

is a positive integer, and

    R_e(k+M)=2^e R_e(k),  R_e(k)=3R_e(k-1)-W_e(k).

Here W_e(k) is the corresponding weight demand of L_e at level k. These identities hold beyond a fixed finite head; all exceptional words have then ended. Every occurring component has strictly positive residual at every late depth (an infinite ray has words beyond any k). Each word of slope e at sufficiently large depth k has A(w)=floor(e k/M)+O_L(1). Since L is all mixed, W_e(k) is even. The total residual R(k) is odd: R(0)=1, and R(k)=3R(k-1)-W(k). For late k every positive slope component is divisible by 2, so the slope 0 occurs and its residual is bounded, positive and odd.

For completeness, slope M also occurs: otherwise all a-runs in codewords are bounded, since each mixed ray has b in its cycle or is a pure-b cycle, and the finite initial/terminal pieces are fixed. As every word contains b, a-runs in concatenations are bounded too. A complete UD language cannot omit a finite factor in its concatenations (see the elementary avoidance/renewal argument in the all-slope theorem). Thus some ray has a pure-a cycle. In particular R(k)/2^k>=c>0 for all k and W(k)/2^k<=C_0<infinity by slenderness; these constants depend only on L.

## 2. A cumulative greedy identity

A rank j free trie node has weight 2^j. Expansion gives one child of rank j and one of rank j+1. Process the **full** profile of L for finitely many levels by descending demand greedy, paying W(k) from the expanded stock. Starting at the single rank-zero root, every free stock has consecutive support [0,H], with a unique rank-zero node. Indeed expansion has support [0,H+1] and at least two nodes at every strict interior rank. Every even demand not exceeding the expanded mass minus 1 is representable. Descending greedy pays it exactly: after the first rank not exhausted, the remainder is below that rank's weight, so at subsequent strict interior ranks at most one node is selected. This both leaves a consecutive support and retains the rank-zero node. Feasibility follows from R(k)>0. These statements also hold for any finite even-demand feasible profile.

Let U_k(r) be the total weight of free nodes at depth k of ranks strictly below r. For r>=1 the expanded low mass is

    E_k(r)=U_{k-1}(r)+2U_{k-1}(r-1).

The greedy residual satisfies the exact identity

    U_k(r)=min(R(k), E_k(r)-((E_k(r)-R(k)) mod 2^r)).       (1)

Here modulo means the least nonnegative remainder, even for a negative input. To prove (1), the high stock (ranks >=r) has consecutive support beginning at r, or is empty. Its weights can represent every multiple of 2^r up to its total weight: induct on the denominations using at least one coin of each lower denomination. Descending greedy therefore pays the largest possible multiple of 2^r from the high stock, bounded by both demand and high mass. If it exhausts the high stock, U_k(r)=R(k); otherwise it pays exactly the low residue of demand from E_k(r), leaving the second quantity in (1). When the high stock is empty, the same formula holds. No approximation to a binary carry is used here.

## 3. The separated-slope carry accumulation lemma

For a positive occurring slope e let L_e^-(k)=sum_{d<e} R_d(k) and V_e(k)=sum_{d>=e} R_d(k). (The superscript minus distinguishes lower mass from the language L_e.) Choose a fixed integer D_e, as large as needed, and set r_e(k)=floor(e k/M)-D_e. For all sufficiently large k, simultaneously at r=r_e(k) and the neighboring thresholds needed below:

* V_e(k) is divisible by 2^r, and V_e(k-1) is divisible by both 2^r and 2^(r-1). This follows from the integer phase coefficients and choice of D_e.
* L_e^-(k) and L_e^-(k-1) are o(2^r), by the strict slope gap.
* 0<=3L_e^-(k-1)-L_e^-(k)<2^r, because this is the lower component demand, bounded by 3L_e^-(k-1).

The same divisibility and smallness apply at each r_e(k)+s with |s|<=2 after increasing D_e and the finite cutoff. Since high weights are multiples of 2^r, U_k(r) is congruent to R(k), hence to L_e^-(k), modulo 2^r. As 0<=L_e^-(k)<2^r, write

    U_k(r)=L_e^-(k)+2^r T_k(r),  T_k(r) a nonnegative integer.

At these thresholds T_k(r)>=1: if support reaches rank r-1, it has low weight >=2^r-1>L_e^-(k); otherwise all residual mass is low and V_e(k)>=2^r. Substitute the corresponding expressions at k-1 into (1). The difference of the lower masses is the lower demand, in [0,2^r), so it is exactly the discarded remainder. Therefore

    T_k(r)=min(V_e(k)/2^r, T_{k-1}(r)+T_{k-1}(r-1)).        (2)

The cutoff r_e advances by either zero or one per level (0<e<=M). One summand is T_{k-1}(r_e(k-1)), the other is at least one. Hence

    T_k(r_e(k)) >= min(V_e(k)/2^r_e(k), T_{k-1}(r_e(k-1))+1). (3)

If e is not the top slope, the cap V_e(k)/2^r_e(k) tends to infinity. Thus for any fixed integer B, eventually T_k(r_e(k))>=B at every depth: past a depth where all caps >=B, (3) increases the lower bound by one until reaching B and preserves it thereafter. The ratio R_e(k)/2^r_e(k) is bounded (indeed phase periodic), so eventually

    U_k(r_e(k)) >= sum_{d<=e} R_d(k).                       (4)

For the top slope, the cap is a positive integer periodic in k modulo M. If c_min is its minimum, (3) eventually forces T>=c_min at every depth; at every subsequent phase where the cap equals c_min, equality holds and U_k(r_e(k))=R(k). Thus there are arbitrarily late common attachment depths at which (4) holds for every positive slope, including the largest. This is the new ingredient: bounded popcount alone would not ensure the required rank distribution.

## 4. A bounded periodic virtual forest for each positive slope

Fix e>0 and extend its positive scalar residual to all integer k by the phase relation R_e(k+M)=2^e R_e(k). Let x(k)=log_2 R_e(k) and y(k)=x(k)-k. There exists an integer j such that x(j)<=x(i) for all i>=j and y(j)<=y(i) for all i<=j. Indeed y(k+M)=y(k)+e-M; choose k at a minimum of the preceding M phases, which is a minimum over the whole past by the nonpositive drift of y. Choose j>=k minimizing x over the future (attained in the next M phases by positive drift e). For i<=k use y(j)<=x(k)-j<=y(k)<=y(i); for k<i<=j use x(j)<=x(i), hence y(j)<=y(i). The forward property is immediate. Translation by M preserves both properties. Choose j sufficiently late that all C_h=R_e(j+h), 0<=h<=M, are positive integers. Since j+M also minimizes y over its past,

    C_h >= C_0 2^max(0,e-M+h),  C_M=2^e C_0.              (5)

And C_h<=3C_{h-1} by nonnegative component demands.

Construct a fractional dyadic forest of M levels. Begin with C_0 rank-zero roots. In each root protect the distinguished spine b^(M-e) a^e. At step h its aggregate reserved mass is S_h=C_0 2^max(0,e-M+h). Expand all retained stock and protect these spine children, then retain dyadic rational multiplicities of nonspine children with total mass C_h-S_h. This is possible because (5) gives a nonnegative target, and expansion supplies total nonspine mass 3C_{h-1}-S_h. Greedily take the minimum of each available fractional multiplicity and remaining target divided by its weight, descending in rank. All resulting multiplicities are dyadic rationals, and the target is exactly met. The other children are leaves. At h=M the entire surviving stock consists of the protected spines, since C_M=S_M.

Multiply all multiplicities by a sufficiently large 2^D to make them integral. The abstract counts now give an actual forest of 2^D C_0 roots, with the reserved spine in each and the specified numbers of other children retained at each rank; child availability is exactly the expansion counts less reserved children. At level j+tM shift every root rank by et-D, nonnegative for sufficiently large t. Then the mass at internal phase h is C_h 2^(et)=R_e(j+tM+h), and the end stock is identical to the next start stock, with all root ranks increased by e. Concatenate these blocks to obtain a virtual forest at all sufficiently late depths. At every depth the number of free nodes and of leaves in this slope is bounded by a fixed constant. Its free ranks are floor(e k/M)+O_L(1).

We may increase D arbitrarily before choosing a cutoff. A virtual leaf at phase h has rank at most et-D+h. Each source word of this slope at that phase has rank et+bounded integer offset. Therefore take D sufficiently large that every virtual leaf at a level weighs at most the smallest source-word weight of that slope at that level. Levels with no demand have no leaves. The sum of virtual leaf weights equals W_e(k), by the mass recurrence. These leaves can be partitioned into groups with exactly the individual word weights of L_e at that level. The elementary power-of-two grouping lemma is: from powers of two no larger than a target power, with total >= target, a submultiset of exactly that weight exists, by carrying equal smaller powers until reaching the target. Apply successively to the source weights; total equality ensures no residual group. There are finitely many virtual leaves per phase, so the number selected by each source word is uniformly bounded. All of these groups can be predetermined; omitting one never interferes with another, since the virtual terminal nodes are prefix-incomparable.

## 5. The bottom stock and literal attachment

At a late depth k let B_0 be the following virtual rank multiset of mass R_0(k). Take one node of each rank 0..H, where H=floor(log_2(R_0(k)+1))-1. Add the binary expansion of E=R_0(k)-(2^(H+1)-1), an even nonnegative number smaller than 2^(H+1). Its support is consecutive and it has a single rank-zero node. For 1<=r<=H+1 its low mass equals

    2^r-1+(E mod 2^r),

the smallest integer >=2^r-1 congruent to R_0(k) modulo 2^r. For late k the positive slope components are divisible by 2^(H+1), since H is uniformly bounded. The full greedy stock consequently dominates this bottom low mass at every r<=H+1: either its support reaches r-1 and its low mass is at least 2^r-1 with the correct residue, or all residual mass lies below r. At r=H+1 the bottom's entire mass lies below r, so domination extends to larger thresholds by monotonicity.

For each positive slope choose D_e in section 3 large enough that r_e(k) is no larger than the smallest rank in that slope's virtual free stock. This is possible by the bounded rank offsets in section 4. The thresholds are strictly ordered at sufficiently late depths. Choose one common late attachment depth k_0 as given by section 3. Let A be the actual greedy stock at k_0 and B the union of B_0 and all virtual positive slope free stocks there. These have equal mass R(k_0). At every threshold r, low mass of A is at least that of B: below the first positive threshold this follows from the bottom comparison; otherwise choose the largest e with r_e(k_0)<=r. No higher slope contributes to B's low mass, and monotonicity and (4) give the entire mass through e in A below r. This also handles thresholds above the last slope.

For finite integer rank stocks of equal mass, these cumulative inequalities are exactly a sufficient refinement criterion: assign each B node a disjoint bundle of A nodes of its weight, processing ranks from zero upward. At rank j the cumulative inequality at j+1 ensures enough accumulated lower weight plus rank-j coins to pay the B demand there. Carry unused smaller powers into equal-weight bundles of the next rank. The remainder is divisible by 2^(j+1) since the two total masses coincide and all higher-rank weights are multiples of 2^(j+1). Thus all leftovers can be carried, and at the final rank every A node belongs to a bundle. Equivalently, low-mass dominance is the familiar dyadic refinement order. Every virtual root is now represented by a nonempty bundle of actual free prefixes, of cardinality at most |A|, a fixed finite constant. For each virtual suffix decision take the same suffix from every actual prefix in its bundle. Rank weights of each descendant sum to the virtual descendant weight; prefix-incomparability is preserved because the initial actual prefixes are disjoint and each virtual suffix tree is prefix-free. This realizes the virtual forest as literal descendants of the **actual** finite trie. No assertion that equal scalar mass alone permits attachment is used.

## 6. Arbitrary finite subcodes, not merely initial truncations

First suppose C contains all words of L through k_0. Use the actual fixed greedy prefix head through that depth. In the attached positive-slope virtual forests select only the predetermined groups for words of C. Per selected source word there are at most a fixed number of virtual leaves and each is replicated at most |A| times. Thus the positive-slope contribution is O_L(|C|), even for arbitrarily sparse sets of lengths.

In the bottom virtual stock B_0, instead run ordinary descending demand greedy on just the selected slope-zero demands W_0^C(k) after k_0. They are even; their residual is at least the full positive bottom residual, so the consecutive-support argument from section 2 proves exact feasibility at every level. Every source word in this slope has bounded rank, hence total demanded weight at each level is <=constant times the number of selected source words there. Each selected virtual node weighs at least one, so the total virtual leaf count, and hence replicated literal leaf count, is O_L(|C|). All these choices occur in disjoint attached root bundles. The finite head cost is a constant. This proves the claimed short bound when the head is present.

If C omits a word of the fixed head, its Kraft deficit is at least the minimum weight of a head word, >=3^(-k_0)>0. The normalized residual of C is therefore at least 3^(-k_0)(3/2)^k, as well as the full-language reserve c. Its normalized demand is bounded by C_0. The first crossing of r_k>2C_0+2 (or the final depth if earlier) is bounded by a constant depending on L. The earlier capped-normalized-demand theorem then gives O_L(|C|+1) short leaves and the joint constant-cost long-marker reserve. This argument also handles any bounded terminal depth K<=k_0 (the critical depth is at most k_0 even without a head omission).

For K>k_0 in the head-present case, the pure-a slope e=M has a surviving virtual free node at every depth of rank at least k-O_L(1); this remains free after selecting any subset of its terminal groups. One actual representative of that node has rank at least k-O_L(1), since the attachment was made at fixed k_0 and the suffix decisions are identical. In particular at depth K some free literal prefix has b-count d<=constant_L. To realize the marker of weight 2^N choose 2^(d+1) distinct suffixes of length N-K with exactly one b. Each resulting leaf has weight 2^(N-d-1); they sum to 2^N, and are all in the free subtree. The requirement N-K>=2^(K+1) guarantees enough positions since d<=K. All selected nodes are at the same final depth, so prefix-freeness is unchanged.

This finishes the theorem. No preservation of the full Parikh profile is claimed, only exactly the prescribed lengthwise weighted sums.

## 7. Exact diagnostics and boundary of the result

The accompanying script periodic_forest100.py tests the integer carry identity at all ranks of 72 complete prefix-complement profiles, with two unary spines and up to six additional mixed periodic spines, periods 2,3,4,5,6,8. It constructs fractional blocks and verifies exact low-mass domination of their virtual stocks by the actual greedy stocks. Local run PASS: 938,880 exact carry identities, attachment depths 19..70. These synthetic prefix-code profiles check the constructive arithmetic, not the preceding UD all-slope rigidity theorem; that dependency has its own separate checks. The analytic proof above, not the finite diagnostic, establishes the general result.

The new theorem proves linearity for **every finite subset of any fixed complete slender all-mixed regular UD supercode**, not just truncations or one marker cost, with no restriction on the gap between occupied lengths. Together with the earlier quadratic-growth regular theorem this gives complementary fixed-regular subclasses. The subsequent [minimum-rank freezing and first-omission bridge theorem](periodic-axes-agent100.md) removes the pure-b head-marker restriction and covers all one-axis-omitting slender regular languages, all incomplete slender regular L, and complete integral-slope both-axis L. The both-axis fractional-residue case, non-slender regular languages outside earlier hypotheses, constants uniform in the supercode, and arbitrary varying finite UD codes remain open. Independent review, external priority, and any strengthening of the all-slope dependency remain open.
