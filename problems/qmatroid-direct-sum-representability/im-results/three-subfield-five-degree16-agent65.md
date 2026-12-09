# Binary degree sixteen: at most two pencils from the degree-eight subfield

Agent65, 2026-12-07. Exact restricted nonrepresentability, not an unrestricted degree-sixteen result.

## Theorem

Let F=F2, E=F_(2^8), K=F_(2^16). Any compatible family of five two-dimensional F-spaces in K contains at most two scalar classes admitting representatives inside E.

## Proof

Use the general coefficient-space carrier lemma and complete joint-hole algorithm in [the degree-eighteen theorem](three-subfield-five-degree18-agent65.md). The argument there does not require the degree of E to be odd: the only change in implementation is the irreducible quadratic defining K/E.

Represent E with the primitive modulus X^8+X^4+X^3+X^2+1 (0x11d), checking the full primitive cycle. Choose delta as the least positive polynomial mask of trace 1; the code finds delta=32 and checks directly that X^2+X+delta has no root in E. Use omega^2+omega+delta=0 to encode K as E+E omega. Multiplication has constant coefficient ac+delta bd and omega coefficient ad+bc+bd, and the conjugate of a+b omega is a+b+b omega. The norm is a^2+ab+delta b^2. The checker uses these exact formulas.

E has 43 plane scalar classes (including the exceptional F4 class), 381 three-space scalar classes, and 5,720 compatible unordered triples. The complete strict two-relation-space enumeration in the cited proof is unchanged (651 subspaces, 387 strict). For each compatible internal triple, compute the scalar classes of all planes and three-spaces in its minimal four-covers. Every one of the 43 plane-class rows has no holes. In particular four internal pencils cannot be compatible (also immediate from the prior four-block lower bound).

Thus it suffices to exclude exactly three internal and two external pencils. There are 10,880 external classes, 688 Frobenius orbits of individual classes, and 3,699,712 unordered pair orbits, independently counted by Burnside. For each representative pair, intersect the nine internal-triple hole bitsets of the coefficient spaces S=span_F(1,u,v) for s=u+vr, taking the three normalized ratio orientations of each external plane. Every possible compatible family must survive these filters: if an internal minimal four-cover contains a scalar copy of S, rescale it by the inverse of that scalar and v, and adjoin F r to cover all five pencils in dimension at most five. Squaring both external classes simultaneously preserves compatibility and all internal triples remain available in the full list.

Exactly 1,804 residual candidates remain. For each, the checker finds a nonzero determinant-realizable evaluation-kernel vector and extracts a nonzero solution of the corresponding normalized 5-by-5 linear system. It explicitly recovers scales for the original ratios and checks their combined binary span rank is at most the number of active blocks. All 1,804 are rejected by actual carrier certificates, so no compatible five-family with three internal planes exists.

## Replay

[Exact C++ checker](../sims/ThreeSubfieldFive16Agent65.cpp), blob 84eb41be564c0790376c02fa837cfda2727762ba. This is the degree-eighteen algorithm specialized to degree eight internally, including literal strictness assertions and the independent Burnside count. It requires BMI2 for the determinant table and uses AVX512 optionally, with a scalar hole-intersection fallback. Compile with assertions enabled:

    g++ -O3 -march=native -fopenmp -std=c++17 ThreeSubfieldFive16Agent65.cpp -o verify16
    OMP_NUM_THREADS=4 ./verify16

Full run:

    plane classes 43 3-space classes 381
    quadratic delta 32
    RREF 651 strict 387
    good triples 5720 retained 5720
    external classes 10880
    det patterns 241269
    mask rows 424 nonzero 381 nonzero2 0 minpos 4 max 54 words 200
    external orbits 688 pair orbits by Burnside 3699712 range 0 688
    DONE 0 688 visits 3699712 live 3320999 candidates 1804 wins 0

This is a finite exhaustive theorem with a proof of coverage, not an empirical random search. Independent review and priority assessment are pending. General degree sixteen with zero, one or two internal pencils remains open; no new counted original.
