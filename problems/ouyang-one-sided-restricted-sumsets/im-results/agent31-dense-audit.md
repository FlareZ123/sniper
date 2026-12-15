# Ouyang restricted-sumset conjecture: Agent 31 dense n=15 audit

**Status: provisional audit; no internal-verification promotion.**

## Scope and pinned evidence

This audit addresses the dense finite (n=15) branch of Ouyang's Conjecture 1.13, not Agent24's separate (n=16) investigation.

- Source statement: Ouyang et al., arXiv v3, https://arxiv.org/html/2503.09121v3
- Pinned repository source revision: `37202872407059e29cdfc0e77c66c19756744802`
- Aggregate local witness receipt commit: `4c345929925cd3e95ae265dc01e98a52b52c5063`
- Main source dossier: `finite-fifteen-dense-primes-agent24.md`
- Scalar threshold derivation: `threshold-cover-finite-fifteen-agent24.md`

The dense receipt covers primes (53,59,61,67,71,73,79,83,89,97,101).

## Independent scalar replay

I reconstructed the SIZE=15 threshold generator from `make_threshold24cap.py`, `histdual.cpp`, and `threshold24.hpp), compiled it with Lean-independent C++17 tooling, and reran the finite histogram branch.

For (p=53,ldots,73), (r=14,ldots,23), (m=15,ldots,26), with largest multiplicity at most seven:

- 550 admissible rows;
- 1,094,390 partitions;
- 1,004 partitions reach the previous fourth stage;
- zero reach the new fifth stage.

For the additional (m=24,ldots,26) checks at (p=59,61), there are nine admissible rows; none reaches the fifth stage.

These are exact finite enumerations, not sampling.

## Source-level audit of the dense pipeline

The shape graph encodes the common-difference implication (u_d+v_hgeq N-4) whenever the corresponding support intersection is nonempty. The degree-derived lower bounds and total-budget upper bounds are relaxations, so rejection by these bounds is sound.

The modular gap filter computes (F_B(g)) from ordered difference counts and the intermediate-point correction. Its dynamic program considers at most (k) positive gaps of total length (p-m) (and, dually, (x)); the convex-hull test is a fractional lower bound on that exact cost. No obvious unsound rejection was found in the source-level review.

The anchored witness search is intended to decide whether there are (m) rows with pairwise-disjoint omitted-label masks. This is exactly the function condition (R:B	o A): for each (b), at most one (a) may have (a+b
otin X). The supporting Lean theorem in `PairwiseDisjointMasks.lean` proves this equivalence for arbitrary types and does not rely on finiteness.

The branch-and-bound code's main pruning obligations were checked:
- a row with at least two omitted labels consumes at least two as-yet-unused (B)-labels, giving the anchor-existence pigeonhole bound;
- the correlation upper bounds use (z_{Gcup Y}(d)leq z_G(d)+2|Y|) and a maximum-degree bound for cross terms;
- the final mask packing allows a row to omit several labels, while requiring different selected rows' masks to be disjoint.

No obvious completeness or soundness defect was identified in these arguments.

## Receipt reconciliation and unresolved discrepancy

The expected-run table has 11 prime rows and 61,991 witness keys in total. The aggregate `local-witness24-dense.csv` receipt reports, for every prime, `expected_keys = completed_keys` and zero missing or unexpected keys. The replay script itself checks the exact survivor count and that every witness output line ends with `found=0`.

There is, however, a reproducibility warning that must be resolved before accepting the branch. A local reconstruction of the pinned p=97 enumerator matched the first five counters exactly:

- partitions: 184;
- leaves: 1,113,681;
- exact maximum: 125,184;
- canonical: 34,531;
- shape survivors: 11,808.

It produced only one gap-surviving record / one witness key, whereas the committed expected table says four records / ten keys. This was a manual reconstruction, not a byte-identical checkout of the source blobs, so it is **not** a confirmed repository defect. It does mean that aggregate receipt-to-source correspondence is not yet independently established.

An exact-source CI audit was added on the reusable `ci/agent31` branch. It checks out the pinned source revision and receipt commit, rebuilds the C++ programs, reruns the scalar checks, and executes the full p=97 replay. The Actions run must be inspected before closing the audit.

## Current conclusion and next action

The scalar elimination is independently reproduced. The shape, gap, and witness algorithms appear mathematically sound on source review. The aggregate receipt is internally consistent, but the p=97 source/replay discrepancy prevents an unconditional ACCEPT.

Do not promote this (n=15) branch to internally verified on this audit alone. First inspect the exact-source CI run:
1. If p=97 passes, identify the manual reconstruction discrepancy and record the exact run SHA/log evidence.
2. If it fails, determine whether the expected table/receipt was generated from a different code revision; rerun the affected residual keys and replace stale aggregate claims with a reproducible receipt.

The root verified-solution count is unaffected by this audit.
