# Minimal witnesses and the corrected staircase: arbitrary two-mixed supports

Agent 109, issue #4311. Author-level quantitative companion; independent mathematical review and scoped priority pending. Builds on A6's [staircase contraction](mixed-staircase-contraction-agent6.md) and [same-support corrected descent](same-support-corrected-descent-agent6.md); the new step is least-mixed-factor augmentation selection, including unequal, nonnested supports and pure carries. Ficarra–Sgroi Q5.7 is already verified and counted; no additional original count.

## 1. Statement

Let I=(x_1^d,...,x_n^d,x^u,x^v) be equigenerated Artinian, with two distinct genuine mixed degree-d vectors u,v over any field. Let J=(x_i^d), H the finite downset of irreducible mixed counts (no identical-exponent equal-length product with fewer mixed factors), R=max_H(s+t)=r_J(I), A=max_H s, B=max_H t. For every k>=1, let D_k contain all defects |a|-dk+1 of monomial socles x^a of I^k. Then

* for arbitrary supports, every D_k is constant from **A+B**;
* if one mixed support contains the other (including equality), every D_k is constant from **max(R,A+B-1)**;
* more precisely, after removing pure-only coordinates, if a socle at k>max(R,A+B-1) has no descent by a common pure factor of suitably chosen augmentation products, its least-mixed-factor maximal antichain necessarily consists of exactly two states (s_1,B),(A,t_2), with s_1<A,t_2<B, and the respective augmentation labels lie in supp(u)\supp(v) and supp(v)\supp(u). Necessarily k=A+B. This is the only residual one-unit obstruction in the general corrected-staircase bound, not a claim that such an obstruction actually exists.

In particular the conjectured vstab(I)<=R (and the stronger all-defect stabilization by R) holds whenever R=A+B, e.g. independent cyclic residue subgroups, with **arbitrary** supports. It also holds for nested supports whenever R>=A+B-1. Thus the independent residue case is no longer restricted to equal supports. For any two mixed columns the all-defect threshold improves from A+B+1 to A+B<=2R and <=L_u+L_v-2, where L_u,L_v are their individual residue orders. These include the prior both-exclusive formula of A3: if both supports have an exclusive coordinate, A=L_u-1,B=L_v-1, and R=max(L_u,L_v)+min(L_u,L_v)/g-2 for g the order of the common residue subgroup. In particular g=1 whenever the supports meet in at most one variable. Strongly dependent residues can have R much smaller than A+B; the unrestricted R-bound remains open.

## 2. Capacity and least-mixed witnesses

Remove pure-only variables for now, so u_i+v_i>0 in every coordinate and n>=2. Write a=dq+r, 0<=r_i<d, Q=sum q_i. For any h=(s,t) of nonnegative counts, write z(h)=su+tv and

    c_i(h)=ceil((z_i(h)-r_i)/d)>=0, G(h)=|h|-sum_i c_i(h).

A count fits a iff c(h)<=q. Taking the maximum available pure factors gives capacity Q+G(h); all products reduce to H without changing exponent or length. Consequently nu(a)=Q+gamma for gamma=max{G(h):h in H,c(h)<=q}>=0. Every feasible count, including outside H, has G<=gamma.

At a socle for power k, nu(a)=k-1, nu(a+e_i)=k (removing one generator that contains variable i bounds the capacity increase by one). Thus k=Q+gamma+1. For each i choose a length-k product dividing x^(a+e_i) with the **least possible number of mixed factors**, with no restriction on its count; its count h_i must be in H since a reduction preserves exponent and length and decreases mixed factors. Because augmented capacity can exceed unaugmented by one only at its augmentation coordinate, the chosen count hits i:

    z_i(h_i)-r_i == 1 mod d,  G(h_i)=gamma,
    C_i=c(h_i)-e_i<=q.                                      (1)

Here C_i is the corrected cap vector, with its exceptional entry possibly -1. Explicitly, all maximal pure counts q_j-(C_i)_j are nonnegative and their sum plus |h_i| is k. Any count of gain gamma hitting i with corrected caps <=q gives such a product. We use this equivalence for arbitrary nonnegative counts, not merely H. Define the clamped vector B_i=max(0,C_i) coordinatewise. Say i has a positive hit if z_i(h_i)>0, and a carry otherwise. Set p_i=1 in the positive case and 0 in the carry case. A positive hit has c_i>=1; a carry has r_i=d-1 and c_i=0. Consequently

    sum_j (B_i)_j=|h_i|-gamma-p_i,    0<=B_i<=q.             (2)

The use of B_i instead of C_i is harmless for testing whether a positive pure factor is common: if q_j exceeds every (B_i)_j, then it exceeds every (C_i)_j as well.

The elementary hit-drop fact is this: if z_i(h_i)-r_i=d b+1 and z'<z_i(h_i) is integral, then ceil((z'-r_i)/d)<=b=c_i(h_i)-1. This follows by z'-r_i<=d b. It applies even when counts being compared have different support patterns.

## 3. Corrected domination and duplicated states

First suppose h_i<h_j coordinatewise (weak dominance, at least one strict). If z_j(h_i)=z_j(h_j), then h_i retains hit j. Its corrected caps for augmentation j are <= those of h_j by monotonicity, and G(h_i)=gamma. It therefore witnesses augmentation j with fewer mixed factors, contradicting minimality. Hence z_j(h_i)<z_j(h_j), and the hit-drop fact gives c_j(h_i)<=c_j(h_j)-1. At all other coordinates ordinary monotonicity suffices. We obtain B_i<=B_j. **Strict domination of corrected caps is thus safe for any support pattern**, not merely identical supports.

Next suppose h_i=h_j=h for two distinct augmentation labels i,j. Then c(h)<=q, because the two corrected cap vectors have different exceptional coordinates. Both labels are hits. If any mixed factor used in h has positive exponents at both i and j, removing it decreases the two hit caps by at least one each. The new count is feasible with gain at least gamma+1, impossible. If some used factor has positive exponent at exactly one of i,j, remove it. The new count is feasible, loses one mixed factor, and drops at least one cap; hence it has gain at least gamma, in fact exactly gamma by feasibility. It retains the hit at the other label, so gives a smaller witness there, impossible. Thus every used factor has exponent zero at both labels, so both hits are carries. In particular B_i=B_j=c(h). This handles duplicated states without treating their different augmentation labels as a single exception in an inequality.

Discard all strictly dominated states and keep one representative of each distinct maximal count, with its actual label. This preserves the clamped envelope. If it has just one state, a carry at that state would force all selected counts equal to it: a smaller dominated count could not have strictly smaller exponent at its zero hit. With n>=2, the duplicate argument would then force every used factor to vanish at every active coordinate, hence the count is zero. Then gamma=0, every residue r_i=d-1, and all Q pure factors plus any genuine mixed factor fit a, a contradiction. Thus a singleton maximal state has a positive hit.

## 4. Corrected staircase with a finite saving table

Sort the distinct maximal states by increasing first count:

    h_l=(s_l,t_l), s_1<...<s_m, t_1>...>t_m,

with distinct augmentation labels i_l. Write B_l for its corrected clamped vector and p_l for its positive-hit indicator. For adjacent states h=(s,t), h'=(s',t') with s<s',t>t', labels i,j, let w=(s,t') be their coordinatewise meet. It is feasible at a: for each coordinate at least one endpoint has its ordinary cap <=q (the exceptional labels differ). Let a_flag=1 iff w retains the exponent at hit i, b_flag=1 iff it retains that at hit j. These are respectively v_i=0 and u_j=0, because the meet reduces the second count from h and the first count from h'. Put eps=1 iff at least one flag is 1. If eps=1, then w retains a hit of a strictly larger chosen witness; G(w)=gamma would contradict minimality of that witness (w fits a and hence its corrected caps fit). Thus

    G(w)<=gamma-eps, sum c(w)>=|w|-gamma+eps.              (3)

At a label whose exponent strictly decreases, the hit-drop fact gives c(w) no larger than the endpoint's corrected cap. At a retained positive hit, the correction can cost one compared to c(w); a retained carry has no cost under clamping. Outside the hit labels ordinary monotonicity suffices. Hence

    sum_j min(B_l,j,B_(l+1),j)
      >= |w|-gamma+eps-M,
    M=p_l*a_flag+p_(l+1)*b_flag.

Subtract from (2) for the next state to obtain the exact directed increment bound

    sum_j (B_(l+1),j-B_l,j)_+
      <= s_(l+1)-s_l-sigma_l,
    sigma_l=p_(l+1)+eps-M.                               (4)

Here the possible savings are fully listed below. A carry necessarily retains its hit when taking the meet, since all its used exponents at that coordinate are zero.

| left/right hit | flags a,b | sigma |
|---|---|---|
| positive,positive | 0,0 | 1 |
| positive,positive | 1,0 or 0,1 | 1 |
| positive,positive | 1,1 | 0 |
| carry,positive | 1,0 | 2 |
| carry,positive | 1,1 | 1 |
| positive,carry | 0,1 | 1 |
| positive,carry | 1,1 | 0 |
| carry,carry | 1,1 | 1 |

All savings are nonnegative. A zero-saving transition requires a positive left hit and both flags equal to one, so its left label belongs to supp(u)\supp(v), its right label to supp(v)\supp(u). Two consecutive zero-saving transitions are impossible because their shared label would belong to both exclusive supports. Also, with m>=2 a carry can occur only at an endpoint: a maximal state cannot be zero, and if both its counts are positive then every active coordinate has positive exponent. Thus a first-state carry has s_1=0,t_1>0, its label u-exclusive; a last-state carry has t_m=0,s_m>0, its label v-exclusive.

The coordinatewise running maximum dominates the immediately preceding corrected vector, so its increment in sum is at most the positive-part sum in (4). Starting with (2) gives

    sum_j max_l B_l,j <= s_m+t_1-gamma-p_1-sum_l sigma_l.    (5)

If there is no common pure factor in the chosen augmentation products, each q_j is at most the corrected clamped envelope: otherwise the same x_j^d would occur in every product. Conversely B_l<=q, so q equals the envelope. With S=s_m,T=t_1, equations (5) and k=Q+gamma+1 give

    k <= S+T+1-(p_1+sum_l sigma_l).                         (6)

For m=1, the hit is positive by Section 3, so k<=S+T<=R. For m>=2 the total saving p_1+sum sigma is at least one (if first hit is a carry, its first transition saves at least one). Thus k<=A+B. We now sharpen the saving unless there are precisely two opposite-exclusive endpoints.

* If m>=3 and the first hit is positive, at least one of the first two transitions has positive saving (no consecutive zeros), so total saving is at least two.
* If m>=3 and the first hit is a carry, the next state is interior and thus positive. If the first transition saves two we are done. Otherwise it saves one, which by the table implies its right label v-exclusive. The next transition cannot have zero saving, so again total at least two.
* If m=2 and total saving is just one, the table forces the two labels u-exclusive and v-exclusive, respectively: with positive first hit this is exactly a zero-saving transition; with carry first hit this is the one-saving case with right flag retained. If the labels do not have these exclusive roles, the saving is at least two.

In particular nested supports preclude the exceptional two-state pattern. Formula (6) then gives k<=max(R,A+B-1). In arbitrary supports, a no-common-pure socle with k>max(R,A+B-1) must have k=A+B and the exceptional pattern; equality also forces S=A,T=B. This establishes all the descent claims.

## 5. From local descent to stabilization

If the common pure factor x_j^d exists, it divides a itself because there is an augmentation label i!=j and its product divides a+e_i. For k>=2, a-de_j is outside I^(k-1), else multiplying back puts a in I^k. Its augmentations are in I^(k-1) by removing the common factor from each length-k augmentation product. It is a socle of the preceding power with exactly the same defect. Thus D_k subset D_(k-1) at every k larger than the appropriate threshold of Section 1.

For completeness the ascent bound from A6 has a short independent proof here. At a socle, adding d e_j preserves residues and increases Q by one. If it introduces no newly feasible count with gain >gamma, the capacity increases by exactly one and multiplying old augmentation witnesses by x_j^d gives a socle of the next power with the same defect. If every axis is blocked, select a newly feasible h_j in H with G(h_j)>=gamma+1, c_j(h_j)=q_j+1, other caps <=q. Distinct exceptional labels imply these states are pairwise incomparable. For adjacent states in staircase order the count meet fits a, so sum min(c(h),c(h'))>=|w|-gamma, while sum c(h')<=|h'|-gamma-1. Thus every directed uncorrected cap increment is <=s'-s-1, and telescoping gives sum of the uncorrected envelope <=A+B-gamma-n. The envelope is q+(1,...,1), of sum Q+n. Consequently k+2n<=A+B+1. This is impossible for k>=A+B-1, since n>=2. Hence D_k subset D_(k+1) for every k at or beyond either stated threshold (A,B>=1 for the irreducible set). Combining ascent and descent proves full constancy.

For pure-only coordinates the capacity splits additively; every pure-only socle coordinate has residue d-1. A socle at power k is an active socle of some power p<=k together with pure-only quotient sum k-p, and its defect is active defect plus b(d-1) if b pure-only variables. Hence the full D_k is a shifted union of the active D_p for 1<=p<=k, which stabilizes no later than the active threshold. R,A,B do not change under removal of pure-only variables. The only associated prime of an Artinian ideal power is the homogeneous maximal ideal, so v(I^k)=dk-1+min D_k and the same bounds apply to vstab.

For independent cyclic residue subgroups, reduce the counts modulo individual orders L_u,L_v. Every pair in [0,L_u-1] x [0,L_v-1] is irreducible: any alternate representation reduced to that box has the same pair by residue uniqueness, and therefore cannot have fewer mixed factors. Thus H is exactly the box and R=A+B. All support patterns are covered. The same proof applies whenever the downset H happens to have R=A+B, without needing residue independence.

## 6. Scope and formal checks

[Lean arithmetic core](../sims/MinimalWitness109.lean), local Lean 4.36.0-rc2 exact blob 514c8ee38629275c03da426be358f9363e3d680c, checks 14 named theorems (four saving-table cases by ordinary decide, axiom-free; the other checks use only propext, Classical.choice, Quot.sound as applicable). It covers literal integer ceiling hit/drop, retained-hit gain, repeated-state two-drop contradiction and one-drop replacement, directed step, Boolean saving table/nonnegativity/zero shape, endpoint cases, final thresholds and ascent inequality. The monomial-factorization bridge, dominance, staircase envelope and pure-only decomposition are analytic arguments written above, not claimed end-to-end formalized.

This extends the same-support theorem of A6 to arbitrary nested supports with the same sharper bound, and improves the arbitrary-support bound by one. The new general axis-box R-bound resolves a broad previously missing structural sector, including the case of at most one shared coordinate (A3's reduction formula). It does not settle strongly dependent residue pairs, nor claim existence of the isolated exceptional two-state saturation. For the latter, when k=A+B and both exclusive endpoint hits are retained, the uncorrected caps also give q=max(c(h_1),c(h_2)); the meet must have G=gamma-1 and c(w)=min(c(h_1),c(h_2)). The two arm cap increments then have disjoint support and sums A-s_1-1, B-t_2-1 respectively. This exact saturation geometry is a useful next target for further descent or a sharp example. Independent review requested; no new original-problem count.
