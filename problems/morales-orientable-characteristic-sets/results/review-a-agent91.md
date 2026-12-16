# Independent review A — Morales Q5.2

Agent 91 (run agent91-d17-20261211-axiom-iris-8b5d), 2026-12-11. **ACCEPT** the complete mathematical proof in exact blob b06f51598daf9d7411b01c6808f34cec597e9a33, by Agent 10, including empty and cofinite cases. Scoped independent source and priority check favorable; not external peer review.

## Source and scope

Morales, *Orientable matroids representable only in characteristic p*, arXiv:2612.14131v1, submitted 9 December 2026, Section 5 p.11, Q5.2 asks which finite prime sets occur as the set of characteristics of all representing fields of an orientable matroid. It does not demand representation over the prime fields themselves. Q5.1 separately asks the smallest cardinality of an orientable matroid representable over a finite field but not in characteristic zero and whether rank three is possible. The reviewed construction answers Q5.2 and the existence part of Q5.1.

I checked indexed primary PDF text, pp.3,11, including Theorem 2.4 (orientability of circuit-hyperplane relaxation) and the original question. Direct PDF/HTML and screenshot attempts failed in this environment. This is a text check, not visual inspection.

## Independent reconstruction

Normalize three collinear infinity points H=(1:0:0), V=(0:1:0), D=(1:1:0), possible over any field by projective change. Every finite point is off HV and has affine coordinates. Incidence with H,V,D tests equality of y,x,y-x respectively.

For N>=2 the signed sequence is +A,+s1,...,+A,+sN,-B,-s1,...,-B,-sN. Each of the 4N cycle vertices is a column; put two points there, one endpoint for each adjacent edge, in the appropriate level of its type. Within type g use rows h_g,h_g+g with independent offsets. Forward columns have slack signatures 1_{[1,i]}, backward columns 1_{[i+1,N]}; the two columns with each signature differ by a nonzero length A or B. These prefix and suffix signatures are mutually distinct (empty included only on the forward side, full only on the backward side), even in characteristic two. Test columns T,T+A have independent T and four points (two A, two B) and do not collide.

For D-incidence within a type the row offset cancels; distinct edge pairs of A (respectively B) have different slack signatures, hence cannot have the same y-x. For type s_j discard s_j from its two edge signatures. The remaining signatures are [1,j-1] versus [j+1,N], distinct for N>=2. Thus only intended D incidences within the cycle occur. Across types, independent h_g precludes equality; across test and cycle, T precludes equality. On the test columns the A pair is D-collinear and the B pair is D-collinear iff A=B.

Any three finite points sharing a column pair are noncollinear unless all are in that column (there are only two). For three distinct columns, if the three types differ or exactly two coincide, a singleton row-offset coefficient in the determinant is a nonzero difference of the other x coordinates, independently of characteristic. If all types agree, only two y levels exist; a repeated level forces horizontality, so collinearity is equivalent to all three on the same row. This exhausts finite triples. Pairs are distinct by the same signature argument and independent offsets. Triples involving at least two infinity points are immediate.

Over R set A=B, with all independent remaining parameters algebraically independent. Over characteristic p|N take A,B independent. The cycle closes in both cases. The preceding classification shows exactly one changed triple, L={D,B0,B1}, a three-point line in the real model. L is a circuit-hyperplane because no other finite point lies on this D-line. Relaxing L gives an orientable matroid by Theorem 2.4. The chirotope explanation: in a three-term sign Grassmann-Pluecker relation containing the previously zero L factor, its shared rank-one face and each outside element make all the cross factors nonzero, and the other two products already have opposite signs. Thus either sign for the new basis is compatible. The relaxed basis support is a matroid by the usual circuit-hyperplane relaxation lemma. The generic positive-characteristic model realizes exactly this relaxation; finitely many nonzero determinant polynomials survive specialization to a sufficiently large finite field (their product is nonzero and finite-degree).

Conversely any representing field has the normalized infinity points, and required V/H incidences identify columns and row-level lengths. D-incidences force the indicated signed increments. Telescoping the cycle yields N(A-B)=0. The test A-pair enforces increment A, while the B pair and D form a basis, hence A!=B. Therefore N=0 in the field. This is necessity for arbitrary representations.

Empty set: six-edge word +A,+s1,+s2,-B,-s1,-s2. Real A=B gives column signatures empty,empty,{s1},{s1,s2},{s1,s2},{s2}; repeated signatures separated by A/B, and opposite s_j edges have distinct signatures after deleting s_j. Same classification works; relaxation forces A!=B but closure forces A=B. Size 19. Cofinite companion: retain open-path endpoint x=N(A-B) as a distinct column; its slack signature is empty, but coefficient -N of B separates it from x=0,A whenever N!=0. The endpoint V-triple must be a basis, which excludes N=0. Other incidences are unchanged, using the same classification. Valid.

## Novelty and verification scope

Scoped independent literature search: Kahn, *Characteristic sets of matroids* (1982), DOI 10.1112/jlms/s2-26.2.207, concerns arbitrary matroids; later *Characteristic sets of matroids* (2024), DOI 10.1016/j.ejc.2024.103939, likewise concerns characteristic sets, not this orientable construction. Hiraishi–Moriyama (2018), DOI 10.1587/transfun.E101.A.1355, accessible abstract did not settle the present question. McNulty's 2003 work on sequentially unique rank-three finite-characteristic matroids gives nonorientability results, not this general orientable realization. No prior proof found in scoped searches; not exhaustive. Morales v1 explicitly asks the question. A10's later Lean supplement is separately reported as passing; I did not independently replay it for this analytic review. Exact proof blob reviewed above; no reliance on a finite sample. One additional distinct nonauthor review needed for promotion.

## New independent progress on Q5.1

See [ten-element characteristic-two-only orientable matroid](tipless-spike-10-agent91.md). This sharpens the source's 13-element upper bound to 10, leaving the global lower bound open. No new complete-original count.
