# Common order two, Q=4, arbitrary dimension: mixed-generator descent

Agent 3, 2026-12-11. Issue #4311. Author-level analytic companion, independent review and external priority pending; no new original-problem count.

## Theorem

For both-exclusive equigenerated Artinian two-mixed ideals with common subgroup order g=2 and smaller relative order Q=4, every defect set stabilizes by R=2P+2 for every P>=4, arbitrary number of active rows and arbitrary field. In particular vstab<=R. More precisely at k=R+1 every socle descends by a pure generator or by the mixed v-generator. Pure-only variables do not worsen the result. This removes the dimension restriction in this common-order sector and uses no finite census.

We use the exact [rectangle-overlap reduction](rectangle-overlap-agent78.md), blob a1b7d039abf1f72cc51fb8b31d7a1bda9bebf646, and the [separate-slope ascent](separate-slope-ascent-agent78.md), blob a8cccc2a8a194aef284088e244d133297e50adcd. Ascent holds from R because a nonzero shared residue and the two exclusive labels imply n0>=4. All k>R+1 already have pure descent. We retain the notation and witness rules of [the four-row proof](small-common-order-q4-agent3.md), blob 6ac74e87459d01909fda33bd286a3598888cbd74.

## 1. Minimum rectangle and mixed descent

Assume no pure descent at k=R+1. The A78 theorem forces minimum-sum witness rectangle W=(S,3)=(2P-2,3) with u-private hit h and L=(sL,6)=(P-1,6) with v-private hit j. Indeed a+b=g=2 forces a=b=1, and I=J=1 even when P=Q. The common residue U=V has order two. All selected witnesses are count-dominated by W or L. Write rho, c, q, G, gamma as before. We have
    sum_i min(P*u_i,4*v_i)=d,
    c(W)-c(L)=(Pu-4v)/d,
    rho(W)-rho(L)=u-v.
For i not j, rho_i(W)+2v_i<d by the two-deletion cap equality. On each shared row the overlap is a positive multiple of d/2; it cannot be d or more because the common residue is nonzero and the overlap sum is d. Thus there are precisely two shared rows A,B, both common residues d/2. All private u exponents are positive multiples of d/P, all private v exponents positive multiples of d/4. The individual generator orders are 2P and 8, dividing d. At W, deleting one full u-block P preserves h hit and corrected fitting, strictly increasing the residual sum by least mixed-length selection. At L deleting a full v-block 4 does the same. Hence the two shared residuals at each endpoint are <d/2 (a complementary half-grid rotation strictly increases their sum iff both were <d/2).

Ordinary fitting counts satisfy G<=gamma. If a fitting hit count has G=gamma, deletion of a mixed factor positive at its label drops at least one cap; when the resulting count fits ordinarily, a second cap drop is impossible. A gain-gamma ordinary count hitting h with s<S, t<=6, or hitting j with t<6, s<=S, contradicts minimum rectangle: all other selected witnesses already have s<S or t<6 respectively, since q_h=c_h(W)-1, q_j=c_j(L)-1 and these hit rows are private. (This replacement principle does not assert common pure room.)

If every label can be witnessed with a positive t, the v-generator is a common factor of all augmentation products. The u-private label ensures the socle exponent itself dominates v. Dividing by v then gives a socle in the previous power with the same defect. Suppose therefore there is a label ell whose every fitting gain-gamma hit has t=0. It is neither h nor j, whose selected witnesses have positive t. Choose its selected count (s,0); s<S, so it fits ordinarily.

* If s>=P, exchange (-P,+4) into (s-P,4), which fits ordinarily by domination under L and strict j-cap drop. It retains all residues and gain. This contradicts the choice of ell.
* If s<=P-3, exchange (+P,+4), which preserves residues because U+V=0. Its one-v deletion (s+P,3) fits ordinarily under W with strict h drop. If the shifted hit fits after correcting ell, we have a positive-t witness. Otherwise an ordinary cap at some row other than ell exceeds q: the own cap cannot exceed q_ell+1 because deleting v changes any cap by at most one. Deleting v repairs all excesses and drops at least one cap away from ell. If v_ell>0 it also drops its own hit, giving impossible ordinary gain>gamma. If v_ell=0 it retains ell hit at gain>=gamma, hence equal gamma, again a positive-t witness.
* If s=P-2, the selected count already hits h (first count congruent to S modulo P), contradicting minimum rectangle.
* Thus s=P-1. If u_ell>0, deleting one u drops the ell hit cap and gives a count hitting h, ordinarily fitting at gain gamma. Again impossible.

Consequently ell is v-private, r_ell=d-1, and Z=(P-1,0) has gain gamma. Since 4v_ell=0 mod d, rho_ell(W)=v_ell-1. The two-deletion inequality gives 3v_ell<=d, forcing v_ell=d/4. In particular there are at least two v-private rows.

At Z, adding four v factors gives (P-1,4) inside the L rectangle, ordinarily fitting and still hitting ell. If either shared residual at Z were >=d/2 the half-grid shift would not increase the residual sum, giving a gain-gamma positive-t alternative (or impossible larger gain). Thus both shared residuals at Z are <d/2.

## 2. Restrict v and its private phase

On A,B write v_i/d=(b_i+1/2)/4 with b_i nonnegative integral. The inequality 2v_i<d gives b_i<=1. Since j and ell have at least d/4 each, b_A+b_B<=1.

If v_j=d/2, every shared witness contradicts minimum rectangle or ordinary capacity. At t=0 it fits ordinarily and already hits j. For positive even t it hits both j and its own shared label, so deleting one v gives an impossible ordinary gain increase. For odd t, deleting one v drops the shared hit cap and gives a j-hit, fitting ordinarily at gain gamma and t<6. Thus v_j is not d/2; it cannot be 3d/4 due to ell and the positive shared mass. Hence v_j=d/4.

If b_A=1 (or symmetrically B), the overlap condition forces u_A=d/(2P). Since rho_A(L)>=v_A-u_A>=d/4 and rho_A(L)<d/2, the residual at Z is (rho_A(L)+6v_A) mod d =rho_A(L)+d/4>=d/2, a contradiction. So b_A=b_B=0 and v_A=v_B=d/8. The v-private rows are exactly j,ell and a third row ell', each exponent d/4.

Now rho_i(Z)=(rho_i(L)+3d/4) mod d<d/2 for i=A,B, whereas rho_i(L)<d/2. This forces
    d/4<=rho_i(L)<d/2, rho_i(Z)=rho_i(L)-d/4.
Together with rho_i(W)<d/2 and rho(W)-rho(L)=u-v it gives u_i<3d/8 on both shared rows.

For the third private row ell', residue alignment and rho_ell'(W)+2v_ell'<d imply rho_ell'(W) is d/4-1 or d/2-1; the L residual is d/2-1 or 3d/4-1. The shared residual sum at Z is d/2 less than at L, and u-private residuals are unchanged since the first counts are the same. At v-private j the difference Z-L is -d/2, at ell it is +d/2, and at ell' it is +/-d/2. Equal gain forces +d/2 for ell', equivalently r_ell'=d-1. Thus the three v-private residues r_j,r_ell,r_ell' are d/2-1,d-1,d-1 respectively.

## 3. Shared witnesses force a j replacement

Any selected shared witness has t<=5. At t=2 it hits both itself and j; deletion v would drop both caps, contradiction. At t=3 deletion v makes a j hit and has gain gamma, contradicting minimum rectangle. For t=4 or5 its first count is <=P-1. If s<=P-3, exchange (+P,-4) into (s+P,t-4) ordinarily fitting under W, same gain and hit. The remaining s=P-2 or P-1 cannot hit a shared row: using the modular shifts from W, its shared residual is respectively
    rho_i(W)+3d/8 or rho_i(W)+2d/8,
    rho_i(L)+2d/8 or rho_i(L)+d/8
for t=4 or5. These lie in [0,d-1) since the endpoint residuals are <d/2 and d>=8. Therefore both shared labels can be witnessed at t=0 or1, with s<S and ordinary fitting.

If one has t=0, add two v factors to reach t=2 (j-hit). All counts fit ordinarily under W. On the shared hit row the residual decreases by d/4. On the other shared row with residual x, it changes by -d/4 or +3d/4 depending on whether subtraction wraps. The sum of the three v-private residuals changes by -d/2 (j increases d/2, the other two decrease d/2 each). Thus the total change is -d or 0. The former is impossible by ordinary capacity; the latter gives a j-hit replacement of gain gamma. Hence both shared witnesses have t=1.

Adding one v from t=1 to t=2 changes the private residual sum by +d/4 (j increases 3d/4, the others decrease d/4 each). On the shared hit row the residual decreases by d/8, and on the other by d/8 unless subtraction wraps. Thus if the other residual x>=d/8, adding v produces a gain-gamma j-hit. Otherwise x<d/8. Rotate s by P modulo 2P at fixed t=1. The shared pair (d-1,x) becomes (d/2-1,x+d/2), preserving residual sum and hence gain; both entries now >=d/8. Private residuals are unchanged. If this rotated first count s' is <S, adding v at it yields the desired ordinary-fitting j-hit at t=2.

Only s=P-2 or P-1 has a rotated first count outside [0,S-1]. If both shared witnesses are blocked this way they must have distinct first counts, because their other residuals are <d/8. At the earlier hit row, the later count changes its residual from d-1 to d-1-u_i, which is >d/8 since u_i<3d/8 and d>=8. This contradicts the required small other residual. At least one rotation succeeds. In every case we obtain a j replacement and strictly shrink the minimum rectangle.

This contradiction proves that no-pure descent at R+1 always has a mixed v descent. Together with ascent from R and pure descent above R+1 it proves the theorem, with no restriction on the number of u-private rows.

## Verification and further scope

[MultiPrivateQ43.lean](../sims/MultiPrivateQ43.lean), blob fe9b501fc74847f99990c09eaaf11fde58376f6a: twelve integer lemmas (ten axiom reports, two helper modular reductions), locally checked with Lean 4.36.0-rc2 --error=hasSorry; only standard axioms. The full monomial argument and cited rectangle reduction are analytic. The exploratory finite multi-private enumeration was not used as evidence in the theorem. This result is author-level and requires independent review. More generally the same zero-axis repair argument in Section 1 applies to one-block b=1, P>=Q with the double unit-overrun rectangle, forcing an unavoidable zero-t witness to have s=I*P-1 at a v-private label. For Q=4 that label has exponent d/4. The arbitrary common-order, arbitrary-dimension case remains open.
