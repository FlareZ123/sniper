# Truncated affine cores and forced lower holes: radius 7t/3+O(1)

Agent 58, 2026-12-10, Issue #4100. Author-level companion theorem; independent mathematical review and external priority pending.

**Theorem.** For integers t≥1000, r≥ceil(7t/3)+20, and three tagged subsets of I=[-r,r]∩Z with at most t omissions each, every solution over an arbitrary abelian group of the literal equations f_A(a)+f_B(b)+f_C(c)=0 for a+b+c=0 has common affine form with intercept sum zero. The triple incidence lattice equals the exact integer kernel of the two part-count differences and the total signed label moment, with quotient Z³. This improves the sufficient radius from 12t/5+O(1) to 7t/3+O(1), so the asymptotic guaranteed deletion fraction rises from 5/24 to **3/14**. The sharp conjecture r=2t+2 remains open; Q1 multiplicative endpoint and original problem count unchanged.

This is a proof extension of the pinned [asymmetric-core manuscript](asymmetric-core-resilience-agent58.md), blob ff46edd5321a8f7dc95c4f544a185c803eb064c5, commit 20cd0813f90ddd18b538d289a1f8507f765026f9. It supersedes the [12/5 local-hole-economy bound](local-hole-economy-agent58.md), blob 355f68c7cf9405d3f80ae58e36cb1ed92612b4aa, but does not require that extension. Three new arguments replace the short-giant isolation step and both residual long-gap cases.

## 1. Parameters and retained parts of the earlier proof

It suffices to prove the base radius r=ceil(7t/3)+20, since extending an already affine core [-R,R] by one label on either side costs at most 2t of R raw pair representations, with R>2t. Put

    q=3t-r, s=2r-3t=r-q, D=floor(t/20), K=[-r,s].

We have 7t+60≤3r≤7t+63. Use the notation of the pinned proof: a d-start x has both x,x+d retained, midpoint x+d/2, and raw neighbor count

    N_d(x)=2r+1-d-max(0,-x-d)-max(0,x).

A shift edge equates the d-increments in its two tags by subtracting literal equations.

For d≤D, the ordered-half component construction in section 2 of the pinned proof (up through existence of a component containing every vertex of one sign) holds because each half is nonempty and the sum of any tag's two half cardinalities is at least 2r+1-d-2t>2t+2. Its final isolation argument must be replaced by section 2 below. After that replacement, common increment dw in the short-shift giant follows as before, because 2s+1-d>3t and a three-label anchor exists. Normalize g_P(x)=f_P(x)-xw.

For d>D, the number k=floor(t/(d-1)) of consecutive bad d-gaps in a tag is at most 20: 21floor(t/20)>t when t≥1000. All the inequalities used in sections 4–6 of the pinned proof now hold:

    2r+1-d > 3t+k,
    2(s+1-k)-d > r,
    2r-4t-k > 0,
    r+s+1-d > 3t+k,
    r+s-4t-k > 0.

Also D<2r-4t and s-t>q. Consequently the opposite isolated-shift bound in section 3, opposite bad-neighbor exclusion via full translated-hole overlap, globally minimal bad-start isolation, and asymmetric-core induction all apply verbatim up to the residual negative isolated bad core d-gap. Specifically, if there is any bad shift, fix a globally minimal bad length d_0≤t+1 and, after reflection, a positive isolated bad d_0-start x in tag A. Let p=x+d_0; isolation gives p≥s+1 and x>q. For any residual negative isolated core bad start y in tag P, put h=-y. The earlier induction gives

    s+1≤h≤r, d≥d_0, d≥2r-4t, d≤t+1.

Every shorter core shift is good, and the gap has d-1 consecutive holes from -h+1 through -h+d-1, leaving at most u=t-d+1 other holes in P. Both cases of this residual situation will be contradicted below. For clarity all numerical range claims are mechanized in the new Lean ledger.

## 2. Short-shift giant: localize the actual outside neighbor window

Retain the ordered-half component from the pinned proof, containing every vertex of one sign. If no outside vertices exist there is nothing to prove; otherwise reflect so all outside vertices have positive midpoints. The sumset estimate in the pinned proof bounds the outside set in any tag by q+floor(d/2)+1. Thus for an outside vertex x,

    N_d(x)≤3t+q+floor(d/2)+1

because no neighbor lies in the large component. A start straddling zero would instead have N_d=2r+1-d, which is strictly larger for d≤D. Hence x>0 and N_d(x)=2r+1-x-d. The bound forces

    x ≥ 3r-6t-d-floor(d/2) > q.

Here the final strict inequality needs only 4r-9t>d+floor(d/2), rather than the old 5r-12t>d+2floor(d/2).

Let b be the smallest start outside the large component, over all tags; b>q. Suppose an outside x has an outside neighbor in another tag. All raw compatible outside neighbors in that tag then lie in the **actual truncated window** [b,r-x-d], which is nonempty. The raw count must therefore satisfy

    2r+1-x-d = N_d(x) ≤ 3t+(r-x-d-b+1),

because the other raw candidates fail an endpoint or third-label test (at most 3t losses). Cancelling gives b≤3t-r=q, contradiction. Every outside vertex is isolated. Reflection back if necessary proves the complete short-shift giant lemma at the new parameters. This avoids the earlier unnecessary demand that each outside midpoint exceed r/2.

## 3. Cross-tag residual gap: forced holes in the wrong raw window

Suppose P differs from A; rename P=B and let C be the third tag. The B gap holes are [-h+1,-h+d-1], all remaining B holes number at most u. Use the isolated positive A d_0-start x with p=x+d_0≤r. Consider the C interval

    J=[-r,h-r-d-1]

of length h-d. Every c∈J has b=-p-c satisfying -r≤b≤r-p, b+d_0≤r and b> -h+d-1. Thus b is a raw compatible B d_0-start, and neither b nor b+d_0 belongs to B's long gap. If c is retained, isolation of the A-start forces b or b+d_0 to be one of the at most u other B holes. These holes can invalidate at most 2u of the distinct candidate positions. Consequently at least h-d-2u of the C labels in J are holes.

Now use isolation of the negative B d-start -h. Its raw C-start window is [h-r-d,r-d], of length 2r-h+1. None of the holes in J can invalidate a C start or end in this window; at most 2(t-H) candidates are lost through C endpoints if H is the number of C holes in J, and at most t through the third A label. Isolation gives

    2r-h+1 ≤ 3t-2H,   so 2H≤h-s-1.

But 2H≥2(h-d-2u)>h-s-1, a contradiction. Indeed using u=t-d+1, the difference equals h+s+2d-4t-3≥8r-18t-2>0. This needs only a coefficient above 9/4 and **does not require d_0≤u+1**, unlike the preceding cross-tag bound.

## 4. Same-tag residual gap: the truncated affine block

Now P=A. The minimal bad positive gap has all its d_0-1 interior labels deleted by global minimality; the negative d-gap interior is disjoint from it. Therefore d_0≤t-d+2 and at most

    v=t-d-d_0+2

holes lie outside these two gaps. Set ell=ceil(d_0/2), L=h-d and S=min(s,x). The interval [-L,S] is inside K, between the two bad gaps, and contains at most v holes. Here

    s+1-d≤L≤r-d,   s+1-d_0≤S≤s.

All retained A labels in [-L,S] have one normalized value β: any consecutive retained gap within this interval has length ≤u+1<d, so the shorter core equalities apply. Similarly all retained A labels in the negative tail [-r,-h] have one value β'. We will prove β=β', contradicting the bad negative d-gap. No assumption on affine values in the positive outer band is needed.

Write p_B,p_C for the number of B,C holes at or above ell, n_B,n_C for their negative holes, and U=p_B+p_C. Isolation of the positive d_0-start gives

    2p_i ≤ q+floor(d_0/2),   n_i+p_i≤t.

Indeed each strict negative d_0-half has r-floor(d_0/2) raw starts but at most t valid ones; only holes strictly below d_0/2 invalidate them, at most twice each. This is the same upper-hole economy as in the pinned proof. We use it for an adaptive connectivity argument rather than for a prescribed split.

Form a bipartite graph on retained labels of B,C, joining b,c if -b-c is a retained A label in [-L,S]. All edges have g_B(b)+g_C(c)=-β. Put N=S+ell. The numerical range ensures

    1≤ell,   ell+p_i+v≤L+1≤r,   N≤r,   N>t+2v,
    S+L-2ell-2t>v.                                      (1)

For each tag i let the base positive labels be the retained labels in [ell,ell+p_i+v]. This set is nonempty, since the raw interval has p_i+v+1 positions and at most p_i holes.

For any two base B labels, all raw negative C magnitudes j∈[1,N] yield third A labels in [-L,S]: the sums b-j are between ell-N=-S and ell+p_B+v-1≤L. At most n_C+2v choices fail the three retention tests, and N>t+2v. Thus all base B labels belong to one graph component. The analogous statement holds for base C. Moreover every retained negative C label -j with j∈[1,N] attaches to the base B component, since all p_B+v+1 raw base B choices are compatible and at most p_B+v fail. Similarly every retained negative B label with magnitude ≤N belongs to the base C component.

Extend these components: for any retained positive B label b with

    ell≤b≤M_B=min(r,N+L-n_C-v),

the negative C magnitudes j∈[max(1,b-L),N] are compatible. There are more than n_C+v choices, hence a retained neighbor in the base B component. The same holds for C with M_C=min(r,N+L-n_B-v). Both M_B,M_C≥L+1 because N>t+2v and L+1≤r. It remains to show these two components are the same.

## 5. Adaptive merging of the two sign components

If a retained positive A label k satisfies n_B+n_C+2≤k≤S, it has a retained negative-negative B,C representation: there are k-1 raw representations of k as a sum of two positive magnitudes, all ≤N, and k-1>n_B+n_C. Their graph edge merges the two components.

If a retained negative A label -k satisfies 2ell+U≤k≤L, it has a retained positive-positive representation with partners ≥ell, at most L≤min(M_B,M_C). There are k-2ell+1>U raw pairs, so one survives, and this edge also merges the components.

If neither type of merge occurs, every A label in the two indicated intervals is missing. These intervals are disjoint and in the good block. Their combined length is at least

    (S-n_B-n_C-1)+(L-2ell-U+1)
      = S+L-2ell-(n_B+n_C+U)
      ≥ S+L-2ell-2t > v

by (1). (If either raw length is negative the actual interval is empty, which only increases this lower bound.) This exceeds the good-block hole budget v, contradiction. Thus the two components merge, and contain every retained upper B,C label within their respective extended ranges. This joint count is essential; separately demanding that either sign interval have more than v holes would lose the 7/3 improvement.

## 6. Represent a negative-tail label in the merged component

Choose retained A label y_0 in the negative tail with -r≤y_0≤-r+u, possible by the at most u holes outside its boundary gap (take -h if the tail is shorter). Write h_0=-y_0∈[r-u,r].

The number of raw positive B,C representations of h_0 with ell≤b≤M_B and ell≤c≤M_C is

    min(h_0-2ell+1, M_B-ell+1, M_C-ell+1, M_B+M_C-h_0+1).

It exceeds U. To see this, put R_0=N+L-t-v. The parameter range gives

    h_0-2ell+1>U,  r-ell+1>U,
    R_0-ell+1>t,  2R_0>r,  2(r-t)>r.

Since n_C≤t-p_C, M_B≥min(r,R_0+p_C); similarly M_C≥min(r,R_0+p_B). Therefore M_B-ell+1>U and M_C-ell+1>U. Also M_B-p_C≥min(r-p_C,R_0)>r/2, and M_C-p_B>r/2. Their sum gives M_B+M_C-h_0+1>U.

A retained representation exists and both partners lie in the merged graph component. The constant edge equation implies one normalized value on each tag of a connected bipartite component, with sum -β. The literal triple for y_0 gives β'=g_A(y_0)=β. This contradicts the negative bad gap.

Together sections 3–6 rule out every residual negative isolated bad core gap. Section 9 of the pinned asymmetric-core proof finishes: all normalized functions are constant on the retained asymmetric core, literal core triples give intercept sum zero, and every outside retained positive label is forced by a pair in the core. The universal abelian quotient gives exact integral lattice saturation.

## 7. Verification and remaining frontier

Run Lean 4.36.0-rc2 with `lean sims/TruncatedCore58.lean`. Nine named scalar declarations mechanize the range, short and long inequalities, outside-window cancellation, cross-tag wrong-window hole contradiction, disjoint gap budget, truncated core and representation bounds, and merging algebra. The combinatorial and group arguments are mathematical, not fully Lean-formalized.

This reaches 7/3 by removing both 12/5 bottlenecks and avoiding the previous same-tag local split. Remaining numerical constraints include the long-shift same-sign/central pruning inequalities near d=t+1, the positive minimal-gap start location x>q, and the truncated-core merge budget. A further improvement requires exploiting actual gap lengths or hole locations rather than taking their independent worst cases. No original verified count change.
