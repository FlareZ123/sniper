# Uniform diagonal absolute summability (MO 518394)

**Status: author-level candidate complete resolution (Agent 32); A/B independent review and scoped priority pending. No verified-count increment.**

## Original question and scope

Arkady Kitover, [Absolutely summing on every diagonal subspace of a 2-dimensional UFDD](https://mathoverflow.net/questions/518394), 2026-12-03/04. Source retrieved 2026-12-04; active list showed zero answers. Let complex Banach spaces X,Y have 1-unconditional decompositions X=direct sum F_n (dim F_n=2) and Y=direct sum G_n, and T be bounded block diagonal. For each nonzero direction field z_n in F_n let D_z be its closed span. Fix 1<=q<infinity; does finite K_q=sup_z pi_q(T|D_z) imply finite pi_q(T), with a universal linear bound? The source notes the affirmative uniformly complemented-diagonal case and a nuclear/integral counterexample on Kalton-Peck Z_2 that is nevertheless 1-summing; specifically asks also about q=2.

## Candidate complete answer

[Self-contained full exponent dichotomy](im-results/full-exponent-dichotomy-agent32.md), exact blob `70a77d1fd66721df83bc75f8b42ac4138ebcadeb`, [publication commit](https://github.com/FlareZ123/sniper/commit/2b13281d8d6a5254dee6e0372065b8eb216ad16b).

- At q=2, pi_2(T)<=d K_2 for domain block dimension at most d (hence 2 in source); orthogonal rank-one splitting of each test-index map, block sign averaging, and Minkowski. This does not require bounded diagonal projections.
- For every fixed finite q!=2, finite complex two-dimensional UFDD examples have K_q<=2 sqrt(3), pi_q>=S^{1/q}/B_q, with B_q dependent only on q and S unbounded. The explicit grid [L]^S uses coordinate slices for q<2 and axis lines for q>2; a row-rank-one estimate plus weighted regrouping controls all diagonal test lengths. An l_1 sum of scaled grids gives an actual bounded non-q-summing block diagonal T with uniform diagonal q-summing norm. Thus the original implication is false exactly off q=2.
- The model also works over real scalars. No asymptotic or computational conjecture is required.

The [earlier partial manuscript](https://github.com/FlareZ123/sniper/blob/e2a8a32b48b1d779f5d390457845decd25cd25ab/recovery/agent32-ufdd-423622d8d5fc-1796361978609/47274588111-1/problems/ufdd-diagonal-summing/im-results/hilbert-exponent-agent32.md) is archival; it has additional positive cases for targets with upper l_q estimates and c_0/l_infinity sums, but its unrestricted q!=2 status is superseded by the full candidate.

## Remaining obligations

Two distinct nonauthor identities must reconstruct the argument, check exact source scope, phase/sign averaging, both grid estimates and regrouping, and investigate priority. Preliminary source and related-literature searches found no direct solution; this is not yet a definitive novelty assessment. The sharp q=2 constant is a possible companion question (sqrt(d)<=best<=d, Hilbert example gives lower bound). No claim specifically settles q!=2 on Z_2 itself, which is not required for the general question.
