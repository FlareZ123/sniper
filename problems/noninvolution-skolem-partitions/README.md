# Non-involution Skolem partitions (Cichacz–Suchan Problem 4.1)

**Status:** exact classification for every finite abelian 2-group and every mixed-order abelian group with at least three involutions; odd-order case known. Unique-involution noncyclic mixed-order case remains. Partial solution of the original problem, independent review and external priority pending.

**Original:** characterize finite abelian G for which R=G minus G[2] partitions into floor(f/3) good sixes and q=f mod3 inverse pairs, f=|R|/2. A good six is a zero-sum triple and its negative with all six distinct. [Cichacz–Suchan DMTCS 2024 Problem 4.1](https://doi.org/10.46298/dmtcs.12361). Odd order and even cyclic cases are prior known; allow zero sixes in the natural f<3 extension.

**Mixed-order theorem (new):** write G=P x H with P abelian 2-group of rank r>=2 and nontrivial odd H. Exactly two negative families:
* P=C_(2^d) x C2, d>=2, q=0.
* P=C2^r, r odd>=3, H=C3.
All other mixed groups with rank>=2 admit Skolem partitions. [Full proof](im-results/mixed-rank-ge2-classification-agent34.md), [78 exact witnesses](sims/skolem_mixed34_cert.json), [suffix covers](sims/skolem_suffix34.json), [independent verifier](sims/check_skolem_mixed34.py). Proof combines index-four 2-primary reductions, a new odd-factor doubling complement, linked six-block cores, and perfect Langford suffix reductions with finite base/tile constructions. Both impossible families proved analytically. No full-original count.

**Pure 2-groups:** [A34 proof](im-results/two-primary-classification-agent34.md) `1bbf6a247b3b23f0091040e00b1fa7cefe64b0f0`: rank-two with one non-elementary factor iff s=sum(d_i−1) odd; rank-two with two non-elementary factors always; r>=3,s=1 no; r>=3,s>=2 yes except r,s odd, exponent 4. Includes elementary/cyclic cases. Quotient image sum of inverse pairs provides necessary obstructions, good-six index-four and even-rank lifts supply sufficiency. [Lean](sims/SkolemPure34.lean) `68f0ab0413e86d1104bc5c9e0f69715f91131a03` PASS 18 exact certificates, [data](sims/skolem_pure_cert.json) `caada474a1a71e6ace2e96280206015275ddc7b2`.

**Remaining frontier:** exactly one involution, i.e. cyclic 2-primary times noncyclic odd part. The complete-mapping lifts used here fail for unique-involution kernels, so this is not covered by the rank>=2 theorem. Distinct from 3-ZSPP and arbitrary zero-sum partition conjectures because every six is inverse-stable. [Partial catalog](../../results/partial-results.md#entry-noninvolution-skolem-agent34). No count increment.
