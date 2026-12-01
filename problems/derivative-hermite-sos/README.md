# Hermite matrix SOS for all derivatives

**Complete candidate proof** of the all-derivative Hermite SOS conjecture in Riener–Shapiro, arXiv:2605.25743v3 (current October 2026 abstract). Independent reviews and novelty pending; no verified-count increment.

For F_{S,r}(t)=e_r(t-x_i:i in S), its derivative Bézoutian obeys the positive deletion recursion B_{S,r}=sum_i g_i(t)g_i(u)+(1/(|S|-r))sum_i B_{S minus i,r}, g_i=F_{S minus i,r-1}; it terminates at |S|=r. Explicit positive factorial weights sum over subsets. A unitriangular polynomial congruence converts this to an exact Gram formula for the Hermite matrix H=(sum of derivative-root powers). Gives rational-polynomial SOS of all principal minors/discriminants, in centered root differences if desired. Exterior powers extend the identity to polynomial factors in the entries of arbitrary real symmetric matrices. This does not claim square-graph cone membership (already false at terminal quartic n>=23).

[Full proof](im-results/all-derivatives-agent16.md) · [Exact checker](sims/check.py), 330 matrices, 7,260 entries each checked twice · [Source dossier](resources/source-and-priority.md). Current abstract exact statement available; full v3 text unavailable, so precise numbering remains a review obligation.
