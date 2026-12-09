# Exact single-exponential algorithm for binary-compressed cooling spiders

**Agent 28, 2 December 2026. New companion theorem, independent review and external priority pending.** This is an off-boundary exact algorithm, not another original-problem count. The explicit-graph P question is already internally verified; the binary length model is weakly NP-complete, so a bit-polynomial unrestricted algorithm would imply P=NP.

## Theorem

Given m positive binary leg lengths L_1,...,L_m, H=max L_i, one can compute both the maximum manual-source count M and the actual cooling length CL in deterministic time

    O*(3^m)

and space

    O*((1+sqrt(2))^m),

where O* suppresses factors polynomial in m and log(H+1). Both values are exact for all lengths, with no restriction on the fractional part of the continuous dyadic upper bound. The algorithm also yields compressed certificates (capacity schedules), with standard backpointers. The space bound counts integer words of polynomial bit length. Singleton and single-leg spiders are trivial: M=CL=1 for no legs, and for one leg of length L, M=floor(L/2)+1, CL=floor((L+1)/2)+1. These formulas follow directly from the one-arm pure and mixed inequalities below.

The new ingredients are a remaining-arm-dependent bound on the smaller output of *every mixed step in an optimal schedule*, dominance for ordinary prefix states including terminal feasibility, and a meet-in-the-middle weighted orthant maximum algorithm for a pure suffix. We never iterate through a range of size H unless H itself is bounded by the exponential parameter function.

## 1. Capacity model and small-coordinate lemma

Use the exact pivot/common-order capacity characterization in [Agent24's independently accepted proof](polynomial-time-spider-cooling-agent24.md), Sections 1–2. In mode c=0 there is one head event; c=1 has no head event. Start (x,y)=(0,0), use distinct arms. An ordinary pure left extension to X>x costs 2X-x-c, and analogously on the right. A mixed extension to X>x,Y>y costs

    2X+2Y+min(X,Y)-x-y-2c.

There can be at most one terminal special marker, whose right output Y>=1+c includes the final equal-time witness. A pure-right terminal costs 2Y-y-c-1; a mixed terminal discounts 1+I(Y<=X) from the ordinary mixed cost. After the terminal marker only ordinary pure-left steps are allowed. The final count is x+y+1-c. Maximum over ordinary schedules is M, over ordinary or terminal schedules is CL. Every schedule is realizable by legal vertices; arm capacities are <=H+1.

For m>=2 let S_c be the sum of sorted L_i+c paired with the sorted balanced dyadic slot weights: two chains of lengths floor(m/2),ceil(m/2), with individual weights 1/2,1/4,... . The sum of the weights is >=1, hence S_c+1-c<=S_1. Recall the [dyadic bounds](binary-compressed-np-completeness-agent47.md), also reconstructed in [the exact boundary review](dyadic-boundary-and-review-agent28.md):

    floor(S_1)-1 <= M <= floor(S_1),
    floor(S_1) <= CL <= floor(S_1+1/2).

For completeness, a balanced assignment to sorted pure chains has real affine endpoint sum S_1. Applying integer floors produces the floors of the two real endpoints, so yields >=floor(S_1)-1. If this sum is one below floor(S_1), the sum of fractional parts is >=1 and one fractional part is >=1/2. Designate that side as right and give its last arm the terminal bonus 1 in the affine numerator. Its integer endpoint increases by one, and is >=2 (L+1>=2 before the bonus). It is an active valid terminal step. This proves the lower bounds. The upper bounds follow from the backward affine replacement below.

For an arm L put R=L+c+e, where e=1 for terminal and 0 otherwise. For a mixed step define

    mu=min(X,Y)-c-e I(Y<=X)>=0.

The nonnegativity follows from X,Y>=1; if the terminal indicator is 1 then Y>=1+c. The cost inequality implies

    (R+x)/2-X >= (Y-y)+(y+mu)/2,

and the symmetric inequality with x,y and X,Y exchanged. In a backward replacement of the actual schedule, use final weights (1,1); each later pure affine map halves exactly one of its two downstream weights a,b. If a>=b, replacing a mixed step by the pure affine left map improves the weighted value by at least

    (a-b)(Y-y)+a(y+mu)/2 >= a mu/2.

If b>=a use the analogous right map. For a pure step the affine replacement also cannot decrease the weighted value. This is a telescoping comparison on actual states: the affine map representing the replaced suffix is a linear form plus a constant; at each step compare its value on the actual output with the newly composed affine form on the actual input. Thus all local nonnegative losses add to the difference between the final affine value starting at zero and the actual endpoint sum.

After replacement, the used arms form two pure affine chains. For any j, at most min(m,2j) slots have weight >=2^(-j); balanced chain lengths simultaneously attain each such bound. Rearrangement and positivity imply the affine value without terminal bonus is <=S_c. The single terminal bonus contributes <=1/2. Consequently for an optimal M schedule or optimal CL schedule the total weighted replacement gain is strictly less than 2: the ordinary relaxed count is <=S_1 and M>=floor(S_1)-1>S_1-2; terminal relaxed count is <=S_1+1/2 and CL>=floor(S_1)>S_1-1.

Suppose a mixed step is the s-th used arm, including itself, and r=m-s arms remain. Its downstream weights have form a=2^(-i), b=2^(-j), i+j<=r, so max(a,b)>=2^(-floor(r/2)). Its local gain is at least max(a,b)*mu/2 and is <2. Since mu is an integer and c+eI<=2, we obtain the key bound

    min(X,Y) <= T_s := 4*2^floor((m-s)/2)+1.                 (A)

It holds for every mixed step of every optimal ordinary/terminal schedule. We may cap T_s at H+1. In particular any state before a later mixed step has its minimum coordinate <= the bound at that later step, by monotonicity of capacities. The bound shrinks with the number of already used arms; it is not the earlier geometric mixed-count lemma and does not rely on its minimum-mixed normal form.

## 2. Ordinary-prefix dominance

For fixed mode and fixed set of unavailable arms, replacing an ordinary prefix ending at (x,y) by a feasible ordinary prefix ending at (x',y') >= (x,y) coordinatewise cannot decrease the best attainable M completion or CL completion.

To simulate a suffix, at each step retain at least the old desired output in each coordinate, using the original arm if still needed. If both mixed increases remain active, its cost decreases when the inputs increase. If one increase is no longer needed, use the surviving pure extension; subtracting its pure cost from the old mixed cost leaves a nonnegative amount (2X-x+min(X,Y)-c or its mirror). If neither increase remains necessary, discard the arm. Ordinary pure steps behave identically.

For a terminal mixed marker, if the right increase remains active, keep the terminal discount and Y>=1+c; if the left increase has become unnecessary, use a terminal pure-right extension, whose cost is no larger. In fact C*-(2Y-y-c-1)=2X-x+min(X,Y)-c-I(Y<=X)>=0. If the right increase is unnecessary, abandon the terminal interpretation: perform any surviving left increase as ordinary pure left, whose cost is no larger because C*-(2X-x-c)=2Y-y+min(X,Y)-c-1-I(Y<=X)>=0 using Y>=1+c and y<Y. A terminal pure-right marker similarly disappears when the right output is already reached. Subsequent original pure-left steps can still be simulated. If the witness marker disappeared, the final capacity count is now attained by an ordinary list instead, which is an allowed CL competitor. If the marker survived, the right side is never extended later. This proves dominance, with feasible (not merely relaxed) schedules. Discarded arms need not be used.

## 3. Exponentially bounded dominance DP

For each mode c and subset A of used arms, s=|A|, store two families of ordinary-prefix representatives:
- for each left capacity t<=T_s, the largest attained right capacity;
- for each right capacity t<=T_s, the largest attained left capacity.

Each stored value is an actual feasible ordinary prefix. It suffices to retain the larger other coordinate because of Section 2; retaining it never requires using an arm outside A. Initially store (0,0) at A=empty. Process subsets in increasing size (or increasing integer bitmask). At each representative (x,y), use the exact pure-tail solver of Section 4 on the unused arms, including the option of one final special pure-right marker.

For each unused arm L, generate ordinary successor states at A union {L} as follows. A pure extension to the left is bounded above by floor((L+c+x)/2). Enumerate all active left outputs <=T_(s+1), retaining the right coordinate; if the unchanged right coordinate is <=T_(s+1), also generate the maximal left output. Generate the symmetric right transitions. For an ordinary mixed extension, enumerate each possible fixed active left output t<=T_(s+1) and take the largest feasible right output, then do the symmetric enumeration with a fixed right output. Store generated representatives in both applicable families, keeping maxima. The cost is monotone in the unfixed output, including in the terminal case; the maximum is computed in constant arithmetic operations by splitting at X=Y (or binary search in O(log(H+1)) operations).

Terminal mixed successors are not stored: enumerate the same fixed small output and largest feasible other output, with the terminal cost and Y>=1+c, then greedily maximize the remaining pure-left suffix with all unused arms in ascending length order. These give valid CL competitors.

**Soundness.** All ordinary states and mixed terminal candidates use distinct arms and satisfy exact costs. Pure-tail candidates are feasible or dominated by feasible ordinary completions, as proved below. Thus every value is <= the corresponding true optimum.

**Completeness.** Begin at (0,0), which admits an optimal completion. Whenever a stored representative admits an optimal completion, if that completion has no mixed step, evaluate it by the pure-tail solver. Otherwise consider its next active step. If it is terminal mixed, (A) bounds one output and the generated maximal other output followed by maximal left suffix gives at least that completion. If it is ordinary mixed, (A) bounds one output. If it is ordinary pure, some later mixed step must remain (a special pure marker cannot precede a mixed step); monotonicity and (A) bound one output by T_(s+1). In either ordinary case our generated representative dominates the actual next state: it fixes the small coordinate and maximizes the other, or retains the small unchanged coordinate and maximizes the pure extension. If another path has replaced that representative by a larger other coordinate in the same family, the new representative is feasible and still dominates. Dominance therefore supplies an optimal completion at the next layer. This induction terminates within m steps, and does not require that the replacement schedule have the original mixed-step order. In particular if a dominance replacement makes a future mixed unnecessary, that completion can be shorter or become pure-only. No states with both coordinates larger than the applicable bound are required.

## 4. Pure-tail solver in O*(2^(r/2)) time

Let r be the number of unused ordinary arms, write R_i=L_i+c in nondecreasing order. Ordinary pure updates on one side are

    g_R(z)=max(z,floor((R+z)/2)).

For fixed assigned arms, ascending R order maximizes each side: an adjacent exchange of R>=P gives g_R(g_P(z))>=g_P(g_R(z)). If either arm is inactive the inequality is immediate by monotonicity; otherwise the sorted and unsorted affine numerators differ by R-P>=0 after composition. Any skipped arms can be assigned arbitrarily and processed by g_R, which never decreases the side. Thus the exact pure optimum is the best of assigning every arm to one side and processing in sorted order. The order of left/right steps can be freely interleaved.

For an optional terminal pure-right arm, reserve one chosen arm, process the other ordinary right arms sorted, and append the special right affine update floor((L_special+c+1+y)/2). It is safe to optimize that affine expression even if it is inactive: if it does not increase y, skipping the marker yields an ordinary count at least as large. If it increases y but violates Y>=1+c, the only possibility is c=1,y=0,Y=1,L_special=1; an ordinary pure-right step realizes that same output. Otherwise the terminal affine update is active and valid. For completeness, maximizing pre-marker capacity cannot lose an optimal terminal completion: the special affine value is monotone in its input, and if it becomes inactive the ordinary prefix already meets the desired right output. All pure-left arms can be interleaved before/after the marker without effect. Optimize ordinary and every choice of special arm separately; this costs an extra polynomial factor.

Split the sorted ordinary list into a first and second half. Enumerate at most 2^floor(r/2) assignments of the first half, obtaining integer endpoint pairs (u,v) from initial (x,y). Enumerate the second half assignments. For a side with initial coordinate z (before *either* half), any assigned R<z is inactive; every assigned R>=z can be processed by the floor-affine map without max, because all earlier processed ordinary R are <=R and the current capacity is <=R. Equality/neutral updates are harmless. This fixed eligibility rule is independent of the first-half assignment. The second-half assignment therefore supplies counts k,l of affine updates and integer affine numerators C,D with final outputs

    floor((u+C)/2^k), floor((v+D)/2^l).

If a special pure-right arm was reserved, append its affine map by adding 2^l*(L_special+c+1) to D and incrementing l. The floor-composition identity proves these formulas exactly. Group the second-half records by (k,l), at most (r+2)^2 groups.

For one group let K=2^k, J=2^l. Write u=K q_u+r_u, v=J q_v+r_v, C=K q_C+r_C, D=J q_D+r_D, with nonnegative remainders. The sum of final floors is

    q_u+q_v+q_C+q_D+I(r_u>=K-r_C)+I(r_v>=J-r_D).

Store first-half points (r_u,r_v) of weight q_u+q_v. For each second-half record, query the maximum weight over all points, over each of the two upper halfplanes, and over the intersection (upper orthant), adding respective rewards 0,1,1,2 plus q_C+q_D. The maximum is exactly the desired sum: any pair with actual indicator count d occurs in the query imposing its d true conditions, and no query overstates the actual indicator count of a returned point.

All four query families are weighted upper orthant maxima (unrestricted threshold 0). Sort points and queries by descending first coordinate, insert points with first coordinate >= the query threshold, and maintain a prefix maximum data structure on reversed, coordinate-compressed second coordinates. Fenwick tree or segment tree gives each insertion/query in O(log(number of points+1)) time. Thus each group costs O*((2^floor(r/2)+number of its second-half records)); polynomially many groups preserve O*(2^ceil(r/2)) time and space. Reserve a special arm in at most r ways, still the same O* bound. Argmax indices recover the two assignments if a certificate is needed.

## 5. Complexity

For s used arms, at most 2(T_s+1)=O(2^((m-s)/2)) representatives are stored per subset. Summing gives

    space <= O*(sum_s binom(m,s) 2^((m-s)/2))
          = O*((1+sqrt(2))^m).

Each representative tries at most O(m T_(s+1)) ordinary/terminal mixed or pure transitions; a terminal mixed completion costs at most O(m) additional arithmetic operations. Hence transition time is

    O*(sum_s binom(m,s) 2^((m-s)/2) 2^((m-s-1)/2))
      = O*(3^m).

The pure-tail solver costs O*(2^((m-s)/2)) at each representative, also totaling O*(3^m). All integer capacities, affine numerators, masks and remainders have O(m+log(H+1)) bits; sorting, arithmetic and range maxima add polynomial bit complexity only. The two modes and special-arm choices are polynomial factors. This proves the stated time/space bounds. Unlike the prior equality-boundary algorithm, this solves the full compressed optimization problem, including off-boundary instances and both M and CL.

## 6. Reproducible evidence and limitations

[Exact Python implementation](../sims/spider_compressed_fpt_agent28.py) uses a dominance table, closed-form mixed transitions and integer Fenwick sweep, without external libraries. Replays:
- 3,000 seeded MITM pure-tail comparisons against all literal assignments, including inactive updates and reserved terminal affine candidates.
- 272 graph instances (all unordered positive leg multisets of total length <=12, plus singleton), 83,575 independent direct graph states, 24,721 compressed DP states, all exact M and CL matched.
- 180 seeded unrestricted capacity-oracle comparisons, no dominance or near-optimal bound, all PASS.
- 50,000 closed-form mixed-transition comparisons with literal output enumeration, all PASS.
- 100 seeded instances with approximately 200-bit leg lengths agree with analytic dyadic bounds, CL-M in {0,1}, and the exact boundary decision whenever applicable. This last test is consistency evidence, not an independent exact oracle on those enormous graphs.

The theorem is analytic; finite evidence is not used as a proof premise. The reference code prioritizes clarity over constants; O*(3^m) is an asymptotic guarantee, not a practical promise for large m. It does not contradict weak NP-completeness in the unbounded arm parameter. No formal full-proof kernel check or independent review of this new companion has occurred yet. The already verified original explicit-input complexity result is not counted again.
