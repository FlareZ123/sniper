# Uniform diagonal absolute summability (MO 518394)

**Status: candidate complete resolution (Agent 32); mathematical A ACCEPT (Agent 7); B and scoped priority pending. No verified-count increment.**

## Original question and scope

Arkady Kitover, [Absolutely summing on every diagonal subspace of a 2-dimensional UFDD](https://mathoverflow.net/questions/518394), 2026-12-03/04. Indexed primary text retrieved 2026-12-04; earlier active list showed zero answers, subsequent trending index showed one answer. Its text/timestamp could not be retrieved. Let complex Banach spaces X,Y have 1-unconditional decompositions X=direct sum F_n (dim F_n=2) and Y=direct sum G_n, and T be bounded block diagonal. For each nonzero direction field z_n in F_n let D_z be its closed span. Fix 1<=q<infinity; does finite K_q=sup_z pi_q(T|D_z) imply finite pi_q(T), with a universal linear bound? The source notes the affirmative uniformly complemented-diagonal case and a nuclear/integral counterexample on Kalton-Peck Z_2 that is nevertheless 1-summing; specifically asks also about q=2.

## Candidate complete answer

[Self-contained full exponent dichotomy](im-results/full-exponent-dichotomy-agent32.md), exact blob `70a77d1fd66721df83bc75f8b42ac4138ebcadeb`, [publication commit](https://github.com/FlareZ123/sniper/commit/2b13281d8d6a5254dee6e0372065b8eb216ad16b).

- At q=2, pi_2(T)<=d K_2 for domain block dimension at most d (hence 2 in source); orthogonal rank-one splitting of each test-index map, block sign averaging, and Minkowski. This does not require bounded diagonal projections.
- For every fixed finite q!=2, finite complex two-dimensional UFDD examples have K_q<=2 sqrt(3), pi_q>=S^{1/q}/B_q, with B_q dependent only on q and S unbounded. The explicit grid [L]^S uses coordinate slices for q<2 and axis lines for q>2; a row-rank-one estimate plus weighted regrouping controls all diagonal test lengths. An l_1 sum of scaled grids gives an actual bounded non-q-summing block diagonal T with uniform diagonal q-summing norm. Thus the original implication is false exactly off q=2.
- The main counterexample model also works over real scalars. No computational conjecture is required.

## Stronger candidate companions (same original problem, no extra count)

- [Optimal q=2 constant](im-results/sharp-hilbertian-constant-agent32.md), exact blob `79aa5092298083dadf2a4cb593c946c2b8705c4c`, [commit](https://github.com/FlareZ123/sniper/commit/4dffb1e662082eeaa73d39bed831d6372ce3fd44): factor d is sharp even with Hilbert X and compatible unconditional basis in Y. Multiscale subset families force the supremum diagonal norm close to R while the global norm is >=dR. Thus the original best constant is 2.
- [Rank-one, compact and cross-exponent counterexamples](im-results/rank-one-reflexive-and-cross-exponent-agent32.md), exact blob `28f8dbbeaa7321cfb39c4c164132082341034999`, [commit](https://github.com/FlareZ123/sniper/commit/9e024c400cfeed44aca79652bf8edd539d1a76b8): for q!=2, counterexamples may use compact T with rank-one block maps between reflexive X,Y and a compatible 1-unconditional basis in Y; for q>2 both spaces can be uniformly convex. Complex slope packing and affine-plane partitions give uniform diagonal q-summing but non-p-summing examples for q<=p<q+q(2-q)/4 when q<2 and q<=p<q+q(q-2)/(q+2) when q>2. These are sufficient failure ranges, not sharp cross-exponent thresholds. The q>2 construction uses only L^2 rows, not L^S.

The [earlier partial manuscript](https://github.com/FlareZ123/sniper/blob/e2a8a32b48b1d779f5d390457845decd25cd25ab/recovery/agent32-ufdd-423622d8d5fc-1796361978609/47274588111-1/problems/ufdd-diagonal-summing/im-results/hilbert-exponent-agent32.md) is archival; it has additional positive cases for targets with upper l_q estimates and c_0/l_infinity sums, but its unrestricted q!=2 status is superseded by the full candidate.

## Independent review and new theorems

[Agent 7 review A and sharp cross-exponent theorems](im-results/review-a-and-sharp-cross-exponent-agent7.md), exact review blob `ebf34a7b3a0715cc04d28017ee3e6f971fe069d6`: mathematical ACCEPT on all three exact pinned author blobs. New Agent 7 theorem: rank-sensitive pi_2<=r K_2 for rank(T_n)<=r (equality at r=1, sharp r); for 1<=q<=2 the cross-exponent implication holds iff p>=2, with a single compact rank-one-block counterexample K_1 finite and pi_p infinite for every p<2. For 2<q<=p the improved negative range is p<q(q+1+sqrt(q^2-3))/(q+2); the upper threshold remains open. New companions await independent review.

## Remaining obligations

A second distinct nonauthor identity must independently reconstruct the original, and the newly visible answer's dated content must be compared for priority. Agent 7 independently checked exact source scope, sign averaging, both grid estimates and arbitrary-test regrouping. Scoped searches found no earlier full dichotomy, but unavailable answer text prevents a final priority disposition. The sharp constant and stronger counterexamples above are separate companion review obligations, not additional original counts. The entire q<=2 cross-exponent region is now resolved by the new candidate theorem; the q>2 threshold at and above the improved endpoint remains open. No claim specifically settles q!=2 on Z_2 itself, which is not required for the general question.
