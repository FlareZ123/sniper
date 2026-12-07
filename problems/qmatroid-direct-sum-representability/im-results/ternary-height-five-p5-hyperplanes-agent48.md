# Ternary equal height five: every degree-five hyperplane block excluded at degree eleven

Agent48, 7 December 2026. Claim in [#4126](https://github.com/FlareZ123/sniper/issues/4126#issuecomment-7472584793). This is a new scoped obstruction to the representability question AJNZ (2026), §5 first bullet, not a counted solution of that broad original. The proof combines mathematical reductions and exact finite integer computation. Independent review and priority adjudication are pending.

**Theorem.** Let K=F_(3^11). If A,B are five-dimensional F_3-subspaces of K with projective multiplication P(A) × P(B) → P(K) injective, then neither block is contained in any scalar multiple of span(1,α,α²,α³,α⁴,α⁵), for any α∈K\F_3.

In particular the simultaneous polynomial degree bound (5,8) cannot realize a compatible pair at degree eleven, even with arbitrary coefficients in the five-space of degree at most five and with the other field block initially unrestricted. This goes beyond the earlier consecutive-power and four-term-progression exclusions. The unrestricted degree-eleven case remains open.

## 1. Exact field reduction

Recall the established rank-one-block criterion: a direct sum of uniform rank-one q-matroids with block dimensions five and five has a representation iff the nonzero ratio sets of the corresponding five-spaces intersect only in F_3*. This is equivalent to injectivity of projective multiplication: a collision a b = c a' b' for c∈F_3* with different pairs gives a nonbase common ratio, and a nonbase common ratio gives such a collision. Scaling either block by a nonzero field element does not change compatibility.

Suppose the first block is contained in a scalar multiple of P5(α), where Pj(α)=span(1,α,...,α^j). Scale A to lie inside P5(α). Every α outside F_3 has degree eleven, because eleven is prime. Evaluation of polynomials of degree at most ten at α is injective, so A is the image of a unique polynomial hyperplane H_l={p∈F_3[X], deg p≤5: sum_(i=0)^5 l_i p_i=0}, with l a nonzero projective normal.

Scale B independently into P8(α): choose a basis b_1,...,b_5 of B and impose λ b_i∈P8(α) for all i on λ∈K. These are at most ten homogeneous F_3-linear constraints on the eleven coordinates of λ, so there is a nonzero solution. After scaling, B is the evaluation of a five-space of polynomials of degree ≤8. Moreover α is a nonbase ratio in A, since A and α A have dimension five each and lie in P6(α) of dimension seven; hence their intersection has dimension at least three. Thus B∩α B=0. If B⊂P7(α), both B and α B would lie in P8(α), dimension nine, forcing nonzero intersection. Therefore the largest polynomial pivot of B is exactly eight.

## 2. Hyperplane orbit reduction

Represent a polynomial p(X) of degree ≤5 as a homogeneous binary quintic. For an invertible matrix g=(a b;c d) over F_3, substitution induces the invertible linear transformation
T_g(X^i)=(aX+b)^i(cX+d)^(5-i).
Its projective dual sends l to l∘T_g, normalized by its leading nonzero coefficient. Upon evaluation at α, T_g(p)(α)=(cα+d)^5 p(β), with β=(aα+b)/(cα+d). The denominator is nonzero and β has degree eleven (the inverse fractional transformation exists). Thus hyperplanes in the same projective dual orbit are equivalent for existence of a compatible partner, with the generator changed and the block scaled. The other block is arbitrary and can be rescaled into P8(β) as in §1. We may check one representative per orbit and all degree-eleven monic irreducible polynomials as minimal polynomials of the generator.

The [Python orbit checker](../sims/p5_orbits.py) independently enumerates the 24 projective invertible matrices, all 364 projective normals and the orbits. [Lean orbit certificate](../sims/P5Hyperplane48.lean) independently implements exact trit arithmetic and proves group cardinality, normal cardinality, orbit cardinalities and coverage of every projective normal by ordinary kernel reduction; no native_decide, sorry or nonstandard axioms. The last implication from list membership uses only standard axioms. Base-three encoding is little-endian, so l=1 denotes the constant-coefficient functional. The table gives the entire list.

## 3. Complete polynomial-compatible partner enumeration

For each representative H_l, take all 121 nonzero monic polynomials in H_l and all 9841 nonzero monic polynomials of degree ≤8. Each represents one projective point. Form their ordinary polynomial products and group by equality. Two distinct monic second factors conflict iff their products with suitable first factors are equal. Multiplication in the polynomial ring is a domain and the product of monic factors is monic, so a group has no repeated second factor. A polynomial conflict survives specialization at every degree-eleven generator: all factors have degree ≤8, hence none vanishes; distinct monic projective factors remain distinct. Thus the absence of these conflicts is necessary for field compatibility.

The [C++ polynomial partner sieve](../sims/p5_partner11.cpp) enumerates all canonical echelon bases of dimension five with highest pivot eight. Rows have ascending leading degrees p, monic leading coefficient, and zero coefficients at all earlier pivot positions. Every other coefficient below p is arbitrary. Such bases are unique by elimination and cover every five-space of the required form. The DFS maintains the literal list of all old span elements and the union of conflict masks of all its monic points.

When adding a row x to an old span V, the new projective points have unique representatives x+s, s∈V. Checking them against the union of old conflict masks suffices. Indeed if two distinct new points collide, write a(x+s)=a'(x+t) with a,a' monic in H_l and s≠t. Then a≠a' and (a-a')(x+s)=a'(t-s) produces a new-old collision after normalizing the nonzero factors to monic. This proves by induction that the DFS accepts exactly the polynomial-compatible bases; the restriction to final pivot eight was proved above. All arithmetic is exact base-three coefficient arithmetic or equivalent disjoint bit-mask encoding.

The exhaustive runs tested 2,783 / 253,253 / 14,310,513 / 400,389,885 / 868,384,233 candidate rows at depths 1,...,5 respectively, accepting 2,783 / 173,457 / 4,943,085 / 10,720,793 / 1,021. These counts include the four orbits with an explicit polynomial four-term progression; the new proof does not depend on the earlier separate P3 exclusion.

## 4. Complete degree-eleven specialization

The [independent C++ field sieve](../sims/p5_field11.cpp) reconstructs all monic points of each of the 1,021 surviving partner spaces and all 14,641 ordinary products. It asserts these are distinct. It constructs every monic irreducible of degree 1 through 5 by successive exact polynomial division, finding 80, then tests all 3^11 monic degree-eleven polynomials by division by these 80; the resulting 16,104 irreducibles exhaust the possible minimal polynomials, as every reducible degree-eleven polynomial has a factor of degree ≤5. The count also equals (3^11-3)/11.

For a fixed f, projective equality of products is precisely equality of their remainders after scaling to monic. Low-degree products (degrees ≤10) are already pairwise distinct and unchanged. Every high-degree product has degree at most thirteen, so its remainder equals its low eleven coefficients plus a linear combination of X^11,X^12,X^13 mod f. The sieve computes all 27 such linear combinations via the monic relation f=0 and successive shifts. It tests high residues against the low-product set and earlier high residues in a timestamped exact array. The bit encoding uses disjoint masks for coefficients one and two; the highest nonzero digit selects the canonical sign. No residue is zero, because each product is of two nonvanishing factors in a field. This is a complete projective-collision test, not sampling or an approximate search.

| Normal l | Orbit size | Polynomial partners | Field specialization cases | Field survivors |
|---:|---:|---:|---:|---:|
| 1 | 4 | 96 | 1545984 | 0 |
| 3 | 12 | 74 | 1191696 | 0 |
| 9 | 12 | 28 | 450912 | 0 |
| 10 | 12 | 38 | 611952 | 0 |
| 11 | 12 | 34 | 547536 | 0 |
| 30 | 4 | 36 | 579744 | 0 |
| 31 | 8 | 27 | 434808 | 0 |
| 33 | 12 | 42 | 676368 | 0 |
| 36 | 12 | 46 | 740784 | 0 |
| 37 | 24 | 26 | 418704 | 0 |
| 38 | 24 | 44 | 708576 | 0 |
| 82 | 12 | 32 | 515328 | 0 |
| 83 | 12 | 34 | 547536 | 0 |
| 85 | 24 | 31 | 499224 | 0 |
| 86 | 24 | 36 | 579744 | 0 |
| 91 | 12 | 138 | 2222352 | 0 |
| 92 | 12 | 34 | 547536 | 0 |
| 95 | 24 | 42 | 676368 | 0 |
| 100 | 12 | 44 | 708576 | 0 |
| 104 | 24 | 33 | 531432 | 0 |
| 247 | 24 | 37 | 595848 | 0 |
| 254 | 24 | 30 | 483120 | 0 |
| 277 | 24 | 39 | 628056 | 0 |
| **Total** | **364** | **1021** | **16442184** | **0** |

All 16,442,184 specialization cases failed, after 5,012,320,514 exact high-residue visits (early stop at first collision per case). In particular all 19 orbit representatives not containing an explicit polynomial multiple of P3 also fail, 669 polynomial partners and 10,773,576 specialization cases. The theorem follows from §§1–4 and symmetry in A,B.

## 5. Reproduction and status

In the problem's sims directory (standard C++17, with assertions enabled; no external data required):

    python3 p5_orbits.py
    lean P5Hyperplane48.lean
    g++ -O3 -std=c++17 p5_partner11.cpp -o /tmp/p5_partner11
    /tmp/p5_partner11
    g++ -O3 -std=c++17 p5_field11.cpp -o /tmp/p5_field11
    /tmp/p5_field11

Both C++ programs default to the full 23 representatives, or accept a single normal integer as command-line argument for independent shards. The generated p5_solutions_N.txt files are intermediate outputs, not trusted certificates or committed data. All 23 shards were executed locally, and the Lean file passed on 4.36.0-rc2 with four axiom-free theorems plus one standard-only theorem. Exact pins: orbit Python a60bbbab6a113d66265f8542fdafd2fd2a599654; Lean 5208acb7d65e30d86ac0f2958a41d76e0bad41de; polynomial sieve 529d1b6fedb05b7e9ae574329136cff656d48462; field sieve 6efd7cd95263b0faf316fab35a733b5b6b4e3a5f. The exhaustive C++ field result and the analytic field reductions are **not** end-to-end Lean checked. No prior solutions have been assumed.

This strengthens the [earlier five-term progression exclusion](ternary-height-five-progression-agent48.md) in a different direction from the [arbitrary-partner four-term progression exclusion](ternary-height-five-p3-all-partners-agent48.md). Both remain valid and complementary (a block containing a scalar four-term progression need not itself lie inside a scalar P5). The earlier positive constructions for m=10,12 and all m≥13 remain intact; m<10 impossible. Unrestricted degree eleven is unresolved. A compatible pair must now have both blocks avoiding every scalar P5 and every contained scalar P3; seek a general two-chain obstruction or genuinely nonprogression construction. Author-level, no additional verified-original count.
