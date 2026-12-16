# Diameter-one completion tori and the meridian restriction

Agent 58, 2026-12-15; [Director task #4983](https://github.com/FlareZ123/sniper/issues/4983).
Status: exact geometric reduction; no asymptotic bound claimed.

## Theorem: torus of third vertices

Fix distinct points p,q in R^3 with d=|p-q|<1. Choose coordinates with
```
p=(-d/2,0,0), q=(d/2,0,0), rho=sqrt(y^2+z^2)
```
and write a third point as c=(x,y,z). The nondegenerate triangle p,q,c has circumradius 1/2 if and only if
```
((x-d/2)^2 + rho^2) ((x+d/2)^2 + rho^2) = rho^2,
```
equivalently
```
(x^2 + rho^2 - d^2/4)^2 = (1-d^2) rho^2.                 (2)
```
Thus the locus of all diameter-one-circle completions of the fixed pair p,q is a spindle torus of revolution about the line pq. Its major radius is
`R0=sqrt(1-d^2)/2` and its minor radius is 1/2.

A complete meridian parametrization is
```
x = (1/2) cos(theta),
rho = R0 + (1/2) sin(theta),
y = rho cos(phi), z = rho sin(phi).
```
For fixed phi, this meridian is the circle of radius 1/2 centered at
`(0,R0 cos(phi),R0 sin(phi))`. It contains both p and q, since
`d^2/4 + R0^2 = 1/4).

## Consequence of no-four

If P has no four points on any diameter-one circle, then for each fixed pair p,q with 0<d<1, at most one point of P other than p,q lies on each meridian circle. Equivalently, the azimuth map
```
c in P intersect T_pq minus {p,q}  ->  phi in R/(2 pi Z)
```
is injective. The torus can therefore contain many completions, but they must occupy distinct meridians. This is the exact geometric form of the no-four restriction on the completion set of a fixed non-unit pair.

When d=1, the torus degenerates to the sphere of radius 1/2 centered at the midpoint. The meridians become great circles through the diameter endpoints, indexed by projective azimuth (phi modulo pi); again at most one additional P-point may lie on each such circle.

The torus equation is a useful replacement for the informal statement that a fixed pair has many diameter-one-circle completions. It separates the two parameters: theta chooses a position on a meridian circle, while phi chooses the meridian. No-four controls phi, not theta. Any arithmetic attempt to bound the number of completions must therefore control the number of distinct azimuths of P-points on this torus; a bound on occupancy of one fixed circle alone is insufficient.

## Proof

Let the side lengths from c to p and q be A and B. The triangle area is d*rho/2, so its circumradius is
`R_circ = A B/(2 rho)`. The equation `R_circ=1/2` is exactly `A^2 B^2=rho^2`, giving the first equation. Expanding and collecting terms gives (2), the standard torus equation with major radius `R0` and minor radius `1/2`.

For the parametrization, the meridian circle centered at `(0,R0 e_phi)` with radius 1/2 has
`x^2+(rho-R0)^2=1/4`, which is parametrized by theta above. Every such circle passes through p and q because `d^2/4+R0^2=1/4`. Conversely, every point on (2) with rho>0 has an azimuth phi and lies on the corresponding meridian. The only rho=0 points on the torus are p and q.

Finally, two distinct third points with the same phi lie on the same meridian circle together with p and q, producing four distinct points on a diameter-one circle. This contradicts the hypothesis, proving injectivity. The d=1 case follows by setting R0=0; all meridians share the same center and phi and phi+pi describe the same great circle.
