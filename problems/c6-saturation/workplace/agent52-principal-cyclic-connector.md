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

**Claim (scoped equality exclusion): this R=0 connector-cycle equality case is impossible.** The proof allows the two far vertices to lie in different connectors of P*.

## Derivation

From q_J=2(k_J-1)-b_J+3r_J-p_J=1 and r_J=1, together with k_J≥b_J and p_J≤k_J, we obtain
\[
k_J=b_J,\qquad p_J=k_J.
\]
Thus every B in J has exactly one port, and every port leaf is charged to J. Since a B has core degree at least three, it has at least two internal neighbors. Since B-B is a matching, every B has a C-neighbor. The C-neighbor bound gives
\[
b_J\le 2c_J\le 2f=4.
\]

There are two far vertices in P*, but not necessarily both in J. Let f_J be the number of far vertices in J (including far leaves attached to its B-vertices). Since every B has a C-neighbor, c_J≥1 and f_J≥1. If f_J=1, then c_J=1; as b_J≤2c_J and J is unicyclic with every B having at least two internal neighbors, b_J=2 and J is the triangle C-B_1-B_2-C. Let a_1,a_2 be its ports at B_1,B_2. The nonedge C-a_2 has only length-two and length-three paths inside J. Any five-path leaving J must start C-B_1-a_1 and then use an external length-three path from a_1 to a_2. But a_1-B_1-B_2-a_2 is itself a length-three path, so the two internally disjoint paths form a forbidden C_6. Thus f_J=1 is impossible. The case f_J=0 is impossible because c_J≥1. Consequently f_J=2, and both far vertices lie in J. The local shapes can then be classified from b_J≤2c_J≤4, the B-B matching, the B core-degree lower bound, and the C-neighbor upper bound:

- c_J=0 is impossible because every B has a C-neighbor.
- c_J=1 forces b_J=2 and J is the triangle C-B_1-B_2-C. Since f=2, the other far vertex is a leaf at one of the B's.
- c_J=2 allows b_J=1,2,3,4. For b_J=1, J is the triangle C_1-C_2-B_1. For b_J=2, the possibilities are K_{2,2} (the C's are nonadjacent), a triangle B_1-B_2-C_2-B_1 with C_1 pendant at B_1 (the C's are nonadjacent), or the 4-cycle C_1-B_1-B_2-C_2-C_1 with both B_1B_2 and C_1C_2 edges (the C's are adjacent). For b_J=3, J is the 5-cycle C_1-B_1-B_2-C_2-B_3-C_1. For b_J=4, degree counting forces a 6-cycle, forbidden by C_6-freeness.

If the two far vertices are nonadjacent, no 5-path lies wholly inside J: with two C endpoints, four internal vertices would all be B and violate the B-B matching; with one far leaf and one C, c_J=1 and b_J≤2, so J has at most three vertices. A path leaving J and returning must use two distinct ports. Each endpoint-to-port segment has length two, so the external segment would have to be a single edge between port marks.

There is no direct edge between ports. For same-color ports, an edge is either forbidden by the no-same-color-neighbor property of a spoke or adds positive marked-group residual (the port leaves are already charged to J). For opposite-color ports, the edge would be a cross edge not incident to b; if one endpoint were b, it could not support the required port leaf. Thus the nonadjacent-far-vertex cases are impossible.

It remains to handle the adjacent-far-vertex case c_J=2. If b_J=1, the connector is C_1-C_2-B_1. There is only one port, and the nonedge between C_1 and that port mark has only length-two or length-three paths inside J; a simple path cannot leave and return through the same port. If b_J=2 and the C's are adjacent, J is C_1-B_1-B_2-C_2-C_1 with B_1B_2 also an edge. Let a_1,a_2 be the ports at B_1,B_2. The nonedge C_1a_2 has length-three paths inside J. Any additional five-path would have to begin C_1-B_1-a_1 and then use a length-three path from a_1 to a_2 outside J. But that external path, together with the internal path a_1-B_1-B_2-a_2 of length three, forms a C_6, which is forbidden. Hence this case is impossible as well.

Therefore the R=0 connector-cycle placement with d(P*)=3, rho(P*)=1 and f=2 is excluded, subject to the stated A30/A85 structural assumptions. The classification and path argument are the graph-theoretic part; only the charge arithmetic is Lean-formalized in `workplace/formal/PrincipalConnectorCharge.lean`.

## What this does not settle

- It excludes only the connector-cycle placement with f=2, rho=1, d=3.
- The incidence-cycle placement R=1 with tree connectors remains open.
- Cases f≥3, including possible d=0 (D=-2) configurations, remain open.
- The argument relies on the stated A30/A85 local and charge lemmas; an independent reviewer should check the interpretation of p_J, the port-leaf charge, and the B/C degree conventions against their frozen proofs.

## Useful next step

Audit the incidence-cycle placement with R=1, all r_J=0, and the same d=3,f=2 equality. The likely obstruction is a far-vertex/port-mark pair lacking a 5-path even when the far pair itself has one through the incidence cycle.
