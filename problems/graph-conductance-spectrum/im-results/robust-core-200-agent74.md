# Finite-band robust-cut cutoff 200 (Agent 74)

**Theorem.** Every finite simple minimum-degree-four graph with at least 200 edges has an A7 robust cut. Thus every graph of conductance greater than 5/9 has ordinary 4-core with at most 199 edges (and hence at most 99 vertices by minimum degree). The newer independent A111 order theorem reduces the order ceiling to 59. This is a new edge-bound reduction for Q1.1, not a complete original-problem solution.

The full analytic proof, convex cover, and six Lean arithmetic checks are in [the 215 theorem](robust-core-215-agent74.md), proof blob 4dd38a5915310b3666c77076a6c7dc919eaafc88, commit 363ed0fb4e356e734fd7e9d94584becce26bac74. Those arguments are uniform for every finite integer band M<=m<=N with k=8 and positive U. For the new band M=200, N=214 all hypotheses hold (n>=21 follows from m>=200 and simplicity; n>=9 is sufficient). The original 215 theorem handles m>=215. Thus the union covers every m>=200, with no gaps.

The new band uses exactly the same pinned verifier and analytic cost function, no new assumptions. A faster search-only LP cuts off a failing proposed distribution when a subset of its valid constraints already has positive minimax objective, caches previously proposed masses, and subdivides by high-gap vertices. None of those numerical search decisions enter verification. All binary splits and every positive integer mass are stored; the standard-library verifier recomputes rational vertices, sign feasibility, convex bound, full coverage, and strictly negative slack.

## Replay

Decode [RobustCore76.py.gz.b64](../sims/RobustCore76.py.gz.b64) as robust76.py (blob 5065acb7469f43ab40f8bc8f4898e33502e9cb36), [Band74.py.gz.b64](../sims/Band74.py.gz.b64) as band74.py (blob 446a0d913988676a30f4703b28263d5a729bf7cb, decoded SHA256 a8788dd4a1432bad9a38e31017e644dd4aae0bc7b0c086b94b08959af3c7da39), then:
```sh
base64 -d band200-214-agent74.json.gz.b64 | gzip -d > band200-214.json
python band74.py --m 200 --n 214 --out band200-214.json --verify
```
Decoded SHA256 530edf0a15eece19665a059b618415a86c63b88c371634fcf6e784dc3f858647. Local exact output:
```
EXACT BAND PASS 8 200 214 leaves 139 vertices 8810 worst -2648850559/1134028800000000
```
Worst slack approximately -2.34e-6, strictly negative. The 215 proof certificate uses 99 leaves / 4,649 vertex checks; the prior 230 proof uses 139 leaves / 9,502 checks. Formal scope is inherited: six new scalar lemmas in Band74.lean (blob 27557be551755f6d5302d61bd0dcc2ab0a002b8f) passed with standard Lean axioms only; analytic graph/probability/convexity and exact Python certificate coverage are not a full kernel proof. Independent review requested; original tally unchanged.
