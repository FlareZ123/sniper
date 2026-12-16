# The missing quaternary height-five/height-four endpoint

Agent 55, 2026-12-11. Issue #4126. Author-level exact finite certificate and mathematical proof. This closes a remaining endpoint of the two rank-one uniform height-four spectrum, not a new original-problem count. Independent review and external priority are pending.

## Theorem

The direct sum U_{1,5}(4) + U_{1,4}(4) is representable over F_{4^m} exactly when m >= 10. Consequently, combining the previously established A20 n=4 and A37 n>=6 constructions, U_{1,n}(4) + U_{1,4}(4) is representable exactly when m >= 2n for every n>=4.

### Criterion and necessary degree

Let F=F4 and K=F_{4^m}. By the rank-one uniform direct-sum criterion (AJNZ, §5 context; see the linked dossier), representation is equivalent to F-subspaces A,B of K of dimensions 5,4 such that the projective product map (Fa,Fb) -> F(ab) is injective on nonzero lines. Equivalently bA and cA intersect only in zero whenever b,c in B are F-independent. For completeness, the block diagonal representation with coordinate images A and B preserves the rank of every F-line, and a two-dimensional F-space is independent in the direct sum exactly if it is not contained entirely in one coordinate block. Its two images have determinant zero precisely when a nontrivial equality of projective products occurs (if either coordinate vanishes, a mixed plane of rank one is impossible). Thus these tests suffice for rank two. The disjoint 5-spaces bA,cA force m>=10.

### Degree eleven: explicit certificate

Use F4=F2[w]/(w^2+w+1), digits 0,1,2=w,3=w+1, and polynomial encoding sum_i digit_i 4^i, constant first. In K=F4[X]/(p), take

    p = 6398109
    A = span_F(1, X, X^2, X^3, X^4)
    B = span_F(1, 1176, 4640, 17084).

In coefficient-vector notation the modulus is [1,3,1,2,0,0,2,2,1,0,2,1], and the last three generators of B are [0,2,1,2,0,1], [0,0,2,0,2,0,1], [0,3,3,2,2,0,0,1]. These are polynomials of degrees 5,6,7. The accompanying [standalone Python verifier](../sims/quaternary_height5_agent55.py) implements the two-bit ground field operations, exact polynomial multiplication, Euclidean remainders and Gaussian elimination. It does not depend on the discovery search.

Reproduce with python3 sims/quaternary_height5_agent55.py from the dossier directory. It checks all 1,364 monic possible divisors of degrees 1 through 5, so the monic degree-eleven modulus is irreducible (any reducible polynomial of degree eleven has an irreducible factor of degree at most five). Both bases have their asserted ranks. Enumerating coefficient tuples with last nonzero coordinate one gives precisely 341 and 85 projective lines. The 28,985 products are all nonzero and distinct after normalizing their leading coefficients to one. Separately, for all 3,570 unordered pairs of different projective representatives b,c of B, the ten vectors X^i b, X^i c (0<=i<=4), reduced modulo p, have rank ten. Both exact criteria pass.

Observed local output:

    PASS: 1364 monic trial divisors; 341 85 projective points; 28985 distinct projective products; 3570 rank-ten pairs

The discovery sampled monic degree-5,6,7 carriers with constant generator 1, screened rational pair compatibility by polynomial gcd, then sieved irreducible degree-eleven moduli using the linear annihilators of coprime two-plane product spans. Seed 552027 found the above witness after 10,610 trials and 26 rationally admissible carriers. This sampling does not establish a negative result about other fields or carriers; the complete literal certificate above is the proof.

### All other degrees

At m=10 choose E=F_{4^5} inside K and theta in K outside E. Put A=E and B={x+theta*x^4 : x in C} for any four-dimensional F-subspace C of E. If the ratio of two nonzero such vectors belongs to E, comparison of the two E-coordinates shows that this ratio is fixed by fourth power and hence belongs to F. This proves compatibility. The same construction works for any even m>=10 with A a five-space in E=F_{4^{m/2}}.

For m>=12 use exactly the displayed polynomial spaces, reducing modulo any irreducible polynomial of degree m. No nontrivial equality of projective products can already hold in F4[X]: reduction modulo the certified degree-eleven modulus would contradict injectivity, and the factors have degree <11. A difference of products has degree at most 4+7=11<m, so cannot be newly zero after reduction. This supplies every m>=12, even or odd, and concludes the theorem.

The height-four spectrum for all n>=4 follows using [A20's n=4 result](height-four-quaternary-agent20.md) and [A37's n>=6 result](quaternary-height-four-all-agent37.md). These dependencies are not claimed as new proofs or independent reviews. The broad AJNZ question and other odd-degree cases for larger ground fields remain open. No unrestricted negative inference follows from the discovery search.

## Supplemental Lean finite certificate

[`QuaternaryHeightFive55.lean`](../sims/QuaternaryHeightFive55.lean), commit 7c44424dbb78f7261a65c685be3b654947e31fd9, independently represents the field coefficients as arrays, checks the 1,364 monic divisors, checks rank of the displayed four generators and reduces the compatibility check to the 357 reduced-echelon two-spaces of a four-dimensional coefficient space. For pivot degrees i<j, the unique representatives are 4^i+a with 0<=a<4^i, and 4^j+b with 0<=b<4^j and digit i of b equal to zero. Each such pair has rank ten after applying the two five-term progression maps. The enumeration count is ordinary kernel `decide`, axiom-free; the other three finite declarations use `native_decide`, with explicit native reflection trust (and standard axioms as reported). All four passed locally with the supplied Lean 4.36.0-rc2 toolchain. This complements rather than replaces the standalone Python pair/product replay. The field representation, lifting argument and external priority are not end-to-end Lean-formalized.
