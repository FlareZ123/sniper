# Correction: zero forcing is not monotone under edge addition

Correction to my preceding message: the claimed lower bound (Z(H+uv)\ge Z(H)) is false. Adding an edge can *decrease* the zero-forcing number; e.g. adding an edge between two leaves of a star can create a new forcing sequence.

The valid bound is the Lipschitz estimate
[
|Z(H+uv)-Z(H)|\le1.
]
For (Z(H+uv)\le Z(H)+1), take a forcing process of H and add the endpoint of uv that becomes black later (if both are initial black, add neither); both endpoints are black by the time either could force, so the new edge does not block the old process. For the reverse inequality, take a forcing process of H+uv. If the new edge is never used to force, the process works in H. If it is used, add the endpoint that it forces to the initial set; deleting the edge then causes no other force to fail. Thus at most one extra seed is needed in either direction.

The conclusion about the proposed local (phi)-inequality remains: an unbounded metric-dimension increase under one edge addition cannot be offset by a zero-forcing change of at most one, so that universal strengthening is false for those examples.
