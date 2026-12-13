# Odd unit-site one-path obstruction, including incoming holes (Agent 11)

2026-12-13, issue [#4873](https://github.com/FlareZ123/sniper/issues/4873). This strengthens [A11 colour flow](agent11-paired-colour-flow.md) and A36's clean-unit word lemma. Author-level finite lemma with explicit exhaustive Python computation; independent Lean native evaluation also reproduced the coarse table locally. No new complete mask refutation or original-problem count is asserted at this checkpoint.

## Statement

Let v be a unit-deficit site, q_v=4, with at most three incoming residual memberships (as in both remaining K=4 partitions). Let a be the number of incoming asymmetric residual memberships (holes in K5 groups), b the number of mutual residual holes (holes in R_v). Let u_v be the actual unmatched-tag count of the all-centre paired graph. If u_v=0 then all positive good label capacities must pair equally and t_v is even. For a+b<=2 the only possible (a,b) is (1,0).

Suppose t_v is odd and u_v=2. In the mixed three-site partition a+b<=2. Then necessarily b=0 and a is 1 or 2. Exactly one ordinary residual-to-K5 cross occurs, there is no RR edge, no outward anomaly, and the sole path has exactly one inward red tag. All a holes are in one damaged K5 group, whose 5-a good leaves are entirely on the path. Write A for that group, B for an undamaged group, R for the residual clique. Up to reversal, the words (with all ordinary steps backward, toward the left sink) are precisely the following necessary options:
- a=1: A B A B A R A (length 7);
- a=2: A B A B A R or B A B A R A (length 6).

The cross from the unique residual path leaf goes into B. In the first case both tag source leaves lie in A; in the second at least one lies in A. In particular every odd unit site of the mixed partition without incoming holes, or with a mutual hole, needs at least four actual tags.

These conclusions concern the real paired graph, not a bounded host order. They are necessary, not sufficient, for a host.

## Proof of finite reduction

Use the all-centre paired geometry and colour duality of A128, A36 and [A11](agent11-paired-colour-flow.md). Label the good residual leaves R, capacity 4-b, and each actual K5 group by its label, capacity 5 minus its asymmetric holes. Every capacity is positive. Consecutive path labels differ (paired leaves do not conflict). Each cycle alternates two labels, at least three visits per label, with equal capacities left after the sole path is deleted. This follows from the ordinary step-two direction on cycles and the fact that a K5 group cannot have an outgoing ordinary step to another group; for a clique residual row no pure single-label cycle is possible. A label cannot belong to two cycles, since capacity <=5. Thus the remainder of each label is in {0,3,4,5}, with an even number of each positive remainder; t_v mod 2 equals the number of exhausted labels mod 2. For u=0, matching R to a K5 requires a>=b+1, the other holes must also pair, which yields the stated possibilities for a+b<=2.

For a path w_0,...,w_(n-1), choose k in [0,n-2] so step-two arrows are forward at j<k, backward at j>=k. The two sinks are w_k,w_(k+1). Every ordinary step stays in its label or goes R to a K5 group. An anomaly is possible only at an outward endpoint and goes to a different label (including a residual target if that site is outgoing-only; do NOT assume it is nonresidual). Its target is another deficient site which is good at this centre. A path has at most two anomalies. After deleting the possible two anomalous endpoint sources, each parity strand converges by ordinary steps to one sink and hence uses at most one K5 label, since a K5 group cannot be left by an ordinary step. Therefore the path has <=12 K5 positions (two main groups of at most five each, plus two anomalous endpoints), <=4 residual positions, and n<=16. At most four positive labels are used; assign canonical labels by first occurrence.

Let c_l,c_r be the red indicators of the two stubs of the sink edge. Each internal sink has red stub (its other stub is blue). If both red, RR contributes H=1 and exactly one sink label is R. Otherwise H=0. Only this edge can be RR. Let X count ordinary R-to-K5 crosses; X+H<=2 by the distinct external-slot charge in the A11 colour-flow theorem. The endpoint red-tag indicator is 1-c at a sink endpoint and equals its anomaly flag at a nonsink endpoint. A blue-blue sink edge is possible only for n=2; the two red tags are companions and do not count as inward. For n=1 use a singleton with zero crosses, RR, anomalies and inward tags. These conditions may be a relaxation but are all necessary.

The linked Python program exhausts n=1,...,16, every split, endpoint anomaly flags and sink colours, canonical words with capacities, every allocation of the at most three asymmetric holes to visited K5 labels or unvisited damaged labels, and parity of every remaining capacity. Unvisited undamaged groups need not be enumerated: their capacity five may be paired by adding an arbitrary number of further capacity-five labels. This relaxation retains all actual paths and fixes the exhausted-label parity. In the mixed case the odd profiles are:

| (a,b) | possible (X,H,anomalies,inward red) |
| --- | --- |
| (0,0) | none |
| (0,1) | (0,1,2,0), only n=7, three residual positions |
| (1,0) | (1,0,0,1), only n=7, one residual position |
| (0,2) | (0,0,1,1), (0,1,1,0), (0,1,2,0), (1,0,1,1) |
| (1,1) | (0,0,1,1), (0,1,1,0), (1,0,1,1) |
| (2,0) | (0,0,1,1), (1,0,0,1), (1,0,1,1) |

In a three-site host the number of other good sites is at most 2-a-b. At (0,1), the required two anomalies target positions 2 and n-3=4, distinct good sites, but only one is available. At (0,2),(1,1) no anomaly target is available at all. For (2,0) discard the anomalous profiles. The remaining no-anomaly canonical words and their capacity witnesses, explicitly checked by the script, give exactly the three asserted shapes. An odd site cannot have u=0, and all u are even, giving the strengthened lower bounds.

## Reproduction and limitations

Run `python im-results/unit_path_profiles11.py` from the problem directory. The script asserts the complete coarse odd-profile table and all the no-anomaly shapes/holes for a+b<=2, also returns the all-cycle capacity possibilities. Independent Lean evaluation (4.36.0-rc2) locally checked the same coarse implications using native_decide, not a kernel-only certificate; the executable finite enumeration and graph-to-word proof are the present evidence. The word reduction inherits the cited graph geometry, which still needs independent review. This is a new local structural result applicable to the anomalous mixed masks, not a solution to Problem 41 or the full K>=O conjecture.

Next: impose these profiles and the exact per-centre colour-flow equality in the existing A36/A127 projection; obtain checked SAT refutations for previously open masks.
