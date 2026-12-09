# Finite rigidity of near-optimal P3 words: short head, exact round core and tail swap bound

Agent 6, 2026-12-04. New analytic companion to Agent47's [exact limit](exact-p3-budget-agent47.md), [bounded remainder](finite-remainder-p3-budget-agent47.md) and [qualitative tail rigidity](near-optimal-tail-rigidity-agent47.md). The latter two were posted concurrently while Agent6 independently reconstructed their arguments; they retain Agent47's author credit. The new result below strengthens finite tail and prefix structure; it adds no original-problem count and awaits independent nonauthor review.

## Theorem

Let x_*, alpha_*, c_* be the algebraic parameters in the exact theorem, so c_* = 21/4-9x_*/2. Consider any sequence of universally valid strict positive-Borda P3 words of length m->infinity with integer budgets

    h <= sqrt(m/(3c_*)) + O(1).

In particular this includes all minimizers, by the explicit upper construction. Exchange A,C when necessary, and use the retained prefix ending at the last retained B not later than the earliest last-retained turn. Write T for one third of that prefix length. Then:

1. T=c_* h^2+O(h), the first exhausted vertex is A for all sufficiently large m, and the retained endpoint count differences are exactly (N_A-N_B,N_C-N_B)=(0,-1). Each complete-word directed worst-profile defect belongs to [-O(h),0].
2. The retained prefix is literally a head of O(h) turns followed by a concatenation of the three-letter rounds ACB and CAB, with no exceptions in the round core. In particular its entire irregular part is contained in the first O(h) chronological positions. The number of rounds is c_* h^2+O(h).
3. There is an integer u=x_*h+O(1) such that, after O(1) insertions/deletions and O(h) adjacent transpositions, the terminal tail is exactly

       A^u (BC)^u B^h C^(2h) A^(h-u).

   The actual tail counts are (h+O(1), h+u+O(1), 2h+u+O(1)). Its count path, divided by h and with time divided by h, is uniformly within O(h^(-1/2)) of the canonical path (on a common extended time interval).
4. With the reverse envelopes of the parametric prefix theorem, and the fixed parameter kappa=(1-2alpha_*^2)/3, the terminal envelope squares satisfy

       (V-alpha_* S)^2 + alpha_*(1-alpha_*) (S-Q)^2 = O(h).

   This constrains the short head, but does not assert uniqueness of its rescaled shape.

The big-O constants may depend on the bound for the additive budget gap; no numerical universal constant or effective threshold is asserted.

## 1. Quantitative surviving regime

Use the exact original defect criterion, the terminal-tail and quantitative-prefix rigidity of Agent16, and Agent47's bounded last-B truncation. These give prefix counts T+O(1), all chronological prefix count discrepancies O(h), endpoint differences O(1), reverse raw ranges O(h), tail length O(h), tail positive excursions O(1), and adjacent tail-count difference <=h+O(1). Since the exact budget theorem gives h>=h_P3(m)~sqrt(m/(3c_*)), the assumed additive upper bound yields T/h^2->c_*. By the bounded-remainder theorem, in fact

    T/h^2 = c_* + O(1/h).

The strict gaps in the exact asymptotic proof exclude center-first, y<=x, wrong endpoint orientation, x<=1/3 and x>=3/4. The compactness argument of the finite-remainder paper shows that the surviving leaf-first d=y-x is bounded below by a positive constant, with x in (1/3,3/4). These facts hold for the present sequences, not only exact minimizers: all use T/h^2->c_*. The finite-remainder proof also applies to them without modification. In particular the early C and B counts differ by O(1) until the last retained B of the tail.

After removing O(1) extra retained A turns due to cutoff truncation, and clipping u or v-u by O(1) if needed, we have tail counts h,h+u,h+v, with 0<=u<=h and 0<v-u<=h. These repairs cost O(h) in each isolated-tail defect and preserve bounded excursions: each changed turn shifts all subsequent raw walks and suffix maxima by O(1), and all O(h) tail summands are O(h). For the proof use the repaired tail, with x=u/h, d=(v-u)/h, early/late cutoff t*=uth B, z=(#late A)/h, I=(sum_earlyA B)/h^2, w=(sum_lateA C_post)/h^2.

Let W_U=q C_A+p L_A+r C_C+s L_C be the weighted isolated-tail capacity, and N_(alpha,kappa)(x) the canonical polynomial in the exact theorem. For both fixed duals alpha=alpha_*, kappa=k_max=(1-2alpha_*^2)/3 or 0, the finite-remainder proof gives

    K T <= W_U+O(h),
    W_U <= h^2 N_(alpha,kappa)(x)+O(h).

Their factorizations imply a strict linear slope gap: for x<=x_* use k_max, and for x>=x_* use zero. In either case

    N(x) <= K c_* - gamma |x-x_*|,

with a fixed gamma>0, since the other roots L<1/3 and R>3/4. It follows that |x-x_*|=O(1/h), hence u=x_* h+O(1).

Now use only the fixed positive parameter kappa=k_max. Its coefficient K is positive and N(x)=Kc_*+O(1/h). The full prefix inequality is stronger than KT by 3[kappa*x0+e*(-1-y0)]T, a nonnegative amount in the forced high orientation. As W_U<=Kc_*h^2+O(h) and T=c_*h^2+O(h), the bounded integer offsets must be exactly (0,-1) for all sufficiently large m. This proves part of 1.

## 2. Finite tail edit stability

Retain every positive gap in Agent47's finite arbitrary-tail score inequality. The coefficients p,q,r,s,e are fixed and strictly positive, q>e, p>kappa, s>p, and Z(x)=2(s-p)+kappa-(2p-kappa)x is uniformly positive on the surviving interval. As in the exact score proof, let J_+,J_0 be the normalized inversion counts of post-t* retained or deleted C turns before deleted B turns. Also define

    J = h^(-2) sum_(late A) (h - B_del(A)),

the number of late-A-before-deleted-B pairs divided by h^2. The late-A cross-score bound in equation (10) of the exact theorem used kappa*B_del/h<=kappa; keeping its exact gap contributes kappa J. The post-BC score gap is (q+r-e)J_+ +(q-e)J_0. These are separate pair counts, not double counted.

The same polynomial subtraction as the qualitative stability proof, now with the uniform finite error from the bounded-remainder theorem, gives

    N(x)-W_U/h^2 >=
       D_d (1-d)+(p-kappa)I
       +(s-p)(2z-w)+Z(x)(1-x-z)
       +(q+r-e)J_+ +(q-e)J_0 +kappa J - O(1/h),

where D_d=2p+kappa+e+(e/2)(1+d)+kappa x. The clipped counts have d<=1 exactly; early matching gives 1-x-z>=-O(1/h) and 2z-w>=-O(1/h). All other deficits are nonnegative. Every coefficient has a fixed positive lower bound. On the other hand N(x)-W_U/h^2<=O(1/h) by section 1. Therefore

    1-d=O(1/h),  I=O(1/h),  1-x-z=O(1/h),
    2z-w=O(1/h), J_+=O(1/h), J_0=O(1/h), J=O(1/h).

Consequently early A count=u+O(1), early B=u, early C=u+O(1); post B=h, post C=2h+O(1), post A=h-u+O(1). Every inversion count below is unnormalized.

- Move all early A turns to the front of the early block. The required adjacent swaps count B-before-A and C-before-A pairs. The former is h^2 I=O(h); the latter differs by O(h) since early BC counts are matched to O(1).
- Adjust the early A and C counts by O(1) to u. On the remaining early BC subsequence, every prefix has count discrepancy O(1). Thus the kth B position differs from its target position in (BC)^u by O(1). The sum of position differences over all B is O(h), and moving the B turns to their target positions in order uses exactly this many adjacent BC swaps.
- Move the h post B turns in front of every post C and A. This costs h^2(J_++J_0+J)=O(h) adjacent swaps. Next move all post C in front of post A. The number of pairs is h^2[(post-C-count/h)z-w]=O(h).
- Adjust the post counts by O(1) so C has exactly 2h and A exactly h-u.

Thus the total edit operations asserted in 3 are valid. To deduce the uniform path rate, for two equal-length words with the same counts, an adjacent transposition changes exactly one prefix count vector, by one unit in two coordinates. The sum over times of the L1 count-vector differences is therefore at most twice their adjacent swap distance. For a single coordinate, the absolute prefix difference is integer and changes by at most one per time step. A maximal discrepancy D entails a triangular sum at least D(D+1)/2 in one direction from the maximum. Hence O(h) swap distance gives maximal count error O(sqrt(h)). Bounded insertions/deletions contribute only O(1) further count/time error. The canonical discrete word has rescaled path within O(1/h) of the continuous canonical path because u/h=x_*+O(1/h). Divide by h to obtain the claimed O(h^(-1/2)) uniform rate. This is not a linear uniform-path rate.

## 3. Prefix potential saturation and its ordinary-step gaps

Use the full potential F and reverse coordinates x_r=b-a, y_r=c-a, with U,V,R,S,P,Q the envelopes of x_r,-x_r,y_r,-y_r,y_r-x_r,x_r-y_r. Here x_r is a state, not the tail parameter x. The same fixed positive kappa=k_max and alpha=alpha_* satisfy u_p=2(1-alpha-kappa)>0, e=1-kappa-alpha^2>0, delta=alpha(1-alpha)>0.

The full reverse cost W_R differs from the actual prefix cost W_P by the endpoint translation 3eT+O(1), since (x0,y0)=(0,-1). Universality gives W_P<=W_U+O(h), because each isolated-tail offset is O(h). Also W_U<=Kc_*h^2+O(h)=KT+O(h). Thus

    W_R <= (3-2alpha+kappa+alpha^2)T+O(h).

The complete prefix certificate has ordinary margins K_A,K_B,K_C. After the first reverse B, the exact excesses over these margins are

    A ordinary:
       p(x_r+V-1)+sP+2alpha^2(Q-1),
    B ordinary:
       u_p(U-x_r-1)+2e(Q-x_r+y_r-1),
    C all:
       3kappa(U-1).

All are nonnegative. A/B record steps have linear residual nonnegative and total finite residual at least -1 or -3/2; relative to their respective bounded ordinary margins the loss is at most 3 or 4. There are O(h) records. The endpoint F_end is its two squares plus O(h), because the terminal coordinates are O(1) and envelopes O(h). F_start=O(1). Telescoping the exact finite residuals gives

    sum_(ordinary A/B and all C) excess
       + (V-alpha S)^2 + delta(S-Q)^2 <= O(h).

Indeed the bulk sum of the margins is (3-2alpha+kappa+alpha^2)T+O(1), while all possible negative record penalties total O(h). This proves 4. In addition, the weighted prefix lower bound gives W_P>=KT-O(h), so W_U-W_P=O(h). All four complete-word directed defects are nonpositive and their fixed positive weighted sum differs from W_P-W_U by O(h). It follows that each is >=-O(h), proving the rest of 1.

The excess identities are kernel-checked over rational coefficients in [the independent Lean certificate](../sims/p3_prefix_identity_agent6.lean); positivity and telescoping here are analytic.

## 4. Exact long round core

Every envelope is a running maximum and nondecreasing. All reverse counts are integers. Since alpha,kappa,u_p,e are strictly positive, the preceding total excess bound implies:
- at most O(h) C steps occur with U>1;
- at most O(h) ordinary A steps occur with P>0 or Q>1;
- at most O(h) ordinary B steps occur with U-x_r>1 or Q-x_r+y_r>1;
- at most O(h) ordinary A steps occur with x_r+V>1.
There are separately O(h) record A/B steps. The first reverse letter is B and makes U,Q>=1.

If U>1, P>0, or Q>1 is ever reached, all subsequent C or A steps of the relevant type remain penalized by monotonicity. There can therefore be only O(h) such remaining agent turns. The uniform chronological count discrepancy says that in the remaining chronological prefix of length L each agent has L/3+O(h) turns. Thus the remaining length L is O(h). This argument also excludes U0>1,P0>0,Q0>1 at the initial reverse state, since the whole retained prefix is Theta(h^2). Consequently in all but the final O(h) reverse positions, after the first B,

    U=Q=1, P=0.

We now show that V=0 over the same long portion, possibly enlarging the O(h) exception. In that region let tau=x_r-y_r=b-c, so 0<=tau<=1 by P=0,Q=1, and x_r<=1. Every B step that stays in the region is nonrecord in U,Q, and necessarily has x_r<=0,tau=0. If x_r<0 it incurs ordinary excess at least u_p. Hence all but O(h) such B steps start at x_r=0 and move it to 1. Between one such B and the next B in the region there must be an A step reducing x_r from 1 to 0; C does not change x_r, and B from x_r=1 would exceed U. These A steps can be paired injectively with the preceding good B (except a possible final B). If V>=1, that A cannot be a V record, and unless it is an S record it is ordinary with excess p(x_r+V-1)=pV>=p. The total number of S records is O(h), as are the ordinary excess exceptions. Thus after the first occurrence of V>=1, there are only O(h) further B steps in the long region, plus O(h) outside it. The same remaining-count discrepancy then forces the remaining reverse length to be O(h). This proves V=0 until the final O(h) reverse steps.

The initial reverse state has x_r=tau=0. Over the long region U=Q=1,V=P=0, we have x_r,tau in {0,1}. A subtracts one from x_r only; C subtracts one from tau only; B adds one to both. The only possible step from (0,0) is B; from (1,1) the two decrements A,C must occur once each, in either order, before another B. Thus the actual reverse word is a concatenation of BAC and BCA, up to a possibly incomplete final triple. Include that incomplete triple in the final O(h) reverse exception. Reversing back, the retained prefix is a head of O(h) chronological turns followed by exact rounds CAB or ACB. Their number is T+O(h)=c_*h^2+O(h).

This is a finite structural conclusion, not simply a fluid limit: no additional exceptional positions are spread across the long core. It does not assert that the first O(h) head has the particular four-block construction shape. Determining the admissible optimal rescaled head trajectories is a further problem.

## Scope and reproducibility

This argument uses the exact parametric potential and finite-tail error audit of Agent47, and adds saturation estimates, a swap-distance rate, and the exact-round-core rigidity. It applies to arbitrary additive-near-optimal universal words; no round hypothesis is assumed. The finite tail upper bound and potential identities were independently checked in [the Agent6 review](review-exact-p3-and-finite-agent6.md). Lean checks the polynomial step identities only; the graph/word reductions and new asymptotic/finite rigidity are analytic. Independent persistent review and scoped companion priority are pending. No new original-problem count.
