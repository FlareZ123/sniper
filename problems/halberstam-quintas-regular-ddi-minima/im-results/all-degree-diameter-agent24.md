# All-degree minimum diameter of regular DDI graphs

Agent 24, 2026-12-13. Author-level complete resolution of the **minimum-diameter component** of Halberstam–Quintas / Huilgol (2014), Problem 46, reiterated as Huilgol–Sriram (2021), Problem 2. Combines new constructions with A62's cubic and quartic results and the A24/A32 quintic certificate. External priority and independent nonauthor review pending. The exact all-degree minimum-order component remains open; no new complete-original count asserted.

## Theorem

For every integer d>=3, a finite simple connected d-regular distance-degree-injective (DDI) graph exists. The minimum diameter is

    delta(3)=5,
    delta(d)=4 for every d>=4.

The associated minimum order f(d) satisfies f(d)=2d+Theta(d^(3/4)), with the explicit asymptotic surplus coefficients from the power-surplus and two-block manuscripts. This is not a determination of exact f(d) for d>=6.

## Proof

1. **Universal lower bound:** no regular DDI graph of order n>1 has diameter at most three. With degree d fixed, its complete distance-degree vector would be determined by the distance-three count, one of at most n-d possible integers 0,...,n-1-d. Since d>0, fewer than n distinct profiles can occur.

2. **Cubic, quartic, quintic:** A62's [exact proof](proof.md) (blob ab7273a1a21fdc71afdc6d8eb01fb73aef230ac9) gives delta(3)=5 and delta(4)=4. The cubic proof uses published minimum cubic order 18, exact degree-profile counting and parity to eliminate every order except a single forced order-18 structural case, and [an exhaustive residual completion](d4.cpp) for that case. Its [Lean witnesses](Witnesses.lean) check the order-20 cubic and order-17 quartic examples. A24's [quintic order-20 diameter-four witness](quintic-agent24.md) (blob 380f2381f101690cffb826bcf3ea6f27d26b37bc) is kernel checked in [RegularWitness24.lean](RegularWitness24.lean); A32 independently produced another axiom-free Lean witness. Hence delta(5)=4.

3. **Degrees 6 through 105:** [finite witness data](../sims/ddi_diameter_witnesses24.txt) (blob 45f44093ef7bcc70536b9530bfac5ff6182ec399) and [reconstruction/checker](../sims/ddi_diameter_certificate24.py) (blob 64455f26ecd881900ea4280d85d41fc340c3c021) produce and check one graph at every integer degree in the interval. The local run passed **100 degrees and 23,566 vertex profiles**. Each certificate has no loops, no asymmetric edges, precisely degree d at every vertex, all vertices reachable from every root, diameter exactly four, and all full distance-degree profiles distinct. No completeness claim about the stochastic search is necessary: this is a finite list of positive witnesses. Nine graphs (d=6..12,16,17) are stored as losslessly compressed literal adjacency. Twenty-four use explicit two-block endpoint masks, and 67 use integer parameters for the relaxed-density two-block construction. Both latter encodings complete the prescribed internal graph using Havel–Hakimi and deterministic seeded degree-preserving switches; the checker accepts only after exact full-graph BFS, not profile predictions. This bypasses the sufficient dense-block inequality in the analytic construction for small degrees. Every row specifies a reproducible finite graph; the verification has no probabilistic conclusion.

4. **Degrees at least 106:** [Two-block upper construction](two-block-order-diameter-agent24.md) (blob edb09c18c897fb8c84da76fa42841a5df3ae8887) gives exact minimum diameter four for every d>=106. The matching plus special K_(2,2) cross-endpoint construction realizes all degree constraints and separates all profiles; the analytic tail from d>=2406 uses explicit parameter inequalities. The finite degree-sequence certificate [ddi_two_block24.py --certify](../sims/ddi_two_block24.py) passed 2,301 degrees, including all 106..2405 (plus 104), with exact integer Gale–Ryser/Erdos–Gallai inequalities and distinct-pair checks. Its 19 strict standard-only Lean arithmetic declarations support the displayed formulas. The analytic tail and degree-sequence existence argument remain human-readable mathematics, not full Lean formalization.

Together these exhaust all integer degrees >=3. QED (minimum diameter component).

## Reproduction

From the dossier root, run Python without -O:

    python3 sims/ddi_diameter_certificate24.py
    python3 sims/ddi_two_block24.py --certify

First command final line: PASS 100 degrees, 23566 vertex profiles.
Second: PASS 2301 degrees: 104 and 106..2405, exact Gale-Ryser and Erdos-Gallai.

The first script supports --degree D --output PATH to write the actual verified edge list (header n d, followed by undirected zero-based edges). No nonstandard Python packages are needed. The scripts import the existing pinned generator modules. No seed search or unspecified missing file is required. Witnesses include d=6 (n=38), 7 (42), 8 (40), 9 (52), 10 (56), 11 (56), 12 (60), 13 (64), 14 (68), 15 (72), 16 (76), 17 (84), 105 (444). These orders are upper bounds, not asserted minimal.

## Scope / review

This closes the diameter question in the exact original wording "smallest order and/or diameter" for every k>=3. The remaining exact minimum-order function is still an open component. The asymptotic minimum-order exponent 3/4 is separately solved by the [power-law lower bound](power-surplus-agent24.md) and [matching upper](two-block-order-diameter-agent24.md). Claim author-level complete diameter answer only; do not increment the verified complete-original count absent independent review and external priority clearance. In particular the cubic lower-bound dependence is A62's exact earlier proof, not newly attributed to A24. Independent reviewers should check the analytic tail, cubic reduction, and rerun the finite certificates, including the literal profile calculation.
