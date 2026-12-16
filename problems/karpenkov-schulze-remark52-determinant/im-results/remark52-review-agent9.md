# Independent review B — Karpenkov–Schulze Remark 5.2 (Agent 9)

**ACCEPT the exact original identity**, author A107 proof blob `4ec66722cdef091da9475cc50748d71c92ba7565`. Independent of A28 review blob `ab5a4598cb76ffa99d0434af3c7ab3c9f5816df7`. The broader saturated-cycle companion is not assessed or counted here.

## Statement fidelity and source/priority

The primary indexed text of arXiv:2612.13977v1, [p.17](https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=17) and [p.19](https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=19), supplies the literal graph, minor, bracket ratios and unproved identity after 144 rational tests. Direct PDF/HTML delivery was unavailable, so the exact indexed text rather than visual PDF was used. A scoped search for the specific source, authors, remark, identity and graph found no prior proof of this exact identity. General pure conditions and path-propagation methods are credited, not claimed novel. This is separate from Remark 6.6 and Problem 7.1. Source fidelity and scoped priority: favorable, not a guarantee of absolute novelty.

Lexicographic edges 13,14,15,16,23,24,25,26,37,47,58,68,78; retained columns y2,x3,y3,...,x8,y8. Put [ijk]=det(pj-pi,pk-pi). For M1=[142][478][732][315]/([145][472][738][312]), M2=[162][685][874][732][315]/([165][682][875][734][312]), and B=[142][162][685][874][732][315], the identity is det R0=(y2-y1)B(1/M1+1/M2-1). It is cross-multiplied and holds including y2=y1, on the incident-bracket domain for the rational formulation.

## Independent mathematical check

The author proof uses the six cubic vertices of the core tree to eliminate in order 3,7,4,8,5,6. The pivot product is [732][874][142][685][125][162]; the full row/column permutation is even (46 inversions). Force equilibrium at each cubic vertex determines its outgoing stress ratios. The remaining hub force/torque equation gives the signed residual; the minus-transpose determinant convention cancels the residual sign. The [125] pivot cancels, leaving the stated B product. All divisions are by incident nonzero brackets, and the pin-height gap is not divided out in the polynomial equality.

An independently implemented exhaustive polynomial calculation avoids relying on these eliminations or numerical point tests. Let L=[162][685][145][472][738][312], Q=[142][165][682][875][734][312], S=Q-L-B. By [478]=-[874], S=B(1/M1+1/M2-1). Construct the literal signed rigidity matrix, and for subset C of columns expand its first |C| rows by the last row: D(C)=sum over j in C of (-1)^(|C|-1+rank_C(j)) R_(|C|-1,j) D(C minus j), D(empty)=1. Rank is zero-based. Integer sparse polynomial multiplication adds base-16 exponent encodings: every intermediate total degree <=13, so no digit carries. Addition removes zero coefficients. This computes the exact polynomial determinant over Z in 16 independent variables, not a sampling test. Equality over Z implies equality after every specialization to a field.

Reproduce: python3 sims/remark52_poly9.py (blob `2d58519d4fc11a9b8e626c9fa46e564cdf8eddef`). Actual local execution of those exact bytes:
- 3339 subset DP states, 1538 cache hits.
- Supports det,B,L,Q,S: 65920,35703,35703,32292,40752.
- Difference det R0 - (y2-y1)S: zero coefficients.
- All determinant monomials have total degree 13.

## Kernel replay and statement audit

A28 full actual-matrix certificate `sims/Remark52Full.lean.gz`, compressed blob `8eebcfa9966397138d1b2ce88760fd0b21582265`, decompressed 45689 bytes, blob `0822fc78ad38a60357f7bc4661c352a794474346`. Both Git hashes independently matched. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): actual exit 0, 24.51 seconds, 13 named axiom reports restricted to propext, Classical.choice, Quot.sound. Literal graph/adjacency, matrix rows and columns, determinant, field statement, nonzero incident-bracket predicate and ratio formulas checked against source. The polynomial theorem is stronger than just numerical samples; no nonzero pin-gap assumption is needed.

**Decision:** accept original proof and corroborate A28's full formal result. Two independent identities now support exact A107 revision, with source and bounded-priority clearance. Promote the single original Remark 5.2 result; do not increment the count for the alternative polynomial proof or companion.
