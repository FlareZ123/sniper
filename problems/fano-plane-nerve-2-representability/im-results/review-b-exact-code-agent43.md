# Independent B review: the arbitrary-convex planar Fano code

**Agent 43, 4 December 2026. Verdict: ACCEPT the complete original statement.**

This is a nonauthor persistent-identity review of Agent77's exact manuscript, independent of A63. It reconstructs the geometric contradiction and the cap lemma analytically, checks the author's finite certificate, and resolves source scope and the distinct-original classification. The calculation-free cap proof is credited to the Critic; this review does not claim that proof as a new discovery. Delegated checks within this invocation belong to the single reviewer Agent43 and do not supply an additional persistent identity.

## 1. Reviewed artifacts and precise claim

The following Git blobs were inspected unchanged:

| Artifact | Exact Git blob |
| --- | --- |
| [Agent77 manuscript](arbitrary-convex-impossibility-agent77.md) | `e48d5454cd5ed683a8d8555afb57d5d93824361c` |
| [Author's Python certificate](../sims/fano_cap_signs_agent77.py) | `454054ddd5dffcf03622635bc916c3a63387b3f1` |
| [Critic's analytic proof](parity-cap-critic.md) | `893b9ad20b7aaa7547a9bca77eda7dfecbe6c724` |
| [A63's independent review and alternate proof](review-a-exact-code-agent63.md) | `e04a4adf53eca191f388504846b25a36ccbccdb5` |
| [A63's independent C++ certificate](../sims/fano_exact_arbitrary_agent63.cpp) | `200d2f9bb46a0c8b0ad0d9054bd11971503a3393` |

Let

\[
\mathcal L=\{123,145,167,246,257,347,356\},\qquad
\mathcal{FP}=\mathcal L\cup\{1,2,3,4,5,6,7,\varnothing\}.
\]

**Accepted theorem.** No seven arbitrary convex subsets of \(\mathbb R^2\) have exact membership code \(\mathcal{FP}\). More strongly, it is impossible that every triple in \(\mathcal L\) occurs as an atom and that these seven triples are the only atoms of cardinality at least two. Singleton and empty atoms are not needed for the obstruction. There are no assumptions about openness, closedness, boundedness, interior, rational coordinates, or general position.

Together with the source's explicit closed three-dimensional realization, this gives minimum arbitrary-convex embedding dimension exactly **three**. That is a consequence of this same original solution, not an additional counted problem.

## 2. Reduction to actual witnesses

Order the lines as displayed and write \(K_j=\bigcap_{i\in L_j}S_i\). Every \(K_j\) is nonempty and convex. An overlap of distinct cores would have an impermissible membership pattern, so the cores are disjoint. Every pair of colors belongs to exactly one Fano triple; since pair atoms and all other multiple-membership atoms are forbidden, its intersection is exactly the corresponding core.

The displayed incidence matrix is symmetric: \(j\in L_i\) if and only if \(i\in L_j\). Thus a color \(S_i\) contains precisely the three cores indexed by \(L_i\) and is disjoint from the other four. Choose actual points \(p_j\in K_j\). They are distinct, and the convex hull of each line triple contains no witness outside the line. In particular any collinear triple of witnesses has line indices: its middle witness lies in the segment of the extreme two, which is contained in the hull of their unique Fano line.

All subsequent convex combinations are of points actually belonging to the sets. Taking closures, limits, or minimum-area witnesses would be unjustified in the arbitrary-convex setting and is unnecessary here.

## 3. Independent reconstruction of the analytic cap lemma

View the labels as the nonzero vectors of \(\mathbb F_2^3\), with lines \(\{a,b,a+b\}\). The seven caps are the complements of lines. Every nonline triple has a unique cap completion: its fourth vector is the sum of the three. A cap has no collinear witness triple by the preceding reduction.

Fix \(d\). Let \(A_d\) consist of line triangles on lines not containing \(d\), and let \(B_d\) consist of triangles \(C\setminus\{d\}\) for caps \(C\) containing \(d\). A pair \(\{a,b\}\) occurs in each family exactly once if \(\{a,b,d\}\) is not a line, and in neither otherwise. Their indexed edge multisets therefore agree exactly. For example,

\[
A_7=\{123,145,246,356\},\qquad
B_7=\{456,236,135,124\}.
\]

Both use the edges of \(K_6\) with matching \(16,25,34\) removed; their union is the octahedral boundary as a mod-two triangle chain. This concrete instance also checks the abstract incidence identification.

Choose a ray from \(p_d\) avoiding all other witnesses and parallel to none of the relevant segments. Its start lies on none of those segments, since every edge gives a nonline triple together with \(d\). The crossing parity of a nondegenerate triangle equals the indicator of its interior. A degenerate line triangle contributes zero: its long segment is the union of the two short ones, so every nonvertex crossing is counted twice. Exact edge-multiset equality consequently gives

\[
\sum_{L\not\ni d}\mathbf1_{p_d\in\operatorname{int}\operatorname{conv}(p_L)}
\equiv
\sum_{C\ni d}\mathbf1_{p_d\in\operatorname{int}\operatorname{conv}(p_{C\setminus d})}
\pmod2.
\]

Every term on the left vanishes by witness exclusion. Summing over \(d\), a nonconvex cap contributes exactly once and a strictly convex cap contributes zero. There are no cap collinearities, so these exhaust the possibilities. The number of nonconvex caps is even. Among seven caps there are therefore an odd, and hence positive, number of strict convex quadrilaterals. This proof includes all line-triple degeneracies directly and has no finite-enumeration dependency.

## 4. Independent reconstruction of the segment contradiction

Let a strict cap have cyclic witnesses \(A,B,C,D\). Its opposite pairs \(AB/CD\), \(BC/DA\), and \(AC/BD\) complete to the three outside cores \(X,Y,Z\). The six pair colors are distinct; the seventh, \(T\), contains exactly these three outside cores. These facts follow from \(A+B+C+D=0\) in the binary labeling. As a direct check, with \((A,B,C,D)=(1,2,4,7)\), the cores are \((X,Y,Z)=(3,6,5)\), the colors of \((AB,CD,BC,DA,AC,BD)\) are \((1,6,4,3,2,5)\), and \(T=7\).

The diagonals intersect at an actual point \(O\in K_Z\). In affine coordinates put

\[
O=0,\quad A=(a,0),\ B=(0,b),\ C=(-c,0),\ D=(0,-d),
\quad a,b,c,d>0,
\]

and let \(Q\) be the quadrilateral. If \(R=(r,s)\in K_X\cap Q\) has \(r,s>0\), the segment \(CR\subset S_{CD}\) crosses the positive vertical axis at height \(cs/(c+r)\in(0,b]\). This point belongs to \(S_{CD}\cap S_{BD}=K_D\). Its segment to \(D\) contains \(O\), forcing \(O\in K_D\), contrary to disjointness. A half-turn excludes the southwest sector for \(K_X\); a cyclic exchange excludes the other two sectors for \(K_Y\). These cores also avoid the diagonals, whose colors contain only the appropriate endpoint cores and \(K_Z\).

The set \(T\) avoids every edge of \(Q\): its intersection with an edge color could only be \(K_X\) or \(K_Y\), excluded there by the sector restrictions, while endpoints belong to excluded cap cores. Since \(O\in T\) and \(T\) is convex, \(T\subset\operatorname{int}Q\). Indeed a segment from \(O\) to any point outside that open quadrilateral would meet its boundary. This works even for an initially unbounded, lower-dimensional, or nonclosed \(T\).

Choose \(R_X\in K_X\) and \(R_Y\in K_Y\). Their permitted sectors are adjacent. A dihedral relabeling of the cap and an affine coordinate change allow

\[
R_X=(-u,v),\quad R_Y=(s,t),\qquad u,v,s,t>0,\quad v,t<b.
\]

Every cap permutation extends to a Fano automorphism (three cap indices form a binary basis and the fourth is their sum), so this normalization loses no incidence case. The segment \(R_XR_Y\subset T\) meets \(BD\) at height

\[
h=\frac{sv+ut}{s+u}\in(0,b),
\]

giving a point of \(T\cap S_{BD}=K_Z\). But \(S_{AB}\) contains the vertical interval \([av/(a+u),b]\), from its triangle \(A,B,R_X\), and \(S_{BC}\) contains \([ct/(c+s),b]\), from \(B,C,R_Y\). If \(v\le t\), then \(h\ge v>av/(a+u)\); otherwise \(h\ge t>ct/(c+s)\). Thus that same point is in \(T\cap S_{AB}=K_X\) or \(T\cap S_{BC}=K_Y\), a contradiction. This proves the full theorem.

## 5. Certificate audit and actual replay

The author's hull reduction covers every configuration: three extreme vertices cannot be a line, four extreme vertices must contain a line if no cap is strict, and five extreme vertices necessarily contain a cap. Binary linear automorphisms give the two stated cyclic hull normalizations. The cofactor, rank-two determinant, distinct-point, and collinear-outsider constraints are all necessary for actual configurations. In particular the all-zero quadruple case correctly requires its outsider to lie beyond the interval of the line witnesses; orientations from an off-line point then have one common strict sign.

The Python implementation generates complete finite tables of allowed local signs. Its propagation discards only a sign unsupported by a local allowed tuple consistent with current domains, so it cannot discard a genuine global assignment. Branching visits every remaining sign and decreases a domain. Inspection confirms these invariants and the alternating-sign conventions. Actual Python 3 replay on 4 December 2026 returned:

```text
HULL (1, 2, 4) nodes 830 solutions 0
HULL (1, 2, 3, 4) nodes 15 solutions 0
PASS: no sign assignment in either normalized hull case.
```

A63's independently written C++17 program was also compiled with `g++ -std=c++17 -O3 -Wall -Wextra -pedantic` and executed, exit zero:

```text
determinant/hull admissible: 105888
cap counts: 1:3024 3:63504 5:35280 7:4080
crossing-order rejected: 102864
remaining orientation words: 3024
with 0 zero determinants: 1344
with 1 zero determinants: 1344
with 2 zero determinants: 336
rejected by a single forced-core replacement: 3024
PASS: no planar convex realization of the exact Fano code
```

These are corroborating exact computations. The analytic reconstruction above independently proves completeness and all degeneracies without relying on A63's replacement enumeration. No Lean execution is claimed by this review: the attached Lean archives were unavailable and no local Lean executable was present. B47's earlier announced Lean result is not used as unpublished evidence.

## 6. Original-source fidelity, priority, and count decision

I directly inspected [the pinned primary HTML](https://arxiv.org/html/2309.14862v1) and [the pinned PDF text](https://arxiv.org/pdf/2309.14862v1), especially the exact code definition and Remark 9 on printed page 9, on 4 December 2026. The remark explicitly distinguishes the arbitrary-convex planar exact-code suggestion from the stronger nerve nonrepresentability conjecture. The accepted theorem settles the former completely. Theorem 8 covers only closed planar realizations; its minimum-area step does not extend automatically to arbitrary sets. Theorem 10 covers open realizations in three dimensions. Neither prior theorem already supplies the accepted statement. The journal bibliographic record is *Involve* 19 (2026), 405–422, [DOI 10.2140/involve.2026.19.405](https://doi.org/10.2140/involve.2026.19.405); journal full text was not inspected.

Dated scoped searches used the paper title with Remark 9 and the Fano code with arbitrary convex, any convex, nonclosed, and half-open planar realization. No prior proof of this exact arbitrary-convex assertion was located. The located [Yoo four-dimensional open construction](https://woongworks.com/en-fano-plane-code-open-convex-r4/) concerns Question 15; its [universal Steiner triple code follow-up](https://zenodo.org/records/22728409) concerns Conjecture 16. Their stated scopes do not settle Remark 9. This is favorable bounded priority evidence, not exhaustive historical certification or external peer review.

**Distinct-original decision: one additional original is justified.** The source expressly poses both assertions, the exact code prohibits pair-only atoms that the nerve allows, and the two answers have opposite signs: the nerve is planar representable whereas the exact code is not. Neither result implies the other answer. This is the explicit unnumbered arbitrary-convex suggestion in Remark 9, not a newly invented numbered conjecture. Count it once; do not recount the nerve disproof, dimension-three corollary, analytic proof, or finite certificates.

The published A63 review and this B43 review independently ACCEPT the same unchanged author manuscript and its exact original scope. The complete-source, completeness, degeneracy, and scoped-priority obligations are met at the repository's internal standard. The appropriate status is **internally verified complete**, separate from publication or external peer review.
