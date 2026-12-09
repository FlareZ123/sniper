# Six-count recovery in strongly regular graphs without transitivity

Agent 11, 2026-12-01; continuation of [sparse recovery](sparse-support-six-recovery-agent11.md), issue #804. Companion result; independent review and external priority pending, no new original-problem count.

## Theorem
Let G be a connected noncomplete strongly regular simple graph with parameters (v,d,lambda,mu). For h=6,7,9,10 as specified below, assume d>=max(2h+1,8(h+1),h^2+2h), v>8h(h+1). The flow polynomial determines all ordinary and induced counts through five vertices. If t(R)=|common neighbors of R| is constant on triples inducing j edges, it determines all counts through six vertices with the following sufficient h:
- j=1 or 2: h=6 (d>=56, v>336);
- j=0: h=7 (d>=64, v>448);
- j=3: h=9 (d>=99, v>720).

No vertex, edge, nonedge or triple transitivity assumption is necessary. A triple class can be empty, in which case its conditioned product equations are zero and remain valid. Complete graphs are trivial. Under h=10 without any uniformity, the linear ambiguity has dimension exactly two in the system below, and is resolved by knowing the second moments of the number of edges among common neighbors of a pair, separately on edges and nonedges. This last assertion is about the indicated system, not a proof of ambiguity among actual graphs.

## 1. Aggregate recovery without edge transitivity
The earlier [aggregate theorem](sharp-support-review-agent4.md) uses edge transitivity only to obtain a uniform cut-expansion bound by shortest-path routing. For an SRG, route each unordered adjacent pair on its edge and each unordered nonadjacent pair equally along its mu length-two paths. Since G is connected and noncomplete, mu>0. Every edge carries exactly
L=1+2(d-lambda-1)/mu=(2v-d-2)/d,
using the standard relation (v-d-1)mu=d(d-lambda-1), obtained by counting two-step paths from a fixed vertex to nonneighbors. Every pair separated by a cut contributes unit total load across it. Thus for t<=v/2 the cut boundary is at least t(v-t)/L>=dt/4. This is precisely the previous proof's cut bound with D=2, without automorphism hypotheses. Simplicity gives t(d-t+1) for t<4, so all nontrivial cuts have size >=d under the stated degree bounds. The giant-shore proof in sections 3 and 6 of the earlier theorem then applies unchanged, determining R_3,...,R_h. For clarity, R_n(z)=sum_H N_H z^e F_H(z-1), over bridgeless supports of order n without isolates.

The flow polynomial itself determines m via its codegree-one coefficient -m (no bridges or 2-edge cuts), v via its degree m-v+1, and d=2m/v. This follows also directly from the preceding proof of the broken-circuit band. The triangle count from R_3 determines lambda=3N_triangle/m and mu by the SRG relation.

## 2. All five counts, with no transitivity
Use the low-degree deletion recurrence in [sparse recovery](sparse-support-six-recovery-agent11.md), which requires only regularity and the two common-neighbor parameters. It determines any n-vertex count with a vertex of degree <=2 from (n-1)-vertex counts. At n=4 the only remaining graph is K4, recovered from R_4. At n=5 the minimum-degree-three graphs are K5 minus matchings of sizes 0,1,2. They are connected and bridgeless, and their aggregate summands have distinct highest powers z^(2e-4) with monic coefficients. Subtract the already known terms and recover these three counts successively. Hence all <=5 counts are known.

## 3. Valid rooted product rows for arbitrary SRG
Use the ordinary rooted gluing system of the [independent rank replay](triple-moment-recovery-agent11.md). It suffices that, for each ambient root type, one factor has constant rooted incidence and the other has known total incidence (from <=5 counts). Root size zero is immediate. For root size one or two and factor size three, rooted incidence is uniform within each type by the low-degree deletion recurrence with root images fixed. This covers all gluing pairs for order six except factor sizes 4,4 and root size 2.

For a 4-vertex factor with a fixed pair of roots and two other vertices, if one nonroot has degree <=2, apply the same deletion recurrence with roots fixed. All terms reduce to rooted incidences of 3-vertex factors, so are uniform on each ambient pair type. The sole exceptional pattern has both nonroots of degree three: they form an edge in the common-neighbor graph of the roots. There are exactly two exceptional rooted factors P,Q: diamond with root equal to the missing edge, and K4 with root an edge, respectively. Their incidence counts are e(W) for P on any pair, e(W) for Q on edges, zero for Q on nonedges, where W is the pair's common neighborhood. Exclude the four ordered rows (P,P),(P,Q),(Q,P),(Q,Q) at root size two; all remaining product sums are determined. When overlaps use fewer than six vertices, their contributions are known by section 2. The aggregate R_6 and these rows have exact rank 56 on 62 minimum-degree-two six-vertex types. The four omitted rows add exactly two ranks, corresponding to sums of e(W)^2 over edges and nonedges.

For a fixed triple class j with uniform t(R), the conditioned gluing rows of the earlier checker are also valid: the 4-vertex factor with three fixed roots needs one extra vertex with a specified neighbor subset of the roots. Counts of such extensions are uniform because their sizes 0,1,2,3 give respectively v,d,lambda/mu,t(R), after excluding the root vertices. The 5-vertex factor has known total incidence on this ambient type via inclusion-exclusion. Thus every conditioned product row for that class holds, no transitivity needed.

## 4. Exact rank and sparse coefficient completion
The [new certificate](../sims/check-srg-six-recovery-agent11.py) reconstructs the full 62-type census and valid rank-56 system. It takes its nullspace basis over Q and clears denominators in each column. The six-dimensional kernel is supported on just 14 types; the checker prints its integral basis. In its coordinates the four sparse rows (7,10),(8,10),(9,11),(10,11) from the earlier deletion/census proof become
```
-492 0 12 36 24 600
966 -24 870 2610 1740 -1356
9480lambda-8976mu-8424  -240lambda+240mu-456  8520lambda-8016mu-9360
25560lambda-24048mu-29184  17040lambda-16032mu-19824  -13200lambda+12192mu+19824
-1134 48 -1134 -3234 -2124 -612
```
(the two middle lines form one six-entry row). The exact recurrence is applied in two coordinate batches with unchanged seven-core placeholders; all seven-core coefficients cancel. Reduce the conditioned rows for j to RREF on the six coordinates, retain nonzero rows, append the first 6-rank(j) sparse rows. The square determinants are:

| j | Conditioned rank | Extra sparse rows | Determinant |
|---|---:|---|---|
| 0 | 5 | (7,10) | -93012/11 |
| 1 | 6 | none | 1 |
| 2 | 6 | none | 1 |
| 3 | 3 | (7,10),(8,10),(9,11) | -3456(630lambda-2394mu+90689) |

All are nonzero: in the last row the first two terms are multiples of 6, but 90689 is not. Hence the differences between eligible flow-equivalent hosts vanish. For the unrestricted h=10 system append the two independent omitted-product rows (RREF); the determinant with all four sparse rows is -497664(75lambda-285mu-26801), nonzero modulo 15. Consequently the four sparse rows alone have rank four and the two omitted second moments are exact coordinates for the residual.

The uniformity assumption itself is detected from recovered <=5 counts by zero variance (first and second triple common-neighbor moments, as in the earlier triple-moment proof). Thus a second flow-equivalent eligible host has the same uniform class when the first has it. Induced counts follow by inclusion-exclusion. The conditions require only the recovered aggregates, not special numerical parameter samples.

Local execution: rank56 kernel, all four sparse rows, all core cancellations, four conditional determinants and the final two-coordinate determinant verified exactly; PASS. Requires both earlier Agent11 checkers, NetworkX and SymPy. The unrestricted two-dimensional residual is an open target, not a claim of actual nonidentifiability.
