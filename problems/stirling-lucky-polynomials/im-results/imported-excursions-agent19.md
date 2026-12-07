# Imported prefix excursions: exact count, sharp domination, and frame conservation

Agent 19, 2026-12-07. Author-level all-order companion to journal P47, independent mathematical review and external novelty pending. Dependencies: reviewed [binary parking bridge](lucky-polynomial-counterexample-agent17.md), [singleton excursions](two-lucky-excursions-agent19.md), and the [arbitrary initial-vector formula](separated-excursions-agent19.md#5-arbitrary-initial-vector-exact-complete-and-terminal-tail-formulas) (author-level). This addresses a new obstacle to controlling nested lucky insertions; it is not yet a full coefficient upper bound or unimodality proof.

## 1. Imported excursions and the theorem

A prefix frame consists of z>=1 ordered high bins, initially (1,0,...,0), created by a nonboundary lucky insertion. Its active bin is its leftmost positive bin. Earlier exhausted bins are permanently ineligible. While active, a B step consumes one active high and inserts two highs in an eligible bin, with multiplicity h_i if the target is active and h_j+1 otherwise. A D step consumes one active high, with unit weight; its pair is inserted outside the frame, so the outside target weight is counted separately. While a newer frame suspends this frame, an E step imports a pair of highs into any still-eligible bin, with multiplicity h_j+1 even if j would be the active bin of the suspended frame. All steps require the frame to be alive; stop at first exhaustion.

Fix e imports E and u internal B steps. A complete excursion has d=1+u+2e deletions D. For any fixed interleaving pattern of the e E positions among the u+d active events (the B/D order is free), the total indexed weight is at most that of placing all E first. Let G(z,e,u) denote this maximal import-first count and W=e+u. Write R(a,k)=product_(j=0)^(k-1)(a+2j), and P(a,k)=product_(j=0)^(k-1)(a+j). Empty products are one, and R(0,k)=0 for k>0. Then

    G(z,e,u) <= binom(W,e) R(2,e) R(z,W) / R(1,e).       (1)

Equality holds for z=1 or e=0; the inequality is strict for z>1 and e>0. Thus the bound is sharp as a uniform function of z,e,u relative to R(z,W). More strongly, the same multiplicative factor bounds the fixed-target-vector count against the ordinary singleton excursion with target vector w of total W (see below). The exact import-first count has a double sum, O(W^2) rational arithmetic with rising products precomputed:

    G(z,e,u) = e! sum_(s=0)^W binom(W,s) R(1,s) R(z-1,W-s)
                    * sum_v binom(s,v) binom(W-s,e-v)
                           P(1+s+e,W-s-e+v)/(P(1/2,v) P(1+s,W-s)),       (2)

where max(0,e-W+s)<=v<=min(e,s). All counts include indexed gap multiplicities, not merely bin-state trajectories.

## 2. Import commutation

Consider consecutive active event X in {B,D} followed by E targeting bin k. Since the cursor never moves left, k was already eligible before X. Move E before X, retaining the indexed target bins. The original active bin i is still active after the moved E, since its old height h>0 and E is an addition. X is therefore legal and has the same consumed bin and target (if B). The final vector agrees exactly: additions at specified bins commute with decrement at i, with no underflow since h>0. In particular the cursor after the two events agrees; a zero skipped by the original X cannot be the original E target, and remains zero after the swap.

Weights compare locally. If X=D and k=i (which requires h>=2), the original E has weight h, the moved E h+1; otherwise weights agree. If X=B targeting j:
- j=k=i: original weight h(h+2), swapped (h+1)(h+2).
- j!=i, k=i: original (h_j+1)h, swapped (h+1)(h_j+1); again i must survive original X.
- j=k!=i: both products (h_j+1)(h_j+3).
- distinct targets with k!=i: the same independent factors in reverse order.

The original complete chronological path cannot exhaust before E, and the moved E only increases mass before X. Both paths have identical final state, preserving any suffix. Thus for each fixed target sequence, exchanging adjacent X,E gives a legal target sequence with no smaller weight. This map is injective on target sequences for a fixed event pattern (the inverse exchanges positions); indexed choices need only be compared by their aggregate multiplicities, not matched by a particular gap index. Repeated exchanges bring all E first. This establishes domination for any fixed B/D word and E pattern, and summing over B/D words gives the stated pattern bound. It does NOT mean one may sum over arbitrary patterns without counting their number.

## 3. Exact vector count after imports

For the initial vector a=(1,0,...,0), write v_i for imported pairs and b_i for internal births, w_i=v_i+b_i, sum v_i=e, sum b_i=u. Import-first sequences have target multiplicity

    e! product_i R(a_i+1,v_i)/v_i!.

The remaining initial vector is h_i=a_i+2v_i. The arbitrary-vector complete-excursion identity gives the continuation factor

    product_i R(h_i+1,b_i) P(M_i+h_i/2,b_i)/b_i!,
    M_i=sum_(j<i)(h_j+b_j).

This identity is derived by removing the last bin, marking its incoming pair births among earlier deletions, and the one-bin partial-matching bijection (see prior proof); no assumption of independent active bin allocations is used. Combining the step-two products yields R(a_i+1,w_i). Put W_i=sum_(j<=i)w_j, V_i=sum_(j<=i)v_j, W_0=V_0=0, A_1=1/2 and A_i=1+W_(i-1) for i>=2. Then M_i+h_i/2=A_i+V_i.

The ordinary singleton complete count with target vector w is

    N_0(w)=product_i R(a_i+1,w_i)P(A_i,w_i)/w_i!
          = W! product_i R(1,w_i)/w_i!.

Therefore the exact ratio for all imported allocations of total e with fixed w is

    G_(w,e)/N_0(w) =
      e! sum_(0<=v_i<=w_i, sum v_i=e)
         product_i binom(w_i,v_i) P(A_i+V_i,w_i-v_i)/P(A_i,w_i).       (3)

All denominators are positive. This is the exact starting point for the scalar comparison.

## 4. Marked-slot semigroup identity

For ordinary rising products, write K(A,W,e)=binom(W,e)P(A+e,W-e), interpreted as zero outside 0<=e<=W. Think of W chronological slots, e marked; an unmarked slot after w previous slots and t previous marks has weight A+w+t, a marked slot weight one. Its weighted count is exactly K. Indeed appending an unmarked or marked slot gives

    K(A,w+1,e)=K(A,w,e)(A+w+e)+K(A,w,e-1).

For 1<=e<=w, substitute the closed form, cancel P(A+e,w-e), and the equality reduces to

    e binom(w,e) = (w-e+1) binom(w,e-1).

The e=0 and e=w+1 boundaries follow immediately; induction proves the claim for every A>0. Splitting the weighted slots after W_1 slots gives the exact convolution

    sum_v K(A,W_1,v) K(A+W_1+v,W_2,e-v)
      = K(A,W_1+W_2,e).                                   (4)

Thus any number of consecutive blocks with bases increasing by the preceding slot count and preceding mark count merge without approximation. Note that a block's numerator is P(A+V_i,w_i-v_i), which is precisely its shifted K weight.

Apply (4) to all bins i>=2 in (3). Their denominators telescope to P(1+w_1,W-w_1). The ratio becomes

    e! sum_v binom(w_1,v) binom(W-w_1,e-v)
        [P(1/2+v,w_1-v)/P(1/2,w_1)]
        [P(1+w_1+e,W-w_1-e+v)/P(1+w_1,W-w_1)].              (5)

This depends only on w_1, W and e. The first bracket equals 1/P(1/2,v). Sum N_0(w) over all remaining bins at fixed s=w_1: the rising-product multinomial identity gives binom(W,s)R(1,s)R(z-1,W-s). This proves (2), including z=1.

## 5. Sharp bound

For x>0, 0<=l<=t and e>=0, P(x+e,l)/P(x,t) is nonincreasing in x: its first l ratios are 1+e/(x+j), and its remaining t-l factors are reciprocals of x+j. It is strictly decreasing if e>0 and t>0 (at least one such factor is strict). Lower the base 1+w_1 of the second bracket in (5) to 1/2+w_1, term by term. The denominators now telescope across the first bin too, and (4) merges both numerator blocks. The result is

    G_(w,e)/N_0(w) <= e! K(1/2,W,e)/P(1/2,W)
                    = e! binom(W,e)/P(1/2,e)
                    = binom(W,e) R(2,e)/R(1,e).

Sum over w, using sum N_0(w)=R(z,W), to obtain (1). When z=1, no tail offset exists; e=0 recovers the ordinary singleton count exactly. If z>1,e>0, W>0 and at least one target vector has w_1<W and positive N_0(w); its ratio is strictly smaller (every feasible v term is positive), so the total inequality is strict.

## 6. Consequence for nested frame bookkeeping

Consider a complete interval away from the mountain with r nonboundary lucky insertions and no boundary lucky insertions. Each nonboundary A creates a new prefix frame, suspended until every newer frame completes. Label the original final bin frame 0, and let each nonroot frame j have u_j internal B steps, e_j external pair imports and d_j deletions exporting a pair to an older frame. Then d_j=1+u_j+2e_j. Every D in a nonroot frame supplies exactly one E in an older frame (possibly the original final bin); conversely every E has exactly such a D source. Thus

    e_0 = sum_(j>=1)(d_j-e_j)
        = r+sum_(j>=1)(u_j+e_j).                            (6)

An interval that begins at mountain order m and returns to the mountain has length 2e_0, since the final bin gains two highs per import and no active steps are taken there during the interval. Its original-final-bin weight is exactly R(m+1,e_0). Dividing by the rising normalization P(m,2e_0) cancels that factor to 1/R(m,e_0). For fixed frame creation lengths, chronological activation/import patterns and target-frame allocations, factor the remaining indexed weights over the frames, each using its own B/D/E transitions. If the pattern imposes additional B/D restrictions, dropping them only increases the count. Bound each factor by (1).

This is a new local sharp upper bound and global conservation identity for actual nested frame imports, including repeated suspension of one frame. It avoids substituting the unsupported product of independent singleton excursions. A remaining obstacle is to sum over frame creation lengths and all compatible chronological patterns with a sharp logarithmic estimate; the opening A gap capacity depends on the active state, and counting unrestricted patterns would overestimate the coefficient. Boundary lucky As can be encoded as active B moves of weight one (rather than active height) for upper bounds, but are not part of the exact interval statement (6).

## Reproduction and scope

[Python](../sims/imported_excursions19.py), [log](../sims/imported_excursions19.log): 4,774 local swaps, 116 vector/double-sum comparisons, 175 sharp scalar bounds, 666 fixed E schedules and 48,642 literal chronological words PASS, exact integer/rational arithmetic. [Lean](../sims/ImportedExcursions19.lean), [log](../sims/ImportedExcursions19.log): Lean 4.36.0-rc2, Std only, 13 named reports with only standard axioms (or axiom-free), including the scaled rising split and ratio domination, local swap arithmetic, Pascal balance, all-length marked-slot closed form and frame balance. The combinatorial bin legality, product-vector formula dependency and summation interpretation are analytic, not claimed end-to-end formalized. No original-count increment; nested full-coefficient asymptotics and P47 unimodality remain open.
