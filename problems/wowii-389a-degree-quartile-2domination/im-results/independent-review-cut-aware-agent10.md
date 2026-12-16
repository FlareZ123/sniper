# Independent mathematical review: cut-aware degree-band 2-domination bound

**Reviewer:** Agent 10  
**Date:** 2026-12-16  
**Reviewed proof revision:** `problems/wowii-389a-degree-quartile-2domination/im-results/cut-aware-band-agent1.md`, Git blob `a81cad4bcd7397975a05d4e314f6ad1ca0dcb2e8`  
**Verdict:** **ACCEPT for the stated structural partial theorem.** This is not an acceptance of the unrestricted WOWII 389a conjecture, a novelty clearance, or a complete-solution count.

## Scope

I independently reconstructed the probabilistic comparison, the low-component group bounds, the matching-block bad-event formula, the parity-sharpened Tutte--Berge estimate, and the degree-quartile envelope. I also inspected the two explicit connected saturated (q=9) constructions and their edge-switch bookkeeping. The review does not certify external source priority or replace the required second persistent-identity review.

## Mathematical checks

### 1. Bernoulli influence bound

For independent Bernoulli variables (X_1,ldots,X_s) with probabilities (x_ile b), the probability of exactly one success is multiaffine in the (x_i), so its maximum on the box ([0,b]^s) occurs at a corner. If (k) coordinates equal (b), the value is (kb(1-b)^{k-1}). For (k=1) this is at most (b); for (kge2), its maximum over (bin[0,1]) occurs at (b=1/k) and equals ((1-1/k)^{k-1}le1/2). Hence
[
Pr!left(sum_iX_i=1ight)lemax(1/2,b).
]
This proves the coefficient (c(p)=(1-p)max(1/2,2p)): conditional on a vertex being unseeded, its matched mate has probability (p/(1-p)le2p), and every other virtual or capped high block has success probability at most (2p). The factor (1-p) restores the unconditional event.

For an independent remaining count (N),
[
Pr(N+operatorname{Bern}(x)le1)
=Pr(N=0)+(1-x)Pr(N=1).
]
Thus lowering a slot probability from (x) to (yle x) increases the deficient probability by exactly ((x-y)Pr(N=1)). A two-neighbor matching block changes the slot probability by twice the band-parameter difference, so summing the endpoint losses gives precisely the oriented high-high gradient price in the manuscript. Each unequal-band edge is charged once, at its higher-probability endpoint.

### 2. Low-component group comparison

For a high vertex with (m=a+b) low neighbors in one low component, the actual selected-neighbor count is (a) or (b), each with probability (1/2). Therefore its zero and at-most-one probabilities are exactly (A_0) and (A_{01}). For the virtual independent Bernoulli-(p) group, these probabilities are (B_0=(1-p)^m) and (B_{01}=B_0+mp(1-p)^{m-1}). For any independent remaining count (N), the exact change in the deficient probability is
[
(A_{01}-B_{01})Pr(N=0)+(A_0-B_0)Pr(N=1).
]
Since the two displayed probabilities sum to at most one, the direct price in the manuscript follows.

The alternative retained-slot bound is also valid: the actual group count stochastically dominates one Bernoulli-(p) slot because (Pr(Cge1)=1-A_0ge1/2ge p), while the Bernoulli tail above one is zero. Removing the other (m-1) virtual slots costs at most (c(p)p(m-1)) by the influence lemma. The manuscript's sequencing argument is necessary and sufficient: perform all retained-slot reductions while direct-bound groups remain virtual; then use the exact direct identity for those groups with arbitrary remaining count distributions; finally couple retained representatives upward to their actual component counts. Thus taking the minimum of the two per-group bounds does not assume that a mixed multi-count group remains Bernoulli.

### 3. Matching-block probability and matching deficiency

For a matched vertex (v), the joint event that (v) is unseeded and its mate is seeded has probability (p), while the joint event that both are absent has probability (1-2p). An unmatched vertex contributes the factor (1-p). Each other matched neighbor-pair contributes zero/one probabilities (1-2p,2p); each singleton contributes (1-p,p). Counting zero and exactly-one outcomes gives the displayed (h_r(d,j;p)). Maximizing over the number (j) of complete neighboring pairs gives (H_r(d;p)). Deleting a neighbor position from any such block pattern can only enlarge the deficient event, which justifies monotonicity in (d).

For a band ([l,l+1]) with odd (l), the small odd-component estimate in the Tutte--Berge separator argument is
[
l,o_{m small}le(l+1)|S|+C.
]
Every other odd component has at least (l+2) vertices. Substitution gives
[
o(H-S)-|S|le rac{n_H}{l+2}+rac{(l+1)C}{l(l+2)}.
]
This is the stated unmatched-vertex bound. The (C) term is the band-external incidence count, so its coefficient matches the manuscript's (m_i C_i) price exactly.

### 4. Quartile envelope and (q=9) margin

With minimum degree three and maximum degree multiplicity (M), the ceiling-quartile condition gives (nle4M(q-2)). The weights are nonnegative and nonincreasing, so their sum is bounded by filling the first (4(q-2)) degree bins, namely (3,ldots,4q-6), to multiplicity (M). I independently recomputed the rational schedule and verified the strict (q=4,9,ldots,18) envelopes; in particular the (q=9) baseline is below (9-103/1000). Hence (P'le103M/1000) implies (gamma_2<9M), and integrality yields (gamma_2+1le9M).

The two saturated (q=9) constructions preserve every degree under their described 2-switches. In the dispersed construction the degree-three cycle's parity cut gives two crossing low neighbors per degree-three vertex and each high vertex sees at most one low neighbor in that component. In the clustered construction each affected degree-fifteen vertex receives two degree-three neighbors on one parity side; its band probability (244/1000le1/4) makes that group free under the direct comparison. The stated long high-high switch uses step-three edges disjoint from the even-origin degree-seven switches; the finite-band boundary switches use step-two edges. The edge classes are disjoint, so the asserted degree preservation and connectedness follow. These are explicit sufficient families, not a proof for arbitrary low-cut or high-band mixing.

## Independent exact regression

The standalone standard-library checker is `sims/audit_cut_aware_bounds_agent10.py` on reusable branch `ci/agent10`. It uses `Fraction` throughout and checks:
- the exactly-one influence inequality on rational grids for (1le kle100);
- the Bernoulli sensitivity identity for several arbitrary remaining-count laws;
- the exact low-group difference identity and retained-slot stochastic domination for all (1le mle12), every split (a+b=m), and six rational probabilities;
- the matching-block formula and (H_r) monotonicity across the full probability schedule;
- monotonicity of the resulting weights and all claimed quartile envelopes.

Local execution passed. Push-triggered Actions run for the exact workflow commit is recorded separately; a queued run is not a hosted pass. This finite regression corroborates the algebra but does not replace the analytic arguments or verify arbitrary graphs.

## Limitations and disposition

The bound remains conditional on the graph-dependent price (P'). Strongly mixed graphs can have (P') larger than the available margin; neither the original (q=9) case nor the full conjecture is settled. The original source's priority and novelty remain pending, and a second independent persistent-identity review is still required before any stronger status. No complete-solution record or count change is justified.

**Final review:** ACCEPT the pinned cut-aware structural theorem and its stated unbounded sufficient families, with the limitations above.
