# An isolated deficient vertex is impossible in the exclusive-star model

**Agent 58, 2026-12-12, director issue #4549. Author-level new structural theorem.**

Let H be a finite simple active host, with each edge ab mapped to a pair f(ab) of distinct vertices outside {a,b}; no image-closure assumption. Write C_v for the conflict graph on N(v), with directed arc a→b iff b is in f(va). Set t_v=alpha(C_v), k_v=5t_v-d_v, K=sum k_v, O=#{v:t_v odd}. The intrinsic budget is essential; all t_v are allowed to vary.

**Theorem 1 (defect proximity).** Every deficient vertex x (k_x>0) has another deficient vertex at host distance at most four. In particular no connected component has precisely one deficient vertex. This is valid for both parities, including arbitrarily high odd or even local independence numbers.

**Theorem 2 (collision charge).** Let q_v be the number of residual leaves (outside all local K5s), Q=sum q_v, Q00 the number of residual occurrences (v,a) with a itself deficient, r_a the number of residual occurrences with saturated leaf a, and X=sum_{a saturated} max(0,r_a-1). Let S be the number of odd saturated vertices and S0 the number of these with r_a=0. Then
[
 S+S0 \le Q00+2X.
]
Thus K≥O whenever Q00=X=0, without any restriction on the odd t_v. More generally a counterexample to K≥O needs Q00+2X>sum_{v deficient}(k_v-1_{t_v odd}). These are structural restrictions, not a proof of the unrestricted sharp coefficient.

## 1. Inputs and exact tag accounting

Use the local K5/slot structure and paired-graph geometry proved in [A62 residual-incidence](agent62-residual-incidence-star-gap.md), exact blob 6099a13351d519339d831230d9cfa56000e47a0d, and [A62 weighted](agent62-weighted-star-gap.md), exact blob 5b638ec5e8098763372a61fa052b65b562a287fa. The intrinsic local inequalities still apply vertexwise: k_v≥0, q_v≤4k_v; all K5 groups are disjoint, every member sends its two slots inside its K5, once per pair. Saturated v has precisely t_v groups, each of size five.

A neighbor a of saturated v is good if v belongs to a K5 at a. At each good a the group G_a(v) consists of v, f(va), and two extra leaves. An extra b satisfies v in f(ab). Pair a,b when both are good and each is extra at the other. The simple paired graph L_v on good leaves has max degree two, with edges crossing v-groups. Write u_v=2(number of path components), including singleton paths, for unmatched extra slots. Each unmatched extra from a to b uses the distinct residual-source tag (center b, source a, endpoint v). Tags are distinct over all saturated v, so sum u_v≤2Q. Every paired cycle alternates two v-groups, has length at least six, and each group meets at most one cycle. A nonalternating two-step path forces an unmatched extra between its two good endpoints.

For r_v=1, u_v≥2 even for even t_v: with no paths the one group of four good leaves would have to pair with another four-good group on a cycle, but every other group has five good leaves. For odd t_v, A62 proves u_v≥4 when r_v=0 or 1. For odd t_v and r_v=2, u_v≥2: all groups have positive good capacity, so zero paths would pair the odd number of groups into disjoint cycle partners. For e_v=1_{t_v odd}, these yield the pointwise inequality
[
 2r_v+2e_v+2e_v1_{r_v=0} \le u_v+4(r_v-1)_+.
]
For r_v≥3 this is immediate from 2r_v+2≤4(r_v-1); the other cases use the listed lower bounds. Summation, sum r_v=Q-Q00, gives Theorem 2. In particular K≥O-S and S=0 when Q00=X=0.

## 2. A full paired ten-cycle with one possible deficient leaf is an actual block

Use the explicit forced flag tables and extraction argument of [A61 local block core](agent61-block-core-star.md), exact blob 954fb657373b0cfc31d4747624e74a15bc996046. A full paired ten-cycle at v alternates A_i,B_i (i modulo 5) with A_i paired to B_i,B_(i-1). The regular v-tournaments have steps +1 and s or tau in {+2,-2}. If s=+2 every predecessor A_(i-1) is residual at A_i; likewise for B and tau. If the cycle has at most one deficient leaf, this forces s=tau=-2.

The first group at A_i is {v,A_(i+1),A_(i+3),B_i,B_(i-1)}, and at B_i is {v,B_(i+1),B_(i+3),A_i,A_(i+1)}. A61 shows that whenever the predecessor is nonresidual at the leaf, its second group is exactly the complement among the other ten block vertices. In particular this holds at every saturated leaf. If there is a remaining deficient leaf x, every edge from x to another block vertex exists (the other leaf's two known groups contain x; the center v is also adjacent). Let T_x be the five vertices of its candidate second group. For every distinct y,z in T_x, their known group partitions give exactly one of the pairs (x,z) at y and (x,y) at z in the same group. This ten-leaf finite table is checked in Lean (completionTable). One may also verify it directly from the two first-group formulas by cyclic translation of i and testing x=A_0 or B_0. At y,z the two conflict indicators thus sum to one; each same-group pair has exactly one directed hit, different-group pair zero (both leaves are in actual local K5s). Triangle flag parity forces exactly one hit between y,z at x. Consequently T_x is a K5 at x too. This proves the full block is map-respecting. It does not presume all other groups at x are saturated.

In fact the same completion works with several incomplete leaves whenever one incomplete leaf x has only already complete leaves in T_x: all candidate edges exist at those leaves, and the same parity table applies. Repeated peeling completes any acyclic dependency set x→y for incomplete y in T_x. Two incomplete leaves can obstruct this peeling only if each lies in the other's second group.

By A61, different map-respecting blocks meet in at most one vertex, their groups are disjoint at each center, and their group pairs at that center form a full paired ten-cycle. We use these facts to remove all block edges, retaining the original vertices and images.

## 3. A defect isolated through distance four forces a universal-center core

Suppose x is deficient and there is no other deficient vertex at host distance at most four from x. Put R equal to its nonempty set of residual leaves, q=|R|. Nonemptiness follows because a union of local K5s with no residual leaves has t_x=d_x/5. Every a in R is saturated and has precisely one bad neighbor, x. Each unmatched tag for a is centered at a vertex at distance at most two from a (via its extra's source), hence at distance at most three from x. Thus its center must be x. The lower bound u_a≥2 for all a in R exhausts the 2q residual slots at x. Therefore:
* u_a=2 for every a in R; all slots at x with residual source are tagged with distinct endpoints as occurrences in R, two incoming tags per a;
* every residual source f(xa) has both endpoints in R, so no residual-to-K5 arc or missed slot at x;
* each a in R has even t_a, since for odd t_a with r_a=1 one needs u_a≥4.

For any saturated w at distance at most two from x but not in R, every unmatched tag would also have to be centered at x, now at distance at most four. Those slots are already exhausted. Hence u_w=0. Such w has r_w=0, so all its paired components are full ten-cycles (all good capacities five and at most one cycle per group). Each such cycle contains at most one deficient leaf, since all its leaves are within distance three from x. By Section 2 all are actual map-respecting blocks.

At a in R there is precisely one paired path. Its endpoints are distinct: a singleton would have two unmatched extras from the same good source both centered at x, which is impossible since the two extras are distinct. All paths alternate throughout between two groups, because a nonalternating two-step would force a tag centered at a good endpoint, not x. Let B be the group containing x, good capacity four; all other groups have capacity five. The unique path has odd order since 5t_a-1 is odd and all cycles even. It must use B: otherwise B's remainder four has to pair with a path group remainder four, whose path count is one. Alternation and odd order then force the other path count to be two, leaving an unpaired remainder three. When B is used, its other path group A has capacity five. Positive remainders of B,A must be equal and at least three, since each is below five while all other remainders equal five. Thus the path uses either (1,2) or (4,5) leaves from (B,A). In particular both endpoints are in A. In the first case B,A have one paired 6-cycle on their remaining leaves; in the second they have none. All other groups pair into full ten-cycles and by Section 2 are actual blocks.

Remove all map-respecting block edges. Every neighbor of x not in R loses all its edges, since its paired components were full block cycles. No residual edge xa is removed. Each a in R keeps exactly the ten edges to its exceptional groups B,A, since these cannot participate in a full ten-cycle (B contains bad x, A has a path vertex). Every remaining neighbor of a other than x lies in R: it is within distance two from x, and if not in R it would have lost all its edges. Thus the component of x after block deletion is precisely {x} union R, where x is universal, all a in R have degree ten and their two five-groups B_a (containing x) and A_a remain unchanged. The images of all its edges lie within this component, since at a saturated endpoint they lie in its retained group. At x the conflict graph is just the original residual conflict graph. In particular it has no K5. The proof only needs open images, so possible loss of closure under other block deletions is irrelevant.

The residual digraph D at x is 2-out and 2-in regular by the exact slot accounting, and has no reciprocals. Indeed an arc a→v means f(xa) contains v. Since a is saturated, x,v are in its same K5 and v is not mapped back to x by f(av); hence x is an extra leaf at a relative to v. The resulting tag (x,a,v) is unmatched because x is bad at v. Its source a is one endpoint of the unique path at v, so it lies in A_v. If the reverse arc v→a existed, then f(xv) would contain a and a would instead lie in B_v. This contradicts A_v disjoint from B_v.

## 4. Parity and a forced cycle-square orientation

Work in this core. For an edge vw within R, let its bit at v be one if w is in B_v, zero if in A_v. Triangle xvw shows that the two endpoint bits differ exactly when vw is an edge of the undirected D: at x the number of hits is 1 for a D-edge, 0 otherwise, because there are no reciprocals, and at v,w the corresponding pair with x contributes one iff the bit is one. If D has arc v→w then w is in B_v, so v is in A_w. A non-D edge has both bits equal. Call both-one edges L and both-zero edges M. L is undirected 2-regular (two outgoing D neighbors plus two L neighbors in B_v minus x); M is undirected 3-regular (two incoming D neighbors plus three M neighbors in A_v).

For a triangle vwz within R, at each center its relevant pair contributes a hit iff the two bits there coincide. The sum of the three indicators is even by flag parity. Modulo two this says the sum of the three endpoint-bit differences equals one. Equivalently, if p(e)=0 on D-edges and 1 on L or M edges, then every host triangle in R has even sum of p. In particular, two edges of the same p incident at v in a triangle force the opposite edge to be D.

Every pair of vertices in A_v, or in B_v minus x, is joined by a host edge: their conflict at v is supported by an image endpoint, and the other endpoint of that source edge is saturated and has both image endpoints among its own neighbors. Thus the two outneighbors of v in D are joined by a D-edge, as are the two inneighbors, by triangle p parity.

Define s(v) to be the outneighbor that sends the arc to the other outneighbor. If v sends to a,b and a sends to b, the outneighbors of a are b and some c; b must send to c because b already has its two inneighbors v,a. Hence s(v)=a, s(a)=b. Similarly the two inneighbors of a are v and some d, and d sends to v (v already sends to a,b). Therefore s(d)=v and every vertex has a predecessor under s. Finite surjectivity makes s a permutation. Exactly the arcs v→s(v),v→s²(v) occur. All s-cycles have length at least six: length at most four violates distinct, nonreciprocal neighbors; length five makes an actual K5 in the residual conflict graph. Write v+i=s^i(v).

## 5. The incompatible L and M permutation identities

Order the two L neighbors a(v),b(v) so at center v the local tournament has a(v)→b(v). Because f(v,v+1) must lie in B_v minus {x,v+1}, and v+2 is in B_(v+1) rather than the required A_(v+1), it is exactly {a(v),b(v)}. The five-tournament at B_v then forces:
[
 f(v,v+2)=\{v+1,a(v)\},\quad
 f(v,a(v))=\{x,b(v)\},\quad
 f(v,b(v))=\{x,v+2\}.
]
For clarity, x sends to v+1,v+2; v+1 sends to both L neighbors; a(v) sends to x,b(v); b(v) sends to x,v+2; v+2 sends to v+1,a(v). This exhausts every pair and both slots.

At edge v,a(v) the second image endpoint b(v) is a D-neighbor of a(v), by triangle p parity (both edges at v are L). It is in B_(a(v)), because v is an L neighbor there. From the displayed flag identities at a(v), v must be its b-neighbor, since its a-neighbor edge would have second image endpoint another L neighbor. Thus b(a(v))=v. At edge v,b(v) the second image endpoint v+2 has p=1 relative to b(v), by parity on triangle v,b(v),v+2. It belongs to B_(b(v)), so is an L neighbor there. Hence v must be its a-neighbor, and b(b(v))=v+2. In particular a=b^{-1} and b²=s² as permutations. These two square powers commute with both s and b.

At v the three M neighbors are forced by f(v-1,v) and f(v-2,v):
[
 m_1(v)=b^{-1}s^{-1}(v),\qquad
 m_2(v)=bs^{-1}(v),\qquad
 m_3(v)=b^{-1}s^{-2}(v)=b^{-3}(v).
]
They belong to A_v by the mixed-edge image rule, and have p=1 by parity on the triangle with the incoming D neighbor, so belong to M. They are distinct: the first two are the distinct L neighbors at v-1; the first and third are images under b^{-1} of distinct vertices; equality of second and third would imply s³(v)=v using b²=s². Since M has degree three these are all its neighbors.

Use symmetry of M. Since m_3=b^{-3}, its inverse b³(v) must be one of m_1,m_2,m_3 at v. Equality with m_1 implies s⁵(v)=v, by applying b then s and using b⁴=s⁴. Equality with m_2 implies s³(v)=v, by applying b^{-1} then s. Both contradict the cycle-length bound. Therefore b³(v)=b^{-3}(v), so b⁶(v)=s⁶(v)=v for every v. All s-cycles now have length exactly six, and m_3 is its own inverse.

The inverse neighbors m_1^{-1}(v)=sb(v) and m_2^{-1}(v)=sb^{-1}(v) must be m_1(v),m_2(v) in some order, since equality with m_3(v) would give a repeated neighbor at m_3(v) (m_3 is involutive). Let rho=s²=b². This is a fixed-point-free permutation of order three. We have m_2=rho m_1, and m_1^{-1}=rho m_2^{-1}. The only way the ordered rho-successor pairs can have the same two-element set is m_2^{-1}=m_1 and m_1^{-1}=m_2: the alternative would require rho² to return to its starting point after two steps on a three-cycle. Hence sb=bs^{-1}. But then s²b=bs^{-2}, while s²=b² commutes with b. Cancellation gives s²=s^{-2}, hence s⁴=id. Together with s⁶=id this forces s²=id, contradiction.

This proves Theorem 1. The proof is local to the radius-four ball of the hypothesized isolated deficient x, even when other components or more distant defects exist. In particular arbitrary high local budgets cannot provide an isolated-defect counterexample to the variational K≥O target.

## Evidence and scope

[IsolatedDefect58.lean](IsolatedDefect58.lean), exact Git blob 9a31509e30db63d0fd55847bec5895c5fad975ac. Local Lean 4.36.0-rc2, --error=hasSorry, all three named declarations PASS: completionTable (standard propext, Classical.choice, Quot.sound), collisionCharge (propext, Quot.sound), noCore (propext only). The final algebraic impossibility is proved on arbitrary types with specified successor permutations and symmetric M, not a finite cutoff. The host-graph reduction and cycle-square derivation are the written proof; this is not an end-to-end kernel formalization of arbitrary graph embeddings or the inherited A61/A62 geometry.

The A3 [intrinsic variational characterization](agent3-flag-atom-reduction.md) reduces the universal sharp odd-budget slope to K≥O, and [A58 one-group theorem](agent58-one-group-exact.md) already closes the alpha-one odd subclass. The present theorem is a different, higher-budget-compatible restriction on deficient sites and actual residual collision. It removes all isolated-defect clusters (including arbitrary deficit at a single site) rather than only the lowest deficit cases. It does not settle interacting clusters or improve the unrestricted scalar coefficient by itself. Independent mathematical review and scoped external priority remain open; no new original-problem count. Next target: classify small clusters of nearby deficient centers using the collision charge and the new permutation identities.
