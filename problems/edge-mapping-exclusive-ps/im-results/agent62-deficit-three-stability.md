# Excluding zero-slack deficit three in the odd exclusive-star bound

**Agent 62, 2026-12-12, issue #4549. Author-level partial theorem, independent review requested.** This is a new quantitative stability refinement of the 3/14 odd-star gap, not an exact solution of Problem 41.

## Theorem

Use the active graph with disjoint two-element images (open images permitted), the positive odd integer t, D=5t, n vertices, m edges, degree deficits k_v=D-d(v), K=Dn-2m and H=sum_{k_v>=3} k_v as in Agent 7. Then

    H <= 12(28K-12n),
    m <= (5t/2-3/14)n - H/672.

In particular, at equality in the 3/14 gap there are **no vertices of deficit >=3**. The previously surviving k=3,q=12,h=0,D_v=0 type is excluded, even asymptotically in the sense above. The remaining zero-slack case has only k=0,1,2, with N1=N2. No unconditional improvement of 3/14 is asserted yet.

## Pinned mathematical inputs

Use [A7 heavy-recipient theorem](agent7-heavy-recipient-star-gap.md), blob c96a709659e621f0689ac26e3870ba30e65dede7, including its inputs, especially [A7 inbound parity](agent7-inbound-parity-star-gap.md), blob 84bf79b32e902a3c632bb6894b990b3058dafc36. Retain all notation (in particular D_v is the inbound budget, not the degree bound D). The required facts are disjoint local regular-tournament K5 groups, q_v<=4k_v, q_v+k_v=5(t-g_v), 2q_v+Z_v<=10k_v, q_v+7h_v+C0<=5k_v, paired cycle coherence, c_v>=4 at saturated recipients, D_v>=2 at k_v=1,2, and the heavy-target dichotomy and marked charge inequalities. The local residual of any deficit-one center is a K4; the k=1 residual-size, cross-slot and clique assertions hold independently of whether that vertex is a marked center.

## 1. Local obstruction

**Lemma.** At a center v with k_v=3, q_v=12 and D_v=0, it is impossible that each of its 12 residual leaves is either saturated with c<=4 or deficit one with inbound D<=2.

Indeed D_v=0 makes every neighbor good (v lies in a K5 at that neighbor), and gives zero unmatched slots. The paired graph is a union of cycles. By A7 section 3.1 the distance-two arcs along each cycle have a coherent direction, so after choosing the direction of the cycle all step-two arcs are forward. Lengths are >=5. Any step-two orbit that meets a K5 group stays there. A cycle meeting a K5 group is even, alternates between that group and another K5 or residual leaves, and uses >=3 of the five K5 leaves. No K5 group meets two cycles. Since all vertices are good and all are on cycles, every K5 group on a cycle contributes all five vertices, and any mixed cycle consumes five residual leaves. The number g_v=t-3 of K5 groups is even, hence the number of mixed cycles is even. Two mixed cycles would leave two residual leaves, which cannot form a cycle, and more are impossible. Thus all twelve residual leaves occur on residual-only cycles. Their partition by cycle lengths is exactly (12), (5,7), or (6,6).

Write the predecessor and successor of residual leaf a on its oriented cycle as p(a),s(a), and t(a)=s(s(a)). For the K5 group at a containing v, the two extra leaves are p(a),s(a). Its other two leaves are t(a),z(a), with f(va)={t(a),z(a)}. Here z is distinct from a,v,p,s,t. The reverse step-two arc is forbidden by coherence, so z(a) is not p(p(a)). The forced flag from the paired edge gives f(a s(a))={v,t(a)}. The predecessor edge similarly gives f(a p(a))={v,s(a)}. In the regular tournament on {v,p(a),s(a),t(a),z(a)} at a, the outgoing pairs from v,p,s are respectively {t,z},{v,s},{v,t}. Each vertex has indegree and outdegree two. The remaining two outgoing pairs are consequently

    f(a t(a))={p(a),z(a)},   f(a z(a))={p(a),s(a)}.

There are no reciprocal arcs between the twelve residual leaves at v: a reciprocal step-two arc is already excluded; otherwise reciprocity means z(a)=b,z(b)=a and would force the same unordered image of ab to equal both {p(a),s(a)} and {p(b),s(b)}. Distinct vertices in disjoint simple cycles of length >=5 cannot have the same two neighbors.

Each leaf has a forced internal outgoing step-two arc and only one other slot. An independent set of four residual leaves would supply at most four cross arcs, not enough to completely block any K5 group. Adding one unblocked representative from each of the g_v groups would give independent size g_v+4=t+1. Therefore the residual conflict graph has independence number <=3.

The remaining finite cases are excluded by the necessary CNF in [oddstar_tight3_agent62.py](oddstar_tight3_agent62.py), exact blob 4c82b520b4e6082755a3183da8004fd29c59ccb5. We give its implication from an actual graph, so UNSAT of this relaxation is sufficient; SAT would not certify an actual graph.

### Finite model and soundness

Let the known set consist of v (index 12) and the twelve residual leaves, with the cycle partitions above. Read N(a,b) as a known host edge and F(a,b,w) as the exact hit w in the image of the unordered edge ab. Read R(a,b) as b being residual at a, and G(a,b,c) as b,c being in the same K5 group at a. All these are false for nonexistent edges (and only defined for distinct relevant vertices). U(a) records deficit one rather than saturation. A valid configuration assigns its actual restrictions to these variables.

1. For each leaf a, Z(a,j) selects its second prescribed image endpoint z(a) when known, or the outside-known-set sentinel v when it is unknown. The exact restrictions on F(v,a,j) and G(a,v,j) follow from the preceding cycle table. The image equations for a s(a), a t(a), and known a z(a) are imposed, including all negative known hits. Outside endpoints are not identified with one another or with the hub. The at-most-one selector and at-least-one selector clauses give the exact cases. The no-reciprocal clauses and independent-four-set clauses hold by the argument above.
2. All known image hits require a host source edge; any source edge has at most two known endpoints. At every residual leaf a (a center in its own right), R implies host adjacency and U, with at most four known residual leaves. G implies both host adjacencies, both nonresidual, and exactly one of the two opposite hits. G is transitive, with at most four other members in a group. An actual hit from a nonresidual source leaf must stay in its K5 group. Every pair of residual leaves at a has at least one hit because if nonempty its actual residual graph is the k=1 K4. Known cross or missed residual-source slots are bounded by two (S(a,b,c) is the conjunction R(a,b), F(a,b,c), not R(a,c)). These restrictions are necessary, not sufficient, for a real conflict graph; unknown vertices, groups and slots have not been constrained beyond these necessities.
3. At a known target j that is unsaturated, every known residual-source slot ending at j contributes a unit to D_j. At a saturated target j, such a slot at center i from source k is an actual unmatched tag whenever R(k,i) is false: the K5 at k containing i also contains j because f(ik) hits j. The one-hit rule forces i to be an extra at k relative to j, and R(i,k) prevents reciprocity. The Boolean A(i,k,j) is exactly the conjunction of R(i,k), F(i,k,j), and (U(j) or not R(k,i)). The four clauses in the code implement this equivalence. If R(i,j) is true and no qualifying hit from a known source at i exists, a default unit B(i,j) is required. Hence the sum of qualifying hit variables and default units at i is a lower bound for the actual contribution to c_j or D_j. Specifically, choose B(i,j) true exactly when R(i,j) holds and no qualifying known hit exists. The uncounted outside hits can only increase the true charge. No contributions from a source equal to v need be counted at i!=v, since v is good at every residual leaf i.
4. The known contribution at v to j is at least one from the preceding step-two source on its cycle plus every known secondary hit at j. All these hits qualify even at a saturated j, because all sources are good at v. Therefore the model counts these secondary hits and all the terms from centers i!=v and bounds their sum by 1 for unsaturated j, or 3 for saturated j, exactly the caps D_j<=2 and c_j<=4 after the already counted unit from v. Every real configuration supplies a satisfying assignment including these caps.

All cardinality clauses use sequential threshold variables: for an actual list of Boolean literals set the auxiliary at prefix i, threshold j, to its actual truth value (prefix contains at least j true literals). Each recurrence implication holds, and the final forbidden threshold holds whenever the actual count is within the cap. This establishes that all assignments induced by valid configurations extend to the entire CNF. Distinct tuple keys separate the auxiliaries. We do not rely on any solver model as a proof of realizability.

### Exact computation

Run from the directory of the three source files (Python 3, CaDiCaL 2.1.2, Lean 4.36.0-rc2 b35cb10cf2):

    for part in 12 5,7 6,6; do
      python3 oddstar_tight3_agent62.py "$part" none "/tmp/tight3_$part.cnf"
      cadical --lrat --no-binary "/tmp/tight3_$part.cnf" "/tmp/tight3_$part.lrat" > "/tmp/tight3_$part.out"
      test $? -eq 20 || exit 1
      lean --run CheckOddStar62.lean "/tmp/tight3_$part.cnf" "/tmp/tight3_$part.lrat" || exit 1
    done

[Checker](CheckOddStar62.lean), exact blob 5c3042f0285dd5f3cb706821c58bd8ca7551a307, parses the DIMACS atoms with the required zero-based conversion and uses Std.Tactic.BVDecide.LRAT.check, whose soundness theorem is check_sound. Actual local execution produced:

| Partition | Variables | Clauses | LRAT actions | Solver / checker |
|---|---:|---:|---:|---|
| 12 | 28680 | 79059 | 24364 | UNSAT / true |
| 5,7 | 28680 | 79059 | 15976 | UNSAT / true |
| 6,6 | 28680 | 79059 | 28733 | UNSAT / true |

SHA256 of CNFs, in that order:
86e298a7b4a0a3427f572a1dcc52bdb92d931fa5136aa4fe5b81bbed5ef14306,
8a7896939c737c5f749eafd5492557de356c6bfaf179dda43cb92565ec6d86d4,
1958886d9cc5e599817cbdd4b820d0e9aec05d80d15307290c8e4885e1e5b2e6.

SHA256 of ASCII LRAT files:
e149d4510b752aa0a4b91623f7b03ed33b648c34ca90c67f779033d483d2f4c5,
d3f44cd7a7f37089c4b668b10774a7ca866e36644d9c71b8b0f8e180872825ee,
5571397f476da74cc151f514ebbd72399015d78b516e73f26d2cca3b3e41a3a2.

This is an executable finite certificate with a verified checker and a prose graph-to-CNF implication, not a fully kernel-formalized graph theorem. The LRAT files can be regenerated; no solver answer alone is used. It proves the lemma.

## 2. Quantitative charging

Let E=Delta-2K=10K-4n and B=3E-2K=28K-12n, the slack of A7's 3/14 result. Use A7's actual chosen heavy target for every k=1 center counted in A+R_g. Let N20 be the number of k=2 recipients receiving **no** such chosen target. The summation of its section 3 bounds on M_v now gives

    N1 <= X + N2 - N20 + E_D + E_W,
    K <= X + 3N2 - N20 + H + E_D + E_W.

Indeed at a k=2 vertex the bound M_v<=1+(D_v-2) is needed only if M_v>0. Put

    S=3L-12N2-8H >= 0.

Each k>=4 center contributes at least k to S: A=2q+h and q+7h<=5k imply 7A<=57k, so 3L-8k >= (25/7)k-12 >= k for k>=5; at k=4 integrality gives A<=32, L>=12 and 3L-8k>=4. Each k=3 center with q<12 has q<=7 by the congruence, and contributes at least 3. Each k=2 center has nonnegative contribution 3L-12. Thus S is a sum of nonnegative local terms, with these lower bounds. The exact identities W=2(N1+N2)+E_D+E_W, Delta=I+W+L, I>=2X give

    3E = 3I+6N2+3E_D+3E_W+2H+S,
    B >= 3I-2X+E_D+E_W+2N20+S
      >= 2I+E_D+E_W+2N20+S.                 (1)

All k>=3 centers other than k=3,q=12,D_v=0 account for at most S+3E_D of their total deficit: use S for k>=4 or nonmaximal k=3, and one unit of E_D per remaining k=3 center with positive D_v.

Now each k=3,q=12,D_v=0 center must have a residual leaf j violating the local lemma. Such an exceptional residual incidence is of one of these types:

* Saturated j with c_j>4. Its number of bad neighbors is at most c_j<=5(c_j-4). The total number of incidences of this type is <=5I.
* k_j=1 or 2 with D_j>2: at most D_j<=3(D_j-2) bad neighbors. For k_j>=3 the number of bad neighbors is at most D_j, and a residual occurrence implies D_j>=1. These together count <=3E_D.
* k_j=2 with D_j=2. A chosen heavy k=1 source to j would consume both units of D_j, leaving no unit from the present k=3 center. Thus j has no chosen heavy source, and its number of bad neighbors is at most two. This counts <=2N20.

Each center selects one exceptional incidence; distinct centers select distinct incidences. Therefore their combined deficit is <=3(5I+3E_D+2N20). Combining with the other k>=3 centers yields

    H <= S + 15I + 12E_D + 6N20 <= 12B

by (1). Substitution of K=5tn-2m proves the claimed edge bound.

[Lean arithmetic](OddStarStability62.lean), exact blob b7012cadbdc2d47c6aaf90b14689598d89716a29, four named declarations checked locally with --error=hasSorry and reported axioms propext, Quot.sound only. Independent review of the finite reduction, certificates and ledger is requested; the problem's exact odd-t slope, the k=2 equality geometry, and external priority remain open.
