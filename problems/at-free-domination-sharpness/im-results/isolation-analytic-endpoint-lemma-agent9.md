# Analytic endpoint-resource lemma for isolation equality

**Agent 9, candidate companion strengthening, 2026-11-30.** This replaces the computational endpoint lemma in the [all-radius minimum-order proof](isolation-minimum-all-r-agent9.md) by a stronger analytic argument: for every r>=4, every AT-free graph with gamma_r=1 and iota=2r+1 has at least two extra vertices wholly supported by the first **four** vertices of a dominating geodesic, and likewise by its last four. The windows are disjoint for r>=4. Consequently the exact minimum order 6r+7 has an entirely analytic proof for r>=4; only the finite r=2,3 exclusions are needed for the general theorem. The previous independently executable finite reduction is retained as an alternative proof. Independent review pending.

## Normal form and exchanges

Use L=2r, a dominating-pair geodesic P=(v0,...,vL) through z=vr, and designated private edges Ui={ai,bi} at each vi, as in the all-radius proof. A vertex outside P has a nonempty P-neighbor index set. Each vertex of Ui has sole P-neighbor vi. All remaining outside vertices are extras. A P-neighbor index set has diameter at most two. A path between v0 and vL must dominate every vertex, not just isolate.

Suppose at most one extra has all its P-neighbors in W={0,1,2,3}. Call it e if present, and write S=N_P(e) for its nonempty index set. Call any outside vertex with some P-neighbor index >=4 *far*; every other outside vertex is in U0,U1,U2,U3 or is e. If we delete only indices in W from P, all other extras are automatically dominated by a retained P-vertex.

We repeatedly use the following exchange rules, each contradicting iota=L+1 if it yields an isolating L-set.

1. **Cross-edge support.** An edge between Ui and Uj with distinct i,j in W requires e to exist and S to be contained in {i,j}. Otherwise delete vi,vj and select a cross-edge endpoint. It dominates its own entire pair and at least one member of the other; all extras remain dominated. Both removed path vertices are dominated by retained P-vertices except possibly v0 when {i,j}={0,1}, in which case choose the endpoint in U0. At most one vertex remains undominated, so the set isolates.
2. **Two-pair exchange.** Delete vi,vj with distinct i,j in W and select an outside vertex w. If w dominates at least one member of each designated pair, e is selected or dominated, and either one whole pair is dominated or there are no cross edges between the two pairs, the residual private vertices are independent. All other vertices are dominated except possibly v0 when {i,j}={0,1}. In that exceptional case the exchange still works if w neighbors v0, or if all of v0's neighbors are dominated. Notice v0 has no far outside neighbor: such a neighbor would give a length-two shortcut to an index >=4. Thus in the exceptional exchanges below it suffices to cover U0 completely and dominate v1 and e (if adjacent to v0). These are all explicitly checked.
3. **Dominating bypass.** If a path from vi to vj, i<j, has only outside vertices as internal vertices, prepend the initial P segment and append the terminal P segment. The resulting v0-vL path must dominate every member of every skipped private pair Uk, i<k<j. Only the outside internal vertices can dominate such a pair. This also applies to paths starting v0 or v1 and using several outside vertices. Every bypass used below has distinct internal vertices, outside P.

Here and below a selected member of a designated pair dominates the whole pair (including itself). When we say a vertex *touches* a pair, it means it has a neighbor in that pair, or is itself a member of it.

For either x in U0, a shortest path to z has length between r-1 and r, hence at least three for r>=4. Write its first three steps as w1,w2,w3. At step s the following eligibility conditions hold:
- If w_s=vj is on P, then s<=j<=s+1.
- Otherwise all its P-neighbor indices lie between s-1 and s+2.

Indeed d(v0,w_s)<=s+1 and d(z,w_s)<=r-s, and d(v0,vj)=j, d(z,vj)=|r-j|. In particular w1 is in U0..U3 or is e (not on P because x has sole P-neighbor v0). Step 2 cannot be v0,v1 or any outside vertex with P-neighbor v0. Step 3 cannot be v0,v1,v2 or any outside vertex with P-neighbor v0 or v1. If an outside vertex u has distance at most two from v0, a far neighbor w must have maximum P-neighbor index exactly four: v0-u-w-vj has length at most four. If u has sole P-neighbor vi with i<=1, the same holds (or there is no far neighbor).

## Two preliminary boundary observations

(A) If u in U1 has no neighbors in U2 or U3 and is adjacent to a far vertex w, the far vertex has P-neighbor v4 and none of higher index, by the length-three path from v1 through u,w. The bypass v1-u-w-v4 must dominate U2 and U3. Hence w dominates both pairs. Whenever e is dominated by retained P after deleting indices 2,3, selecting w in their place isolates, contradiction. We use this for S={0} or {0,1}, where cross-edge support guarantees the required nonadjacencies and e is retained-dominated.

(B) Suppose |S|>=2, 0 not in S, and e is adjacent to x in U0 and to a far vertex w. Since e has distance at most two from v0, w has P-neighbor v4. The bypass v0-x-e-w-v4 must dominate U1,U2,U3. Here x has no cross edge to any of those pairs, by support. If e touches two of those pairs, a two-pair exchange selecting e would isolate unless S is exactly the two corresponding indices and e fails to dominate either pair completely (the only possible cross support). Therefore e touches at most two of the three pairs, and if it touches two, neither is fully dominated. If e touches at most one, w dominates both of the other two completely. If e touches exactly two, w dominates the third completely and touches each of the first two. In either case select w in place of two of indices 1,2,3, including a completely dominated pair. Since w neighbors e, the two-pair exchange isolates, contradiction. This excludes the far neighbor in this configuration.

## Exhaustion of the possible support S

If e is absent, U0 cannot have a cross edge to any other near pair. Nor can it neighbor a far vertex, since v0-x-w-vj would have length three with j>=4. Thus either endpoint-private vertex is trapped in its pair and v0, impossible.

### Case 1: |S|>=2 and 0 not in S

No U0 cross edge exists. Its only possible external outside neighbor is e.

If e neighbors both members of U0, it cannot touch any of U1,U2,U3: replacing v0 and that pair's path vertex by e would isolate by rule 2. For the deletion {0,1}, v0 is isolated, since both U0 members are dominated, v1 is dominated by v2, and e is not adjacent to v0. But some j in S is >=2. The bypass v0-x-e-vj requires domination of U1 by x or e, impossible. If e neighbors neither member, no radius path can leave U0 appropriately.

It remains that e neighbors exactly one member x of U0. The other member y must start its radius path y-x-e. At step 3, a far vertex is impossible by (B). A path vertex vj must have j>=3; then bypass v0-x-e-vj requires e to dominate U1 and U2 completely, so selecting e for indices 1,2 isolates. The remaining possibility is w in Uj for j=2 or 3 adjacent to e. If w has a cross edge to some skipped pair Ui, support forces S={i,j}. Both indices are positive. Selecting w in place of vi,vj would dominate e (its neighbor), both members of Uj and one of Ui, hence isolate. Thus w has no such cross edge. In the bypass v0-x-e-w-vj, e must dominate U1 completely. Since e also touches Uj, selecting e for indices 1,j isolates. All possibilities for step 3 fail.

### Case 2: |S|>=2 and 0 in S

If |S|>=3 then S={0,1,2}; if S={0,2}, the same argument applies to e. The bypass v0-e-v2 forces e to dominate U1 completely. Any edge from e to U0 would permit selecting e for indices 0,1 (e neighbors v0 and dominates U1 completely), giving isolation. Hence e has no U0-neighbor. If |S|>=3 there are no cross edges at all among near designated pairs. If S={0,2}, a cross edge between x in U0 and w in U2 permits deleting v0,v2 and selecting w. Only e and the other U0 member might remain undominated; they are nonadjacent since e has no U0-neighbor. This isolates. Thus U0 cannot escape in either case.

Now S={0,1}. Cross edges near the endpoint can only run between U0 and U1. If e neighbors U0 and some member w of Uj, j>=2, then j<=3 since e neighbors v0. The bypass v0-e-w-vj forces e to dominate U1 completely (w cannot have a cross edge to U1). Selecting e for indices 0,1 isolates. Thus e cannot connect U0 to any higher pair. It has no far neighbor because it neighbors v0. By (A) no U1 vertex has a far neighbor either. The first radius step from U0 is in U0,U1 or e; step 2 must be in U1, since e and U0 have P-neighbor v0, no path vertex of eligible index is adjacent, and all higher-pair/far options were excluded. A U1 vertex has no eligible neighbor for step 3. Contradiction.

### Case 3: S={0}

Near cross edges can only involve U0. If x in U0 neighbors w in Uj with j>=2 (necessarily j<=3), bypass v0-x-w-vj forces x to dominate U1 completely, since w cannot have a cross edge to U1. Selecting x for indices 0,1 isolates: x covers both U0 and U1 completely and neighbors v0; at most e is residual. Similarly if e neighbors U0 and some Uj with j>=2, bypass v0-e-w-vj forces e to dominate U1 completely, and selecting e for indices 0,1 isolates. Neither U0 nor e can have a far neighbor, and (A) excludes far neighbors of U1. The same eligibility argument as in Case 2 forces step 2 in U1 and then no eligible step 3.

### Case 4: S={3}

Any outside escape from U0 must go to a vertex w in U3 or to e, by cross support and the geodesic bound on far neighbors. The bypass v0-x-w-v3 requires w to dominate U1 and U2 completely (x cannot touch them). Selecting w for indices 1,2 isolates: e is selected or dominated by retained v3. Contradiction.

### Case 5: S={2}

A cross edge x-w between U0 and U2 forces w to dominate U1 completely by bypass v0-x-w-v2. Selecting w for indices 1,2 covers both U1 and U2 completely, leaving at most e residual; it isolates. Thus no such cross edge exists.

The only possible escape from U0 is via e. If e neighbors a member x of U0, bypass v0-x-e-v2 forces e to dominate U1 completely. Selecting e for indices 1,j would isolate if e touches Uj for j=2 or 3. Thus e misses U2,U3. If e neighbors both U0 members, selecting e for indices 0,1 isolates: U0 and U1 are fully covered, v0 is isolated if undominated, and v1 is dominated by v2. Hence e neighbors exactly one U0 member x. The other y must start y-x-e, and step 3 must go to a far vertex (e's sole path neighbor v2 is ineligible, and U2,U3 are missed). Such a far neighbor w has P-neighbor v4 since e is within distance two of v0. Bypass v0-x-e-w-v4 forces w to dominate U2,U3 completely. Selecting w for indices 2,3 isolates, since e neighbors w. Contradiction.

### Case 6: S={1}

Let B=U1 union {e}, a three-vertex set all of whose members have sole P-neighbor v1. First, no u in B neighbors w in U3: bypass v1-u-w-v3 forces u to dominate U2 completely (w cannot have a U2 cross edge). Selecting u for indices 2,3 isolates, with e selected or dominated by retained v1.

If u in B neighbors a far vertex w, its maximum P-neighbor index is four. Bypass v1-u-w-v4 forces w to dominate U3 completely, and U2 must be dominated by u,w together. If w touches U2, selecting w for indices 2,3 isolates (e is retained-dominated). Hence w misses U2, and u dominates U2 completely. In particular every B vertex having a far neighbor also has a U2-neighbor.

Let B_L be the B vertices adjacent to U0; let B_R be those adjacent to U2 or a far vertex. These are disjoint: a vertex touching U0 and U2 could replace v0,v2, because there is no U0-U2 cross edge, e is retained-dominated, and v0,v2 are dominated by retained path vertices. This isolates. The far-neighbor implication gives the claimed disjointness.

A radius path from any x in U0 cannot start via its mate y: step 2 would have to enter B_L, which has no eligible neighbor for step 3 (no U2 or far neighbor, no U3 neighbor, sole path neighbor v1). Thus it starts at some u in B_L. Step 2 must be a B vertex q, and step 3 eligibility requires q in B_R. Consequently each member of U0 has a *useful* neighbor in B_L, one adjacent to some B_R vertex.

No useful u can neighbor both U0 members. If u is in U1, selecting u for indices 0,1 covers U0 and U1 completely, leaving at most v0 and e undominated; v0 is isolated and not adjacent to e (e's sole P-neighbor is v1). If u=e, usefulness implies e has a neighbor in U1, since B_R is disjoint from B_L. Selecting e for indices 0,1 covers U0 completely and at least one U1 member; again v0 is isolated and the set isolates. Hence the two endpoint-private vertices require two distinct useful B_L vertices. Since |B|=3 and B_R is nonempty and disjoint, B consists of exactly those two B_L vertices and a single q in B_R. This q has a U2-neighbor, by definition or the far-neighbor implication.

Finally delete v0,v1,v2 from P and add x (either endpoint-private vertex) and q. The three deleted path vertices are dominated by x,q,v3 respectively. U0 is fully covered by x. B has at most one residual vertex, which belongs to B_L since q is selected and x touches B_L. U2 has at most one residual vertex because q touches it. No B_L vertex neighbors U2. Every other designated pair and every other extra is dominated by retained P. Thus the residual graph is edgeless and the resulting L-set isolates, contradiction.

This exhausts all nonempty S of index diameter <=2 in W.

## Consequence

At least two extras have all their P-neighbors in {0,1,2,3}; reversing P proves at least two wholly in {L-3,L-2,L-1,L}. These windows are disjoint for L>=8, and P dominates every extra, so no extra can be counted twice. There are at least four extras, giving n>=3(L+1)+4=6r+7 for every r>=4. The analytic construction attains equality.

For r=2 and r=3 use the eight finite UNSAT exclusions already preserved in the [minimum-order proof](isolation-minimum-all-r-agent9.md). Thus no finite check for the endpoint lemma or for r=4,5 is necessary in this strengthened proof. The original finite reduction remains independently reproducible. This is not a new original-solution count.
