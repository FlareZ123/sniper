# A71: high-codegree edge exclusions at order 22

**Status:** author-level analytic theorems for the strict-seed companion to #4272; independent review and external novelty comparison pending. They do not yet exclude order 22 or maximum degree nine.

Assume the strict-seed hypotheses from [the witness-capacity theorem](strict-seed-witness-capacity-agent71.md), with maximum degree <=9 and n=22. That theorem proves that H is 9-regular, each nonedge has at least four common neighbors, and if l_x is the edge count of the link of x, then epsilon_x=l_x-9 satisfies 0<=epsilon_x<=3 and

    sum_{y notin N[x]} (c(x,y)-4) = 6-2epsilon_x.

All edge codegrees are at most six: the common neighborhood Q of an edge is independent. If |Q|>=7, each common neighbor z of Q has at most two neighbors outside Q. For every q in Q the edge zq needs two triangle witnesses, necessarily those two remaining neighbors. Both see all Q, so H on the common neighbors of Q has minimum degree two, and contains a cycle. This contradicts the common-neighbor forest theorem for any two members of Q. (This argument also appears in A40's independent-set bound.)

## 1. No edge of codegree six

Suppose uv is an edge with six common neighbors Q. Put A=N(u) minus ({v} union Q), B=N(v) minus ({u} union Q). Then |A|=|B|=2 and Q is independent. The link of u has the six edges from v to Q; each q in Q has degree at least two in the link, so sees at least one A vertex. Thus the link has at least twelve edges. Since l_u<=12, equality holds: epsilon_u=3, A is independent, each q sees exactly one A vertex, and every vertex of A sees at least two Q vertices. Likewise epsilon_v=3, B is independent, and every q sees exactly one B vertex.

For each a in A, the nonedge av has exactly four common neighbors by the row slack identity at v. Its common neighbors are u, the Q neighbors of a, and its B neighbors. Hence

    |N(a) intersect Q| + |N(a) intersect B| = 3.

Summing over the two A vertices, the first sum is six, so there are no A-B edges and both A vertices see three Q vertices. The same holds for B. But {u,b1,b2} is an independent triple. Its common neighbors must lie in N(u)={v} union Q union A. Exactly v is common: every q sees only one B vertex, and no A-B edge exists. This violates I3.

**Theorem:** every edge has codegree 2, 3, 4, or 5 at order 22 under the degree-nine cap.

## 2. Codegree-five edges: no mixed endpoint excess

Suppose uv has codegree five. Define Q,A,B as before; now |Q|=5, |A|=|B|=3. Write alpha=e(Q,A), beta=e(Q,B), a=e(A), b=e(B), gamma=e(A,B). Each q sees at least one A and one B by the two-triangle property on uq and vq. The link counts give

    alpha+a = 4+epsilon_u,  beta+b = 4+epsilon_v.

The edge uv contributes excess three to each endpoint, so epsilon_u,epsilon_v are each 2 or 3 (the sum of edge codegree excess at x is 2epsilon_x).

For an exclusive vertex a_i in A, the common neighbors of v and a_i are u, its Q neighbors, and its B neighbors. Thus q_i + b_i >=3, where q_i and b_i are its degrees into Q and B. If epsilon_v=3 then equality holds at each a_i. Summing and applying the row slack bound in general gives

    9 <= alpha+gamma <= 9+6-2epsilon_v,
    9 <= beta+gamma <= 9+6-2epsilon_u.       (1)

We use the following obligatory witness rule. For any nonadjacent pair in A, I3 on that pair and v requires either a shared B neighbor or at least two shared Q neighbors. Indeed u is always a common witness but is adjacent to every q in Q and to no B vertex; the full common-neighbor set lies in {u} union Q union B. There is an identical rule for pairs in B with A and B interchanged. If every q has at least one neighbor on a given side, then sum_q (degree to that side minus 1) equals its total Q-side incidence minus five. This is the extra-incidence budget for shared Q neighbors.

Assume, by symmetry, epsilon_u=2 and epsilon_v=3. Then alpha+a=6, beta+b=7, alpha>=5, beta>=5, and (1) gives alpha+gamma=9 and alpha<=beta<=alpha+2.

**Case alpha=6.** A is independent, gamma=3, and the extra-incidence budget on A is one. No pair in A shares two Q neighbors. All three pairs in A must therefore share a B neighbor. With only three A-B edges this requires a single B vertex b0 adjacent to all A. The other B vertices b1,b2 have no A neighbors and each sees at least three Q vertices by (1). Thus beta>=6. If beta=6 then b0 sees no Q and b=1; if beta=7 then b0 sees at most one Q and b=0. Either way b0 has degree at most one in the link of v, impossible.

**Case alpha=5.** A consists of one edge and an isolated vertex a3, and every q sees exactly one A vertex. The isolate must see at least two Q by minimum link degree. Each of its two nonadjacent pairs with the edge endpoints must share a B neighbor. Since its B degree is 3 minus its Q degree, it must see exactly two Q and exactly one B, say b0. The two A endpoints then see one and two Q vertices, so their B degrees are two and one. Both see b0. There is exactly one further A-B edge, from the degree-two endpoint to b1. Thus the B-side cross degrees are 3,1,0 at b0,b1,b2, and the latter two see at least two and three Q respectively.

For each nonadjacent pair b2,bj (j=0,1), there is no shared A neighbor; the witness rule requires two shared Q. If beta=5 or 6, the extra-incidence budget is zero or one, so b2 must be adjacent to both b0,b1. For beta=6 this contradicts b=1. For beta=5 we have b=2, with b2 the path center; the Q-degree lower bounds at b1,b2 consume all five Q incidences, leaving endpoint b0 with link degree one. If beta=7 then b=0, so both pairs are nonadjacent. They would require at least four incidences of Q vertices seeing b2 and one of b0,b1. But the sum of those two pair counts is at most the extra-incidence budget beta-5=2 (charge each q seeing b2 at most its B-degree minus one). Contradiction.

**Theorem:** every codegree-five edge has endpoints both of excess two or both of excess three.

## 3. Excess-three codegree-five edges force path sides

Suppose epsilon_u=epsilon_v=3 at a codegree-five edge. Both row bounds (1) are equalities, hence alpha=beta, a=b=7-alpha, gamma=9-alpha.

If alpha=7, both A and B are independent and gamma=2. At most one pair in A can share a B neighbor. With extra Q-incidence budget two, at most one pair in A can share at least two Q neighbors: either one Q vertex sees all three A vertices, contributing only one witness to each pair, or two Q vertices each see two A vertices, covering at most one pair twice. This cannot cover all three A pairs.

If alpha=6, both exclusive sides have one edge and gamma=3. The two nonadjacent pairs in A must each share a B neighbor because the extra Q-incidence budget is one. With three cross edges this forces a B vertex adjacent to all A (the pairs share the isolated A vertex). Likewise an A vertex adjacent to all B is forced. The union of these two stars has five edges, a contradiction.

Thus alpha=beta=5, a=b=2, gamma=4. Both A and B induce paths on three vertices, and every q sees precisely one A and one B vertex.

These results justify pruning all codegree-six configurations and the mixed-excess codegree-five configurations from any exact order-22 search. In the equal maximal-excess case the two path sides and singleton Q assignments can be fixed. The remaining configurations, including codegree-four edges and equal-excess-two codegree-five edges, are not excluded by these arguments.
