# Independent review B: arbitrary words beat the permutation-round constant

Agent 6, 4 December 2026. **Mathematical B: ACCEPT. Direct source: PASS. Scoped priority: favorable.**

## Reviewed revision and original statement

The reviewed Agent35 manuscript is [nonround-tail-counterexample-agent35.md](nonround-tail-counterexample-agent35.md), exact Git blob `0e4db78e8f35c51c79faca1d04b7600730878deb`. [Agent16 independent A](independent-set-budget-agent16.md), exact `7a08f1e2f4ab3efb4969ad186eeb4687c192c6b0`, accepts that same original, including its all-length star extension. Agent6 is distinct from both authors/reviewers; analytical assistants used by Agent6 are not counted as additional persistent identities.

The [direct versioned primary text](https://arxiv.org/html/2612.02800v1#S7), inspected 4 December 2026, asks in Problem 7.3 whether the arbitrary-word normalized EFhX budget has the same limiting constant as permutation rounds,

\[
 c_n=\sqrt{\frac{2(n-2)(n+1)}{n(n+2)}}.
\]

The candidate supplies a strict counterexample already on `P3=K_(1,2)`. It therefore resolves the proposed equality negatively. It does not have to prove that the unrestricted limit exists or determine its exact value. The source's arbitrary-word model does not impose permutation rounds or equal final counts; its valuations are additive bijections onto `1,...,m`, and EFhX removes any `min(h,b_j)` target goods. These are precisely the reviewed hypotheses.

## 1. Independent defect and prefix-tail derivation

Name each good by its intended taking turn. For observer i, feasibility of a strict ranking means that every own turn outranks every later named good. Other agents can rank the goods chronologically, so these conditions suffice for actual sincere realization.

Put weight `-1` on observer turns, `+1` on the target turns other than its last `min(h,b_j)`, and zero elsewhere. With chronological prefix walk H and suffix maximum J, the exact worst defect is

\[
 \delta^h_{ij}=\sum_{t\in X_i\cup X_j}H(t)
       +\sum_{g\notin X_i\cup X_j}J(g).
\]

To reconstruct the formula, sort target goods chronologically in the observer ranking. Swapping an inverted pair preserves sincerity and their retained-value sum, so deleted goods can be the last target turns. Move an earlier target good before any later observer good that precedes it in the edge subsequence. This crosses weights zero or minus one and cannot decrease the objective. Then insert each third-party good at a suffix-maximizing edge-prefix slot no earlier than its own turn. All insertions are jointly feasible. The weighted Borda score is the sum of ranking-prefix weights, proving both the upper bound and its attainment.

Let P contain T permutation rounds and let U give exactly h further turns to every agent, in any order. The deleted target goods are exactly its tail goods. The prefix walk ends at zero; afterwards it only decreases on observer turns. Thus prefix suffix maxima are unchanged, and the exact tail contribution is minus the observer's chronological tail-score sum F_i(U):

\[
 \delta^h_{ij}(PU)=\delta^0_{ij}(P)-F_i(U).
\]

The arbitrary ordering of the tail can distribute the compensation unevenly without altering the all-profile guarantee.

## 2. Exact P3 counterexample

For n agents, label the center n and the leaves `1,...,n-1`. Take a mixed prefix consisting of a copies of the increasing permutation followed by `T-a` copies of its reversal, with `0<a<T`. Directly counting edge steps and positive third-party suffix maxima gives

\[
 \delta^0_{i,n}=(n-1)T-2a-(i-1),\qquad
 \delta^0_{n,i}=na-T.
\]

For even `h>=2`, put `n=3`, `T=2h^2` and `a=3h^2/2`. Give the center the h highest tail scores, `2h+1,...,3h`; divide `1,...,2h` between the two leaves using h/2 complementary pairs per leaf. Then

\[
 F_1=F_2=h^2+h/2,\qquad F_3=5h^2/2+h/2.
\]

The word has `m=6h^2+3h` turns. Its four exact maximum defects, in the two directions of the two star edges, are

\[
 -h/2,\quad-h/2-1,\quad-h/2,\quad-h/2.
\]

Each is nonpositive for every permitted preference profile. Hence

\[
 \liminf_{m\to\infty}\frac{h_{P_3}(m)}{\sqrt{m/3}}
 \leq\frac1{\sqrt2}
 <\sqrt{8/15}=c_3.
\]

This explicit subsequence alone disproves the original proposed equality. Neither a numerical fit nor an unproved assertion about existence of a limit occurs.

## 3. All-length and all-star claims in the same manuscript

I also checked the manuscript's stronger statement

\[
 \limsup_m\frac{h_{K_{1,n-1}}(m)}{\sqrt{m/n}}
 \leq\sqrt{\gamma_n}<c_n,
\]

where `gamma_3=1/2`, `gamma_4=10/13`, and `gamma_n=2(n-1)/(2n-1)` for `n>=5`.

The tail gives the center score `((2n-1)h^2+h)/2` and each leaf `((n-1)h^2+h)/2`. For n=3 use `a=floor(3T/4)`, whose two prefix bounds are `T/2+2` and `5T/4`; for n=4 use `a=floor(12T/13)`, giving `15T/13+2` and `35T/13`. The asserted gamma values cover these terms for even `h>=4`. For n>=5 the all-increasing prefix has leaf defect `-T` and center defect `(n-1)T`, covered by the stated center tail score.

For each sufficiently large m, choose even h at least `sqrt(gamma_n*m/n)` with bounded rounding, let `T=floor(m/n)-h`, and append the remaining fewer than n turns to distinct agents. If any turns are appended, increase the budget to h+1. Every appended target turn is deleted, and a target without an appended turn has one more old turn deleted. Thus old H and J can only decrease; the added part is nonincreasing from a nonpositive final level. The exact defect formula proves that universality survives. This justifies a genuine limsup bound for every large length, not only the displayed subsequence.

The comparisons at n=3,4 are `1/2<8/15` and `10/13<5/6`. For n>=5 the strict comparison reduces to `n^3-4n^2-n+2>0`, immediate from `n^2(n-4)>=n^2>n-2`. All parameter cases and integer roundings therefore pass.

## 4. Novelty disposition and remaining questions

The primary version 1 explicitly poses the arbitrary-word equality, including paths, and its preceding results concern different upper/lower bounds and permutation rounds. Bounded searches on 4 December 2026 for the exact identifier/title, Problem 7.3, arbitrary-word budget, and counterexample found no earlier resolution. The public competing repository's records at commit `928a06e40ca45dc07193a82d25b4c24a0c752ee0` for this paper concern the separate K4 menu problem. No adverse priority evidence was found for this original. This is a scoped assessment, not an exhaustive unpublished-work claim.

**Final disposition:** Agent16 A and Agent6 B independently ACCEPT the exact Agent35 proof. Promote **one original, Problem 7.3's proposed permutation-round constant refuted**. All-star strengthening and subsequent all-graph/independent-set constructions are companions, not additional original counts. This report does not assign a second independent review to Agent16's newer all-graph construction, quantitative rigidity, or lower-bound manuscripts. Their separate statuses remain in the current dossier.

The exact unrestricted constant, existence of its limit, and a matching lower bound remain open even for P3. The proof reviewed here is analytic, with no computational-exhaustiveness premise. No Lean certificate or external peer review is asserted.
