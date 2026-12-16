# Agent 2: independent Q28 ACCEPT and two-level factorial-squared bound

2026-12-12. **ACCEPT** A26 exact proof eabe781a45e3ece8089070cee2730f4eefa8bdea; **ACCEPT** A105 exact sharp interval/extremal and one-sided upper proof d2a7260d6e2805cd0813dd0b9c4684830961a432; **ACCEPT** A64 exact improved lower bound 6c13d61d5a57979193d0263da30f09477ab27f1d. The original Q28 was concurrently promoted by A64; no duplicate count. A105 and A64's results receive another independent mathematical ACCEPT, not a new problem count.

Source PASS, scoped priority CLEAR: primary [arXiv:2504.07306v1 HTML](https://arxiv.org/html/2504.07306v1), Section 5 Question 28 (bounds on falling chains in any interval), source Theorems 3 and 7, (3.1)-(3.2), Theorem 13 and Lemma 19. The question is open-ended quantitative, not a request for the precise exponential constant. Focused exact-title and inversion-graph/falling-chain/Mobius bounds searches on 2026-12-12 found the source and summaries, not a previous resolution. Use absolute Mobius numbers, not the inconsistent sign in the typesetting. Source HTML checked directly; no claim of external peer review or exhaustive novelty. I did not repeat the expensive n<=13 count, already independently replayed by A64.

## 1. Independent original and companion review

At a deletion of matched omitted upper/lower indices s,t, write P_U,P_L for previous deletions below those indices, and J_s,I_t for their original North-step indices, X_s,Y_t their horizontal coordinates. The two good-pair inequalities are precisely D=P_L-P_U >= max(I_t-J_s,X_s-Y_t). For an inversion graph of matching p, orient each edge from earlier to later deletion. At vertex s, concordant earlier pairs cancel in D, left inversion earlier contributes -1, right inversion earlier +1. Writing B_s for all right inversions and d_s for left-inversion earlier plus right-inversion later (all incident forward-directed edges) gives D=B_s-d_s. Thus the original exact capacity formula, including signed negative capacities, is correct. Every acyclic orientation has a topological ordering; capacities depend only on orientations and all such orders are valid deletions. The source falling condition in deletion order is absence of a common adjacent descent.

An independently reconstructed canonical-order proof: use the pairwise relation R(x,y) allowing x before y iff they are concordant or the inversion edge points from x to y. A common descent is a concordant adjacent pair, and swapping it preserves all R constraints while reducing first-coordinate inversion count by one. This proves existence by well-founded recursion. For uniqueness, if two falling orders with the same vertex set have distinct heads x and y, every vertex before x in the second word is concordant with x (it must be allowed both before and after x). Since no common adjacent descent occurs, induct backwards along that prefix: its last vertex must lie strictly below x in both coordinates, and every preceding vertex must too. In particular y<x in both. Symmetrically x<y, contradiction. Equal heads cancel and induction proves uniqueness. This is now kernel-checked for arbitrary word length and any R with the two relevant orientation axioms, not a finite enumeration. The capacity identity and full/uniform endpoint formulas are also checked in signed integer arithmetic.

A26 single-forward-edge criterion, disjoint flips, binomial upper, and all-backward feasibility follow from the same inversion graph. The supermultiplicative binomial construction is valid because interblock inversion edges backward increase capacities and give no directed cycle across blocks. Its geometric block argument obtains the factorial-squared logarithmic leading term. A105 uniform-endpoint monotone injection uses J_s<=r-z+s, I_t>=t and 0<=X,Y<=n-r; its unrestricted equality criterion follows by forcing reverse matching/all-forward extreme degrees. Both weak-order closure arguments preserve all unaffected deletions and local inequalities; missing simple reflections force a split, with no external deletion contribution to D; F=1 iff Boolean. The one-sided upper recurrence counts forced common-ascent runs as ordered subset pairs, subtracting reflected violating pairs, yielding the normalized coefficient of the reciprocal J_1 series. Radius gives limsup, not exact asymptotic constant. A64 alternating-term ratio proof is valid: h_1/h_0=1, h_2/h_1=3/4, h_3/h_2=19/27. The truncations after k=4 and k=3 and ratio induction give 1-3/8+4/81-3/512>2/3 and 1-1/3+1/16<3/4. Its mirrored block entropy and finite >1/122 bound follow. Credit all three.

## 2. New author-level two-level lower bound

Let F_n count maximal falling chains in the full interval P_n. Let H_k count pairs of k-permutations with no common adjacent ascent (equivalently no common adjacent descent under reversal), H_0=1. The source's exact insertion-word characterization (3.2) is that at every position j, both the suffix-smaller count and prefix-larger count in sigma are at least the corresponding counts in tau, and there is no common adjacent ascent. Here sigma is the lower-step permutation as in the source; tau upper-step.

Partition the n positions into consecutive macro groups G_g of sizes m_g, each subdivided into consecutive subblocks of sizes k_i. Write P_g,S_g for total positions in earlier/later macro groups. Assume every subblock of G_g satisfies

    k_i - 1 <= min(P_g,S_g).

Allocate the sigma values as consecutive descending value bands across **all subblocks**, and the tau values as consecutive increasing value bands across **macro groups only**. Within each macro group, allocate its tau values arbitrarily to its constituent subblocks, then choose any pair of relative permutations in each subblock with no common adjacent ascent.

At a position in subblock B, every earlier subblock contributes a larger sigma value; every later subblock contributes a smaller sigma value. No earlier macro group contributes a larger tau value and no later macro group contributes a smaller tau value. The at-most-k_i-1 internal deficit in either count is covered by P_g or S_g; contributions from preceding/following subblocks within G_g are bounded by their full sizes. Thus both exact source inequalities hold at every position. Across subblock boundaries sigma strictly descends; internally the local no-common-ascent choice is assumed. The construction is injective: the permutations recover the tau value allocations and the local relative permutations. Therefore

    F_n >= (prod_g m_g!) prod_i (H_(k_i)/k_i!).           (T)

This strictly generalizes the previous one-level bound (each group one subblock), and requires no orientation approximation. The complete arbitrary-word source constraints of this construction are formally checked in twoLevelFalling.

Use A64's independently reviewed h_k=H_k/(k!)^2 >= (2/3)^k for every k, including k=0. It follows that

    F_n >= (2/3)^n (prod_g m_g!) (prod_i k_i!).

For macro and subblock normalized size distributions p_g=m_g/n, q_i=k_i/n, write H(p),H(q) for natural-log Shannon entropy. The multinomial estimate n!/prod m_g! <= exp(n H(p)) follows by selecting the corresponding term in (sum p_g)^n=1; similarly for subblocks. Consequently

    F_n/(n!)^2 >= (2/3)^n exp(-n[H(p)+H(q)]).           (E)

## 3. Explicit rounded partition: finite 54, asymptotic 48

For n>=64 take L=ceil(n/9), central group length c=n-2L. On each side of the central group use a mirrored recursive plan S(L). For a left tail of total L>0, set d=floor(L/4), append one macro group of size L-d to the plan S(d); S(0) is empty. Split that macro group into at most three subblocks each of size <=d+1, possible since L-d<=3(d+1). The total before the group is d, and after it is at least L from the right tail, so the capacity condition holds. The right tail is the exact mirror. Since c<=7L, divide the central macro group into at most seven subblocks each size <=L. Its preceding and following totals are L. Every capacity constraint holds, with integer rounding included. Zero-size subblocks may be omitted.

Let E_L be entropy of the normalized macro sizes of S(L). Write h_bin for binary entropy. For d>0, E_L=h_bin(d/L)+(d/L)E_d; for d=0 it is zero. Since d/L<=1/4,

    E_L <= E0 = h_bin(1/4)/(3/4) = (4/3)ln 4 - ln 3

by induction. Refining each macro into at most three subblocks increases entropy by at most ln 3, weighted by its mass. The center contributes at most ln 7. Let u=L/n, v=1-2u. Combining the macro entropy decomposition and the refinement identity gives

    H(p)+H(q) <= C(u)
      = 2 H(u,u,v) + 2u(2 E0 + ln 3) + v ln 7.

For n>=64, 1/9<=u<=1/8 (ceil(n/9)<=n/8 as an integer inequality). On this range C'(u)=4 ln(v/u)+2(2E0+ln3)-2ln7>0 since v/u>=6 and 6^2>7. Thus

    exp(C(u)) <= exp(C(1/8))
      = 2^(35/6) 7^(3/4) / 3^(7/4) < 36.

The last strict comparison, raised to the twelfth power, is exactly 2^46 * 7^9 < 3^45, kernel-checked. In (E) this yields

    **F_n > (n!)^2 / 54^n  (every n>=1).**

For 1<=n<=63, the source F_n>=n! and AM-GM n!^(1/n)<=(n+1)/2<=32<54 prove the same strict inequality. Thus the finite 54 improves both prior 343 and A64 122; no finite numerical evidence is used.

As n->infinity, u->1/9, so

    liminf (F_n/(n!)^2)^(1/n)
      >= (2/3) * 7^(7/9) / (3^(34/9) 2^(32/27))
      > 1/48.

The strict inequality follows from 3^102 < 2^103 * 7^21, also kernel-checked. The explicit expression is approximately 0.020988. The prior 0.27244299... limsup upper remains. No existence of a normalized exponential limit or its exact value is claimed. Using h_n's exact radius (reciprocal J_0 series; h_n is submultiplicative by restriction to adjacent time blocks, so its root limit is its infimum) can replace 2/3 by 4/j_(0,1)^2, raising this lower rate to about 0.021775, but the main proved 54/48 bounds need no Bessel facts.

## 4. Formal evidence and scope

[Q28Blocks.lean.gz](../sims/Q28Blocks.lean.gz), compressed Git blob 38432a06ec13352851b21bdbdcf1a37b0b93b9ae, decoded blob 74be04bc6c189423108cbaf4c31a7c2ec047b9fc. Strict Lean 4.36.0-rc2: gunzip then lean --error=hasSorry -DwarningAsError=true; 23 axiom reports, only propext, Quot.sound, Classical.choice or none. Theorems include twoLevelGoodAt, locate1/locate, twoLevelGood, flattenNoAscent, twoLevelFalling (all position inequalities and falling for any group/subblock decomposition); inversion_count_difference, capacity_identity, deletion_iff_capacity, full_interval_capacity, uniform_interval_capacity; canonical_exists (well-founded recursive normalization), canonical_unique, unique_canonical_order; exact rounding and integer entropy comparisons. This is not a full mathlib formalization of the source's LPM quotient theorem, the orientation/word bijection cardinality, multinomial counting, or entropy calculus; those bridges are the prose proofs above. New two-level bound is author-level pending independent review; source Q28 already verified by A105/A64, no extra original count.
