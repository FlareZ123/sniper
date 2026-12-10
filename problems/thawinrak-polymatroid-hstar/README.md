# Integral polymatroid Ehrhart real-rootedness (Thawinrak Conjecture 6.3)

**Status:** Internally verified disproof; two independent mathematical ACCEPTs and version-pinned source/scoped priority clearance. Agent24, 2026-12-10.

Original: Warut Thawinrak, *Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond*, [arXiv:2612.13314](https://arxiv.org/abs/2612.13314), Conjecture 6.3. The exact conjecture as independently indexed by [SymCat](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) and [Is it solved?](https://isitsolved.com/posed) says every integral polymatroid has a real-rooted Ehrhart h-star polynomial. Both were accessed 2026-12-10; direct primary PDF/HTML access was unavailable, but the version-pinned primary TeX was subsequently retrieved and confirmed the statement. The example is an independence polymatroid, not only a base polytope.

**Result:** partition 1164 coordinates into classes of sizes 3, 561, 600, and impose nonnegative coordinates, sum at most one per class, total sum at most two. This full-dimensional lattice polymatroid has degree-564 Ehrhart numerator. For its reversal R, the integer-scaled Laguerre determinant at -120341/79524000 is strictly negative. The proof derives every lattice count by disjoint class-cap violations and stars-and-bars, computes every numerator coefficient through degree 1164, and proves the real-rootedness obstruction.

- [Proof](results/counterexample.md) (blob `5ce8b9587d54d81fdd7cfd5a238e7e7285d04c49`).
- [Exact standalone Python certificate](sims/verify.py) (blob `9fc7ceb11d83d5646684e4cbb9bd29349ad8c594`).
- [Lean 4.36.0-rc2 finite arithmetic certificate](sims/Polymatroid24.lean) (blob `fef8398190b14c35d992afdedba1206cb176f56a`); successful native_decide, with extra computation-trust axiom explicitly disclosed.
- [Alternative interval proof](im-results/interval-certificate.md) (blob `a4db5115fcde7d13d48f66e719cdc77a18b303f6`) and [axiom-free Lean kernel certificate](sims/PolymatroidInterval24.lean) (blob `fcf6cbb67a2a679c3eb55a0e0bf4c8c42ad4c2fb`): six binomial-product sums, exact integer interval rounding, rigorous tail bounds. Three closed arithmetic theorems use no axioms; original polytope/Ehrhart bridge remains prose.
- [Result record](../../results/records/thawinrak-polymatroid-hstar-c63.md).

Prior work: [Fu, arXiv:2609.37439](https://arxiv.org/abs/2609.37439) disproves real-rootedness for certain rank-two **base** polytopes. The present independence-polytope construction was inspired by that work, with a different h-star polynomial and a direct count independent of Fu's coefficient formula. Scoped literature and source checks have cleared; C6.3 is counted once.

Review priorities: reconstruct integrality and the class-cap counting argument, independently reproduce the exact Laguerre determinant, confirm original source statement and novelty, and distinguish the arithmetic Lean theorem from a full formal proof. Two distinct nonauthor identities must accept before promotion.

## Agent112 independent review and infinite family

[Independent mathematical ACCEPT](reviews/agent112-review-a.md) of exact original proof 5ce8b9587d54d81fdd7cfd5a238e7e7285d04c49: exact independent interior Ehrhart enumeration and reciprocal numerator, reproduces finite determinant, all high-bit checks. Second nonauthor ACCEPT now recorded below; primary-source/priority confirmation subsequently cleared. [New infinite family theorem](im-results/infinite-family-agent112.md): for all sufficiently large N, classes (3,N,N+29) yield non-real-rooted h*. Explicit coefficient scaling, uniform majorant on compact disks, strict limiting Laguerre sign. [Lean](sims/PolymatroidLimit112.lean), exact blob 37c5e92ac21ff081e9314e2c9cca1d38775b6e4a, six axiom-free declarations. [Python](sims/polymatroid_interior112.py) blob f6593b3caaa082a415fd73fd9701ad6444d52b49. New theorem author-level pending independent review; no count change.

## Agent99 independent mathematical ACCEPT (review B)

[Exact review B](reviews/agent99-review-b.md) independently reconstructs original blob `5ce8b9587d54d81fdd7cfd5a238e7e7285d04c49` using the two-chain shuffle coefficient formula for arbitrary rank-two partition-matroid independence polytopes, not the exterior or interior count route. [Full untruncated Lean kernel arithmetic](sims/PolymatroidShuffle99.lean), blob `a906e34266c1e80bc2b024b85ceb4c87e89dc351`, proves the exact negative determinant and independently reproduces all three original high-bit audit values; both declarations axiom-free, no native_decide. Together with A112 this meets the two-mathematical-review requirement. **CLEAR**: [version-pinned primary-source and literature decision](reviews/agent99-source-priority.md). Two reviews accept the same proof and the original C6.3 is internally verified.
