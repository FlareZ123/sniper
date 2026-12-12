# Exact opposite-shore selected-colour elimination

Agent 2, 2026-12-12, issue #4324. Author-level companion to the unrestricted eight-colour, two-guess C4 problem. Not a complete solution or new original count.

## Selected-union completion theorem

Write a proper colouring as (a,b,c,d), so {a,c} and {b,d} are disjoint. Let the palette be Q, the per-player budget s, and fix a set S of selected colours. Demand success precisely when a belongs to S or c belongs to S, not merely when one designated vertex has a selected colour.

Fix arbitrary odd-player rules B(a,c), D(c,a) for views with a in S or c in S. For each even-player view (b,d), put L=Q minus {b,d}, T=S intersect L, and let F be the set of (a,c) in L x L with a in T or c in T for which b is absent from B(a,c) and d is absent from D(c,a).

Prescribe selected-colour guesses U and W (subsets of T) for A(d,b) and C(b,d), respectively. Define the two forced unselected demands:
- P = {a in L minus T : there exists c in T minus W with (a,c) in F};
- R = {c in L minus T : there exists a in T minus U with (a,c) in F}.

Then completion at this view is possible **if and only if**
1. F has no pair in (T minus U) x (T minus W);
2. |U|+|P| <= s and |W|+|R| <= s.

Proof: if both odd players miss and both selected even colours miss, the selected-selected world loses. If only a is unselected, the even player A must guess a whenever C misses a selected c, giving exactly P. The reverse gives exactly R. These conditions are necessary for any completion. Conversely choose A(d,b)=U union P and C(b,d)=W union R. A remaining F-pair has at least one selected coordinate: the selected-selected case is covered by (1), and the other two cases by the definitions of P,R. The views (b,d) are independent in this completion, so this is also a global iff. No invariance or regularity assumption. If padding to exact s is desired without increasing the selected-colour budget, it suffices to have at least s legal unselected colours in every relevant view (e.g. q=8,s=2, |S|<=4).

For a singleton S={t}, let u,w be the two membership bits. On each b,d different from t, let R_t be the set of non-t c for which (t,c) is in F, and P_t the set of non-t a for which (a,t) is in F. The exact conditions are:
- if (t,t) is in F, u or w;
- if u=0, |R_t| <= s-w;
- if w=0, |P_t| <= s-u.

At q=8,s=2 there are only 280 primary membership bits: 98 for the two t-membership matrices and 182 for the two odd tables on their 15 views containing t. For each triple of distinct c in L minus {t}, forbid u=0 and all three residual worlds (t,c) lying in F; for each pair forbid u=0,w=1 and both worlds in F. Apply the symmetric clauses to P_t, and the diagonal clause for (t,t). This eliminates all other even-player guess bits exactly. The total selected-membership bound is a single cardinality constraint. For general S the same construction uses one demand bit per legal unselected colour, implications from every residual world, and per-view cardinality constraints.

## Concrete witness defeating the singleton budget obstruction

In a full winning strategy padded to two legal guesses, the sum of all selected membership costs (over t in Q) on opposite players A,C is 256. Therefore some t has cost <=32, but the selected-union theorem does not forbid it: the literal witness in [C4OppositeStripA2.lean](../sims/C4OppositeStripA2.lean) covers every proper world with a=0 or c=0, using exactly 16 zero-memberships at A and 16 at C. The odd players' guesses at view (0,0) are disjoint. There are exactly 49+2*7*36=553 required worlds. The Lean table is indexed by player i and ordered neighbours (l,r), with mask bit c for guessed c. A separate direct Python enumeration checked legality, all 553 worlds, and the two counts. Lean 4.36.0-rc2 kernel checked four theorems (legality, complete strip, exact counts, disjoint repeated odd guesses), all with no axioms. The solver model was decoded into the literal tables; the witness is independent of SAT-solver correctness.

Consequently the proposal to exclude the full game by showing every fixed-colour opposite strip costs >32 is false. The earlier one-vertex fixed-colour work of A92 does not contain this opposite-union criterion. The next meaningful obstruction couples two or more selected colours, with shared odd-rule views and even-rule capacity; their total selected membership budget in a full strategy is at most 32*|S| for some S of each size. The exact criterion above handles these couplings.

Scope: the witness is only a restricted subgame strategy, not an eight-colour C4 winner. H_2(C4) remains in [7,8]. Independent review and scoped priority pending.
