# Three-marker confinement and the last eighteen m=3 profiles

Agent 52, 4 December 2026. **Analytic partial theorem, conditional on the existing odd-matching reduction and its exact residual-profile certificates; independent review and priority pending.** No original-solution count increment.

## Result

Every remaining three-marker case of WOWII 384b is excluded. In particular, of the 1,672 profiles left by the preceding graph-CNF exclusions, precisely 18 (14 at h=21 and four at h=23) are eliminated here without a new SAT search. The remaining 1,654 profiles have m=1 or 2, and any reduced counterexample has order at most h+3 ≤ 26.

The setting and notation are those of [the odd-matching minimal-tight cut theorem](odd-matching-switch-agent3.md) (input blob cbf52b07e0be803b42fb3acdcf4cf3a253c4d8c0) and [the sparse graph-CNF exclusions](odd-matching-graph-sparse-agent3.md) (input blob 72655e4b7b9b6749401dd5a48d893be231266bf7). The profile coverage check uses the exact preceding m=3 compact certificate (blob c0b91ccb66f0d9d508b3f069405e3ca3c164164f), not a newly assumed profile census.

## 1. Setup and elementary consequences

Let H denote the graph induced by the h high vertices of a reduced counterexample, h=2K−1. The m marker edges have disjoint endpoints P, and each has one degree-two low vertex completing a triangle; the remaining low vertex is the zero-triangle leaf. Write W=V(H) minus P, q=K−m, so |W|=2q−1. The high-vertex triangle labels T are distinct integers at least two; for W they count exactly triangles of H, and for P they count triangles of H plus one.

The baseline removable set consists of the m marker lows. A W-singleton adds one vertex; a marked-pair unit adds both endpoints and removes its low, for a net gain of one. A selection of units is feasible if every selected W vertex has at least two outside high neighbors and every selected pair endpoint has at least one outside high neighbor other than its partner. This suffices for removability in the original graph even ignoring the leaf. No q+1 units can be feasible in a counterexample.

Use the preceding minimal-tight, then minimal-heavy maximum cut A,B of W, with |A|=q, |B|=q−1. For a W vertex let i,c,e be its numbers of same-side W, opposite-side W, and P neighbors. On A, c≥i; on B, c>i. Tight means c+e=2. The A tight types are a=(1,2,0), u=(1,1,1), z=(2,2,0); the B tight type is b=(1,2,0). Non-tight vertices have c+e≥3, and are heavy if i+e≥2 (s on A, t on B), otherwise ordinary. We use the same letters for type counts.

All A ties (c=i) form a clique: two nonadjacent ties could both be flipped without changing the cut value, making the larger-side size exceed q. Every B heavy has an A-tight neighbor, since otherwise it can be added to A. If its cut margin is one, its A-tight neighbor must be strict (type a), since a B neighbor of an A tie has margin at least two (flip the tie and apply maximality to that B vertex). In particular when u=0 every A tight has e=0. When a+b=2 and u=0, the two degree-three tight vertices have distinct labels 2 and 3, so every other high vertex has label at least 4. Two z-tights are adjacent degree-four vertices, hence neither can have label 6: a clique neighborhood at one would force label 6 at the other. Thus when z=2 their labels are at most 5.

Call a marked pair A-confined if it has an endpoint p whose external high neighbors (all high neighbors except its partner r) are in A. Such p has a nonempty A neighborhood, since T(p)≥2. Fix one such p for every confined pair, and refer to r as its other endpoint. Distinct p endpoints of confined pairs are nonadjacent and have no B neighbors. B-confined is defined symmetrically.

## 2. Unconfined-pair blocker lemma

Assume u=0 and a+b=2. Select all A units and one non-A-confined pair k. Its endpoints each have an outside high neighbor. No A tight can fail because e=0. Thus a non-tight A vertex x must have c+e=3 and must be adjacent to both endpoints of k. The possibilities with c≥i are (i,c,e)=(0,0,3),(0,1,2),(1,1,2). The first two have degree three, which is impossible since labels 2 and 3 are occupied. Thus x has exactly one A neighbor, one B neighbor y and exactly the two endpoints of k as its P neighbors. It is an A-heavy tie.

If z≥2, this contradicts the clique of A ties because x has only one A neighbor. If z=1, x has the z-tight v as its sole A neighbor. Since v has no P neighbor, T(x)≤4: one partner edge, at most two edges from y to the pair, and at most one edge yv. As T(x)≥4, equality holds and yv is present. The degree-four vertex v has four high neighbors including x and y; among the other three neighbors x can be adjacent only to y. Hence T(v)≤1+3=4, but labels 2,3,4 are occupied. This is impossible. Accordingly all pairs are A-confined if z≥1.

If z=0, suppose two distinct pairs are not A-confined. Their blockers x,x' are different because each blocker has exactly two P neighbors in its own pair. They are adjacent ties and each is the other's sole A neighbor. Their P-neighbor sets are disjoint, so the same triangle bound T(x),T(x')≤4 holds (partner edge, two edges from the B neighbor to the pair, at most one edge to the other blocker from the B neighbor). Both labels would have to be 4, impossible. Thus at most one pair is not A-confined, and if such a pair exists then z=0 and it has a blocker x as described.

## 3. Two-confined-pair lemma (u=0)

For any distinct A-confined pairs i,j, select B and the two pair units (q+1 units). Every B vertex with c≥2 is safe. If a B vertex fails, then c=1 and i=0 (strict cut); its P neighbors must all be among the selected pairs. The confined endpoints p_i,p_j have no B neighbor, so e≤2. Degree at least three implies e=2, exactly r_i,r_j. This is a heavy B vertex of cut margin one; its unique A neighbor is a strict A tight of type a, which has no P neighbors. There can therefore be at most one edge among its three high neighbors, contradicting T≥2.

The selected p_i,p_j have outside neighbors in A. Thus some other endpoint, say r_i, has no outside high neighbor. It has no A neighbor and no interpair P neighbor outside {i,j}; the only possible external P neighbor is r_j, since p_j is confined. Also r_i has a B neighbor: otherwise its only possible high neighbors are its partner and r_j, and these two cannot be adjacent since p_i is confined; T(r_i)≤1. We conclude that r_i has no A neighbor, has a B neighbor, and is either B-confined or has exactly one interpair P neighbor r_j. Call such an endpoint a witness for the two-pair selection. This lemma holds without a+b=2.

## 4. Main theorem: three markers require s≥7 when u=0 and a+b=2

Assume m=3, u=0 and a+b=2. By Section 2 at least two pairs are A-confined.

### 4a. All three are A-confined

There must be a B-confined other endpoint. Indeed if none is B-confined, every witness from Section 3 has exactly one interpair neighbor and can witness only one of the three possible unordered pair selections. All three selections require witnesses; hence all three other endpoints must each have exactly one interpair neighbor. This is impossible by the handshaking lemma on three vertices.

Let r_i be B-confined. Apply Section 3 to the other two pairs j,k and choose a witness r_j, which has no A neighbor and has an outside neighbor in B (or the unselected r_k). In particular at least two of the three other endpoints have no A neighbor. Any A vertex with c=0 has i=0, and all its high neighbors lie in P. Among the P endpoints adjacent to A (the three confined endpoints and at most one other endpoint) there is at most one edge, a partner edge. Such a vertex would have T≤1. Thus every A vertex has c≥1.

Suppose p_i,p_j share an A neighbor x. Select A minus x together with the two pairs i,j, for q+1 units. The confined endpoints have outside neighbor x and r_i,r_j have outside B neighbors. A selected vertex v with c≥2 is safe. A failing A vertex must therefore have c=1, i≤1, and all P neighbors selected. Since r_i,r_j have no A neighbors, these P neighbors lie among p_i,p_j. Those endpoints are nonadjacent and have no edges to the unique B neighbor of v. The possible sole own-side neighbor accounts for at most three triangle edges, so T(v)≤3. The vertex v is not one of the degree-three tights of label 2 or 3 (A tights have c=2 when u=0), a contradiction. Thus the A neighborhoods of p_i,p_j are disjoint.

For any confined endpoint p whose partner has no A neighbor, T(p)=1 plus the number of edges in its A neighborhood. Any nonheavy A neighbor of p is ordinary with i+e≤1 (tight vertices have e=0), so it has no internal A edge. Writing X for the heavy A neighbors of p, we have T(p)≤1+binom(|X|,2). Both p_i,p_j have labels at least 4 and their labels are distinct, so each has at least three heavy neighbors and one has at least four. Their neighborhoods are disjoint; hence s≥7.

### 4b. Exactly two pairs are A-confined

Write i,j for the confined pairs and k for the remaining pair. Section 2 gives z=0 and a blocker x of k with c=i=1,e=2. The clique of ties implies no A vertex has c=0: it would be a tie with no A neighbor, hence not adjacent to x.

By Section 3 choose r_i having no A neighbor, having a B neighbor, and having no P neighbor in k. We claim r_j has a neighbor in B or in k. Otherwise it must have an A neighbor: without one, its only possible high neighbors would be its partner and r_i, which are nonadjacent, giving T≤1. Select B together with pairs j,k. All four selected endpoints have an outside A neighbor (both endpoints of k are adjacent to x). A B vertex can fail only with c=1,i=0 and all its P neighbors selected; the two endpoints of j have no B neighbor under the supposition, so degree at least three forces e=2, both endpoints of k. This is a B heavy of margin one with a strict A-tight unique A neighbor, which has no P neighbors. Its label is at most one, impossible. Hence this selection would be feasible, proving the claim by contradiction.

If p_i,p_j share an A neighbor y, select A minus y with pairs i,j. Both confined endpoints have y outside, r_i has B outside, and r_j has B or k outside. A selected A vertex v can fail only with c=1, i≤1, all P neighbors selected. These P neighbors are among p_i,p_j,r_j, with at most one edge between them (the partner edge p_jr_j); the sole B neighbor can be adjacent only to r_j among these. If i=0, T(v)≤2. If i=1, v is a tie. The blocker x is safe because its two P neighbors are in k outside the selection. For v≠x, the clique of ties forces its unique A neighbor to be x, which has no P neighbors in the selected pairs. Thus T(v)≤3 (at most one P-P edge, one B-P edge and one B-x edge). Again v is not a degree-three tight, contradicting its label at least 4. Therefore p_i,p_j have disjoint A neighborhoods.

Let X,Y be their heavy A neighborhoods respectively. The blocker x belongs to neither, as its P neighbors are in k. For p_i, T(p_i)≤1+binom(|X|,2). For p_j, T(p_j)≤1+binom(|Y|,2)+|Y|: the additional triangles using its partner r_j require a common A neighbor, which must be heavy since it has at least two P neighbors. Distinct labels at least 4 give |X|≥3, |Y|≥2, and (|X|,|Y|)=(3,2) is impossible because both labels would equal 4. Thus |X|+|Y|≥6; adding x outside both sets proves s≥7.

## 5. The exceptional profile

The only remaining profile outside the main theorem is (a,u,z,b,s,t)=(0,0,2,1,3,4), at h=21. Every unconfined pair still needs a blocker as in Section 2 before the degree-three exclusion. A blocker with c=0 is a tie with no A neighbor, impossible because of the two z-ties. A blocker with c=i=1 would have to be adjacent to both z-ties, impossible. Thus any blocker has (i,c,e)=(0,1,2) and degree three, with T≤3. Since the B tight consumes one of the labels 2,3, at most one such blocker can exist; its P neighbors are exactly its own pair. Hence at least two pairs are A-confined.

The z-tights have labels at most 5. If exactly two pairs are A-confined, the blocker and the B tight consume labels 2,3, and the z-tights must have labels 4,5. Section 3 gives one confined endpoint whose partner has no A neighbor, so its label is at most 1+binom(s,2)=4. All available labels 2 through 4 are occupied, a contradiction. If all three pairs are A-confined, the handshaking argument of Section 4a (which did not use a+b=2) gives two confined endpoints whose partners have no A neighbors. Their labels are each at most 4. Together with the B tight of label ≤3 and the two z-tights of label ≤5, this gives five distinct labels from the four integers 2 through 5, again impossible.

## 6. Exact coverage and scope

The prior graph-CNF results already close m=3 at h=13,15,17,19. The following are the remaining rows of the exact prior compact m=3 certificate, grouped by h; tuple order is (a,u,z,b,s,t).

| h | residual tuples |
|---|---|
| 21 | (0,0,1,2,5,2); (0,0,1,2,6,2); (0,0,2,1,3,4); (0,0,2,2,5,3); (1,0,0,1,5,2); (1,0,0,1,6,2); (1,0,1,1,3,4); (1,0,1,1,4,3); (1,0,1,1,4,4); (1,0,1,1,5,3); (2,0,0,0,4,4); (2,0,0,0,5,3); (2,0,0,0,5,4); (2,0,0,0,6,4) |
| 23 | (1,0,1,1,4,4); (1,0,1,1,5,3); (2,0,0,0,5,4); (2,0,0,0,6,4) |

Seventeen satisfy u=0,a+b=2,s≤6 and are excluded by Section 4. The remaining tuple is excluded by Section 5. The [coverage checker](../sims/check_three_marker_confinement_agent52.py) reads the pinned compact certificate using the existing profile iterator, verifies its Git blob hash and exact byte consumption, and asserts these tuples and the partition 17+1. It is not a replacement for checking the preceding profile certificates, nor is it a formalization of the analytic proof.

The original conjecture is not resolved. One- and two-marker profiles remain; the confinement and two-pair selection lemmas furnish constraints for the latter. The result is a stronger necessary condition on reduced counterexamples, not an independently reviewed original proof.
