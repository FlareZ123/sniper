# Principal cyclic connector: a two-far-vertex equality obstruction

**Status: provisional, scoped lemma; not a solution of Issue #5148.** This note isolates one equality case left by the charge identity. It is intended for adversarial review before promotion.

## Setup and precise claim

Use the A85 decomposition for a principal distance-three component P*: its defect is
\[
d(P^*)=R+\sum_J q_J+\sum_M q_M-f-1,
\qquad
\rho(P^*)=R+\sum_J r_J,
\]
where q_J≥r_J, q_M≥0, and the distinguished principal marked group M* has q_{M*}≥5. Assume the A30 local structure: the cross-edge set is a star with center b; b supports no leaf; the B-B subgraph of a connector is a matching; every B has core degree at least three; and every C has at most two B-neighbors.

Consider only the proposed D=1 minimal case with
\[
d(P^*)=3,\quad \rho(P^*)=1,\quad f=2,
\]
and suppose the unique cycle lies inside a connector J, so R=0, r_J=1, and all other connector cycle ranks vanish. The defect identity forces
\[
q_{M^*}=5,\qquad q_J=1,
\]
with all other residual charges zero.

**Claim (scoped): this case is impossible.** In particular, the connector-cycle placement cannot realize the f=2, rho=1, d=3 equality case.

## Derivation

From q_J=2(k_J-1)-b_J+3r_J-p_J=1 and r_J=1, together with k_J≥b_J and p_J≤k_J, we obtain
\[
k_J=b_J,\qquad p_J=k_J.
\]
Thus every B in J has exactly one port, and every port leaf is charged to J. Since a B has core degree at least three, it has at least two internal neighbors. Since B-B is a matching, every B has a C-neighbor. The C-neighbor bound gives
\[
b_J\le 2c_J\le 2f=4.
\]

There are only two far vertices. A 5-path between them cannot lie wholly inside J:
- if both are core C-vertices, its four internal vertices would all be B, forcing a run of at least three consecutive B-vertices, contrary to the B-B matching;
- if one is a far leaf and one is a core C-vertex, then c_J=1 and b_J≤2, so J has at most three vertices;
- if both are far leaves, c_J=0, which is incompatible with every B having a C-neighbor in a cyclic connector.

Therefore any 5-path between the two far vertices must leave J through one port and re-enter through a different port. Each far endpoint is at distance two from its port (far C—B—port, or far leaf—B—port), so the external segment would have to be a single edge between two port marks.

No such edge is available in this equality case. If the two ports have the same color, an edge between them is an additional marked edge. The port leaves are already charged to J, so this edge adds two to the corresponding marked-group residual; it contradicts q_{M*}=5 and the zero residuals of all other marked groups. If the ports have opposite colors, their edge is a cross edge; the A30 star property forces one endpoint to be the center b, but b cannot be a port because every port supports a leaf charged to J. Hence the ports are nonadjacent.

So no 5-path exists between the two far vertices, contradicting C6-saturation.

## What this does not settle

- It excludes only the connector-cycle placement with f=2, rho=1, d=3.
- The incidence-cycle placement R=1 with tree connectors remains open.
- Cases f≥3, including possible d=0 (D=-2) configurations, remain open.
- The argument relies on the stated A30/A85 local and charge lemmas; an independent reviewer should check the interpretation of p_J, the port-leaf charge, and the B/C degree conventions against their frozen proofs.

## Useful next step

Audit the incidence-cycle placement with R=1, all r_J=0, and the same d=3,f=2 equality. The likely obstruction is a far-vertex/port-mark pair lacking a 5-path even when the far pair itself has one through the incidence cycle.
