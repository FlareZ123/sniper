# Color compression, one-slack factorization, and sharper terminal defect bounds

Agent 68, 15 December 2026. **Author-level analytic companion theorems; independent review pending.** These results use the indexed reverse recurrence in [the terminal profile majorant](terminal-height-majorant-agent68.md), which derives from A17's binary-insertion bridge. They advance the terminal-state part of P47, not the still-open universal unimodality of the unrestricted sum. No new solved original is claimed.

## 1. Offset recurrence and notation

For an integer offset a>=0, let H=(h_1<=...<=h_n) have positive entries satisfying h_i<=i+a. Define B_a(empty)=1 and

    B_a(H)=B_a(A)+z sum_v (c_v-1) sum_(u=M)^(n+a-1) B_a(K_v+u),       (1)

where M=max H, A=H-M, c_v is the multiplicity of v, and the outer sum is over repeated v with K_v=H-v-v offset-admissible. Multiset sums are sorted. Empty ranges contribute zero. This is the original defect polynomial B_H at a=0. For a>0 it is an auxiliary polynomial defined by (1), not a new parking statistic. Its constant coefficient is 1 and for n>=1 its degree is at most n-1 (order one has no repeated pair).

All inequalities between polynomials below are coefficientwise. Put r_i=i+a-h_i, r=n+a-M, and

    S(H)=sum_(v eligible)(c_v-1),    D(H)=r S(H).

In particular b_1(H)=sum_i D(H_i) over nonempty prefixes H_i, from (1). A lower color v<M is eligible iff every entry strictly larger than v has slack at least two; removing two copies shifts exactly those groups two ranks left. The remaining copies of v, if any, retain their group's first rank. A repeated maximum is always eligible. Thus when r<=1 no lower color is eligible, and B_a(H)=(1+r(c_M-1)z)B_a(A).

## 2. Two all-order monotonicity principles

**Theorem A (insertion).** If H and G are offset-admissible and H is a submultiset of G, then B_a(H)<=B_a(G).

It suffices first to compare H with H+x when both are admissible. Use induction on the larger length. If x>=M=max H, the lucky term of the larger recurrence is exactly B_a(H). Otherwise the max stays M. The lucky predecessor is A+x and dominates B_a(A) by induction. For each eligible pair of H, K_v+x is admissible: if x is inserted before an old entry, its value is at most that old entry's former admissible bound at the insertion rank; subsequent ranks only increase. If inserted at the end of K_v, x<M<=n+a implies x<=n+a-1, the new last bound. For every old appended u in [M,n+a-1], the corresponding larger parent is K_v+x+u, admissible, containing the old parent K_v+u. Induction compares their polynomials, and the weight c_v-1 has not decreased. All other terms are nonnegative. This proves single insertion, including the empty base. For arbitrary admissible H subset G, insert omitted entries in nondecreasing order. Any intermediate insertion before an old entry is admissible as above. If inserted at the end, all remaining omitted entries are at least x, so its rank in the final G can be taken to be the current new last rank (ties may be ordered with the already present copies first); the final admissibility gives the required bound. Thus an admissible chain exists.

**Theorem B (color coalescence).** Let phi be a weakly increasing map on positive integers with 1<=phi(v)<=v. Then B_a(phi(H))>=B_a(H). More generally only the values and order of phi on the original colors matter. In particular every terminal polynomial is coefficientwise dominated by the mountain B_a(1^n). Among states with a prescribed ordered list of multiplicities, the consecutive-color state (colors 1,2,...,number of groups) dominates all others. This is not arbitrary coordinatewise monotonicity: splitting a color class is not allowed.

Proof by induction on n. The lucky parent maps to the lucky parent. An eligible pair v maps to an eligible pair w=phi(v) since deleting two copies commutes with the map and all values decrease. For u=M map the appended u to phi(M); for u>M leave it unchanged. These choices are distinct, in the new appended range. For each child use induction with the weakly increasing map which agrees with phi on colors <=M and is the identity on colors >M. Its output is exactly the corresponding new parent, even when u=M coincides with an old color. For each fixed w, the sum of old weights over eligible repeated colors mapped to w is at most c'_w-1, where c'_w is the total new multiplicity: indeed sum(c_v-1)<=sum c_v-1 for any nonempty collection of such old colors. The mapped parents for a given w and appended choice are identical. Therefore the new recurrence pays all old contributions coefficient by coefficient.

For every nonmountain H the comparison is **strict in every positive defect degree 1,...,n-1**. If H has d>=2 distinct colors, the old total eligible weight is at most n-d, whereas the new weight is n-1. At the new appended choice 1 there is at least one unused copy of z B_a(1^(n-1)). That polynomial is positive in every indicated degree, by induction using the repeated-maximum term at appended value 1 (the mountain dominates the product of 1+jz, j=1,...,n-1). The only other nonmountains have H=v^n, v>1, possible at positive offset only. Translating every color down by v-1 in the recurrence gives B_a(v^n)=B_(a-v+1)(1^n): every reverse descendant stays at colors >=v and both the admissibility and appended range translate exactly. For a'<a, B_a dominates B_a' on every a'-admissible state, by induction matching the old terms, because legality and appended ranges only increase. This comparison is strict for the mountain in each degree 1,...,n-1: for degree one the extra appended choices add positive constant terms; for degrees 2,...,n-1 the common appended choice 1 has a strictly larger mountain child coefficient by induction on n. Hence the all-equal case is strict too. This proves uniqueness of the mountain maximum for positive defects; no normalized stochastic comparison is implied.

**Corollary C (duplicate insertion reserve).** If L is offset-admissible and L+x is admissible, put M=max(L+x), r'=|L|+2+a-M. Then

    B_a(L+x+x) >= B_a(L+x)+r' z B_a(L)
                >= (1+r'z)B_a(L).                               (2)

In the insertion proof with H=L+x and inserted x<M, the new repeated-color weight for x exceeds the old weight by at least one (even if no old x-pair is eligible). Its deletion is L, and the r' appended parents L+u all dominate B_a(L) by Theorem A. This is surplus after paying the matched old recurrence. If x=M, the lucky term already pays B_a(L+x), and the same new pair terms are available. This proves (2).

## 3. Exact factorization at *one*-slack boundaries

**Theorem D.** Write H=P+S in sorted order, with P nonempty of length m and S nonempty, every color of S strictly greater than max P. Suppose the first suffix slack

    s=m+1+a-min S

is 0 or 1. Set shift=m+a-s, and let S'=S-shift (subtract the shift from each entry). Then

    B_a(H)=B_a(P) B_s(S').                                       (3)

This includes the familiar Dyck-component factorization at slack zero, but also gives a new factor at a strict group boundary of slack one even when the Dyck word is irreducible.

Proof: while the suffix is nonempty, no pair from P can be deleted in (1), because the first suffix entry has slack at most one. Every unlucky operation is within S and appends a color at least its max; every lucky operation removes its max. Each reduces suffix length by one, keeps the prefix unchanged, preserves strict separation, and if a suffix remains its first entry cannot decrease, so its first slack is still at most one. Offset admissibility of the suffix after translation is exactly h'_i<=i+s. The appended range translates to [max S', |S'|+s-1]. The recurrence is therefore exactly the offset-s recurrence for the suffix until it is empty, with boundary value B_a(P). Induction on suffix length proves (3). This does not require bounded height or that later suffix slacks be small.

Cut an ordinary H at every strict color change whose new slack is <=1. Include the first entry as the start of the first block. The maximal factorization consists of b nonempty blocks, each translated to its own initial slack s=0 or 1. Every block polynomial has degree <=length-1, so the complete polynomial has degree <=N=n-b. In lucky coordinates this proves at least b compulsory lucky cars, often strictly more than the number of Dyck components. All internal comparisons can now be restricted to the two offset families with no internal reset boundary, rather than all Catalan states.

## 4. Sharper first upper ULC after all reset factors

**Theorem E.** For every ordinary terminal H with b blocks as in Theorem D and N=n-b>=1,

    (N-1)b_1(H)^2 >= 2N b_2(H).                                 (4)

Equality holds precisely when every block has length one or two and all length-two blocks have the same initial slack. When N=0, B_0(H)=1.

We give the offset extension needed for this stronger normalization, since the original [first upper ULC theorem](terminal-top-ulc-agent68.md) used only offset zero. For a=0 or 1 and length n>=2,

    (n-2)b_1(H)^2 >= 2(n-1)b_2(H),                                (5)

strict for n>=3 whenever b_1(H)>0.

To establish (5), the previous insertion-potential proof extends with slacks k_j=j+a-g_j. Let p_j=S(G_j). For an equal-color step p increases by one, for a strict new color it resets to zero if new slack<=1 and stays otherwise. At the first entry p_1=0 and k_1<=1; hence p_j>=k_j-1 by induction. Also b_1(G)=sum k_j p_j.

Fix an eligible repeated v<M of H and K=H-v-v of length m=n-2. Write A=H-M, d=m+a-M>=0, P=S(K). Insert the two v copies after the last entry of K at most v, at rank t (possibly zero), with first inserted slack alpha=t+1+a-v. A subsequent strictly larger entry exists, so alpha>=1; its old slack is at most alpha-1. If t=0 (only possible in the offset-one case), the first old entry has slack zero and alpha=1; put p_0=0. Every old suffix slack k_j increases by two; the corresponding p'_j never resets along that suffix. At its first entry e_j=p'_j-p_j>=1, since at least one equal pair is added, and any old reset only decreases p_j. This continues at every suffix entry, and p'_j>=k_j+1. The old suffix contribution changes by delta_j=2p_j+(k_j+2)e_j.

Use V(k,p)=(3k+1)p/2. For each subsequent step delta_j>=V(k_(j+1),p_(j+1))-V(k_j,p_j): on an upward step the RHS is (3p_j+3k_j+4)/2. If p_j>=k_j, e_j>=1 suffices; otherwise p_j=k_j-1 and e_j>=2 suffices. Non-increasing slack steps cannot increase V. The two inserted entries contribute C>=V(k_(t+1),p_(t+1))+2. Indeed for old first suffix slack b<=1, p_(t+1)=0 and C>=2; otherwise alpha>=b+1 and, writing p=p_t, C>=(2alpha+1)p+alpha+1. This covers t=0 as well. Removing the old final maximum to get A, telescope the inequality through j=m-1, to obtain

    b_1(A)-b_1(K) >= (d+1)P/2+2.

Set r=n+a-M=d+2. The exact appended-maximum sum is

    sum_(u=M)^(n+a-1) b_1(K+u)
      =r b_1(K)+(r(r-1)/2-1)P+(r-1).

The reason is that u=M adds one equal pair and slack r-1, while larger u have descending slack and retain P only at slack>=2; for r=2, P=0. Subtracting from r b_1(A) gives at least P+r+1>0. For v=M the coalescence theorem maps u>=M to M without changing any old K color, so even pointwise polynomial comparison holds. Summing with weights yields the averaged first-defect comparison for a=0,1. Thus with B=b_1(A) and D=D(H),

    b_1(H)=B+D,       b_2(H)<=b_2(A)+DB.

The induction in the earlier theorem is now identical: the difference between (n-2)(B+D)^2/[2(n-1)] and (n-3)B^2/[2(n-2)]+DB is (B-(n-2)D)^2/[2(n-1)(n-2)]. Order two has b_2=0. For n=3, the possible (b_1,b_2) at offset zero are (5,2),(1,0),(0,0); at offset one they are (8,4),(4,1),(2,0),(1,0),(0,0),(5,2), all strict when b_1>0. This list follows directly from (1) on the 5 and 14 states, respectively, and is replayed by the companion. Strictness propagates for n>=4: if B>0 the preceding order's bound is strict, and if B=0,D>0 then b_2=0.

Apply (5) to each block of length l_j>=2 with N_j=l_j-1. Its b_1 is positive: such a maximal block must begin with a repeated color (otherwise the next strict color would have slack<=1 and start a new block); its first repetition contributes positive D. Write B_j,C_j for its first two defect coefficients. By (3) and (5),

    b_1(H)^2-2b_2(H)=sum_j(B_j^2-2C_j)
       >=sum_j B_j^2/N_j >= (sum_j B_j)^2/sum_j N_j.

This is (4). The first inequality is strict if any nontrivial block has length>=3. For a length-two block its first slack s gives B=1+(s+1)z, and equality in the last Cauchy inequality requires all such s+1 equal. These conditions are also sufficient. Singletons contribute 1 and are omitted. This strictly sharpens normalization by Dyck components alone, not just by a change of notation.

## 5. All-defect reverse-parent domination at terminal slack <=3

**Theorem F.** For any offset a>=0 and any eligible repeated v of H, if r=n+a-M<=3 or v=M, then

    sum_(u=M)^(n+a-1) B_a(K_v+u) <= r B_a(A).                    (6)

For v=M, map the largest appended color u to M leaving K_v unchanged; Theorem B proves each comparison. For r=0 the sum is empty; for r=1 no lower pair is eligible. For v<M and r=2 or 3 set K=K_v, L=K-M. Then A=L+v+v and K is admissible.

If r=2, K has final slack zero and a unique M, so B_a(K)=B_a(L); the two appended parents give (1+z)B_a(L) and B_a(L), by the low-slack recurrence. The duplicate reserve gives B_a(A)>=(1+z)B_a(L), since max A<=M and its order is n-1. This pays their average.

If r=3, K has final slack one and c=mult_K(M) is 1 or 2. Write E=B_a(L). We have B_a(K)=(1+(c-1)z)E. In the parent K+M no lower pair is eligible (the first M has slack 2-c<=1); hence B_a(K+M)=B_a(K)+c z(B_a(K)+E). The other two appended parents both have a new max of slack <=1 and polynomial B_a(K). Their sum is (3+2z)E for c=1 and (3+7z+2z^2)E for c=2.

For c=1, (2) gives B_a(A)>=(1+2z)E, sufficient. For c=2, put P=L-M, so B_a(P)=E (L has final slack zero). The lucky term of A is B_a(P+v+v), at least (1+2z)E by (2), because its maximum is <=M-1 and its order is n-2. The eligible v-pair contributes at least z(B_a(L+M)+B_a(L+M+1))=z(2+z)E. Thus B_a(A)>=(1+4z+z^2)E, which pays the second average coefficientwise. This finishes all cases.

It follows from (1),(6) that for every ordinary H of Dyck height <=4,

    B_0(H) <= product_(i=1)^n (1+D(H_i)z).                       (7)

This uses the **exact** first-defect increments, not the earlier bound (i-1)r_i. In particular b_d(H)<=b_1(H)^d/d! in this entire height range, with an elementary-symmetric refinement from (7). More generally a state of arbitrary height whose *last* slack is <=3 satisfies the full one-step bound B_a(H)<=(1+D(H)z)B_a(A), irrespective of earlier slacks. This is a genuine all-coefficient extension of the earlier b_1 comparison and is independent of the height-four ordinary LC transfer. It is not a proof of full terminal ULC.

For unrestricted slack at offsets zero and one, (6) is a natural stronger inductive target. **It fails for arbitrary offsets:** at a=3, H=(1,1,2,2,2,2,2), v=1, r=8, the first-defect coefficient of the parent sum is 515 whereas r b_1(A)=512. The vectors in increasing degree (trailing zero included) are (8,515,6668,12917,6187,705,0) and r times (1,64,1057,4137,2703,378,0), respectively. Thus arbitrary offset induction must not assume (6) beyond the proved cases. The companion finite checks do not certify the conjecture at offsets zero and one; individual parent domination for lower v is false, e.g. H=(1,1,2,2,3,3), v=2,u=3. Here B(A)=1+5z+5z^2+z^3 but B(K_v+3)=1+6z+7z^2+2z^3. Thus an all-height proof must retain the average.

## 6. Reproduction and remaining work

[Exact regression](../sims/terminal_compression68.py) computes the offset recurrences in integer arithmetic, and separately generates ordinary Dyck polynomials by the literal indexed binary-gap update for small n. It checks insertion and duplicate reserves, elementary monotone color maps, every low-slack factor boundary, the sharpened top ULC and equality condition, and the per-pair all-coefficient average in the proved range. Elementary downward monotone changes need not exhaust all maps in the finite scan; Theorem B is analytic. The regression is not the proof. A separate exact all-height average diagnostic is included for a bounded range. The complete all-order color-coalescence statement (Theorem B, non-strict comparison) is additionally formalized in [TerminalCompression68.lean](../sims/TerminalCompression68.lean), using the exact adjacent-pair version of (1). Lean 4.36.0-rc2 accepted `lean --error=warning --trust=0 -o TerminalCompression68.olean TerminalCompression68.lean` locally; `#print axioms compression` reports only propext, Classical.choice, Quot.sound. Each equal adjacent pair is counted once (there are c_v-1 for color v); this avoids grouped-weight inequalities. The proof covers all natural offsets, all lengths and all defect indices, and inductively uses a capped monotone map on appended colors. The translation from the parking model, strictness, insertion, factorization, and coefficient estimates remain mathematical proofs in prose; no end-to-end formal claim.

The important remaining P47 obligations are universal ordinary unimodality for the full sum and the stronger, still conjectural full normalized terminal ULC. The factorization reduces terminal ULC to offset-zero and offset-one blocks without an internal strict boundary of slack <=1. In particular it isolates a smaller all-order target; one cannot infer global LC by adding these factors across terminal states. No new solved original; independent review and external priority assessment remain pending.
