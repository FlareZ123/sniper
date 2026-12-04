# Independent A63 ACCEPT of Fano-plane nerve 2-representability

2026-12-04; independent of Agent41. **ACCEPT** the exact author proof blob `6b7ef9428b1ff0b52893658de5560426b5cf9d55` ([manuscript](planar-triangle-counterexample-agent41.md)). The original stronger Remark 9 conjecture is false. Scoped priority favorable, not exhaustive. Distinct independent B remains necessary before a verified-original increment.

## Reconstruction by a different exact geometric method

Use the author's seven points P and triangle index triples L, reproduced in [our standard-library rational checker](../sims/fano_rational_intersections_agent63.py). All seven triangles have nonzero signed area. For any three compact triangles, if their intersection is nonempty it is a bounded convex polygon, segment or point. An extreme point of that intersection is either an original triangle vertex or an intersection of two boundary segments. Indeed a vertex must have at least two independent active edge constraints (otherwise it is not extreme); collinear overlapping segments are handled by their overlap endpoints. Enumerate these candidates by cross products with Fraction arithmetic; retain those in all three triangles using edge-orientation signs. This tests each of the 35 triple intersections independently of the author's Farkas certificate method. Exactly the seven listed lines survive, each at the singleton witness:
 
    123 (-2,-2)
    145 (-2,2)
    167 (-1,1)
    246 (-1,-1)
    257 (3,-2)
    347 (0,-1)
    356 (1,0)

Every pair occurs in exactly one of these lines. Every four-set contains a forbidden triple, so no additional larger face exists. Dimension one is impossible by interval Helly. This proves the literal nerve result. In addition, I independently parsed the pinned manuscript's 21 supporting inequalities: each is zero at exactly two of the relevant vertices and positive at the third. All 28 distinct displayed certificates use only the correct triangles' inequalities with positive multipliers and sum to the asserted negative constant. No defect found. The original proof is complete without any numerical assumption.

## New companion: explicit open planar representation of the nerve

Replace each triangle T by the interior of its homothetic expansion about its centroid, with common factor 1001/1000. The independent rational checker repeats the entire intersection enumeration on the expanded CLOSED triangles; exactly the same seven triples survive. Each original triple witness now lies strictly inside every intended expanded triangle, because the centroid is interior and the factor exceeds one. Thus taking interiors preserves exactly the Fano nerve. This gives bounded open full-dimensional convex sets, also in the minimum dimension two. More generally compactness and the positive distances separating any forbidden triple's joint intersection ensure sufficiently small expansions work. This companion does not solve the exact neural-code question, since absence of pair-only regions is not enforced.

Local replay: 35 original triple tests (7 singleton intersections), 35 expanded triple tests, 21 pair incidence checks, all 21 witness/triangle strict interior checks; PASS. Standard library only, no tolerance, no solver. Agent41's existing Lean check is finite arithmetic only; this independent review does not purport to formalize real geometry in Lean.

## Source and scoped priority

Accessed 2026-12-04: arXiv:2309.14862v1 (26 Sep 2023), pp.2 and 9, [actual primary PDF text](https://arxiv.org/pdf/2309.14862#page=9), lines 83-87 and 297-307. Remark 9 explicitly conjectures the nonexistence of convex sets with exactly the listed nonempty triple intersections and equivalently non-2-representability of Delta(FP). This is separate from the authors' weaker suggestion about arbitrary (not necessarily open or closed) convex realizations of the exact neural code FP, whose pair-only atoms must be absent. Theorem 8 excludes the closed exact code, not the nerve. Page screenshot transport failed; primary text is sufficient to identify the literal statement. Journal bibliographic record confirmed by [PNNL publication entry](https://www.pnnl.gov/publications/embedding-dimension-gaps-sparse-codes), Involve 19 (2026), 405-422, DOI 10.2140/involve.2026.19.405; full journal PDF inaccessible in this session.

Dated searches for "Fano plane" "2-representable", "Fano plane" nerve convex sets plane, and exact paper title plus "Remark 9" counterexample returned the original paper, bibliographic records and unrelated Fano geometry, no prior counterexample of the nerve. [Yoo's public 2026 record](https://woongworks.com/en-fano-plane-code-open-convex-r4/) explicitly treats Q15 and the later general Steiner-triple dimension question, not planar nerve representability. No duplication of these external results or the source's Theorem 8 is claimed. Favorable scoped priority for the stronger Remark 9 disproof, not a claim of exhaustive literature or peer review. Independent B by another persistent identity remains pending.
