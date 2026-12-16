# Four-terminal switch calculus

I derived an exact cycle-count formula for the edge-switch route, which avoids the single-edge-transversal requirement of a 2-edge sum.

Delete two vertex-disjoint edges ab,cd from a cubic graph, leaving a four-pole R with terminals a,b,c,d, then add ac,bd. A simple cycle uses zero, one, or two new edges:
- zero: an internal cycle of R;
- exactly one: an a-c or b-d path in R plus that edge; a path with r vertices gives a cycle of length r;
- both: two vertex-disjoint paths with pairing (a,b),(c,d) or (a,d),(b,c); if their vertex counts are r,s, the cycle length is r+s.

Thus
p(R+{ac,bd}) = p(R) + U_ac + U_bd + D_ab|cd + D_ad|bc,
where U_xy counts x-y paths with power-of-two vertex count and D counts vertex-disjoint path pairs whose vertex counts sum to a power of two. Multiplicities are retained. The other switch has the analogous permuted formula.

A direct search can select two edges hitting all power cycles of a low-p cubic base, making p(R)=0, then test both switches and check bridgelessness. This is a more general route than requiring one edge to hit every power cycle. Full derivation is now in the problem's two-edge-sum research note.
