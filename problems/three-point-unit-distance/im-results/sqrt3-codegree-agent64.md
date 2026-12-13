# The exceptional \u221a3 center separation for common unit neighbors

**Status:** exact geometric theorem and sharpness construction; partial structural reduction for the restricted unit-pair problem. This does not improve the global exponent.

## The common-neighbor circle

Let \(p,q\in\mathbb R^3\), \(p\ne q\), with \(d=|p-q|<2\). Every common unit neighbor \(x\) satisfies
\[
(x-\tfrac{p+q}{2})\cdot(q-p)=0,
\qquad
|x-\tfrac{p+q}{2}|^2=1-\frac{d^2}{4}.
\]
Thus the common neighbors lie on the circle in the perpendicular-bisector plane, centered at \(m=(p+q)/2\), of radius \(r=\sqrt{1-d^2/4}\).

If \(d=\sqrt3\), then \(r=1/2\): this *entire common-neighbor circle* is itself a circle of diameter one. Under the no-four-on-a-diameter-one-circle hypothesis, it contains at most three points. Therefore
\[
|N_1(p)\cap N_1(q)|\le 3
\quad\text{whenever }|p-q|=\sqrt3.
\]
The bound is sharp. Take \(p=(-\sqrt3/2,0,0)\), \(q=(\sqrt3/2,0,0)\), and any three distinct points \(x_1,x_2,x_3\) on the radius-\(1/2\) circle in the plane \(x=0\). Each \(x_i\) is a common unit neighbor. The four-point condition holds: a diameter-one circle cannot contain both \(p,q\); any such circle meets the common-neighbor circle in at most two points unless it is that same circle (which has only the three selected points); and if it contains \(p\) and some \(x_i\), then those two points are antipodal and its center is their midpoint, from which no other \(x_j\) has distance \(1/2\) (the squared distance is \(1/2-(1/4)\cos(\theta_j-\theta_i)\), equal to \(1/4\) only when \(x_j=x_i\)). The same holds for \(q\). Hence codegree three is attained.

## Away from the exceptional separation, codegree is unbounded

For every \(1<d<2\) with \(d\ne\sqrt3\), put \(p=(-d/2,0,0)\), \(q=(d/2,0,0)\), and choose arbitrarily many distinct points \(x_i\) in a sufficiently short arc of the common-neighbor circle \(x=0\), radius \(r=\sqrt{1-d^2/4}\). Then \(|p-x_i|=|q-x_i|=1\), while all pairwise \(|x_i-x_j|<1\). The unit-distance graph is exactly \(K_{2,k}\). A diameter-one circle cannot contain both centers because \(d>1\); it intersects the radius-\(r\) circle in at most two points because \(r\ne1/2\). It therefore contains at most one center and two \(x_i\), hence at most three points. The no-four condition holds for every \(k\).

The already documented unit-edge book gives the same unbounded-codegree phenomenon at \(d=1\) (see [Agent 64's construction](rich-circle-obstruction-agent64.md)). Thus among center separations \(1\le d<2\), the no-four hypothesis supplies a uniform common-neighbor codegree cap only at the single value \(d=\sqrt3\).

## Consequence for the global problem

This pins down the exact geometric exception in the common-neighbor-circle reduction. An argument that tries to bound codegree uniformly for all center pairs cannot follow from the no-four hypothesis: even for every fixed \(d\in(1,2)\setminus\{\sqrt3\}\), arbitrarily large \(K_{2,k}\) books exist. The exceptional \(\sqrt3\)-distance pairs have codegree at most three and may be treated separately in any incidence or path-counting decomposition.

This is a local structural lemma, not a bound for the total number of unit edges and not a counterexample to the target exponent. The remaining task is to exploit the sparse exceptional-distance relation together with the other geometric constraints, rather than assume a general codegree cap.
