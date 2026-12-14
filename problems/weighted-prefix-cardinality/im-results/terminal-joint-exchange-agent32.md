# Exact one-protected-coin optimization at the terminal short layer

Agent 32, 2026-12-14, issue #4203. Author-level analytic theorem and exact finite diagnostics. A50's concurrent correction of the A78 non-axis stress family and complete chain classification are the starting point, not duplicated here. The uniform linear-cardinality question remains open.

## 1. Statement

Fix any available stock at depth K before the final short demand, with c_j nonnegative integer coins of b-rank j and weight 2^(K-j), j=0,...,K. Let W be the prescribed final short weight. The future demand consists only of a sufficiently long pure-a marker of weight 2^N, N-K>=2^(K+1). For a short selection x, let y=c-x be its nonempty residual. If d=min{j:y_j>0} and h=y_d, its exact additional marker cost is F(d,h)=max(2^d,2^(d+1)-h) by A16.

**Terminal exchange theorem.** For each prescribed terminal d, an optimal short-plus-marker selection with that d, if one exists, is obtained as follows:

1. Select all coins at ranks j<d.
2. Protect just ONE coin of rank d, if present.
3. Pay the remaining target by descending dyadic greedy over the unprotected inventory at ranks j>=d.

Failure of any step means there is no selection with that terminal d. No search over the number h of protected coins is necessary for the joint objective. Taking the best over d gives the exact joint terminal optimum using O(K^2) integer operations, independent of marker length and exponential histogram sizes. The counts also yield literal witnesses. This works for arbitrary stock, including gaps and odd demands. It is not a global greedy theorem through earlier layers.

More generally, for fixed d, the same selection minimizes the short count plus any nonincreasing terminal function of h whose decrease from h to h+t is at most t.

## 2. Proof

All ranks above weight M=2^(K-d) must be spent in every selection with terminal d; deduct their common cost and weight. There must be a coin of weight M, and at least one must remain. Every competitor is thus a selection from the same inventory with one M token omitted, after relabeling equal-weight coins. Standard descending dyadic greedy succeeds whenever an exact selection exists (the elementary exchange/extraction lemma of A16 and A76); all lower denominations may have gaps. This gives feasibility equivalence.

Write g for the protected greedy selection and x for any competitor of the same d. Let t=g_d-x_d>=0, since g selects the maximum number of M coins consistent with the fixed demand and one protected token. Then x's lower selected mass exceeds g's lower selected mass by exactly tM. Every lower coin has weight at most M/2. From the lower coins of x extract a submultiset of exact weight tM: repeatedly merge equal powers of two up to M, retaining disjoint underlying groups. If fewer than t groups reach M, at most one group of every smaller rank remains, of total <M, contradicting total >=tM. This extraction uses at least 2t coins. The remaining selection pays exactly g's lower demand. Descending greedy on that same lower inventory has minimum cardinality by the standard dyadic exchange: swapping one omitted large coin for an exact lower group never increases count. Therefore

    |x_lower| >= |g_lower| + 2t,
    |x| >= |g| + t.

The residual multiplicity of x is h+t, where h=c_d-g_d. Since F(d,h+t)>=F(d,h)-t,

    |x|+F(d,h+t) >= |g|+t+F(d,h)-t = |g|+F(d,h).

If d=K there are no smaller coins, so the exact demand fixes t=0 and the same result holds. The proof never assumes g's residual dominates that of x for any future short demand. It uses precisely the one-Lipschitz terminal cost, not the marker-only maximum-h optimization. Enumerating d and performing a single descending greedy pass for each proves the complexity.

**Algorithmic consequence.** In A98's exact budget-parameterized joint optimization or A50's split-budget search, every state just before its last nonzero short row can be evaluated by the theorem. All last-row split choices and terminal h decisions can be eliminated, with a matching witness and exact budget certificate. A gap of empty depths after the final row does not change F, because all-a extension preserves d and h. This is also a direct exact evaluator for any prefix history, independent of the number of earlier occupied depths.

## 3. Why the exchange cannot simply be lifted to all earlier layers

For a fixed terminal d, it is tempting to first minimize the total short count over all earlier histories and only then optimize h. That shortcut is false. Consider the feasible integer profile

    (W_1,...,W_6)=(0,2,5,16,40,48).

This example is a weighted profile, not asserted to be the profile of a UD code. Among terminal stocks with d=2 the minimum short count is 9; among those stocks the best h is 2. Their joint cost is therefore 9+6=15. A ten-short-leaf realization instead has h=4, giving joint cost 10+4=14, the exact optimum among d=2 histories. Explicit rank-selection histories (in increasing b-rank order) are:

| depth | W | nine-leaf history | ten-leaf history |
|---:|---:|---|---|
|1|0|(0,0)|(0,0)|
|2|2|(0,1,0)|(0,1,0)|
|3|5|(0,1,0,1)|(0,0,2,1)|
|4|16|(0,2,0,0,0)|(1,0,0,0,0)|
|5|40|(1,0,1,0,0,0)|(0,2,1,0,0,0)|
|6|48|(0,1,1,0,0,0,0)|(0,1,1,0,0,0,0)|

Their residuals are respectively (0,0,2,7,7,2,0) and (0,0,4,6,2,0,0). The complete DP used for the finite minimum assertion starts with stock (1), expands by adjacent sums, enumerates every bounded dyadic selection with exact demand, and keeps minimum accumulated count at each resulting stock. The numbers of distinct surviving nonempty stocks after successive rows are 1,1,2,6,26,112. All transitions are exact integer operations; equal-stock pruning is sound because future feasibility and costs depend only on that stock. The global (unrestricted d) joint optimum here is 12, so this is not a counterexample to global pruning that somehow uses competing d's. It is a counterexample specifically to the fixed-d lexicographic optimization and shows why additional earlier histories cannot be pruned merely by their minimum short count.

## 4. Verification

- [Exact replay](../sims/terminal_joint32.py): 9,325 exhaustive arbitrary-stock/demand pairs (0<=K<=4, each multiplicity 0,1,2), independently comparing every short-selection histogram with the proposed one-protected-coin optimizer; complete finite DP for the fixed-d obstruction. All PASS.
- [Lean core](../sims/TerminalJoint32.lean): Lean 4.36.0-rc2 b35cb10, strict warning-as-error, six universally quantified declarations (marker Lipschitz, bounded group count, short exchange, joint exchange). All standard axioms only: propext and Quot.sound. Dyadic extraction and literal-stock simulation are analytic, not claimed end-to-end formally checked.
- The true original long-marker objective includes rank zero. A78's secondary frontier excluded it; A50 already corrected that and fully solved the chain family. This contribution does not restate that family as a new result.
- Independent review and scoped external priority pending; no new verified-original count. Next, pursue UD-specific restrictions or a genuinely multi-layer joint theorem; do not repeat fixed-stock reserve multiplicity scans.
