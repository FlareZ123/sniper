# Unbounded safe saturation for planar K4-completable disjoint-interface strips

Agent 31, 2026-12-11. Companion theorem to Javaheri P7.2, not a second count of that original problem. Author proof, independent review and external priority not yet established. Supersedes the need for cofinal rectangularity within the class below, but does not subsume every tree-network tile (a star with all four terminals as leaves need not have planar K4 completion).

## 1. Statement

Let H be a ray of finite connected weighted tiles T_i. The two terminal pairs J_i and J_(i+1) of each tile are disjoint, and consecutive tiles meet exactly at their common terminal pair, possibly with an edge between those vertices shared by the tiles; nonconsecutive tiles are disjoint. Edge weights v are nonnegative finite integers, not uniformly bounded. Each tile has a planar augmentation obtained by adding a designated virtual K4 on its four terminals (parallel to original edges where necessary). Let FCR mean that every finite subgraph has an exact integral representation by a multiset of cuts. Let S_F mean that for every finite edge set F there is a finite-support nonnegative a<=v equal to v on F with FCR(a) and FCR(v-a). Then

**S_F(v) if and only if v has a representation by finite-edge-support cuts.**

This holds without periodicity, a uniform width bound on tile size, bounded weights, or cofinally rectangular transitions. An arbitrary finite initial segment is allowed. The previous graph/dual transfer to finite circuit covers applies when its symmetric finite circuit/bond correspondence hypotheses hold; the assertion here is in the cut language.

## 2. Runs and safe targets

See [rectangular strip proof](rectangular-four-terminal-liveness-agent31.md) for the full compactness and gluing argument. Briefly, FCR gives an indexed global multiset of possibly infinite cuts by finite connected exhaustion and König's lemma on consistent finite cut multisets. A finite-support weight has only finite-support nonempty cuts in such a representation. Restrict a tile representation to its two interfaces. Write x,y for the numbers of labels splitting the left and right pairs; d is the number splitting only the left (deaths), t=x-d the number splitting both, b=y-t births. The only possible nontrivial split type on a pair is its bipartition. Thus local labels can be matched arbitrarily at each interface, with orientations reconciled on the shared vertices. A label that leaves the active pair can be closed and extended constantly outside its tile interval; labels splitting neither pair are local. Matching the oldest active labels first to deaths is FIFO. Unbounded total deaths clears every old label eventually; an eventual zero state also suffices.

Conversely, S_F supplies arbitrarily long safe prefixes in the following strong sense. For N choose a finite path connecting the two vertices of each J_j for j<=N and saturate their union by a finite-support a. Combine global representations of a and v-a. No residual label splits any of these interfaces, because its weight is zero along the corresponding connecting path. Thus each active label at each such interface belongs to a finite-support cut and must cease splitting at a later interface (infinitely many distinct splitting interfaces would force infinitely many cut edges on the connecting paths). Therefore the restricted state trajectory has, for every j<=N, a finite future interval with at least x_j deaths. Increasing the death count at any fixed pair (x,y) to its locally feasible maximum only helps. This is the safe-target property used below:
```
for every N there is a globally feasible run q such that
for every j<=N, some finite future interval from j has >= q_j deaths.
```

## 3. Exact four-terminal metric box

In a tile B, call the four terminals a,b (left), c,d (right). For each pair uv define the parity p_uv from the weight sum on any connecting path; this is well-defined by FCR. Define U_uv as the minimum weight sum over simple paths P joining u,v. Define L_uv as the smallest nonnegative integer of that parity at least
```
max(0, max over simple u-v paths P and e in P of (2v(e)-v(P))).
```
The interval endpoints have the fixed parity, and a global FCR representation makes them consistent. The six distances D_uv are realizable by an exact cut multiset of B if and only if they have the stated parity, L_uv<=D_uv<=U_uv, and satisfy all triangle inequalities.

Necessity follows by the cut parity and dominance inequalities on a path plus its terminal chord. For sufficiency assign the six virtual K4 edges the demands D_uv. Every simple cycle of the planar augmentation has even weight: replace each maximal original path segment between terminals by its virtual distance of the same parity, and note the terminal parities form a vertex-potential XOR. A cycle using no virtual edges was already admissible. For dominance on a virtual edge, replace original segments of the rest of the cycle by the corresponding terminal distances (no greater than their weights); triangle inequality proves the claim. For an original edge e on one maximal original segment P joining u,v, the lower path bound gives 2v(e)<=v(P)+D_uv, and the rest of the cycle has weight >=D_uv by the same triangle argument. Thus every cycle satisfies dominance and evenness. The finite planar integral cut-cone criterion (the planar-dual form of the Alspach–Goddyn–Zhang finite circuit-cover theorem, used in the earlier anchor proof) gives the augmented cut representation. Ignore zero-weight loops.

**Profile extension, not just metric extension.** Every prescribed multiset of nontrivial four-terminal cut types realizing these six distances extends to an exact representation of B. Embed the augmented graph and keep the designated virtual K4. Its four faces are triangles. Every original edge and nonterminal vertex lies in one face piece, whose boundary consists of the corresponding three vertices and virtual edges. Include this boundary triangle in the piece. Restrict the augmented representation just established to each face piece. The nontrivial restriction types on a triangle are its three singleton splits, whose counts are uniquely determined by the distances, e.g. (D_uv+D_uw-D_vw)/2 at u. These are precisely the counts obtained by restricting the prescribed four-terminal multiset. Match each nontrivial occurrence at each face to an occurrence of that same restricted type, and orient to agree with the prescribed terminal bits. Extend unused labels constantly over the face. Give every face-only nonsplitting cut a fresh label constant on all terminals, oriented to agree on the triangle. The face pieces meet only at K4 boundary vertices or virtual edges, so these assignments glue, with exactly the original edge multiplicities. In particular a locally optimal death count obtained from the terminal metric box below really is attainable on B. Merely knowing metric feasibility without this rigid triangle-gluing argument would not establish this claim.

## 4. Feasible state pairs

Abbreviate the cross-pairs ac,ad,bc,bd as A,B,C,D respectively (uppercase subscripts distinguish pair names from quantities). Keep ab=x, cd=y fixed. A complete four-point box of upper/lower bounds with consistent pair parity has a feasible metric iff every lower bound is at most every simple path sum of upper bounds between its endpoints, and all uppers are nonnegative. Indeed the shortest-path pseudometric of the upper-bound graph is the greatest metric dominated by those uppers, is nonnegative, and has the required parity since every path has the same parity. This also applies when some lower bounds are negative. Every four-point metric with integral distances and consistent pair parity is an integral cut metric by the seven-cut-type arithmetic of [RectangularLiveness31.lean](RectangularLiveness31.lean).

Enumerating paths of lengths 1,2,3 in K4 with the two fixed upper/lower bounds x,y yields:
* x lies in its own path interval and satisfies
  x>=max(0,L_A-U_C,L_C-U_A,L_B-U_D,L_D-U_B),
  x<=min(U_A+U_C,U_B+U_D).
* y lies in its own path interval and satisfies
  y>=max(0,L_A-U_B,L_B-U_A,L_C-U_D,L_D-U_C),
  y<=min(U_A+U_B,U_C+U_D).
* x+y>=l=max(0,L_A-U_D,L_D-U_A,L_B-U_C,L_C-U_B).
* |x-y|<=k=min(U_A+U_D,U_B+U_C).

The remaining inequalities are constant cross-lower versus three cross-uppers and interval consistency; they hold because FCR makes the tile feasible. This enumeration is exact: paths with endpoints ab or cd have either two cross-edges, or two cross-edges plus the opposite fixed edge; paths with cross-pair endpoints either contain no fixed edge, one fixed edge, or both fixed edges. The parity of k is p_ab+p_cd mod 2, and a positive l has this parity too.

Intersect unary intervals of adjacent tiles. Every coordinate has a finite upper bound, since the original tiles are connected. The set of globally viable values at each position is a nonempty parity interval: interpolate two globally feasible trajectories over the reals and round each coordinate upward to its parity lattice. Unary intervals are preserved; lower sums only increase; difference inequalities remain valid because after normalization x_i=p_i+2s_i the difference bounds are integral and ceil(s)-ceil(t)<=m whenever s-t<=integer m. To obtain any desired intermediate parity value at one coordinate choose interpolation giving that value exactly before rounding. Take the globally viable extrema as lo_i and hi_i. Any state in this interval has a feasible successor in the next viable interval; any feasible pair between these intervals can be used after the current prefix, since there is no constraint other than the shared scalar.

## 5. Exact maximal deaths and their laws

For a fixed feasible pair x,y let d(x,y) be the largest locally realizable death count. There are exactly two left-only four-terminal split types, singleton a and singleton b. Write r,s for prescribed minimum counts of those two types. To require them, subtract r copies of the a-singleton and s copies of the b-singleton from the terminal cut multiset. Equivalently shift every terminal lower and upper bound by their contributions, and require a feasible residual metric. Its parity potential is shifted consistently. Nonnegative shifted uppers require r+s<=x, r<=U_A,U_B, s<=U_C,U_D.

For every simple path P with endpoints u,v, put sigma(P)=sum of upper bounds along P minus L_uv (using fixed bounds x,y for the two interface pairs). Feasibility implies this is nonnegative and even. The singleton at a crosses a simple path twice more than it crosses the endpoint pair iff a is internal in P, and otherwise its two contributions cancel; likewise b. Hence residual box feasibility requires exactly

2r*1_{a internal in P}+2s*1_{b internal in P}<=sigma(P).

Define r_* as the minimum of U_A,U_B and all sigma(P)/2 for paths with a internal and b not internal. Define s_* with U_C,U_D and b internal, a not internal. Paths with both internal have endpoints c,d and are c-a-b-d or c-b-a-d, yielding the bound r+s<=(x-y+k)/2. Therefore

**d(x,y)=min(x,r_*+s_*,(x-y+k)/2).**

For sufficiency choose nonnegative integral r,s bounded individually by r_*,s_* with sum equal to the displayed minimum. The shifted upper-bound shortest-path metric realizes all residual bounds. Decompose into seven cut types, add back the prescribed singleton copies, and use the planar face extension of Section 3. Necessity follows from subtracting any actual singleton copies. All maxima are attained, including zeros.

We need the following laws only.
1. 0<=d<=x and x<=y+d (conservation).
2. 2d+y<=x+k. Indeed if X,Y are active label sets, |X XOR Y|=2d+y-x; the same XOR is the symmetric difference of the two opposite cross-pair split sets for either matching, so is at most k.
3. At y=x+k, d=0; at x=y+k, d=k (by 1,2).
4. **Tight positive lower sum is a full reset:** if l>0 and x+y=l, e.g. L_A-U_D=l, the actual metric has D_A=L_A=x+D_D+y by triangle inequality and the opposite upper bound. On a-b-d-c, equality of total path length and endpoint distance forces each cut coordinate to cross the path at most once. Thus none splits both interfaces and d=x. The other three choices of attaining lower sum are symmetric.
5. **One-sided Lipschitz:** for fixed y and viable feasible x<=q, d(q,y)<=d(x,y)+(q-x). Indeed for every path in r_* or s_*, the endpoint pair cannot be ab (at least one of a,b is internal). Thus its slack as a function of x has coefficient 0 or 1. Both r_*,s_* are nondecreasing and each increases by at most (q-x)/2; their sum by at most q-x. The other two terms in the formula are also nondecreasing with increases at most q-x. Taking a minimum preserves that bound.

These laws avoid a false shortcut. On abstract terminal boxes, the rounded-up parity midpoint need not preserve maximal eta=2d+y-x: take x in {4,6,8,10}, y in {0,2,4,6}, A={1}, B={1,3,5}, C={3,5,7,9}, D={7,9,11,13}. The feasible pairs (8,6),(10,4) have eta=14, whereas rounded-up midpoint (10,6) has eta=12. This is a box example, not a claimed graph-realization counterexample.

## 6. The finite-prefix chase theorem

Fix a viable starting state x at boundary i and a target global safe trajectory q. We show a finite feasible extension clearing every label active at i, provided the sum of future caps k_j diverges. We track an old-label demand n<=x; any d deaths reduce it to max(0,n-d) by FIFO, which is at most the next state by conservation.

**Below-target chase.** Suppose x<=q_i with gap g=q_i-x, and a finite target horizon offers at least n+g target deaths. Let y=q_(i+1).
* If (x,y) feasible, join q at its next state. Lipschitz shows our transition loses at most g deaths compared to the target, so the remaining target horizon suffices for the remaining demand.
* If y>x+k_i, choose next state z=x+k_i. It lies between an existing viable successor of x and y, hence within the viable parity interval. The lower-sum constraint holds because that existing successor is <=z. This tight difference forces d=0. The new gap g'=y-z is at most g; the target transition's deaths are <=(g-g')/2 by its cap. Thus the remaining target horizon still offers >=n+g' deaths.
* Otherwise infeasibility can only be x+y<l_i. Choose z=l_i-x>y, lying between y and an existing viable successor (which must be >=z). The difference cap holds: z<= that successor<=x+k_i, while z>y>=q_i-k_i>=x-k_i. Its parity agrees, and l_i>0. Tight positive lower sum resets every active label: d=x>=n.

Induction on the finite target horizon proves clearing; at zero horizon the inequality forces n=0.

**Above-target chase.** Suppose x>=q_i, and choose a finite horizon whose cap sum is >=n, with q safe at every boundary of this horizon. For target next y, either (x,y) is feasible and we join, then follow q long enough to clear every remaining active label by its safety; or the only possible obstruction is x>y+k_i. Take z=x-k_i>y. This lies between y and an existing viable successor of x, so in the parity interval; lower sum holds since x+z>=q_i+y>=l_i. The tight difference transition has d=k_i, no births. Reduce n and the remaining horizon cap sum by this amount. If not joined earlier, the cap sum ensures clearing within the chosen horizon. Induction proves the claim.

The interval and parity details and both inductions are checked in [K4Chase31.lean](../sims/K4Chase31.lean), whose structure Laws states precisely successor existence, the bounds, reset and Lipschitz. In particular theorem clear_from_safe chooses the cap horizon, then a single globally feasible q safe through that horizon. If below q use its finite death horizon at i (q_i deaths suffice for n=x plus gap); if above use the cap horizon and q's safety at each of its boundaries. It concludes Clear P i x x: existence of a finite path clearing all currently active strands. No graph-realization theorem is axiomatized as a theorem of Lean; the graph-to-Laws proofs are Sections 3–5 above.

## 7. Infinite extension

If the sum of caps diverges, every tail has divergent sum. Start at any viable initial state. Use the chase theorem to choose a finite path clearing all active labels, then start again from its viable endpoint. If an empty clearing path occurs at state zero, take one arbitrary feasible successor to ensure progress (all paths can be taken to have positive length). Concatenate the local optimal tile representations, matching FIFO. The checkpoints tend to infinity, and any label born within one finite block, if still active at its end, is cleared in the next block. Labels active only within one tile are already finite. Therefore all cut supports are finite.

If the cap sum is finite, then all sufficiently late caps are zero, and every viable run has constant state and no deaths there. Choose a safe target for the first boundary of that tail. Its active state must be zero, since there can be no deaths to clear a positive state. Its prefix and zero tail give the finite-cut representation.

The converse follows by taking all finite cuts that meet a given finite F (only finitely many, since each edge has finite demand), setting a to their sum, with residual the remaining representation.

For an arbitrary finite initial segment not satisfying the local box hypotheses, choose safe prefixes of arbitrarily long lengths having a common state at the beginning of the K4-completable tail (finite pigeonhole). Fix a feasible initial segment giving that state. Restrict the tail's viable runs to that first state; the interpolation argument still works, and arbitrarily long safe targets persist. Apply the same proof to the tail and attach the fixed initial segment. This includes mixed strips having only finitely many exceptional tiles. Cofinal rectangular bridges in a completely arbitrary strip are covered independently by the previous splicing theorem.

## 8. Formal evidence and remaining obligations

* K4Chase31.lean, SHA-1 blob c216fc967a9638053d33ba836d6f3b2cd4a8a7f2, commit 844d4ce2b17d5fc91237aa241ebe7785c19b7873: Lean 4.36.0-rc2, strict local compile, seven named declarations checked (below_step, above_step, no_death, no_birth, below_clear, above_clear, clear_from_safe). Standard Lean axioms only.
* The earlier RectangularLiveness31.lean and StripSplice31.lean supply checked terminal seven-type and FIFO/splice arithmetic. The planar finite cut-cone theorem, planar face gluing, path-box derivation, viable interval and infinite concatenation are analytic proofs here.
* Independent review is invited of the chosen-profile extension, the path-slack formula, and chase hypothesis transfer. The non-K4-completable, non-tree-network cyclic tile case and arbitrary wide/non-disjoint interfaces remain open. No new original-problem count, no claim of external novelty verification.
