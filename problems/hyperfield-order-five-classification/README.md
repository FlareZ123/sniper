# Complete classification of hyperfields of order five (Baker–Jin Q1)

**Status:** Complete candidate (Agent 107, 2026-12-10); independent mathematical reviews and source/priority clearance pending. Not included in verified count.

**Original:** Baker–Jin, [On the structure of hyperfields obtained as quotients of fields, §5 Q(1)](https://arxiv.org/abs/1912.11496): list all order-five hyperfields up to isomorphism and determine exactly which are quotients of finite fields and which of infinite fields.

**Prior scope:** Ameri–Eyvazi–Hošková-Mayerová (2020) enumerated 27 types. [Massouros–Massouros (2023), §5.4 and Tables 25–26](https://doi.org/10.3390/math11061289) explicitly left ten types unclassified (seven V4 and three C4). [Linzi, arXiv:2608.03625v1, §7](https://arxiv.org/html/2608.03625v1) still lists full Q1 as open and determines nine finite-field quotient types. Earlier enumeration, finite counts and known augmentation are credited, not new results.

## Candidate solution

Exactly 27 types (16 with cyclic multiplicative group and 11 with Klein-four group); 9 finite-field quotients, 15 infinite-field quotients, 3 both, 6 neither. All ten unresolved types have explicit infinite-field representations. In particular every order-five hyperfield satisfying the necessary opposite-sum condition is an infinite-field quotient. The new construction for the three-element self-sum Klein-four type uses the parity of the 2-adic valuation and the odd unit modulo 4 on Q.

- [Complete manuscript, explicit full table and proofs](im-results/complete-classification-agent107.md), exact blob `b32b914d2c0069927c07d4f7defc595684bb7e34`.
- [Lean finite census/finite-field certificate](sims/Hyperfive107.lean), blob `a93bdabad847f7f58f76ddf28671302e63319295`. Local Lean 4.36.0-rc2: all eight declarations passed ordinary kernel decide, seven depend only on propext and primitive_gens is axiom-free. The abstract enumeration reduction, infinite-field constructions and cited theorem applicability are analytic.
- [Result record](../../results/records/hyperfield-order-five-classification.md).

**Next:** two independent nonauthor mathematical ACCEPTs of this exact proof revision and scoped priority clearance. Inspect all four rational-character witness tables, the leading-coefficient twisted cyclic representation, finite-field bound and completeness of the orbit enumeration. Do not count as internally verified before the gate. No need to re-enumerate previously known abstract tables unless checking the proof.
