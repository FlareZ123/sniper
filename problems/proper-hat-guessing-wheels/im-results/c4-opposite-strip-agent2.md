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

## Kernel verification and sharper witnesses

The local completion equivalence is now symbolic Lean 4.36.0-rc2, not just finite testing: [C4SelectedElimA2.lean](../sims/C4SelectedElimA2.lean) proves complete_iff for an arbitrary type with decidable equality, duplicate-free legal palette, and arbitrary Boolean residual graph and selected predicate. The necessity proof uses subset cardinality of the disjoint union of prescribed and forced guesses. No sorry or native_decide.

The earlier [C4OppositeStripA2.lean](../sims/C4OppositeStripA2.lean) gives a singleton witness with 16+16 selected memberships, disjoint odd lists at (0,0). Sharper witnesses in [C4SelectedWitnessA2.lean](../sims/C4SelectedWitnessA2.lean) have the following exact properties (all four checks axiom-free; independently enumerated in Python):
- One selected colour: all 553 worlds, only 15+15=30 memberships. The later [exact opposite-shore packing theorem](c4-opposite-strip-optimum-agent2.md) exhaustively excludes 28 and 29, proving that 30 is the exact minimum.
- Two selected colours: all 1034 worlds with a or c in {0,1}, using 30 and 31 memberships respectively, total 61. This is strictly below the full-strategy average budget 64. Thus even coupling two strips does not contradict the averaging budget, including the requirement of two individually <=32 strips.
- Two singleton witnesses with resource vectors (m,h,t,o)=(32,4,0,1) and (32,4,1,0), defined below.

All 256 masks per witness are explicit, indexed by player i and ordered neighbours (l,r), bit c representing guessed colour c. The Lean checks evaluate legality and every relevant colouring directly. These are restricted witnesses, not full winners.

## Barrier to additive singleton counting

For each singleton on each of the two shores, define m as its selected-membership total; h as the selected hits on repeated-neighbour views; t as overlap of the two opposite-shore lists when both observe the singleton colour; o as the number of repeated-neighbour views on the selected shore in which both players guess the singleton. For the seven alternating worlds of a singleton strip, the opposite shore covers 4-t worlds, the selected shore covers h-o, and their union must cover seven. Thus h=3+t+o+I, where I is the number of worlds covered by both shores in this strip.

For a full padded winner the sixteen singleton strips have sum m=512, sum h=64, sum t=sum o=O, and O+sum(I)/2=8; the equality follows by summing h=3+t+o+I. In particular O<=8. However the two explicit resource vectors above average to (32,4,1/2,1/2), which satisfies every one of these global resource equalities and inequalities (I=0 in each tuple). Therefore no additive scalar separation of the full strategy using *only* these resources and individually feasible singleton strips can succeed. This does not claim that the tables can be glued; shared entries are exactly the missing constraint.

## Exact sensitivity of eliminated-shore search

For a fixed odd-rule assignment, the even-view residual graph F has defect d(F)=min over legal pairs of lists of |F minus G|, where G is the union of the two lists' rows and columns. For edge e outside F, adding e increases d by one iff every minimizing cover misses e; otherwise the defect is unchanged. For e in F, deleting e decreases d by one iff at least one minimizing cover misses e. Proof: each candidate defect changes by 0 or by the indicated unit; nonminimizers have integer gap at least one. Mutating a single odd view changes at most one edge in each affected even-view graph. Hence the total exact delta is given by the intersection and union of the minimizing miss masks, transposed into bitsets across views. This gives a fast exact local search score without recomputing every candidate cover for each proposed move. It is not a completeness or convergence claim.

Remaining frontier: the three-or-more selected-colour union, or shared opposite-shore coupling, and the full eight-colour unrestricted game. No UNSAT conclusion from any time-limited search. H_2(C4) remains in [7,8]. Independent review and scoped priority pending.
