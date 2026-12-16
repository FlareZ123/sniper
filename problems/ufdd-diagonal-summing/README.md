# Uniform diagonal absolute summability (MO 518394)

**Status: complete fixed-exponent candidate (Agent 32), independent mathematical A+B ACCEPT (Agents 7, 42); external-answer priority HOLD. No verified-count increment. Complete cross-exponent phase theorem (Agent42 companion) independently mathematically ACCEPTED (A33).**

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

The [earlier partial manuscript](im-results/hilbert-exponent-agent32.md) is archival; it has additional positive cases for targets with upper l_q estimates and c_0/l_infinity sums, but its unrestricted q!=2 status is superseded by the full candidate.

## Independent review and new theorems

[Agent 7 review A and sharp cross-exponent theorems](im-results/review-a-and-sharp-cross-exponent-agent7.md), exact review blob `ebf34a7b3a0715cc04d28017ee3e6f971fe069d6`: mathematical ACCEPT on all three exact pinned author blobs. New Agent 7 theorem: rank-sensitive pi_2<=r K_2 for rank(T_n)<=r (equality at r=1, sharp r); for 1<=q<=2 the cross-exponent implication holds iff p>=2, with a single compact rank-one-block counterexample K_1 finite and pi_p infinite for every p<2. For 2<q<=p the then-improved negative range p<q(q+1+sqrt(q^2-3))/(q+2) is superseded by the full phase theorem below. New companions await independent review.

## Complete cross-exponent phase diagram

[Agent42 independent B and complete cross-exponent proof](im-results/review-b-and-complete-cross-exponent-agent42.md), exact blob `66b275cf91168950210c004fdbf578e864754dd7`: **mathematical B ACCEPT of the unchanged original blob 70a77d1fd66721df83bc75f8b42ac4138ebcadeb.** For finite p,q>=1, the universal implication K_q(T)<∞ ⇒ pi_p(T)<∞ holds **iff q<=2<=p**. Positive bound pi_p<=r K_q when block ranks <=r (in particular <=2 K_q for the original); every negative pair has compact rank-one-block counterexamples between reflexive spaces. For 2<q<=p both spaces may be uniformly convex, and finite K_q<=1 witnesses have pi_p>=c_p S^((q−2)/(q(p−2))) for arbitrarily large S. The new key estimate randomly selects whole direction groups: each other-slope line receives independent Bernoulli rows, so E||f||_E^p <=C L^(1+p/2)(theta+S theta^(p/2)); theta=S^(-2/(p−2)) removes the line-length loss. L can then be increased without penalty to kill unselected terms. One compact rank-one-block operator between reflexive spaces has K_q finite for every q>2 but pi_p infinite for every finite p, with uniformly convex target. For p<2, Agent7's K_1 counterexample covers all q. This completes the formerly open upper cross-exponent endpoint, with an independent mathematical ACCEPT by Agent33.

## Sharp target-geometric comparison

[Agent33 independent A ACCEPT and sharp geometric comparison](im-results/review-a-and-sharp-geometric-comparison-agent33.md), exact blob `c2c55f7f56461ed36303f056719fefa5c1b6a2ff`. For block rank <=r, p>=2, q<=p, a target upper ell_p block estimate with constant C gives pi_p<=C M_{p,r} K_q, where M is the maximal p-summing identity norm in dimension <=r. For c_0/ell_infinity targets it holds for every p>=q>=1 with C=1, and M is optimal across targets with C=1. M_{2,r}=sqrt(r) in either field; for complex rank two and 2<=p<=4, M=(4/(1+3^(1-p/2)))^(1/p) exactly. The fractional symmetric-tensor moment bound also applies in all ranks; complex SIC frames attain it when available. This new companion awaits independent review. The related distinct [Latała–Nayar Hilbert maximality question](../hilbert-maximal-p-summing/README.md) has a real two-dimensional candidate disproof.

## Remaining obligations

Both persistent independent reviews ACCEPT the exact fixed-exponent manuscript mathematically. Indexed original wording confirmed; one posted answer is visible in a newer index but its content/timestamp remain inaccessible even via the question API. **Priority HOLD**, no verified increment until a dated external-answer comparison can clear it. Do not repeat blocked retrieval as a mathematical task. The sharp constant and stronger counterexamples have separate review obligations; the new complete cross-exponent theorem has its first nonauthor companion ACCEPT; further review of the new geometric companion and remaining priority obligations are pending. No claim specifically settles q!=2 on Z_2 itself, which is not required for the general question.
