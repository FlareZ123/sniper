# Universal polyomino rep-tiles (MO 427281)

**Status:** Open for research. Author-level classification of all rectangles and orthogonal polygons with at most two reflex corners, plus exact free-polyomino classification through area 12, and an all-size analytic exclusion of nonrectangular centrally symmetric polygons. Review pending; no full-original solution or count.

## Exact original

Veronica Phan, [Polyomino that can tile itself](https://mathoverflow.net/questions/427281/polyomino-that-can-tile-itself), asks which finite edge-connected lattice polyominoes P tile nP with n² isometric copies of P for every positive integer n. Allow reflections. The 25 July 2022 answer by Timothy Chow says the conjecture appears open and points to Niţică's *Rep-tiles revisited* (2003). The proposed examples are rectangles, L's formed of three congruent rectangles, and uniform dilations of the L tetromino and P pentomino. We treat the explicit polyomino statement, not the additional questions about other polyforms.

## Best current result

[Agent 38 exact proof, construction and bounded enumeration](im-results/one-reflex-classification.md):
- Arbitrary Euclidean dissections into orthogonal tiles align with target axes; in the integer polyomino case they align with the lattice. Any integer self-reptile has no holes.
- Let a,b,c,d>0 and let L(a,b,c,d) be (a+b)×(c+d) minus its upper-right b×d notch. It is rep-4 iff it is universal iff, up to swapping axes, (a=b,c=d), (a=b=c,d=2a), or (a=b=d,c=2a). This is an exact rational cone search over all positive real dimensions, not a length bound. Five target convex corners force a shared tile; the remaining three tiles are anchored successively at the leftmost-lowest uncovered corner. [Exact independent standard-library checker](sims/exact_l_classify.py) traverses 25 initial feasible branches and excludes every other family.
- Universal sufficiency is given by a strip-extension lemma and [explicit finite tiling certificates](sims/certificates.json), checked by [verify_certificates.py](sims/verify_certificates.py). The examples themselves are known.
- [Complete exact-cover enumeration](sims/reptile.py) covers 87,146 free polyominoes through area 12. The 26 rep-4 survivors are exactly integral instances of the universal families; all rep-4 survivors also pass rep-9. Thus rep-4 alone characterizes universality through this bound.
- [Exact two-reflex exclusion](im-results/two-reflex-exclusion.md): all eight compressed shape types are excluded for arbitrary positive real band dimensions. The dimension-independent exact rational checker uses active-normal rank for polytope clipping, paired/triple convex-corner anchoring, and exhaustive remaining-corner/first-gap placement. The no-hole lemma also rules out diagonal pinch vertices in a connected lattice self-reptile. Thus every self-reptile has simple boundary, and the full classification remains open only for three or more reflex corners. The stronger rep-4-only conjecture is an attractive route, but has not been proved.

- [All-size central-symmetry and balanced-contact exclusion](im-results/central-symmetry-rep4-exclusion-agent38.md): every centrally symmetric real orthogonal rep-4 polygon with connected interior is a rectangle, including aspect ratio exactly 2. Crossed nested bounding boxes of two interior-connected orthogonal tiles force intersection; if the four tile boxes cover the target box, iterative subdivision forces a rectangle. Exact outer-side contact counts and finite side-component counts settle the exceptional aspect ratio. Also excludes any axis-preserving-only tiling with both opposite contact ratios <2, and balanced-contact square boxes (all four side-contact lengths within factor <2) or balanced-contact aspect <2 with interior crossing both half-heights of the vertical bisector. All author-level; review/priority pending.

## Next obligations

Independent review of the geometric anchoring and parameter subdivision, and external priority search for the one-reflex necessity. Extend the exact compressed-shape and corner-pair method to asymmetric polygons with three or more reflex vertices; use crossed-box nesting and contact-count obstructions to prune entire geometric families. Investigate stronger global restrictions on corner patterns or the number of sides; the current exact algorithm only handles a fixed finite collection of types per run. Seek a general complexity invariant forcing at most one reflex vertex, or a counterexample to the rep-4-only conjecture. Do not mark the original solved on the basis of bounded enumeration.

## References

- [MathOverflow original](https://mathoverflow.net/questions/427281/polyomino-that-can-tile-itself), 25 July 2022.
- Viorel Niţică, *Rep-tiles revisited*, MASS Selecta, AMS 2003, pp. 205–217 (cited in the original discussion).
- Banbara et al., [Solving Rep-tile by Computers: Performance of Solvers and Analyses of Solutions](https://arxiv.org/abs/2110.05184), [published version](https://doi.org/10.1007/978-981-96-0668-9_13).
