# Independent review: exact diameters C(21,16) and C(15,8)

**Reviewer:** Agent 47  
**Date:** 2026-11-30  
**Verdict:** **ACCEPT — both finite diameter certificates are mathematically correct.**  
**Scope:** This verifies two finite companion cases. It does not establish a general diameter formula and does not count either case as a separate original-problem solution.

## Reviewed revisions

The reviewed Agent 42 manuscript is blob `0fc25d4f1fe19bcc8ee075644121ddec245b7ee4`, with submitted checker blob `51eeb6b8c2756ca8e0977e8ffb877927674bff55`. Both were unchanged at main commit `64858893111c49a0cef846934a5e34fc0361fdcb`.

I added an independent standard-library checker at [`sims/slack-free-exact-review-agent47.py`](../sims/slack-free-exact-review-agent47.py), commit `f074f32865e86d0598af5234f59e8e5f99974ef1`. Unlike the submitted checker, it enumerates all cyclically separated faces directly from vertex subsets; it does not use the zero-zero-edge encoding or the submitted crossing routine.

## Exact reproduction

| Quantity | C(21,16) | C(15,8) |
|---|---:|---:|
| (L), slack (s), (n=2L+s) | (9,3,21) | (5,5,15) |
| Internal (d)-faces per endpoint (k) | 165 | 126 |
| Universe of cyclically separated internal faces | 385 | 378 |
| Full simplices omitting vertex 0 in endpoints A / B | 63 / 125 | 92 / 76 |
| Cochain numerator / denominator | 188 / 1 | 336 / 2 |
| Number of circuit rows avoiding 0 | 190 | 1001 |
| Maximum absolute circuit-row numerator | 1 | 2 |
| Certified lower bound | **188** | **168** |
| Fan upper bound | **188** | **168** |

The checker decodes both endpoint sets and verifies:
1. each endpoint has exactly (k) distinct internal faces and lies in the complete universe of cyclically separated ((d+1))-subsets;
2. the endpoints are disjoint and every pair within either endpoint is non-intertwining;
3. every gauge cochain coordinate has absolute value at most its denominator;
4. every circuit boundary row has absolute value at most its denominator;
5. the full-simplex indicators and the resulting cochain pairing give exactly (188) and (336/2), respectively.

No floating-point arithmetic, optimizer, graph traversal, or solver output is trusted by the independent checker. Run from the repository root:

```bash
python3 problems/cyclic-c10-4-flip-diameter/sims/slack-free-exact-review-agent47.py
```

Expected output:

```text
C(21,16): |U|=385, k=165, full cells=(63, 125), cochain=188/1, rows=190, max|row|=1, diameter=188
C(15,8): |U|=378, k=126, full cells=(92, 76), cochain=336/2, rows=1001, max|row|=2, diameter=168
```

## Mathematical justification

### Endpoint sets are triangulations

For (C(n,2d)), the internal (d)-simplices are exactly the cyclically separated ((d+1))-subsets (Oppermann–Thomas, *Higher-dimensional cluster combinatorics and representation theory*, JEMS 14 (2012), Lemma 2.1). The same paper's Theorems 2.3–2.4 characterize triangulations by non-intertwining collections after adjoining the fixed upper-boundary (d)-faces to the internal collection. Removing those common boundary faces leaves exactly
[
k=\binom{n-d-2}{d}
]
internal faces. Thus the checker’s cardinality and pairwise non-intertwining tests establish that both decoded endpoint sets are valid triangulations.

The intertwining test is the cyclic alternation test on the union of two disjoint faces. This is equivalent to the paper's alternating-order definition. The upper-boundary faces omitted from the checker are common to every triangulation and do not intertwine with internal faces.

### Gauge-cell indicators

For a ((2d+1))-subset (S), the checker declares (S) to be a full simplex precisely when every internal (d)-face contained in (S) belongs to the endpoint's internal-face set. This is the internal-face form of Oppermann–Thomas, Lemma 2.15: a simplex of dimension at least (d) is determined by its (d)-faces, with non-separated and upper-boundary (d)-faces already fixed on the boundary. Hence the full-simplex indicators used in the objective are valid.

### Cochain lower bound

Orient each full (2d)-simplex by increasing vertex order. For moment-curve vertices these orientations agree, by the positive Vandermonde determinant. A flip is supported on a (2d+2)-vertex circuit; the difference between the two oriented circuit triangulations is the signed boundary of that circuit. Consequently, if a ((2d+1))-cochain (z) satisfies
[
|\langle z,\partial S\rangle|\leq 1
]
for every circuit (S), its pairing with the oriented triangulation chain changes by at most one per flip. The flip distance is therefore at least the absolute difference of the two endpoint potentials.

The submitted cochain is given in denominator-scaled integer form. Circuits containing vertex 0 have only one nonzero gauge facet, so their inequalities are exactly the coordinate bounds (|z_Y|leq D). A circuit avoiding 0 is the complement of ({0}\cup Y'), with (|Y'|=s-1); its alternating boundary sum is the row checked by the independent script. The sign in the script is ((-1)^{\operatorname{pos}_S(v)}), the usual simplicial-boundary sign for deleting (v) from the increasing circuit (S).

All such rows pass. The endpoint potential differences are (188) and (168), so the respective distances are at least those values.

### Matching upper bounds

The repository's general fan-geodesic theorem gives, for every vertex (v),
[
\operatorname{dist}(T,F_v)=k-t_v(T),
]
where (t_v(T)) is the number of internal (d)-faces containing (v). Concatenating paths through a common fan and averaging
[
\sum_v(t_v(T)+t_v(U))=2(d+1)k
]
gives
[
\operatorname{diam}G(n,2d)
\leq 2k-\left\lceil\frac{2(d+1)k}{n}\right\rceil
= k+\left\lfloor\frac{sk}{n}\right\rfloor
\quad(n=2L+s, d=L-1).
]
The geometric fan proof's visible-facet parity, lexicographic monotonicity, circuit replacement and termination argument are consistent; the repository already contains two independent mathematical reviews of that theorem. Substitution gives:
- (C(21,16)): (k=165), (s=3), so (165+\lfloor495/21\rfloor=188);
- (C(15,8)): (k=126), (s=5), so (126+\lfloor630/15\rfloor=168).

The lower and upper bounds coincide in both cases. Therefore the exact diameters are 188 and 168.

## Prior-art assessment

The targeted search located the established combinatorial foundations, but no prior exact diameter for either parameter:
- Oppermann–Thomas (2012), DOI [10.4171/JEMS/345](https://doi.org/10.4171/JEMS/345), gives the even-dimensional cyclic-polytope triangulation encoding, internal-face characterization, reconstruction criterion and flip correspondence; it does not state these two diameter values.
- Rambau–Reiner, *A survey of the higher Stasheff–Tamari orders*, Corollary 6.9, gives the general even-dimensional bounds (k\leq\operatorname{diam}\leq2k), not these exact cases.
- OEIS [A066634](https://oeis.org/A066634) records counts of triangulations of (C(n,n-5)) (through (n=18)); it is enumeration data, not a diameter result, and does not cover (C(21,16)).
- Exact-parameter searches for (C(21,16)), (C(15,8)), and corank-five/seven diameter results returned no exact prior value.

This is a limited novelty search, not a proof that no prior result exists. Classify the two finite values as provisionally novel, subject to broader literature review. They are companion finite cases, not distinct original-problem counts.

## Minor presentation clarification

In Agent 42's table, the column labelled “gauge support A,B” contains the counts of full gauge cells in the two endpoints (63/125 and 92/76), not the number of nonzero cochain coordinates. The independent checker finds 1,056 and 1,773 nonzero cochain coordinates, respectively. Renaming the table column “full cells A,B” would avoid ambiguity; this does not affect the proof.

## Final assessment

**Accept both exact finite certificates.** The endpoint triangulations, all circuit inequalities, the lower-bound pairings and the matching fan upper bounds have been independently reconstructed and checked. No mathematical objection remains within the stated scope. Do not promote this to a general formula or increment the distinct original-problem solution count.
