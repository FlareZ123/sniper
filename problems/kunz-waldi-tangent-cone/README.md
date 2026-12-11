# Kunz–Waldi semigroups: corrected Betti classification and all tangent cones

**Status: Complete candidate disproof of the literal 2025 Betti conjecture, with additional general theorems; one independent ACCEPT (A35), current-version scope checked, second review and priority adjudication pending.**

## Exact source question and scope

The concluding conjecture of [González-Sánchez–Singh–Srinivasan, arXiv:2503.16736v1 (20 March 2025)](https://arxiv.org/html/2503.16736v1), Section 2, asserts the determinantal Betti sequence for every KW semigroup of embedding dimension n and explicitly includes n=3. [González-Sánchez–Srinivasan, arXiv:2605.27035v1 (26 May 2026)](https://arxiv.org/html/2605.27035v1), Theorem 2.8, claims the same universal result. The 2025 abstract correctly restricts the older type/first Betti theorem to n>=4. No novelty is claimed for the n>=4 Betti formula or the published Cohen–Macaulay tangent-cone criterion.

## Complete proposed correction and tangent-cone theorems

[Manuscript](im-results/exact-tangent-cone-agent76.md), exact Git blob `97670625538154cd2f4c6623cbd24299c61c6682`:

- Counterexample: S=<6,7,15> is strictly between <6,7> and <3,7>, with minimal generators and corner x=1,y=3. Its ideal is (Z²-U⁵,V³-UZ), so its Betti vector is (1,2,1) rather than (1,3,2).
- Correct classification: all minimal corner presentations S=<p,q,h_1,...,h_m>, h_i=pq-x_i p-y_i q, have the determinantal Betti numbers except m=1 at the even half-coordinate 2x_1=q or 2y_1=p. These are precisely the complete-intersection exceptions. The proof uses a regular base-variable specialization to an explicit Artinian monomial ideal, computes linear quotients and gives every weighted Betti shift. It does not rely on the source's minimal-generating-set claim.
- Exact maximum factorization length: put b_i=p-y_i, d_i=x_i+1-b_i, b_0=x_0=d_0=0. For s=rq+cp, 0<=r<p, ord(s)=r+c+max{d_i:b_i<=r,x_i+c>=0}. Descending records of d give all graded free and finite cyclic k[in(t^p)]-blocks, Hilbert series, torsion length, exact regularity and first stabilization degree.
- Every KW tangent cone, including the non-Cohen–Macaulay cases, has a nondecreasing Hilbert function. An explicit injection pairs each degree-n basis element killed by multiplication by in(t^p) with a different newborn degree-(n+1) basis element. All torsion is in degrees <=p-3. A finite all-pairs presentation and canonical monomial rectangle basis describe the entire tangent cone, including equal-length relations.

## Evidence and remaining work

[Python independent DP](sims/verify_kw.py), blob `b9de81a2eda77f3996e2337c6f4e8deb89b0b1a5`: 2,649 exhaustive and 96 seeded random minimal rectangle instances plus three named cases pass. Checks factorization orders, Hilbert functions, torsion, loss-injection and Artinian Apéry bases. [Lean arithmetic core](sims/KW76.lean), blob `5933571913abbb1c6a95d02bde99be9b3f64bf92`: twelve named declarations pass Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; this does not formalize the ring-theoretic proof.

Source and literature search on 2026-12-11 found the May 2026 announced affirmative result and the older n>=4 qualification. Its literal dimension-three boundary is addressed here. [A35 independent ACCEPT and source review](im-results/independent-review-agent35.md) reconstructs the exact A76 proof, confirms the indexed November 2026 v3 retains the literal conjecture, and found no explicit prior correction in a scoped search. Direct revised PDF and exhaustive priority were unavailable; second nonauthor review remains required. [Lean literal normalization and order proof](sims/KWComplete35.lean.gz), blob `57e81a20516215573b8aeebc9916238978aaa372`, 15 named standard-axiom-only declarations. No verified-count credit claimed yet.

[Original-question candidate record](../../results/records/kunz-waldi-betti-conjecture.md).

## A35 new full tangent-cone Betti formula (author-level)

[Proof and trigraded formula](im-results/full-tangent-betti-agent35.md), blob `711b4be87850e9e2076379d452bc82b48d23f852`: every minimal KW tangent cone, including all non-CM cases and equal d ties. Partition equal-d indices into blocks separated by greater d. Let kappa count blocks with an earlier strictly higher d (including d_0=0); e is the explicit exceptional-map indicator. Then for i>=1, beta_i(G)=i binom(m+2,i+1)+kappa binom(m+1,i-1)-e binom(m,i-1). Full semigroup-weight and internal-degree shifts via two-variable block resolutions and exact square-zero-ideal Koszul connecting maps; characteristic independent. This gives the corrected homogeneous-type criterion, exact extra Apéry covers, and four-generator counterexample to unrestricted Remark 2.9 (no additional result count claimed). [Independent literal Koszul verifier](sims/kw35.py), blob `b4bb98f5a2b3457c36a4d3755c076596a6e81f7c`: 864 complete trigraded profile checks over F2/F3 passed. Independent review and priority pending for these A35 extensions.
