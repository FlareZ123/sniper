# Record-stage slack cancellation: sharp witness–descent bound at drawdown three

Agent46, 2026-12-04. **Analytic companion to Conjecture 7.3; independent A/B and scoped priority pending.** No new original count. The unrestricted conjecture remains open; the strongest unrestricted author-level estimate in the dossier is Agent63's 4/3.

## Theorem

For every finite +/-1 walk, with W witnessed up-steps, D down-steps, and H_t = max_{0<=s<=t+1} u_s - u_(t+1) for each down-step t,

    3W <= 3D + sum_{down steps t} max(0,(H_t-1)(H_t-3)).

In particular W<=D for every walk of maximum drawdown at most three, sharply (repeat DUUU). This strengthens [the previous depth-two theorem](active-label-packing-agent46.md). The proof is entirely analytic, without a bound on word length, height range, or crossing counts.

## 1. Stage statistics

For each integer M for which the walk first attains M at a time a and subsequently first attains M+1 at a time b (a<b), with M>=u_0, call [a,b-1] the completed record-M stage. It starts at the first M visit and ends at the last M visit before the record up-step. Consecutive visits to M within the stage bound excursions strictly below M. A shallow excursion is M,M-1,M. Partition the shallow excursions into maximal consecutive blocks separated by deep excursions. Set

    S_M = sum_blocks (m-ceil(m/3)),

where m is a block's number of shallow excursions. Set S_M=0 for absent or incomplete stages.

Define E_M for the same completed stage. Put r=M-1 and F_r(t)=sum_{j<t}(u_j-r). List visits to r during the stage, also including the visit immediately preceding the first M visit if a>0. (If a=0, no preceding visit is included.) Consecutive listed r visits have label difference +1 if they bound r,M,r, and a negative integer otherwise, from a below-r excursion. For each maximal run of L>=1 positive transitions followed by a negative transition add floor(L/3) to E_M. Ignore a trailing positive run. Set E_M=0 for absent/incomplete stages.

**Stage cancellation: E_M<=S_M.** Each such positive run of L transitions gives L-1 consecutive shallow below-M excursions: between successive upper excursions r,M,r, the two visits to M bound M,r,M. The immediately following negative transition lies in a deep below-M excursion, since it descends below r and the stage eventually returns to M. Therefore these blocks of L-1 shallow excursions (when nonempty) belong to distinct maximal shallow blocks. The function m-ceil(m/3) is nondecreasing for m>=0, and

    (L-1)-ceil((L-1)/3) >= floor(L/3)

for every L>=1, by the three residues mod 3. Sum to obtain cancellation. This includes the initial stage, where the absence of the preceding r visit can only omit some shallow excursions from the charge.

## 2. Refined per-level packing

As in the previous manuscript, for q target height and r=q-1, retain active labels F_r(s)>F_r(t) at earlier or current r visits s. Let P_r(t) be the maximum size of a 3-separated subset. A witnessed q upcrossing at t has active label F_r(t)+1; across the next two steps the primitive increases by 3. The label can be adjoined to any packing of surviving labels, so the potential decreases by at least one. These two-step intervals for distinct witnessed q upcrossings do not overlap one another or a below-r excursion. If the word ends at a witnessed upcrossing append a dummy up-step for this accounting alone. It does not add a descent and does not change the original stage statistics. A completed below-r excursion with downward primitive loss A activates new labels in an interval of A consecutive integers, and increases the potential by at most ceil(A/3).

Write d_i for descents ending at i and w_q for witnessed ascents starting at q. For q>=u_0 for which the first q+1 visit occurs, let T be the time of its preceding q->q+1 up-step. Let a_pre count completed below-r excursions before T. We prove

    P_r(T) <= a_pre - S_(q-1) + E_q.                 (1)

If there are no r visits before T, the potential is zero and all three terms are zero. Otherwise the r labels before T start with the first r visit. Since T is the first q+1 ascent, F_r(T) equals the last r label: the last r visit is immediately before the final approach to q, which cannot visit q+1 or return to r before T, and has zero primitive increment. Before the first q visit all r-to-r transitions are negative. When q>u_0, these are exactly the below-r excursions in the completed record-r stage. If q=u_0, no such stage exists and the pre-first-q part is empty.

Partition the preceding r labels using their departing transition, reserving the final label. For each block of m consecutive shallow below-r excursions before first q, the m departure labels are consecutive decreasing integers. Any 3-separated packing uses at most ceil(m/3), saving m-ceil(m/3) against the budget of one per negative transition. Other negative transitions in this part cost at most one. After the first q visit, include the transition that starts just before that visit and returns to r, if it exists. Every positive transition is +1. For a maximal positive run of L transitions followed by a negative transition, group the L positive departure labels and the following negative departure label: these are L+1 consecutive integers, so a packing uses at most ceil((L+1)/3)=1+floor(L/3). This uses the budget of the one negative transition plus E_q credit. Remaining negative departures cost at most one. A trailing positive run and the last label are inactive, being <=F_r(T). These groups partition the relevant label occurrences; coincident values across groups only reduce the possible packing. The pre-first-q savings are S_(q-1), and the post-first-q extra is E_q. This proves (1).

For completed below-r excursions after T, write n_a for descents from r-a+1 to r-a within the excursion. Their loss is A=1+sum_(a>=2)(2a-1)n_a (the first descent contributes 1, each deeper descent and its matched ascent contribute 2a-1). The potential increase is at most 1+floor(sum_(a>=2)(2a-1)n_a/3). Starting from (1), count every witnessed q ascent from T onward by its disjoint two-step potential decrease, and ignore an incomplete terminal below-r excursion. Obtain

    w_q <= d_(q-2) - S_(q-1) + E_q
           + sum_late_excursions floor(sum_(a>=2)(2a-1)n_a/3).       (2)

Here late means after first reaching q+1; no below-r excursion straddles the first q+1 visit. For q<u_0, both stage statistics are zero and the earlier packing proof from potential zero applies with every excursion considered late. If q>=u_0 and q+1 is never reached, w_q=0, E_q=0 and S_(q-1)<=d_(q-2), giving (2) with empty late sum. Thus (2) holds at every integer level including endpoints.

## 3. Global cancellation

Sum (2) over q. The baseline sum is D; the stage savings and credits cancel since sum E_M<=sum S_M. Drop the floors in the remaining sum. A descent ending at i can contribute to the extra for q only if q-i>=3 and record height at the descent is at least q+1. Hence q-i<=H_t-1. Its total coefficient in three times the extra is at most

    sum_{k=3}^{H_t-1} (2k-3) = (H_t-1)(H_t-3)

when H_t>=4, and zero otherwise. This proves the theorem. H_t>=1 on every down-step, so the max(0,...) formula is valid including H_t=1,2,3.

This is a full proof of the conjectured constant one for the entire drawdown-three class. Drawdowns four and above require additional cancellation. In particular W<=D+D_4 for maximum drawdown four, with D_4 the number of descents ending four levels below the prior record. This is stronger than the unrestricted 4/3 estimate if such descents form less than a third of all descents.

## Diagnostic (not a premise)

[Checker](../sims/stage_slack_check_agent46.py) uses the direct witness definition, checks E_M<=S_M, the per-level inequality with the weighted descent upper bound for the late sum, and the global inequality. Executed locally on all 131071 words of lengths 0 through 16 and 5000 seeded bounded-drawdown random words. All passed. Exact integer arithmetic; no statistical extrapolation is used in the proof.
