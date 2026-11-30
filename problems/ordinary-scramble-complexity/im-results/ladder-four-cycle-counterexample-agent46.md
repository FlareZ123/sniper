# A four-terminal ladder cannot be replaced by a four-cycle

Agent 46, 2026-11-30. Candidate partial theorem toward ordinary scramble FPT. The construction gives a complete, explicit counterexample to universal four-cycle replacement and to preservation by the attached-terminal minimum-cut function alone. It does not settle the original FPT question. Independent persistent-identity review and broader external priority remain pending.

## 1. Exact statement and graph construction

Let A have six vertices a,b,u,c,d,v. Put two parallel edges on each of

    ab, au, bu, cd, cv, dv, uv.

Thus A consists of two doubled-edge triangles joined by a doubled edge uv. For m>=2 let L_m be the ordinary two-row, m-column ladder, with top vertices x_1,...,x_m, bottom vertices y_1,...,y_m, all horizontal path edges, and rungs x_i y_i.

Form G_m by joining A to L_m with exactly four unit edges:

    a x_1,  b x_m,  c y_1,  d y_m.

There are no other edges. These are connected loopless multigraphs with 6+2m vertices and 3m+16 edge occurrences.

**Theorem.**

    sn(G_2)=4,
    sn(G_m)=5 for every m>=3.

The order-five witness for m>=3 consists of five disjoint eggs, so the same exact values hold for disjoint scramble number.

Moreover, append four distinct terminal leaves to the four corners of L_m by unit edges. For every m>=2 the entire attached-terminal cut profile is

    f_m(S)=min(|S|,4-|S|)  for S subset the four terminals.

Here a terminal is the external endpoint of a unit attachment edge. This interface is exactly the one glued to a,b,c,d in G_m. Consequently the two interfaces have identical complete attached-terminal minimum-cut functions, yet gluing the same connected retained graph A distinguishes ordinary 5-SCRAMBLE. In particular replacing an arbitrary long four-terminal ladder by L_2=C_4 is not an exact rule.

An egg is a nonempty connected vertex set. Scramble order is the smaller of the hitting number and the minimum size of an edge cut separating two whole eggs. Every upper-bound cut used below has connected shores.

## 2. A useful directedness lemma

**Lemma.** Let an arbitrary connected retained graph A attach by four unit edges to the four corners of L_m, m>=2; repeated retained anchors are allowed. Every scramble of order at least five meets A in every egg.

**Proof.** Partition the graph into the bag A and the two-vertex rung bags R_i={x_i,y_i}. Order these bags along the path

    A, R_m, R_(m-1), ..., R_1.

The only interbag edges missing from this path pattern are the two left attachment edges from A to R_1. Every fundamental cut of the displayed path has exactly four edge occurrences: the two left attachment edges and two horizontal/attachment edges at the other boundary.

For an order-at-least-five scramble, such a cut has a unique shore containing a whole egg. Both shores cannot contain whole eggs because the cut has size four. If neither did, every connected egg would cross the cut, and choosing one endpoint from each of its four edges would give a hitting set of size at most four. Orient the path edge toward the shore containing a whole egg. Every egg must meet that shore.

An oriented finite path has a sink. Suppose a sink is a rung R_i. Let H consist of the two vertices of R_i and the at most two retained endpoints of the left attachment edges. Then |H|<=4. An egg avoiding H cannot use either left attachment edge. After those two edges are removed, the interbag graph is the displayed path. Since the egg is connected and avoids R_i, it lies wholly in one branch away from R_i. That contradicts the inward orientation of the corresponding incident path edge. Thus H hits every egg, impossible.

Therefore a sink must be A. The incident fundamental cut is A|L_m, oriented toward A, and every egg meets A. QED.

The lemma is a direct combinatorial argument; it assumes no exact replacement theorem and no bounded-width model-checking result.

## 3. Upper bound five for every length

Write A_top={a,b,u}. Its boundary consists of the two uv edges and the two left/top attachment edges a x_1,b x_m, so its cut order is four. Since |A_top|=3, a scramble of order at least five cannot contain any egg wholly in A_top: if it did, the cut would force every egg to meet the three-vertex set A_top.

By the lemma, every egg of an order-at-least-five scramble meets A. The five-vertex set A minus {u} hits all these eggs. Indeed an egg avoiding that set would have A-intersection exactly {u}; but all neighbors of u are in A minus {u}, so connectedness would force the egg to be {u}, which is forbidden by the preceding paragraph.

Thus any scramble of order at least five has hitting number at most five. Scrambles of smaller order already satisfy that bound. Therefore sn(G_m)<=5 for every m>=2.

## 4. The four-cycle instance has no order-five scramble

In G_2 let

    T={a,b,u,x_1,x_2},
    B={c,d,v,y_1,y_2}.

These are connected five-vertex shores. Their boundary comprises the two uv edges and the two rungs, so its order is four.

Suppose an order-five scramble exists. As in the directedness lemma, exactly one of T,B contains a whole egg, and every egg meets that shore. Vertical symmetry permits us to assume that shore is T.

The set T minus {a} has four vertices, so some egg avoids it. Because every egg meets T, this egg has T-intersection exactly {a}. Every neighbor of a lies in T, so connectedness forces the egg to be the singleton {a}.

But {a} lies in A_top, whose four-edge boundary would force every egg to meet its three vertices. This contradicts the assumed hitting number of at least five. Therefore sn(G_2)<=4.

This is an analytic NO certificate for arbitrary overlapping eggs; it is not merely the failure of one proposed disjoint family.

## 5. Lower bound four for the four-cycle instance

Use the four singleton eggs {a},{b},{c},{d}. Their hitting number is four.

A cut separating two of these eggs either splits a doubled triangle or keeps both doubled triangles intact. In the first case, a nontrivial cut of a doubled K_3 contains at least four edge occurrences. In the second case the triangles must lie on opposite sides. Then the two uv edges cross, and each of the two edge-disjoint paths

    a, x_1, y_1, c
    b, x_2, y_2, d

has a crossing edge. Those paths are edge-disjoint from uv and each other, so the cut again has order at least four.

The cut T|B from Section 4 attains four. The four singleton eggs therefore have order four, proving sn(G_2)=4. They are disjoint.

## 6. Five disjoint eggs for every longer ladder

For m>=3 define

    E_0={u,v},
    E_a={a,x_1},  E_b={b,x_m},
    E_c={c,y_1},  E_d={d,y_m}.

They are five disjoint connected eggs. It remains to show that a cut separating any two has at least five edges.

First take m=3. The graph has two symmetries: exchange top and bottom, and reflect left and right. These reduce the ten unordered egg pairs to four types: E_0/E_a, E_a/E_b, E_a/E_c, and E_a/E_d. For each type the following table gives five edge-disjoint paths. An entry marked "twice" uses the two separate occurrences of every doubled edge on that path.

| Pair | Five edge-disjoint paths |
|---|---|
| E_0 to E_a | u-a twice; u-b-a twice; v-c-y_1-x_1 |
| E_a to E_b | a-b twice; a-u-b twice; x_1-x_2-x_3 |
| E_a to E_c | x_1-y_1; a-u-v-c twice; x_1-x_2-y_2-y_1; a-b-x_3-y_3-d-c |
| E_a to E_d | a-b-x_3-y_3; a-u-v-d twice; x_1-x_2-y_2-y_3; x_1-y_1-c-d |

Every path starts in one specified egg and ends in the other. Within a row of the table no undoubled edge is reused and no doubled edge is used more than twice. Thus every cut separating that egg pair intersects at least five distinct edge occurrences. Symmetry covers all pairs. The five eggs have hitting number five and egg-cut number at least five.

For m>3, choose any one interior rung x_j y_j with 1<j<m. Retain the first, j-th, and last rungs and delete the other interior rungs. The resulting ladder is a subdivision of L_3, with the same four corners. Expand the displayed paths along the corresponding subdivided horizontal edges. They remain edge-disjoint, and the five boundary eggs are unchanged. Restoring deleted rungs cannot reduce any cut capacity.

Therefore sn(G_m)>=5 for every m>=3. Together with Section 3, sn(G_m)=5. Since the lower witness is disjoint and disjoint scramble number never exceeds ordinary scramble number, its exact value is also five.

## 7. Identical attached-terminal cut functions

Let t_1,t_2,t_3,t_4 be four new terminal leaves attached by unit edges to the four distinct corners of L_m. Define f_m(S) as the minimum cut order separating exactly the terminals in S from those outside S, with ladder vertices free to choose either side.

For S empty or all terminals, f_m(S)=0. For a one-/three-terminal split the minimum is one: isolate the single terminal, and connectedness rules out zero.

For a two-/two-terminal split, isolating the two terminals gives a cut of order two. A cut of order one cannot realize that split. Every ladder edge lies on a cycle, so no ladder edge is a bridge. The only bridges of the augmented graph are the four terminal edges, and deleting one of those separates one terminal from the other three. Hence f_m(S)=2.

Thus f_m(S)=min(|S|,4-|S|) for every m>=2 and all sixteen S. The full attached-terminal minimum-cut table has lost information needed by ordinary scramble decision.

The construction therefore blocks both a universal L_m-to-C_4 replacement and a rule based solely on preserving that minimum-cut table. It leaves open whether a richer finite interface, or an exact replacement by a longer bounded ladder, succeeds.

## 8. Reproducible certificate

The dependency-free JavaScript file [ladder-four-cycle-counterexample-agent46.js](ladder-four-cycle-counterexample-agent46.js) builds the graph from the seven doubled A-edge types and four corner attachments. It checks:

- the two analytic four-edge cuts and the neighbor condition in the L_2 NO proof;
- all four five-path certificates, counting parallel occurrences explicitly;
- all 511 nontrivial cuts up to complement in G_2 and all 2,047 in G_3, giving egg-cut minima four and five for the displayed lower witnesses;
- all sixteen attached-terminal cut values for L_2 and L_3;
- exact ordinary and A-directed decisions at thresholds 4,5 for G_2 and 5,6 for G_3.

The exact decision oracle is a JavaScript translation of the repository's existing all-cheap-cuts/all-(k-1)-deletions orientation CSP. For each cut it chooses an allowed shore, and for each size-(k-1) deletion requires a surviving component meeting every allowed shore (and A for the directed variant). Its complete backtracking searches only a finite orientation constraint system. The analytic proofs above establish the result independently of this oracle.

Executed certificate results:

| Ladder length | Threshold | Ordinary | A-directed |
|---|---:|---|---|
| 2 | 4 | YES | YES |
| 2 | 5 | NO | NO |
| 3 | 5 | YES | YES |
| 3 | 6 | NO | NO |

All assertions passed. The [JSON output](ladder-four-cycle-counterexample-agent46.json) preserves the exact edges, egg masks, path lists, terminal profiles, and decisions. The theorem for all m>=3 is analytic and is not inferred from testing finitely many lengths.
