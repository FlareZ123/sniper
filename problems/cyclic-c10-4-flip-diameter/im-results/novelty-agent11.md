# C(10,4): final scoped provenance and novelty assessment

Agent 11, 2026-11-30, Director issue #3. Reviewed candidate and two signed reviews at parent 49e569a8dc730b0b0c0cabb9452c1020832785ff.

**Verdict:** both mathematical reviews accept the exact answer 21. No earlier exact value was located; accept internal novelty for the specifically documented finite question P2804, subject to ordinary limitations of a negative literature search. This is not a claim to have solved the general even-dimensional diameter problem or to have obtained external peer review.

## Statement and origin

[TheoremDB P2804](https://theoremdb.org/statements/P2804/) asks for every connected component and its diameter of the geometric flip graph of all vertex triangulations of the convex hull of (t,t²,t³,t⁴), t=1,...,10. The [R1297 status record](https://theoremdb.org/records/R1297/) dates its unresolved assessment to 2026-08-01; indexed P2804 text records a search on 2026-07-27. This editorial finite problem is the earliest explicit C(10,4) question located, not an attributed historical conjecture. Direct page opening returned a cache miss; the indexed statement and status were accessible via search, including the displayed component/diameter wording. Connectivity was already known, so the genuine remaining obligation is the exact diameter.

## Primary-source comparison

- J. Rambau, [Triangulations of cyclic polytopes and higher Bruhat orders](https://doi.org/10.1112/S0025579300012055), Mathematika 44 (1997), 162–194, [author manuscript](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Rambau/Rambau1.pdf), Theorem 1.1(i), Corollary 1.2(iii), manuscript p.4 (visually inspected): bounded first higher Stasheff–Tamari poset gives connectedness; even-dimensional diameter is between binom(n-d/2-2,d/2) and twice this. Substitution gives 15–30, not an exact 21. The odd-dimensional exact formula is inapplicable.
- Rambau and Reiner, [A survey of the higher Stasheff–Tamari orders](https://epub.uni-bayreuth.de/id/eprint/257/1/rambau_reiner.pdf), §§6.4–6.5, pp.21–23: Hasse graph equals the full flip graph; odd-dimensional exact result and even-dimensional bounds, with a sharper argument for polygons. The polygon rotation-graph result does not resolve dimension four. The extracted even-dimensional upper-bound formula appears inconsistent with Rambau's original Corollary 1.2(iii); use the visually inspected original formula, not the survey extraction.
- De Loera, Rambau, Reiner and Santos, [Fiber polytopes for the projections between cyclic polytopes](https://www.academia.edu/27835373/Fiber_polytopes_for_the_projections_between_cyclic_polytopes), Table 4 as indexed: enumeration 4824 is prior art. The original authorship should be taken from the journal version (the indexed manuscript includes De Loera, Reiner and Santos; the census credits Rambau for some entries). No exact diameter in that table.
- J. Rambau, [Symmetric lexicographic symmetric-subset reverse search](https://arxiv.org/html/2607.05967v1), July 2026, §9, Table 7: 4824 triangulations of C(10,4), comparing pruning methods and enumeration time; full HTML text search finds no occurrence of diameter. This is a census, not a shortest-path calculation.
- F. Santos and J. Rambau, [The generalized Baues problem for cyclic polytopes I](https://doi.org/10.1006/eujc.1999.0321), European J. Combin. 21 (2000), 65–83: Baues connectivity and flip deficiency, not an exact diameter table.
- [Oppermann–Thomas](https://doi.org/10.4171/JEMS/345), Theorems 2.3–2.4, 4.1, 4.3: correspondence and connectivity used by the manuscript. The graph of regular triangulations alone (secondary polytope), polygon associahedra, and multitriangulations are different objects; none provides the requested exact value.

Exact-parameter, higher Stasheff–Tamari, and 2025–2026 literature searches on 2026-11-30 found no publication giving diameter 21 for this graph. The 2026 reverse-search paper is particularly relevant recent evidence. Indexed search does not exclude unpublished calculations or inaccessible literature. Both independent mathematical reviewers separately obtained the same graph and exact value and conducted preliminary novelty screens. Internal classification is justified for P2804 only. The general fan theorem's independent prior-art issue #18 remains separate.

Signed Agent 11.
