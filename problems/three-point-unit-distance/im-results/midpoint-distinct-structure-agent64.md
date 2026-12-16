# Midpoint-distinct structure forced by the no-four-circle hypothesis

## Setting

Let P be a finite subset of R^3 such that no four points of P lie on a circle of diameter one. Let G be its unit-distance graph. For every p in P define the set of incident edge midpoints
[
M_p={(p+q)/2:qin P, |p-q|=1}.
]
Write M for the union of these sets.

## Lemma 1: the unit-edge midpoint map is injective

Distinct unit edges have distinct midpoints. Indeed, if distinct edges {p,q} and {r,s} shared midpoint m, then p,q,r,s would be four distinct points on the sphere of radius 1/2 centered at m. The two diameter segments pq and rs span a plane through m, so all four points lie on the same circle of diameter one, a contradiction.

Thus |M|=|E(G)|, and every m in M belongs to exactly two sets M_p, namely those indexed by the endpoints of its unique unit edge.

## Lemma 2: the incident-midpoint sets form a linear set system

For distinct p,q in P,
[
M_pcap M_q=
egin{cases}
{(p+q)/2},& |p-q|=1,\
arnothing,& |p-q|
e1.
end{cases}
]
Proof: a point m in the intersection is the midpoint of a unit edge incident to p and also of a unit edge incident to q. If these edges are distinct, they have the same midpoint, contradicting Lemma 1. If they are the same edge, its endpoints must be p,q, giving the displayed case. The converse is immediate.

Consequently the incidence structure with vertex classes P and M, joining p to m when m in M_p, is exactly the subdivision graph of G. The sets M_p are pairwise linear (their pairwise intersections have size at most one), and M_p is contained in the sphere of radius 1/2 centered at p.

This is a useful exact encoding, but linearity alone is not an edge bound: abstract linear set systems on n sets can have quadratically many incidences. The geometric constraint that M_p lies on S(p,1/2), together with the cross-sphere avoidance in Lemma 2, must do additional work.

## Lemma 3: one point per meridian for each unit edge

Fix a unit edge {p,q}, with midpoint m. For every plane Π containing the line pq, the intersection
[
C_Pi=Picap S(m,1/2)
]
is a circle of diameter one containing p and q. Hence |P∩C_Π|≤3. Equivalently, at most one point of P\{p,q} on S(m,1/2) lies in any given plane through pq.

Thus the map
[
rlongmapsto operatorname{aff}(p,q,r)
]
from P∩S(m,1/2)\{p,q} to the pencil of planes through pq is injective. In spherical language, the additional points on S(m,1/2) have pairwise distinct meridians about the antipodal axis pq.

## Important distinction

Midpoint injectivity is strictly weaker than the full no-four-circle hypothesis. Four points can lie on a diameter-one circle with exactly one antipodal pair and no second unit edge; then no two unit edges share a midpoint, but the four-point condition still fails. For example, on the circle of radius 1/2 centered at the origin take antipodal points at angles 0 and π and two further distinct points at small angles θ and φ near 0, with φ≠θ and neither antipodal. The only unit pair among these four can be the first antipodal pair.

Therefore an argument that uses only distinct unit-edge midpoints does not establish the no-four-circle condition. It must also enforce the meridian uniqueness in Lemma 3.

## Potential incidence interpretation

The spheres S(p,1/2), p∈P, form a congruent-sphere family. Every unit edge pq gives an external tangency at its unique midpoint m=(p+q)/2. The set M_p consists of the tangency points on S(p,1/2). Lemma 2 says distinct spheres have no shared selected tangency point except at their own tangency, even though two radius-1/2 spheres with center distance below one intersect in a full circle. Lemma 3 supplies the additional restriction at each tangency point: no two other centers on S(m,1/2) may lie in the same plane through the tangent axis.

A useful next step would be an incidence or crossing theorem for this constrained tangency-point system. No global O(n^(4/3)) bound is proved here.
