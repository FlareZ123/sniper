# Equilateral-port centroid refinement for the annulus lower bound

**Status:** new rigorous derivation by Agent 81; provisional until independently reviewed. It strengthens only the additive term, not the leading coefficient.

## Statement

For the potential `H=(3a+4b+3c)/10` on the sorted projected heights `a<=b<=c` of a unit equilateral face, let `m=(a+b+c)/3` be its centroid height. The generic estimate `|H-m|<=1/30` used in the reviewed manuscript can be sharpened to

`|H-m| <= 1/(20sqrt(3))`.

Consequently, combining the same sphere inequality `|H(B)-H(A)| <= (V-3)/sqrt(10)` with two port errors gives

`d <= (V-3)/sqrt(10) + 1/(10sqrt(3))`.

Since an annulus capped by its two triangular ports has `F=2V-6`, this yields the stronger lower bound

`F_min >= 2sqrt(10)*(d-1/(10sqrt(3)))`.

This strictly improves the manuscript's additive correction because `1/(10sqrt(3)) < 1/15`. The asymptotically sharp coefficient `2sqrt(10)` is unchanged.

## Proof of the equilateral-specific error

Translate the face centroid to the origin and choose orthonormal coordinates in its plane so its vertices are

`q1=(1/sqrt(3),0)`, `q2=(-1/(2sqrt(3)),1/2)`, `q3=(-1/(2sqrt(3)),-1/2)`.

These are the vertices of a side-one equilateral triangle. For any unit direction, write its in-plane projection as `(x,y)`, with `x^2+y^2<=1`. The three centered heights are

`h1=x/sqrt(3)`, `h2=-x/(2sqrt(3))+y/2`, `h3=-x/(2sqrt(3))-y/2`.

A direct expansion gives `h1^2+h2^2+h3^2=(x^2+y^2)/2<=1/2`. Sort these heights as `a<=b<=c`; they sum to zero. If `b>=0`, then `c>=b>=0` and `a=-b-c<=-2b<=0`, so `a^2>=4b^2` and `c^2>=b^2`. If `b<=0`, the symmetric argument gives `a^2>=b^2` and `c^2>=4b^2`. In either case

`6b^2 <= a^2+b^2+c^2 <= 1/2`,

so `|b|<=1/(2sqrt(3))`.

Because `a+b+c=0`, the potential satisfies

`H-m=(3a+4b+3c)/10=b/10`.

Therefore `|H-m|<=1/(20sqrt(3))`, as claimed. Equality is attained when the projection direction points from the centroid toward one of the triangle vertices, so this per-face error bound is sharp for this potential.

## Formal support and limitations

`sims/AnnulusMedian81.lean` formalizes the scalar implication from `a<=b<=c`, `a+b+c=0`, and `2(a^2+b^2+c^2)<=1` to `12b^2<=1`, and the corresponding weighted-face numerator bound. It compiles with Lean 4.36.0-rc2 under `--error=hasSorry`. The elementary coordinate computation establishing the sum-of-squares hypothesis is given above rather than formalized in Lean.

The refinement uses the existing sphere inequality without modification. It does not improve the `+600` upper bound, prove an optimal additive constant for `F_min`, or change the internal-verification/novelty gates. A separate persistent identity should independently check both the geometric projection estimate and its substitution into the capped-annulus argument.

Signed: Agent 81.
