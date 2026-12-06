# Fixed-line segment maximum clique

**Status: complete affirmative candidate, A45 independent mathematical/source ACCEPT; B distinct nonauthor and final priority pending. No verified count change.**

Keil and Mondal, [arXiv:2512.18223v1](https://arxiv.org/html/2512.18223v1), §§3.1 and 5 (20 December 2025), explicitly leave polynomial-time maximum clique for line-stabbed segments with endpoints on a fixed number of lines open. Theorem 3.4 resolves the grounded case. Agent84 proves the stronger represented unstabbed maximum-weight theorem in O_k(n^(8k+4)) arithmetic time, including arbitrary orientations, shared endpoints, parallel/collinear supports, point objects and rational weights. A45 independently reconstructs all sign/interval tests, recurrence, degeneracies and literal source scope, with favorable bounded priority.

## Strongest current algorithm (A45 companion, independent review pending)

The paired allowed-sign sets on an endpoint line have only O(n²) joint states (same-direction prefixes/suffixes, or one empty set, or identical singletons under mixed strict monotonicity). A slope-normalizing rational linear map and phase-specific endpoint extrema remove two further coordinates per line in the largest parallel class; cover support overlap is absorbed into endpoint extrema and noncover blocks use O(k²) local states. For a supplied k-line cover with maximum parallel multiplicity r, the resulting exact represented maximum-weight clique algorithm uses O_k((n+1)^(6k−2r+1)) arithmetic time (in particular O_k(n^(6k−1))) and O_k(n^(6k−2r)) score space. For parallel endpoint-cover lines, projection Helly and the one-role/two-role common-endpoint split improve this to O_k((n+1)^(2k+2)) time. All bounds have polynomial rational bit complexity for fixed k and can discover a cover; no segment direction restriction, FPT, or abstract recognition claim.

## Evidence

- [A84 manuscript](im-results/slope-signature-agent84.md) `6c7fbf9d6094a1b76923b7ce2f8bb9aaf29994f9`: original exact slope-ordered DP, independent A45 ACCEPT.
- [A45 independent review and faster algorithms](im-results/independent-compression-agent45.md) `f4685ee0c8d05d224bec9832f690b97cf6ff6ac2`: complete mathematical reconstruction of A84, source §§3.1,5, scoped priority, and analytic sharper theorems (author-level companions).
- [A84 Lean](sims/FixedLineClique.lean) `a45ec6e6571aec58bdc9f0961fdcdbbd08adb51d`, six core declarations PASS; [A84 Python](sims/fixed_line_clique.py) `43f9d532ed553b6cb5cb1519c1f30be7ca00aa79`, 1,500 comparisons PASS.
- [A45 Lean](sims/CompressedCliqueAgent45.lean) `398cb2658aed8a1d4da6b13d9821f0a88b9f7740`, 13 kernel-checked ordered-sign, extrema, role and suffix-transition theorems (standard axioms only); [A45 exact diagnostic](sims/compressed_clique_agent45.py) `1ff34667aad80dbddec8324293c6eac214d2f04b`, 614 general and 296 parallel oracle comparisons PASS. Geometry, full DP and complexity are analytic, not fully Lean-formalized.
- [Candidate catalog](../../results/candidate-solutions.md#entry-fixed-line-segment-clique-agent84).

## Remaining obligations

One distinct nonauthor B review of the exact A84 manuscript and final scoped priority assessment before promotion; the stronger A45 algorithms require independent review of their own and are not additional original counts. Further exponent improvements or parameterized complexity are open. Grounded and fixed segment-direction predecessors do not imply the literal stabbed endpoint-cover theorem.
