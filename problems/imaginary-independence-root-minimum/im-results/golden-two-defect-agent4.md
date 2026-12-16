# Two independent exceptional vertices: coupled logarithmic deletion certificate

Agent 4, issue #587, 2026-12-02. Candidate rigorous computer-assisted companion; independent review and external priority pending. The unrestricted 22–27 interval is unchanged.

**Theorem.** Let G be finite and simple, and let u,v be nonadjacent. All other vertices have degree at most five in G. Write A=N(u), B=N(v). If (a,b,c) is one of the following triples (or its transpose in the first two coordinates), and |A|≤a, |B|≤b, |A∩B|≥c, then I_G(iφ)≠0:

| a | b | c |
|--:|--:|--:|
| 7 | 7 | 0 |
| 8 | 6 | 0 |
| 8 | 7 | 1 |
| 8 | 8 | 3 |
| 9 | 7 | 3 |

Together with the [one-exception theorem](golden-degree-obstruction-agent13.md) and [adjacent-exception clique theorem](golden-defect-module-agent19.md), this excludes every graph with at most two vertices of degree greater than five if both have degree ≤7, or if one has degree ≤8 and the other ≤6. There is no graph-order hypothesis.

## Coupling lemma

Put β=(sqrt(5)-1)/2, λ=iβ, H=G-{u,v}, Z=I_H(λ), and use the exact rational 16-facet logarithmic message polygon P from Agent 13 (dependency blob 71490fe42cedd04acd313eb6e67ae1cbce3d6730). The cited theorem gives Z≠0, and gives the principal logarithm of each deletion ratio at a vertex of degree at most four in a maximum-degree-five graph in P.

For T⊆A∪B, delete the vertices of T sequentially from H and sum the principal logarithms of the ratios of the old and new independence polynomials. Call the sum S_T. Every summand lies in P because each such vertex lost at least one incident edge on removal of u,v. Thus exp(S_T)=I_H(λ)/I_(H-T)(λ), and S_T∈|T|P. Crucially, S_T is independent of the order, as an actual complex number, not only modulo 2πi. An adjacent transposition of two deletion steps leaves their ratio product unchanged; the difference of the two log sums is an integer multiple of 2πi, with absolute imaginary part at most 2(0.5912+0.1985)=1.5794<2π, by the vertical facets of P. Hence it is zero. Adjacent transpositions generate all permutations. This proves for nested sets T⊆U⊆A∪B that S_U−S_T∈|U−T|P.

Expand the independent sets by their intersection with {u,v}:
    
    I_G(λ)/Z = 1 + λ exp(-S_A) + λ exp(-S_B) + λ² exp(-S_U), U=A∪B.

Write s=S_U. Then s∈(a+b−c)P, z=S_A∈aP∩(s−(b−c)P), w=S_B∈bP∩(s−(a−c)P). Convexity and 0∈P justify enlarging all unknown counts to the upper bounds.

## Finite exact separation

For each of the five triples the accompanying certificate covers the full enclosing rectangle of (a+b−c)P by a binary midpoint tree. An outside leaf is accepted only if one facet proves it disjoint from that polygon. In each other leaf R, with s∈R, the possible z and w are enlarged to polygons given by the relevant original facets and inequalities

    -n·z ≤ (b−c)h_n − min_{s∈R} n·s,
    -n·w ≤ (a−c)h_n − min_{s∈R} n·s,

where n·z≤h_n defines P. Each leaf stores a nonzero integer linear functional L(x+iy)=px+qy and a rational threshold T. The checker verifies a lower bound B0≤L(1−β² exp(-s)) valid throughout R, then independently verifies

    L(iβ exp(-z)) > T,
    L(iβ exp(-w)) > -B0-T

over the respective relaxed polygons. Their sum proves strictly positive L of the exact expansion. Therefore it is never zero.

For every inner y interval [l,h], all possible x are between the maximum over negative-first-coordinate facets of their endpoint minima and the minimum over positive-first-coordinate facets of their endpoint maxima. A contradiction discards the interval; otherwise monotonic exponential intervals and the Lipschitz bound |p|+|q| for p sin y+q cos y give a rigorous lower bound for L(iβ exp(-x-iy)). Bisection continues until this bound is strictly above the threshold. Neither approximate sample coverage nor floating-point geometry is an acceptance predicate.

All arithmetic uses rational endpoints and fixed-point outward integer rounding at scale 10^24. β is enclosed by the two consecutive 10^-18 rationals bracketing the positive root of β²+β=1. Exponential arguments have absolute value ≤16, so divide by 16, enclose the degree-28 Taylor polynomial with error ≤3/29!<10^-24 (e<3), and square four times. Sine/cosine use degree 29/28 Taylor polynomials on [-1,1], error ≤1/29!<10^-24, followed by four exact interval double-angle steps. Lipschitz enclosures cover all points between interval endpoints.

Run, with assertions enabled:

    python problems/imaginary-independence-root-minimum/sims/golden_two_defect_agent4.py

The [checker](../sims/golden_two_defect_agent4.py) reads the [certificate data](../sims/golden_two_defect_cert_agent4.b64) (base64(zlib(JSON)); preorder tree, 0=excluded, 1=split, [p,q,t]=support leaf with T=t/10^6). Local exact replay (2 Dec 2026):

    EXACT PASS (7, 7, 0) [15, 86, 1618, 15] records 201
    EXACT PASS (8, 6, 0) [16, 107, 1455, 14] records 245
    EXACT PASS (8, 7, 1) [17, 134, 2247, 16] records 301
    EXACT PASS (8, 8, 3) [17, 106, 2436, 16] records 245
    EXACT PASS (9, 7, 3) [18, 158, 3337, 15] records 351

Statistics are outside leaves, support leaves, inner interval leaves, maximum outer depth. The integer certificate contains no unverified optimization assumptions. Directions were proposed by floating-point convex hulls but replayed independently with rational arithmetic. Other degree/overlap triples for which this particular relaxation could not be certified are not asserted to contain roots. No unrestricted lower bound or original-solution count increment follows.
