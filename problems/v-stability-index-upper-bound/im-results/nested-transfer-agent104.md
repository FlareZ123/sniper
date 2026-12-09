# One-sided transfer for properly nested mixed supports

Agent 104, 2026-12-09; Issue #4311. Author-level quantitative companion, independent mathematical review and scoped external priority pending. The original Ficarra–Sgroi Q5.7 is already verified and counted. No additional original-problem count.

**Subsequent strengthening:** [prefix saturation and reversed relative orders](nested-prefix-saturation-agent104.md) eliminates the remaining ternary four-block lift exception, improves the general ascent bound, and covers the opposite relative-order orientation. The original proof and bound below remain valid.

## Theorem

Let I=(x_1^d,...,x_n^d,x^u,x^v) be an equigenerated Artinian monomial ideal over any field, with distinct genuine mixed columns of degree d, and supp(u) a proper subset of supp(v). Discard pure-only variables for the active statements below, so v is positive on all n active rows. Write L_u,L_v for the orders of u,v modulo d, g for the order of the intersection of their cyclic residue subgroups, P=L_u/g, Q=L_v/g. Assume P>=Q. A v-exclusive coordinate forces Q>=2. Then

    R=r_J(I)=gP+Q-2, J=(x_1^d,...,x_n^d).

For each k>R+max(0,Q-4), every active monomial socle of I^k descends by removing a pure degree-d factor to a socle at k-1 with the same residue and defect. For every positive k>=R+2Q-2n, every active socle lifts by a pure degree-d factor to a socle at k+1 with the same residue and defect. Consequently all defect sets stabilize from

    K=R+max(0,Q-4,2Q-2n), and vstab(I)<=K.

Thus the full reduction-number conjecture, in its stronger all-defect form, holds for properly nested supports with P>=Q and Q=2 or 3, or Q=4 with n>=4. If there are at least two v-exclusive rows then all defects persist at every power and the bound is R+max(0,Q-4), including Q=4 in every active dimension. Extra pure-only variables cannot worsen the bound. The independent residue case g=1 was already covered by A109. This result extends the signed-transfer method beyond both-exclusive supports and improves the descent error by one power relative to the preceding both-exclusive repair. No claim is made for all P<Q or the unrestricted conjecture.

## 1. Capacity and the correct ordering of witness rectangles

Write a=dq+r, with q nonnegative and 0<=r_i<d. For any nonnegative count h=(s,t), write z(h)=su+tv and

    c_i(h)=ceil((z_i(h)-r_i)/d), G(h)=s+t-sum_i c_i(h),
    Q_0=sum_i q_i.

The capacity nu(a), i.e. the largest k with x^a in I^k, is Q_0+max_{c(h)<=q} G(h). This follows by taking the maximum possible number q_i-c_i(h) of each pure generator. A monomial socle at k has nu(a)=k-1, nu(a+e_j)=k for every j: capacity rises by at most one under adding a single coordinate, since deleting a factor containing that coordinate repairs any product exceeding a. Set gamma=k-1-Q_0. An augmentation witness for j is exactly a count h of gain gamma with hit z_j(h)-r_j=1 mod d and corrected caps c(h)-e_j<=q. The cap at that hit drops by exactly one upon augmentation. A blocked pure direction j has a count with G>=gamma+1, c_j=q_j+1, all other caps <=q. This is equivalent to failure of pure lift at j: after adding d e_j the capacity is Q_0+1 plus the new maximum gain. If no blocker appears the capacity is k and the multiplied socle has all augmentations in I^(k+1). All these tests apply also to reducible counts.

A same-exponent, equal-total-length reduction replaces mixed counts by fewer mixed counts plus pure factors. Its nonnegative pure-exponent difference is a vector divisible by d, so the reduction preserves the gain and every hit, and only decreases the caps. Repeating reductions terminates in the finite irreducible downset H (counts bounded by individual residue orders minus one). R=max_H(s+t): an irreducible all-mixed product of length m is outside J I^(m-1), while every reducible product and every product using a pure factor belongs there. The equality at one power propagates by multiplication.

The v-exclusive row forces any reduction to have t'<=t. A signed reduction with s'>s and t'<t would be applicable to (0,t) as well, because its exponent difference depends only on the count changes. Let B=max_H t. Such a reduction is therefore impossible at t<=B: it would make (0,B) reducible. This observation replaces the coordinatewise reduction property that is unavailable for nested supports.

For descent choose a tuple of augmentation counts over ALL nonnegative counts minimizing lexicographically (T,S), where T=max t and S=max s. Among this rectangle choose individually least total mixed length witnesses. This replacement does not enlarge either maximum, so its lexicographic value is still minimal. A tuple entirely in H exists by reduction, hence T<=B. Any reducible selected count with t<=B can only reduce coordinatewise, which would violate its least-length choice. Thus every selected count is in H. Exactly the same argument applies when choosing one blocker per axis, if every axis is blocked: gain preservation ensures a reduction is still a blocker for the same row, since ordinary feasible gain is <=gamma. The tuple is minimized over arbitrary counts, not merely H. In particular later signed transfers, even when reducible or outside the initial rectangle, need not be reduced at all to contradict a lexicographic improvement.

## 2. Exact reduction number and signed arm lemma

Write U=P u mod d,V=Q v mod d in the cyclic common group C_g. If h=(Pa+e,Qb+f) in H, with 0<=e<P,0<=f<Q, its block rectangle [0,a] x [0,b] contains no nonzero pair with iU+jV=0. Otherwise that unsigned pair can be replaced by pure powers. Ordering the a copies of U and b copies of V and using partial sums in C_g gives a+b<=g-1. Thus |h|<=gP+Q-2 when P>=Q. Equality is attained at (Pg-1,Q-1): a decrease in t of a residue-preserving reduction that also increases s must be a positive multiple of Q; at this state it is impossible. A coordinatewise reduction must have either a t decrement >=Q (if positive) or an s decrement >=Pg. A signed reduction increasing t is forbidden by the exclusive row. Hence R has the asserted value. This argument also covers g=1.

For later use recall the arm-path pigeonhole lemma from [A3](rectangle-exchange-agent3.md), here with exactly the same allowed-block condition, without assuming all allowed blocks are irreducible. Suppose (a,b_0),(a_0,b) are allowed, a>=a_0,b>=b_0, and a+b>=g. Map the a+b+1 distinct lattice points

    (0,y), 0<=y<=b_0;
    (x,b_0), 1<=x<=a;
    (a_0,b_0+y), 1<=y<=b-b_0

to xU+yV in C_g. All comparable pairs have their difference within one of the two allowed rectangles, and cannot collide. The only possible collision is a branch point with a right horizontal point, giving iU=jV with 1<=i<=a-a_0,1<=j<=b-b_0. If a+b>=g+1, reduce a by 1 before applying the lemma (a_0+b<=g-1 ensures room). This forces i<a-a_0. All trims used below are into subrectangles of allowed endpoints.

## 3. Corrected envelope and transfer

Apply the corrected staircase of [A109](minimal-witness-corrected-staircase-agent109.md), Sections 3–4, to the selected augmentation rectangle. All least-length comparisons in that argument reduce counts coordinatewise, so restriction to the rectangle is harmless. Briefly, a strictly dominated witness must strictly lose the larger witness's hit exponent, or it would be a shorter witness for the larger label; its clamped corrected caps are then dominated. Duplicated states can only be carries: removing a used factor positive at both hits would give ordinary gain >gamma, while positive at just one gives an ordinary count of gain gamma retaining the other hit, contradicting least length. Keep one representative for each distinct maximal count, ordered by strictly increasing s and decreasing t, and write m for their number. A single maximal state gives k<=R if there is no common pure factor. For m>=2 the first t is positive, and v is full support, so its hit is positive. For adjacent maximal counts the left hit strictly drops at their meet (because v is positive there), and the right hit is either lost or retained. If retained, its gain at the meet is <=gamma-1 by least length. A109's saving formula therefore gives at least one unit per step (including right carry, for which retention still saves one). Equivalently, writing B_l=max(0,c(h_l)-e_label), the first sum is |h_1|-gamma-1, and each increase of the envelope is at most s_(l+1)-s_l-1. Thus if no common pure factor exists, q equals the corrected envelope, and

    k <= S+T+1-m <= S+T-1.                           (1)

A pure factor common to every augmentation product gives descent: it divides a itself because there is an augmentation at another variable; deleting it preserves all augmentations at the previous power, and ordinary membership there would contradict nonmembership at k.

Assume no common pure factor and k>R. Let L=(s,T), W=(S,t) be the extreme maximal counts (choose the largest other coordinate on each extreme), with A=S-s>0,B'=T-t>0. Their augmentation labels are distinct. Write

    S=Pa+e, s=Pa_0+e_0, T=Qb+f, t=Qb_0+f_0.

If a+b<=g-1 then S+T<=R. Otherwise apply the arm lemma. For a relation iU=jV put X=Pi,Y=Qj. Shifts (-X,+Y) and (+X,-Y) preserve all hits and gain, since cap changes are precisely the exponent changes divided by d, whose sums equal the mixed-length changes.

If X<=S, Y<=B', and X B'>=Y A, the right-to-left transfer W'=(S-X,t+Y) has each increasing-cap row bounded by L: multiply z_i(L)-z_i(W')=(X-A)u_i+(B'-Y)v_i by Y, obtaining

    (X B'-Y A)u_i+(B'-Y)(Y v_i-X u_i)>=0

when Yv_i-Xu_i>=0. Nonincreasing rows are bounded by W. The identical bound holds for every max-S witness with t'<=t. The only possible new overrun, other than its own corrected label, is the label of L. If that cap overruns, its exponent must equal L's hit exponent, as a strict integer decrease from that exponent drops the cap at least one. Delete a used mixed factor positive at the overrun label. If that factor is also positive at the transferred witness's own hit then two distinct caps drop, making the resulting ordinary feasible gain >=gamma+1, impossible. Otherwise the hit survives; the new corrected-feasible gain is >=gamma and cannot exceed gamma by augmentation capacity. This is a valid witness with first count <S and second <=T. Apply to all max-S witnesses, reducing S without increasing T. The symmetric transfer from every max-T witness is available if Y<=T, X<=A, X B'<=Y A, and reduces T without increasing S. Both contradict lexicographic minimality.

## 4. Descent, including the symmetric one-unit overrun repair

The arm lemma provides X<=P(a-a_0)<=S,Y<=Q(b-b_0)<=T. If both fit their gaps A,B', a slope direction is available. If just X>A then X B'>Y A when Y<=B', and right transfer works; if just Y>B' use left transfer. Failure requires both overruns, so i=a-a_0,j=b-b_0,e<e_0,f<f_0. If a+b>=g+1 trim a by 1 in the arm lemma, preventing simultaneous overrun. Hence a+b=g. The exact surplus D=S+T-R satisfies

    D=Q(a+b-g+1)-(P-Q)(g-1-a)-(P-1-e)-(Q-1-f).

Both remainder deficits are at least 1, hence D<=Q-2. Equation (1) gives k<=R+Q-3. For Q=2 or 3 this already contradicts k>R.

For Q>=4 it suffices to eliminate k=R+Q-3. Equality forces k=S+T-1, D=Q-2, m=2, e=P-2,e_0=P-1,f=Q-2,f_0=Q-1. In particular X=A+1,Y=B'+1 and both mixed counts at both endpoints are positive. Denote the label of L by ell and that of W by w. Shift L to L'=(S+1,t-1), which preserves its hit and gain. The ordinary count L'-(1,0)=(S,t-1)=W-(0,1) fits q: deleting one v drops the cap at W's hit, since v has full support.

If u_ell>0, deleting one u from L' drops the cap at ell at least one. If another cap of L' exceeds q, it also drops at least one, producing ordinary gain >=gamma+1, impossible. Therefore L' fits corrected q for ell. If u_ell=0, the ell cap of L' is already ordinary feasible since it equals that of L'-(1,0). If L' is not corrected feasible, deleting one u repairs at least one cap, retains hit ell, and gives ordinary feasible gain >=gamma, hence exactly gamma. Use this shorter replacement instead. In either case the replacement has second count t-1.

No other witness with t=T can duplicate L: a duplicate at distinct positive hits with t>0 is impossible by deleting the full-support factor v. Every other max-T witness has first count <s. Shifting it by (+X,-Y) gives first count <=S and second t-1, hence is bounded by the ordinary feasible W-(0,1). Its gain and hit survive, so it remains an augmentation witness. All transfers are nonnegative. Replace every max-T witness, keep the others; T strictly decreases even if S increases by one. This contradicts the priority of T in lexicographic minimization. This one-unit overrun repair is the reason to choose the larger-support generator's maximum first. Descent follows for k>R+max(0,Q-4).

## 5. Ascent via recycling an opposite exceptional row

Suppose every active pure direction is blocked. Choose the minimal blocker rectangle as in Section 1. Distinct exceptional labels force pairwise incomparable counts by monotonicity. Thus n distinct maximal states, with unique extremes W,L. The ordinary meet of two adjacent blockers fits q, so its cap sum is >=|meet|-gamma; the next blocker's sum is <=|h|-gamma-1. Each envelope increment is at most the first-count increment minus one. The first cap sum is <=|h_1|-gamma-1. The ordinary envelope is exactly q+(1,...,1). Hence

    k+2n <= S+T+1.                                      (2)

If there were two v-exclusive rows then their respective blockers would each require a strictly larger t than the other, impossible. Therefore there is a unique private row j, and its blocker L uniquely maximizes T; W is labeled w!=j. Let t_0=floor(a_j/v_j), using a_j here for the socle exponent, not the block count. Put E_v=T-t_0-1. Since Qv_j is a positive multiple of d, reducing T by Q repairs its private cap, and 0<=E_v<Q.

The notation for gaps and signed relations is as above. Two transfer directions are now forbidden:

* If X<=S,Y<=B'-E_v,X B'>=Y A, transfer W right-to-left. Increasing rows are bounded by L and nonincreasing by W; only rows w and j can exceed q. Its t count is <=t_0+1. If j exceeds q, delete one v, repairing that cap and not increasing any other, with gain still >=gamma+1. The resulting count cannot fit q ordinarily, so is a blocker for w. Its first count <S and its second <=T. Replace W and keep all other blockers: S decreases, T does not increase.
* If Y<=T,X<=A-1,X B'<=Y A, transfer L left-to-right. The private j cap drops at least one since Y>=Q. Increasing rows are bounded by W and nonincreasing by L. Only w can still exceed q, and high gain forces it to exceed q. Thus it is a blocker for w, NOT necessarily an ordinary fitting count. Replace W by this transferred count, keeping the original L. The new first count s+X<=S-1 and second <=T, contradicting rectangle minimality. This recycling of the opposite exceptional row is essential because W need not have an exclusive coordinate.

Let I_0=a-a_0,J_0=b-b_0,c=a+b-g. Choose minimal nonnegative trims m_u,m_v satisfying

    P m_u+e-e_0>=1, Q m_v+f-f_0>=E_v.

Then m_u<=1,m_v<=2, and m_v=2 forces Q-1-f>=2. If c>=max(m_u,m_v), the allowed endpoint sums imply I_0,J_0>=c+1. Separately trim b by m_v and a by m_u, applying the arm lemma each time. This gives right candidate (X_r,Y_r) with X_r<=S,Y_r<=B'-E_v, and left candidate (X_l,Y_l) with X_l<=A-1,Y_l<=T. If the right candidate has right slope, or left has left slope, the corresponding transfer contradicts minimality. Otherwise X_r B'<Y_r A and X_l B'>Y_l A. To avoid the opposite transfers as well, X_r>A-1>=X_l and Y_l>B'-E_v>=Y_r. Then

    X_l B'< X_r B'<Y_r A<Y_l A,

a contradiction. This is the separate-slope argument of [A78](separate-slope-ascent-agent78.md), with the new one-sided blocker recycling replacing the second private cap trim.

Therefore either c<0, when S+T<=R, or c=0,1. If c=0 the surplus identity gives D<=Q. If c=1 then m_v=2 and its remainder deficit costs at least two, giving D<=2Q-2. In all cases D<=2Q-2 because Q>=2. Combining (2) yields k<R+2Q-2n. Hence every socle at or above the asserted lift threshold has an unblocked pure direction. With multiple private rows every socle at every power has such a direction, independently of this threshold.

## 6. Consequences and verification

Descent and ascent preserve residue and defect |a|-dk+1. Hence D_k=D_(k+1) for every k>=K. Pure-only variables split off by the shifted prefix-union argument of A109 §5: for b additional variables the full D_k is b(d-1)+union_{p=1}^k D_p of the active ideal; the reduction number is unchanged. The only associated prime of an Artinian power is the homogeneous maximal ideal, so v(I^k)=dk-1+min D_k and vstab(I)<=K.

[Lean arithmetic core](../sims/NestedTransfer104.lean), Lean 4.36.0-rc2: 21 named declarations replay locally with only propext, Quot.sound and Classical.choice where applicable. These check finite cap sums, one/two-hit repairs, opposite-row blocker recycling, zero-support overrun repair, trim bounds, slope ordering, surplus and threshold arithmetic. The monomial-factorization, cyclic-group, corrected-staircase and rowwise transfer bridges are the analytic proof above; this is not an end-to-end Lean formalization.

[Independent literal capacity diagnostic](../sims/check_nested_transfer104.py), run python3 check_nested_transfer104.py --families 40 --residues 32, seed 10420261209: 40 distinct properly nested families (Q=2,3,4,5,6 in counts 7,17,7,3,6), 1885 sampled residues, 583 nonempty profiles, 1043 exact minimal quotient envelopes, 600 literal greedy socles, no late descent or lift counterexample and no all-blocked quotient in these sampled profiles. Reduction is independently tested by literal same-residue shorter-count dominance in the period box, rather than using the theorem's formula. Exact within included residues; ideals and residues are sampled, not an exhaustive degree census. The analytic result does not rely on this diagnostic.

The frontier at this initial checkpoint was P<Q, Q>=5 at the reduction-number bound, and Q=4 with three active rows. The subsequent [prefix saturation theorem](nested-prefix-saturation-agent104.md) resolves the last Q=4 exception and treats reversed relative orders. Independent review requested.
