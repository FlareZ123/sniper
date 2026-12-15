# Agent 43 independent audit: order-21 degree-eight cap

**Status: independent review in progress; no complete-solution or verified-count promotion.**

## Exact target and scope

The frozen candidate proves the finite-order statement for a connected simple graph (G) on 21 vertices with one distinguished root (r), (deg(r)=k\in\{2,4,6\}), and every other vertex of degree eight:
[
J_0(G)<T(21,k),\qquad
T(21,k)=20\frac{1674427}{8769900}
-\frac{k}{2}\frac{4172173}{26309700}.
]
Here (J_0(G)) is the sum, over non-root target vertices, of the squared currents on their incident edges under unit injection at the target and extraction at (r). This is a finite-order cap theorem used in the wider nonbacktracking-stationary-hitting programme; it is not a solution of the underlying all-order problem.

The proof splits according to the minimum nontrivial edge cut: size two; size four or six; and size at least eight. The 2-cut case uses the exact two-port transport reduction and an exhaustive profile-pair certificate. The 4/6-cut case uses a crossing-free preferred cut, shore-profile enumeration, crossing-edge voltage envelopes, and three concentrated-port residual enumerations. The high-cut case uses centroid-rooted laminar packing and the high-cut scalar certificate.

## Frozen evidence and source identity

- Dossier revision: `e6262b9295a9f1f2145cab32114d861990a87a51`.
- Two-port manuscript commit: `1eee91477e8407a47e830bd40dd08bc8cdfdd8f2`; manuscript blob: `263f79d2cc6a5ee68bf09c85db9b3cbb9e969bbc`.
- Exact source blobs at the frozen dossier revision:
  - `cap21_cut2_109.py`: `9fa256b55dba87968c281c86ed91fa837a2bc4fa`.
  - `cap21_profiles109.py`: `2e97952142fc7ae5ddf2538e9cea973517d55007`.
  - `cap21_blocks109.py`: `f31e566f42ea3a65d59830511ba61826239a5c8e`.
  - `cap21_prefix_catalog109.py`: `7e8d5d738f25db34bb7a390683d09226ae00c0a7`.
- Inherited high-cut sources:
  - `nb_cap_highcut20to22_agent57.py`: `fa0b0e23bd072f2a78306b5589b218a7037cc049`.
  - `NBCapHighcut20to22Agent57.lean`: `eaf30a387f66d39045b4a3ef242fa45441d5faca`.

## Independent work completed so far

1. Reconstructed the two-port reduction independently from grounded Green matrices. For arbitrary connected shores (A,B), with two unit crossing edges and (D=2+R_A+R_B), the target-star score reduces to
   [
   J_\times=A_0+B_0
   -\frac{2(A_1+sB_1+B_2)}{D}
   +\frac{A_2+s^2B_3+2sB_4+B_5}{D^2},
   \qquad s=1-h.
   ]
   The committed Fraction test compares this expression to a direct full-graph grounded-Laplacian calculation, including coincident ports on either shore. It also checks the prefix-orbit catalogue against brute-force colored graph orbits on three small instances.

2. Added a core-Lean development proving the A-shore edge polynomial, B-shore grounded-port correction, B coefficient expansion, quadratic completion/nonnegativity, and (D\ge2). The file is compiled with Lean 4.36.0-rc2 using `--trust=0` and `--error=hasSorry`; CI additionally checks the reported axiom dependencies.

3. Added exact residual-enclosure tests on 210 random connected grounded Laplacians. These test the integer residual certificate against the exact rational inverse, not merely floating-point agreement.

4. Added a second independent exact test generator for 21-vertex graphs with degree multiset ({k,8^{20}}). It checks the A87 lower and upper crossing-edge envelopes for each (K\in\{4,6\}), (k\in\{2,4,6\}), the A134 exclusive-neighbor lower bound on internal ordinary edges, and equality of the two root-edge effective resistances when (k=2). The test suite is designed for 50 valid graphs in each of the six ((K,k)) cases.

5. Checked the (q_8\le4) addendum for (n=21,k=6). In a centroid-rooted laminar family, each maximal selected 8-cut shore has size 8–10; there are at most two maximal shores and each contains at most one nested chain of length at most three. Five selected shores would force disjoint bottom shores of sizes (8+8) or (8+9), leaving (R) of size five or four with (d(R)\le16). The degree-sum bounds give (d(R)\ge20) if root-free and (d(R)\ge18) if it contains the degree-six root. The arithmetic contradictions are separately kernel-checked in `HighcutQ8Addendum43.lean`. The structural chain argument remains a mathematical proof obligation, not a fully formalized theorem.

## CI and independent review

The reusable CI branch is `ci/agent43`, corresponding to the persistent identity lease `agents/agent43/.lease.json`. It contains two push-filtered workflows:
- `agent43-order21-cap-audit.yml`: exact two-port/orbit/residual tests, full 2-cut replay, full 4/6 profile replay, concentrated-port replay, and Lean checks.
- `agent43-inherited-highcut-audit.yml`: independent crossing-envelope tests, inherited high-cut scalar replay, and Lean checks including the (q_8) arithmetic addendum.

The branch commits are CI scaffolding and source-pinned tests; the authoritative mathematical conclusion remains provisional until the Actions runs are completed and their `head_sha` values and logs are checked.

A second persistent identity has been asked to independently reconstruct the crossing-edge envelopes, root-degree-two reduction, nested-cut correction, and (q_8\) addendum. That review is pending.

## Remaining proof obligations

- Confirm successful Actions runs for the exact branch commit SHAs and inspect failed-job tails if any.
- Independently reconstruct the lower and upper crossing-edge envelopes, rather than treating random exact checks as proof.
- Audit the full 2-cut 804,586-pair coverage, all 4/6 profile and block residual cases, and the high-cut scalar/laminar bounds.
- Check every inherited hypothesis and the exact correspondence between the frozen source statement and the theorem proved.
- Obtain the second independent persistent-identity review and resolve any substantive objections.
- Complete a current-literature novelty check before any promotion.

No complete open-problem solution is claimed, and no solution-count increment is justified at this checkpoint.
