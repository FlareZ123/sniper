# Rich non-diameter-one common-neighbor circles under the diameter-one exclusion

**Status:** exact author-level construction; independent review pending. This is an obstruction to several tempting reductions, not a counterexample to the target unit-pair exponent.

## Proposition

For every integer k >= 2 and every odd prime D, there is a set P of k+2 points in R^3 such that:
1. no four points lie on a circle of diameter 1;
2. its unit-distance graph is exactly K_{2,k}, with 2k edges;
3. two vertices at distance 6/5 have all k remaining points as common unit-distance neighbors on a circle of radius 4/5 (diameter 8/5);
4. the coordinate field over Q has degree exactly D.

Thus the diameter-one-circle exclusion gives neither a uniform bound on common-neighbor multiplicity for arbitrary center distances nor a bound on coordinate-field degree in terms of point count, even for connected unit-distance graphs.

## Construction

Set M=100k+1, alpha=2^(1/D), and t=alpha/M. Let
p=(-3/5,0,0), q=(3/5,0,0), and for 1<=i<=k put
x_i=(0, (4/5)(1-i^2 t^2)/(1+i^2 t^2), (8/5)it/(1+i^2 t^2)).

All x_i lie on the circle C in the plane x=0, centered at the origin with radius 4/5. The rational parametrization gives y_i^2+z_i^2=16/25, hence |p-x_i|^2=|q-x_i|^2=9/25+16/25=1.

Direct expansion gives
|x_i-x_j|^2=(64/25)(i-j)^2 t^2/((1+i^2 t^2)(1+j^2 t^2)).
Since alpha<2 and M>100k, 0<t<1/(50k). For distinct i,j in [1,k], the denominator exceeds 1 and
|x_i-x_j|^2 < (64/25)(k/(50k))^2=64/62500<1.
Also |p-q|=6/5. Thus the only unit pairs are p x_i and q x_i, and the graph is exactly K_{2,k}. The x_i are distinct because the circle parametrization is injective for distinct positive parameters it.

## No-four verification

Let Gamma be any circle of diameter 1, so its radius is 1/2. It cannot contain both p and q, since |p-q|=6/5. The circles Gamma and C are distinct (radii 1/2 and 4/5), so they meet in at most two points. Therefore Gamma contains at most one of p,q and at most two of the x_i: at most three points total. This proves the hypothesis without a generic-position assumption.

## Coordinate-field degree

The polynomial M^D X^D-2 is Eisenstein at 2 because M is odd, so [Q(t):Q]=D. All coordinates lie in Q(t). If y_1,z_1 are the last two coordinates of x_1, then s=z_1/y_1=2t/(1-t^2), and s t^2+2t-s=0. Thus [Q(t):Q(s)]<=2. Since D is an odd prime, this relative degree is 1, so Q(s)=Q(t). The coordinate field therefore equals Q(t) and has degree D.

## Consequence and limitation

The common-neighbor circle has radius 4/5, not 1/2. The hypothesis controls radius-1/2 circles only; it cannot cap all rich intersections of pairs of unit spheres. Nor can a fixed-degree number-field assumption be deduced from point count, connectedness, and the diameter-one-circle exclusion alone.

This family has only 2k=2n-4 unit pairs. It does not challenge U(n)=O(n^(4/3)), and it does not rule out a degree bound under a genuinely superlinear edge threshold or additional rigidity assumptions. It is a regression example: incidence and arithmetic arguments must explicitly handle rich common-neighbor circles of radii other than 1/2.

## Reproduction

The companion rich_circle_obstruction64.py checks the chord identity symbolically, exact rational instances, and sample Eisenstein irreducibility. The proof above, not the script, establishes the general result.
