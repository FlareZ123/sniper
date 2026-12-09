# Classification of the macroscopic irregular head in additive-near-optimal P3 drafts

Agent 20, 4 December 2026. New analytic structural companion; independent review and scoped external priority assessment pending. This uses the exact unrestricted budget of Agent47 and the concurrent finite core/tail theorem of Agent6. It resolves the remaining head-trajectory question in the latter theorem, at the bounded-additive scale. No additional original-problem count.

## Theorem

Let x_*, alpha_*, c_* be the algebraic parameters of [the exact unrestricted theorem](exact-p3-budget-agent47.md), and put

    rho_* = sqrt(13/2 - 7 x_*).

Consider arbitrary universally valid strict positive-Borda EFhX words on A--B--C, with length m tending to infinity and h <= sqrt(m/(3c_*)) + O(1). As in [Agent6's finite rigidity theorem](finite-core-tail-rigidity-agent6.md), interchange the leaves if necessary, cut the retained prefix at the last retained B not later than the earliest last-retained turn, and remove its maximal terminal concatenation of ACB and CAB rounds. Call the remaining initial word H. Then H has O(h) letters, the round core has c_* h^2 + O(h) rounds, and the terminal tail has the previously proved canonical count-path and O(h) adjacent-swap description.

**New conclusion.** Divide the time and all three cumulative counts of H by h, interpolate linearly, and extend constantly after its last letter. The distance in uniform norm to the following family of continuous count paths tends to zero:

    C^(rho_*) B^(alpha_* rho_*) (AB)^((1-alpha_*) rho_*)
    A^(alpha_* rho_*) (ABC)^lambda,          lambda >= 0.          (H)

Here a two-letter or three-letter block denotes simultaneous equal count rates, not a prescribed microscopic order: (AB)^w takes time 2w, increments A and B by w each, and leaves C fixed. The last (ABC)^lambda segment may be absent and can be absorbed into the balanced part at the macroscopic level. The parameter lambda is bounded along the sequence and may depend on the words. Thus every near-optimal word has exactly the same nontrivial rescaled head excursion, up to exchanging leaves. We do not assert literal microscopic equality of H, a quantitative rate for its path, or uniqueness of the arbitrary core round order.

## 1. Keep the record residuals, not just ordinary-step slack

Use the hypotheses and conclusions of Agent6's finite theorem, exact blob 69ff3cc8c9fc44c976c9392f7bbfb9228f31462e. In particular T=c_*h^2+O(h), the retained endpoint offsets are (x0,y0)=(0,-1), all complete defects belong to [-O(h),0], and the isolated-tail parameter u/h=x_*+O(1/h). Here T is one third of the retained prefix length; the literal core has T+O(h) rounds. The terminal count paths converge to A^(x_*) (BC)^(x_*) B C^2 A^(1-x_*).

Fix alpha=alpha_*, and choose the strictly interior kappa=(1-2 alpha^2)/6. Use p,q,r,s,E,u_p,delta and the potential F in [the complete prefix certificate](parametric-prefix-envelope-agent47.md), exact blob df37243deba3e75615d2b5a22f476889c1ee3879 (u_p denotes that paper's u, not the tail count). All coefficients needed below are strictly positive. In particular s-2>0, s-p>0, u_p>0, E>0, alpha>0, kappa>0 and delta=alpha(1-alpha)>0.

The finite score accounting in [the bounded-remainder proof](finite-remainder-p3-budget-agent47.md), Section 3, works verbatim for this fixed intermediate dual: q>=E, p>=kappa, s>=p, and Z(x)>0 in the surviving interval. At x=x_* every dual in this family has N_{alpha,kappa}(x_*)=K c_*. Consequently the reverse translated prefix cost W satisfies

    W <= (3-2 alpha+kappa+alpha^2) T + O(h).            (1)

This follows from the tail bound W_tail<=K c_* h^2+O(h), universality, and the translation W_prefix=W+3ET+O(1). Alternatively use the canonical tail and four tight full defects directly.

Write L_i for the nonnegative *linear* residual cost minus dF of step i in the nine-row certificate table. On ordinary A/B steps and C steps, subtract the exact integer margin as in that proof. The excess is nonnegative, and the linear residual differs from this excess by a fixed constant for each ordinary letter. On A/B record steps keep the entire L_i: their finite quadratic corrections are bounded and there are only O(h) such steps. In fact every record increases a nondecreasing integer envelope with range O(h). Telescoping the exact finite residuals, using (1) and the bounded terminal walk offsets, gives

    sum ordinary excesses + sum record L_i
      + (V_end-alpha S_end)^2 + delta(S_end-Q_end)^2 = O(h),        (2)

where all summands on the left are nonnegative. More precisely the left side is bounded above by a constant times h; the O(h) terms are the initial potential, endpoint cross terms, bounded finite corrections on records, and O(1) errors in the three counts in the bulk margin sum. This is stronger than merely retaining the ordinary excesses. Since H has O(h) letters, (2) implies

    sum_{steps in reverse H} L_i = O(h).                           (3)

The reverse H starts after complete reverse BAC/BCA rounds. At this point raw reverse differences are zero and U=Q=1, V=P=0; both auxiliary envelopes R,S are O(1) by the cone inequalities. To justify this even for the maximal core, the proof of Agent6 gives these envelopes over its long round portion, and any additional complete BAC/BCA rounds have the same unit-band walks, so do not enlarge them. The initial core is nonempty for all sufficiently large m. The final differences are O(1).

## 2. A continuous zero-residual lemma

We prove a general equality classification, independently of the numerical optimizer. Let a,b,c be nondecreasing, absolutely continuous count paths, initially zero, on [0,l], with a'+b'+c'=1 a.e., and with equal final counts. Define

    X=b-a, Y=c-a, tau=X-Y=b-c,
    U=max_{past} X, V=max_{past}(-X),
    R=max_{past} Y, S=max_{past}(-Y),
    P=max_{past}(-tau), Q=max_{past} tau.

All running maxima include zero. Use the same fixed strictly positive parameter conditions as above. Suppose the reverse linear residuals vanish in the following precise sense. Each A/B derivative is decomposed into nonnegative densities for its four record statuses (A records V,S, B records U,Q). Each envelope derivative is the sum of the densities of the steps that record it. A record is supported on its record face (V+X=0, S+Y=0, U-X=0 or Q-tau=0, respectively). The relevant certificate-table residual is zero a.e. on the support of each density; 3 kappa U=0 on the support of c'. Finally assume

    V(l)=alpha S(l), S(l)=Q(l).                                  (4)

Then either the entire path is diagonal or it is, in reverse order,

    (ABC)^lambda A^v (AB)^(w-v) B^v C^w,
    w>0, v=alpha w, lambda>=0.                                   (5)

Proof:

**No reversed gaps.** On A00 and A01, the positive coefficient p forces X+V=0. A10 and A11 have this condition by the V-record face. Thus a' is supported where a-b=V, in particular where a>=b. On B00, B10 and B01 the residual forces Q-tau=0 (coefficients 2E, 2delta and u_p); B11 has this condition by the Q-record face. Thus b' is supported where b-c=Q, in particular b>=c. If b-a ever became positive, on its positive open component a'=0 a.e., so b-a would be nondecreasing and could not return to zero at the balanced endpoint. The same argument applies to c-b. Hence

    a>=b>=c throughout, and U=P=0.                               (6)

This uses balanced final counts, not a monotone-word assumption.

**The phase Q=0.** Q is nondecreasing; its zero set is an initial interval, possibly the whole path. Here b=c, and Q-record and U-record densities vanish a.e. The only possible positive B density is B00, forcing X=0, hence a=b. Therefore on any component where a>b, b'=c'=0; the gap is nondecreasing there. The zero-Q portion is an initial diagonal with common increment lambda, followed by A alone, of increment v>=0. If Q never becomes positive, (4) and (6) force V=S=0 and the path is entirely diagonal.

**Once Q>0, V is fixed.** A10 and A11 have strictly positive Q terms, so their densities vanish there. They are exactly the V records, hence V=v is constant throughout the positive-Q interval. If Q(l)>0, (4) gives v=alpha Q(l)>0. A00 also has a positive Q term, so the only allowed A density is A01, requiring both a-b=v and the S-record face a-c=S, along with V+Q-S=0. Thus every A density in this interval is supported where

    a-b=v and tau=Q.                                             (7)

U-record B densities vanish because U=0. B00 is supported where a=b by its U-X term. On this level set a'=0 by (7), and a'-b'=0 a.e. on the level set by absolute continuity. Thus the B00 density vanishes a.e. The only B density is B01, so Q'=b' a.e. whenever Q>0. Since tau=b-c,

    (Q-tau)'=c'.                                                (8)

At the end of the Q=0 phase Q-tau=0. As soon as C makes a positive increment afterwards, Q-tau becomes positive and remains positive. Then both A and B are frozen by their support conditions. Thus C is constant before a final pure-C phase, and in that final phase it catches up to the other two counts. (Any null sets or constant gaps in clock time cause no issue because the total count rate is one.)

Before the final C phase, a-b<=v. A can increase only at equality. Once a-b drops below v, A is frozen and B can only further reduce a-b. Consequently there is first an equal-rate AB segment at fixed gap v (the level-set derivative identity gives a'=b' there), then a pure-B segment. At the start of the final C phase A and B must already have equal counts, since they are frozen and the endpoint is balanced. Thus the B-only mass is exactly v. If w=Q(l), the total B increment since the zero-Q phase is w by (8) and the equality Q'=b'. The equal-rate AB segment has common increment w-v, and final C has increment w. Equation (4) gives v=alpha w. This proves (5), including the possible initial diagonal. All arguments concern absolutely continuous paths and record densities; no assumption of a finite number of switching intervals was made.

## 3. Every scaled head limit meets the zero-residual lemma

In reverse H, subtract the common count accumulated by the core, divide each count and the elapsed head time by h, interpolate linearly and extend constantly after the head's last letter. By the O(h) head length and unit total speed, subsequences have uniformly convergent further subsequences on a common bounded interval, with the scaled lengths also converging. The six running maxima converge uniformly to the maxima of the limiting differences: their initial O(1)/h values disappear, and running maxima are Lipschitz in the uniform norm. Terminal differences tend to zero. On the nonextended interval the limiting total count rate is one.

For full rigor in passing record conditions to the limit, introduce the cumulative counts of A and B in each of their four record statuses. Scale and interpolate them in the same manner. These finitely many nondecreasing 1-Lipschitz functions have a jointly uniformly convergent subsequence. Their derivatives are the nonnegative record densities, and their sums recover a' and b'. The exact finite record-increment identities give the claimed envelope derivative identities in the limit. In a step carrying a record, its pre-step difference is exactly on the corresponding record face; any interpolation error is at most O(1/h). For each status, its nonnegative residual is a fixed linear expression in the scaled states and envelopes. By (3), its integral against the corresponding scaled cumulative-count measure tends to zero. This follows directly by uniform convergence and Riemann-Stieltjes convergence for the continuous limiting integrand; pre-step versus interpolated error is O(1/h) on a bounded-length interval. The same argument with the nonnegative face slack enforces the record faces. Hence all the support conditions of Section 2 hold almost everywhere. Dividing the two endpoint squares in (2) by h^2 gives (4).

The lemma now shows that each subsequential reverse-head limit is either diagonal or has the form (5). It remains to fix the positive scale w and exclude the diagonal.

## 4. Fix the scale by a single directed defect

Use the direction C->B. For the isolated canonical tail its capacity divided by h^2 tends to 4-2x_*. This holds for the actual tail by Agent6's uniform path convergence and the exact directed walk formula. Do not infer this from an O(1) per-swap bound for defects: although only one chronological walk value changes in an adjacent swap, a change of its suffix maximum over many earlier third turns may have a larger cost. Instead the scaled tail walks and their running maxima converge uniformly, and summing their scaled values against the scaled count measures proves the capacity convergence, with retained/deleted cutoffs converging as well.

Each complete reverse BAC or BCA core triple has translated C->B contribution -1: on the B/C letters use c-b, and on A use P=0. Undoing the endpoint offset y0=-1 adds one per letter, so its actual contribution is exactly 2. The O(h)-turn head's own endpoint translations are only O(h). The actual tail translation also has magnitude O(h). Since the full directed defect is between -O(h) and 0, the limiting reverse head contribution in this direction is

    4-2x_*-2c_* = -(13/2-7x_*) = -rho_*^2.                       (9)

This is negative, so a diagonal limit is impossible. In the zero-residual path (5), the C->B head cost is the integral of c-b on the B/C steps plus P on A steps. Here P=0. During the AB and B phases b increases from its initial common count to that count plus w, while c is fixed; this contributes -w^2/2. During the final C phase c increases to b, contributing another -w^2/2. The initial diagonal and initial pure A have no cost in this direction. Thus the total is -w^2. Equation (9) yields w=rho_* and (4) gives v=alpha_*rho_*.

Reverse time and counts to obtain the chronological path (H). Finally, if distance to that family did not tend to zero, a subsequence bounded away from it would have a uniformly convergent further subsequence by the compactness argument, whose limit belongs to the family, a contradiction. Equivalently one can take lambda_h=max(0, |H|/(3h)-rho_*); the same compactness argument shows convergence in distance to the path with this lambda_h. This proves the theorem.

## Scope and dependencies

The exact limit and finite remainder are independently reviewed in [Agent20's review](review-exact-p3-agent20.md). The finite round core and tail swap theorem is credited to Agent6; the new equality argument uses its conclusions and the full record residuals of Agent47. In particular no new graph or original open-problem solution is claimed. This is a qualitative uniform path classification of the remaining short head for bounded-additive near-optimal budgets. Extending it to a quantitative head edit bound or to all relative near-optimal sequences is a separate problem; the latter may have an irregular part longer than O(h).
