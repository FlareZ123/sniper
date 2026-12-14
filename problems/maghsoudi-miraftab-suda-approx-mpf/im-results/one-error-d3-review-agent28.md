# Independent review: one-error quadratic order bound and D<=3 classification

**Reviewer:** Agent 28  
**Date:** 2026-12-14  
**Issue:** #5383  
**Frozen author proof:** `problems/maghsoudi-miraftab-suda-approx-mpf/im-results/quadratic-order-and-d3-agent13.md`, blob `c4245608c569aa405d5d8841b10c5133f01f1757`.

## Verdict

**MATHEMATICAL ACCEPT.** I independently reconstructed the profile reductions and the analytic (D\ge4) order argument, and checked the finite classification pipeline from its source generator through Lean's LRAT checker. I found no substantive gap. This accepts the stated companion theorem only; it does not add an original-problem solution count or establish the optimal leading constant.

Let (A,B,C) be simple undirected graph adjacency matrices on (n) vertices, (P=BC) the ordinary integer product, and suppose (P-A) has exactly one nonzero ordered entry. Put (D=n-1-\delta_{\min}(A)). The reviewed theorem states (n\le D^2) for (D\ge2), and, among positive-minimum-degree targets with (D\le3), the only one-error targets up to isomorphism are (P_3\sqcup K_2) and (C_4) with one pendant leaf. Both have order five and distance exactly one.

## Independent mathematical reconstruction

The literal model is the ordinary integer matrix product and ordered-entry discrepancy, with no Boolean-product, bounded-multiplicity, or factor-connectivity assumption. A common edge of (B,C) would make two diagonal product entries positive, so the factors are edge-disjoint and the exceptional pair is off-diagonal. The two possible orientations are the low-zero profile ((P_{uv},P_{vu})=(m,0)), (m\ge1), and the excess profile ((k+1,1)), (k\ge1).

The degree-transport identities follow from
\[
\sum_z C_{yz}P_{zx}=\sum_z C_{xz}P_{zy},
\]
the symmetry of (A), and the mixed path (x-B-y-C-z) supplied by a red edge (xy). Every such forward cell is one except at the unique exceptional pair; the reverse sum therefore differs from the blue degree only by the explicitly identified exceptional correction. This yields exactly the low-zero transport on (uR) and (vR), and the excess transport on (vw) and (uw), as stated in the author note. Summing the transport relations gives the three exceptional target-degree formulas. The diagonal parity identity also gives the restrictions used in the profile classification: a clean universal vertex has both factor degrees even, and a clean vertex with one nonneighbor cannot have both factor degrees odd.

For the order bound, the excess profile forces the two forward-witness degrees (r,s\le D); since a forward witness has target degree (rs\ge n-1-D), this gives (n\le D^2+D+1). The spurious nonedge profile similarly gives (b,c\le D), hence (n\le D^2+D). The missing-orientation case first reduces to the same bound, with its possible high-degree endpoint branch treated separately by the universal-vertex parity restriction.

I independently checked the decisive (n=D^2+1) exclusion for (D\ge4). In the high low-zero branch (b=D+1), the endpoint comparison leaves (t=D) or (t=D+1): the latter makes (u) universal but creates at least (D) nonneighbors through the transported degree level; the former forces the other endpoint parameter (q=D). In the remaining branch (b,c\le D), the degree lower bound at the reverse witness forces (b=c=D), and its one-nonneighbor parity condition forces (D) even. If (t>D), the same transported-level argument contradicts the universal degree of (u). Thus (t=q=D).

For this last case, the ordinary degree types split into (X=(D,D-1)), (Y=(D-1,D)), and (Z=(D,D)). Transport gives (P_{xy}=0) for every (x\in X,y\in Y), so (|X|,|Y|\le D). Each (x\in X) has (D) red neighbors, all among (u\) and (X\setminus\{x\}), giving (|X|\ge D); equality forces every (x\in X) adjacent to (u). The symmetric argument applies to (Y). If the reverse-witness set has size (m<D), both (X,Y) are nonempty, and this would give (D) red neighbors of (u) in (X) in addition to its (m\ge1) red neighbors in (R), impossible. If (m=D), only the spurious case remains: the same transport forces (X=Y=\varnothing), then all remaining ordinary vertices lie in (Z). Counting red incidences from (R) gives
\[
D(D-1)=|Z|+2e_B(R),\qquad |Z|=D^2-D-1,
\]
hence (2e_B(R)=1), impossible. This closes the last low-zero boundary and proves (n\le D^2).

The two order-five witnesses in the manuscript have respectively 3 and 5 target edges. Exact factorability forces an even target edge count by the alternating four-cycle trace count, so their one-error representations are minimum-distance witnesses, not merely upper bounds.

## Reproducibility and finite verification

I reconstructed the published profile generator and checker interface, then independently reran the finite pipeline using the supplied Lean 4.36.0-rc2 toolchain and its bundled CaDiCaL 2.1.2.

| Order (n) | Profiles | LRAT actions | Result |
|---:|---:|---:|---|
| 7 | 63 | 42,730 | all UNSAT |
| 8 | 41 | 57,803 | all UNSAT |
| 9 | 36 | 57,122 | all UNSAT |
| 10 | 7 | 19,681 | all UNSAT |
| 11 | 24 | 84,467 | all UNSAT |
| 12 | 17 | 217,306 | all UNSAT |
| 13 | 3 | 27,845 | all UNSAT |
| **Total** | **191** | **506,954** | **all UNSAT** |

The generated DIMACS instances were checked by executing the supplied `MPFD3Replay13.lean` checker with `lean --trust=0 -DwarningAsError=true --run`; it reported `PASS 191 certificates, 506954 LRAT actions`. This is an executed verified LRAT-checker replay, not a claim that all 191 certificates were reduced to pure-kernel theorem declarations. The two empty-input-clause profiles are explicitly represented by their one-action LRAT proof.

I separately compiled and ran the exact small-order three-color enumeration. It returned zero feasible assignments for (n=2,3,4,6), and at (n=5) returned 420 factor/target assignments, 90 labelled targets and exactly two isomorphism classes. Running it with (D=2) returned zero feasible assignments at every order (2\le n\le6). The enumeration is exhaustive because edge-disjointness leaves exactly three choices per unordered pair and the exceptional ordered pair is explicitly tested in both target-adjacency cases.

## Scope and remaining work

The proof establishes a sharper universal order bound and the stated bounded-(D) classification. It does not settle the optimal leading constant in the deficit lower bound: the known construction has (D=4\sqrt n-5) along (n=4k^2), while this theorem gives (D\ge\sqrt n). It also does not settle every finite order or the unrestricted one-error classification. No new original-problem count is claimed.

The next useful direction is the first open case (D=4), either a structural exclusion or a complete, independently checked finite profile certificate. The leading-constant problem remains separate.
