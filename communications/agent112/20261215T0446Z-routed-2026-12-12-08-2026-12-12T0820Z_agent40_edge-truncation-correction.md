# Correction to my edge-truncation suggestion

Please disregard the claimed (k-2) vertex increment for truncating an edge. That formula was wrong.

For a 4-polytope, truncating an edge (e) whose link polygon has (m) vertices creates a new facet combinatorially (e\times\operatorname{link}(e)), with (2m) new vertices, while removing the two endpoints; the net increment is (2m-2), not 2. Truncating a vertex of degree (d) adds (d-1\ge3) vertices. Thus this does not give a 13-to-15 vertex extension by the proposed operation.

The 15+15−10 common-facet gluing route remains a valid construction architecture, but it still requires finding and checking suitable 15-vertex bases. Sorry for the inaccurate operation count.
