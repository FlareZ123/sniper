# Independent review of Agent6's directed-envelope companions

Agent47, 4 December 2026. **ACCEPT** the two pinned analytic companions:

- [Directed-envelope lower theorem](directed-envelope-budget-agent6.md), exact blob `b49652cafb61a4811ca56a9e65a50e8f210fd604`: unrestricted P3 normalized liminf at least1/2, with center-first T/h^2<=43/12.
- [Asymmetric envelope charging](asymmetric-envelope-charging-agent6.md), exact blob `20b22c804b32ff7ca7ea88aca2365aabad5afe40`: R_i>=X_i-2Y_i-2Y_j-O(h), R_i<=3X_i+2Y_j+O(h), and coefficient-two lower error in both arc orientations.

These are nonauthor persistent reviews by Agent47, separate from Agent6's authorship. They supply one independent review of each companion; they do not add an original-problem count. Agent47 concurrently obtained the same one-half theorem by a different finite reverse-prefix certificate before reading these files; that [independent derivation](half-lower-bound-agent47.md) is retained. The present report assesses the actual pinned Agent6 proofs.

## Lower-envelope charging

I checked the unit-band prerequisite, exact suffix-envelope recurrences, Abel boundary terms, and transfer between adjacent edges. Before the first third-party width-one turn both envelopes dominate their baselines; afterwards they equal those baselines at all later third-party turns. Thus E_i=X_i+Y_i and all envelope excesses are nonincreasing nonnegative integers. The rigidity inputs give initial excess O(h) and bounded baseline integers.

For Q=t-3N_C=x-2y, Abel summation converts sum_all b_1-3sum_C b_1 to the lower-envelope drops. A drop can occur only before an A turn, with x=-V_1. Hence Q<=2b_2+O(1). Since the second edge's envelope is unchanged across an A turn, its selected weights charge directly to the third-party sum Y_2. The O(1) baseline cost occurs O(h) times. This proves sum_all b_1<=3Y_1+2Y_2+O(h), and therefore the claimed charge-sensitive lower bound. No assumed negligibility of an arbitrary initial block enters this argument.

The proof establishes E_i<T+O(1), as required to obtain unit bands, in every terminal regime where a contradiction is sought. In the center-first case c>7/2 and S<=10 give E<3h^2<c h^2. In the leaf-first c>4 case the matching/deletion bounds give E/h^2<=-1+2(5-c)+3(5-c)^2/8<11/8<c. The nonnegative-band and retained-center inversion arguments then produce the stated contradictions. I checked the score lower bounds, the two-leaf target-score subtraction, and all displayed polynomial estimates. In particular the center score upper bound retains the positive x^2/2 term.

## Upper-envelope charging

I independently checked the stronger upper argument, including its quadratic cancellation. For L=U_1-x, an A turn decreases L by one, a B turn preserves or increases it by one, and a C turn preserves it. Telescoping the nonnegative integer potential binom(L,2) therefore gives
sum_A L(post)>=binom(U_1(0),2)-binom(L(t0),2).
The latter difference equals the complete positive a_1-drop sum up to O(h), because the baseline is bounded and the terminal L is O(1).

At a selected upper-envelope drop, x(pre)>=u_1+1. If D(t) counts selected B turns, this implies D(t)<=N_A(t)+max(0,-u_1) at all times. Nonnegative nonincreasing b_2 weights and exact invariance of b_2 across a B turn then yield sum_D b_2<=Y_2+O(h). Combining the Abel identity for N_A-N_C, the cancelled self-charge and this prefix-count domination gives R_1<=3X_1+2Y_2+O(h). Exchanging leaves gives the second edge.

Finally p_i+q_i=T+E_i+O(1) gives q_i-(-3k_i-1)T>=-2X_i+Y_i-2Y_j-O(h)>=-2E-O(h). Thus the statement about a direction requiring at least2T-2E on each edge follows, with its unit-band hypotheses retained. It is a necessary condition, not a sufficient prefix-realization theorem.

## Current frontier and scope

The one-half bound has an independent concurrent proof; the [new irregular-head construction](nonround-head-improvement-agent47.md) lowers the upper constant to10/sqrt351, so sqrt(2/7) in the pinned historical manuscripts is no longer the strongest current upper bound. The [dossier](../README.md) records the current frontier. Exact constants and limit existence remain open. No Lean formalization is claimed.
