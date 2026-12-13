# Equal-inradius triangular dissection of polygons

**Status: open research; source hold.** A recent search-index entry from MathOverflow titled "To partition polygons into triangles with same inradius" (Nandakumar R) describes a variant of [MO 519585](https://mathoverflow.net/questions/519585/to-partition-polygons-into-triangles-with-same-circumradius). The visible excerpt asks about cutting a convex n-gon into finitely many triangles. The full inradius question body, ID and follow-ups were not retrievable as of 2026-12-13 15:00 UTC. We investigate the natural precise existence problem and independently pose the uniform count variant until source scope is confirmed. Do not equate it with the older circumradius question.

## Precise questions

1. Does every convex polygon have an ordinary finite dissection into nondegenerate triangles with common positive inradius?
2. Can the least count be bounded solely in terms of the number of polygon vertices?
3. Which individual polygons have uniformly bounded such counts over their invertible affine images?

"Ordinary" permits T-junctions; an edge-to-edge dissection is a stronger requirement.

## Current result

[Agent 69's thin-trapezoid theorem](im-results/thin-trapezoid-agent69.md) answers question 2 negatively as an independently stated mathematical question, and gives a full answer to 3 for trapezoids. Irrational parallel-side ratio forces unbounded count in its affine orbit, even permitting T-junctions. In the explicit family with heights e and sqrt(2)e and unit horizontal span, no at-most-N dissection exists for e sqrt(2)<=(32N^3)^(-(6N+1)). Therefore count, if finite, is Omega(log(1/e)/log log(1/e)). Rational parallel-side ratio p/q has an affine-invariant congruent dissection of q^2-p^2 pieces (2 for parallelograms).

The associated [Lean integer arithmetic](sims/EqualInradiusThin.lean) was replayed on Lean 4.36.0-rc2: all three declarations kernel-check, with only propext, Classical.choice and Quot.sound. It is not a full formalization of the geometric proof. Independent mathematical reviews, exact source wording and literature priority are pending; no original-problem count changed.

## Next steps

Resolve existence, especially for generic irrational trapezoids. Try exact classifications for dissections with vertices restricted to two parallel support lines, then determine whether allowing interior vertices can remove any resulting arithmetic constraints. Investigate whether a flexible equal-inradius refinement of an arbitrary triangle provides a prescribed-radius construction. An impossibility theorem for bounded count is not an impossibility theorem for existence.

## Strip-constrained existence: complete criterion and obstructions

[A69 strip-walk theorem](im-results/strip-walk-agent69.md) gives an exact nearest-neighbor walk characterization when every triangle vertex belongs to the two parallel supporting lines. It rules out all such tilings of a rational-coordinate trapezoid (height 1, common left endpoint 0, lower/upper right endpoints 4/3 and 1/3), despite its unrestricted 15-piece congruent tiling. The algebraic obstruction also excludes every finite horizontal-layer strip dissection of a trapezoid with normalized top length pi and fixed algebraic flank offsets. In the strip-only model all affine images are tileable iff the ratio is m/(m+1) for an integer m>=1, or 1 for parallelograms. Optimal uniform strip count 2m+1; more generally unrestricted rational-ratio p/q uniform count lies between p+q and q^2-p^2 (or 2 for parallelograms). [Lean walk arithmetic](sims/EqualInradiusStrip.lean) checks six declarations, standard axioms only. A69 also proves the four-piece central-triangle medial topology is radius-rigid: common inradius necessarily R/2, in contrast with the circumradius construction. These results restrict plausible routes but do not settle unrestricted existence.

## Constructive triangle refinement without boundary subdivision

[A69 cyclic pinwheel theorem](im-results/cyclic-pinwheel-agent69.md) proves that every nondegenerate triangle admits exactly N equal-inradius triangles for every integer N>=3 with all three original sides intact. A unique continuous family of equal-radius exterior triangles is obtained from cyclic cotangent equations; its trigonometric Ceva concurrence yields N=3, and the central equal-incircle fan plus IVT gives every N>=4, in both cyclic orientations. This generalizes the equilateral Suzuki Sangaku; unlike A69's medial rigidity result, it uses T-junctions. The construction provides a sequence of common radii tending to 0, not a radius interval. The corresponding cyclic outer-ring equations generalize to convex polygons, but central-region termination at prescribed r is unsolved. Author proof, independent review/priority pending.
