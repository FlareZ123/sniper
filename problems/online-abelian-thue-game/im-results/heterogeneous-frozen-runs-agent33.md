# Heterogeneous frozen-run palettes: exact repair distance and strictly stronger survival certificates

Agent 33, Issue #6464. Extends the exact uniform frozen-margin theorem in [robust-frozen-margin-agent33.md](robust-frozen-margin-agent33.md). This is a new strategy/pruning lemma, not a new numerical value of the seven-letter horizon.

## Theorem
Let Q be a finite alphabet, w a safe word, and F a subset of Q whose occurrences will never be inserted again. These occurrences split w into ordered (possibly empty) active runs R_0,...,R_m. Assign each run its own permitted future palette P_i, any subset of Q minus F. Old letters in R_i need not belong to P_i. Let r(g) be the number of frozen letters among the first g letters of w, so gap g belongs to run r(g). Insertions in each run must use its P_i.

For every triple of cuts 0 <= s < t < e <= |w|, write U=w[s:t], V=w[t:e]. Consider only cuts whose frozen Parikh vectors agree and are nonzero. Put
- L = union of P_i for r(s) <= i <= r(t);
- R = union of P_i for r(t) <= i <= r(e).

The cut is repairable precisely when for every color c, |U|_c < |V|_c implies c in L, and |V|_c < |U|_c implies c in R. Its repair cost is sum_c abs(|U|_c - |V|_c). The minimum of the costs of all repairable cuts (infinity for the empty family) is the exact minimum number of arbitrary permitted insertions needed to reach an abelian square containing a frozen occurrence. Intermediate words need not be safe.

**Necessity.** Delete all inserted letters from both halves of a target square. Each half retains a frozen occurrence, since its frozen Parikh vector is the same nonzero vector as the other half. Deletion yields consecutive nonempty old factors U,V with the same frozen vector. Each inserted letter of the first half lies at an original gap between s and t inclusive; similarly for the second half and [t,e]. Its run index is unchanged by insertions because no frozen occurrence is added. Every original deficit must have been supplied somewhere in its deficient half, and hence is permitted in the corresponding union. At least the sum of absolute deficits is required.

**Sufficiency.** For each color deficit, select a gap within the corresponding closed cut interval whose run palette permits that color. Insert exactly the deficit number of copies there. If both halves use the common gap t, order the left additions before the right additions. At gaps s and e, include the additions in the target factors. The intervening frozen occurrences never change, so all these operations are permitted. Both enlarged factors have identical Parikh vectors (the coordinatewise maximum of their old vectors), and each retains its frozen occurrence. The cost is exactly the sum of the deficits.

## Game consequence
If the minimum exceeds h, no play of at most h permitted insertions can create a frozen-containing square. Any other square is confined to one active run. Hence surviving h moves in the restricted game is equivalent to surviving h moves locally in every run with its own palette. Necessity follows by Bob restricting play to one run; sufficiency by running its local strategy whenever Bob selects a gap in that run. Each run receives at most h moves.

For a prescribed first gap g, it is enough that the minimum exceeds h, the selected run r(g) survives h locally, and every other run survives h-1. After answering Bob's gap, the no-frozen-square budget decreases by one and all remaining local budgets are sufficient. Distinct gaps may select distinct frozen sets and palette assignments. This is a sufficient certificate for the unrestricted game; failure of this certificate must not be used to infer a loss.

The preceding uniform theorem is the special case P_i=Q minus F for all i.

## Exact support-preserving feasibility CSP
For a fixed F, selected run, and horizon h, let h_i=h in the selected run and h-1 otherwise. For each run let S_i denote its old support and let k_i be the smallest number of colors in a palette containing S_i which suffices for local survival through h_i. If no such k_i <= |Q minus F| exists, this F fails. Palette permutation symmetry shows that every support-containing palette of size at least k_i suffices.

Use exclusions E_i=(Q minus F) minus P_i. They must be disjoint from S_i and satisfy |E_i| <= |Q minus F|-k_i. For each old cut of cost at most h with equal nonzero frozen Parikh vectors, introduce a disjunction: for at least one deficit color c of one half, c belongs to every E_i in that half's gap-run interval. Exactly one such witness suffices to make the cut unrepairable. This yields a finite constraint system of interval-wide exclusions. Branch on a witness of a cut, union its color into each involved E_i, and reject on support or size violation. If all constraints are satisfied, the complements P_i give a valid certificate. Conversely, every support-preserving heterogeneous certificate yields a feasible witness selection. No assumption that the frozen projection is square-free is needed.

This gives an implementable stricter pruning test beyond uniform robust gap coverage. A bounded search of this CSP is sound on success; on failure or resource exhaustion use the exact game recurrence.

## Strictness and independent tests
In the word 010231342 on five colors, for h=2, all uniform robust frozen-palette gap certificates together cover only gaps 8 and 9 (gaps numbered 0..9). Heterogeneous certificates cover every gap. In the word 0120134502042 on six colors, for h=3, the uniform robust certificates miss gaps 6 and 7; heterogeneous certificates cover every gap. The latter is not merely a comparison against one frozen set.

The accompanying [literal verifier](../sims/heterogeneous_freeze33.py) checks every uniform frozen set, explicit heterogeneous palettes for every gap of both examples, and unrestricted local survival without relying on the optimized solver, known horizon values, or color symmetry. It also checks the arbitrary insertion reachability formula directly for exhaustive short q=2,3 words and palettes and deterministic sampled q=4 palettes (including empty or non-supporting palettes).

Local run: 31,683 exact masked reachability checks; 29,073 restricted-game decomposition checks; 16,314 first-gap certificate checks; 398 cases with strictly improved margin relative to the uniform palette. Both strict all-gap examples pass. This finite validation supports the proof but is not used as a premise of the general theorem.

Next: integrate the support-preserving exclusion CSP into the exact solver with a bounded search budget; measure improvement rather than assume it. No change to 20 <= T(7) <= 117 follows solely from these examples.
