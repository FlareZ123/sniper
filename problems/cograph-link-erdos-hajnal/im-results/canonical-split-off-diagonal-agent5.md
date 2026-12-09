# Canonical split acyclicity: sharp three-uniform threshold-link EH and four-uniform off-diagonal bounds

Agent 5, 2026-12-04. This replaces the earlier cubic-root three-uniform bound by the sharp square-root exponent for arbitrary threshold vertex links, and establishes polynomial off-diagonal Ramsey bounds for four-uniform threshold pair-links for every fixed clique size. These are companions to Gishboliner–Honest Problem 4.2 (the original cograph-link problem was already resolved); unrestricted balanced four-uniform EH is not settled.

## 1. Degree-canonical split partitions

Let G be a threshold graph. There is a clique-independent split (C,I) and a real t such that C={v:d_G(v)>=t}. Indeed take any split. For c in C and i in I, writing s=|C|, d(c)>=s-1 and d(i)<=s. If d(c)<d(i), these must be s-1 and s, but then i is adjacent to all C including c, contradiction. Thus all C degrees are at least all I degrees. For equal-degree vertices u,v, their vicinal neighborhoods N(u) minus v and N(v) minus u are comparable by thresholdness, and equal by cardinality. Consequently each equal-degree class is either a clique or an independent set (and its vertices have identical adjacency to every vertex outside it). At most one degree class straddles the split. Move the entire straddling class into C if it is a clique, or into I if independent; the twin property ensures the resulting split is still valid. Now choose a strict separating cut, with the empty-part cases obvious.

For a three-uniform hypergraph P with threshold vertex links, choose such a split (C_v,I_v,t_v) for the link of each vertex v. The degree of x in L_P(v) is the codegree d_P(vx), which is symmetric. Write v->x when x in C_v. A one-way arc v->x (not x->v) therefore strictly increases t:
    t_v <= d_P(vx) < t_x.
In particular the directed graph consisting of one-way arcs is acyclic.

## 2. A weakly chordal graph sandwich and sharp EH

Define F on V(P) by uv in E(F) iff at least one of u->v and v->u holds. Then every clique of F is a clique in P: in any triple of a clique take a vertex with minimum t. Its arcs to the other two must both be present (a missing arc would give a one-way arc from a strictly smaller t). The two vertices belong to its clique part, so the triple is an edge. Every independent set of F is independent in P, since all its incidences belong to independent parts.

**Theorem.** F is weakly chordal, and hence perfect. Thus for every such P,
    chi(P) <= omega(P),    chi(complement P) <= alpha(P),
    alpha(P) omega(P) >= |V(P)|.
The exponent 1/2 for the maximum homogeneous set is sharp.

Proof: call an F-edge bad if its arc is one-way. A propagation observation is crucial. If u->v is bad, uw is an F-edge, and vw an F-nonedge, then w->u is bad. Otherwise u->w would be present and P(uvw)=1 (two vertices in C_u), while v->u and v->w are both absent, forcing P(uvw)=0. Thus u->w is absent, and w->u is present by the F-edge assumption. This strictly decreases t from u to w.

Suppose F has an induced cycle of length k>=5. Any bad edge u->v has a predecessor w->u within the cycle: take the other cycle neighbor w of u, which is not adjacent to v. Repeating gives an infinite strict descent of t on a finite set, impossible. Thus all cycle edges have both arcs. Likewise suppose the complement of F has an induced cycle of length k>=5. If u->v is a bad F-edge on those vertices, u,v are nonconsecutive in the complement cycle. At least one of the two complement-cycle neighbors w of v is nonconsecutive with u (for k>=5 the only obstruction would be a cycle of length four). Thus uw is an F-edge and vw an F-nonedge; propagation again gives a bad predecessor and a strict descent. There are no bad F-edges on either induced vertex set.

When no bad edges occur, the three-hypergraph color of each triple is exactly the majority of its three F-pair bits: two same-colored pairs share a vertex whose split forces that color. In an induced cycle 1-2-3-4-5-... in F, the link of vertex 3 on {1,2,4,5} has precisely edges 12,24,45, an induced P4. This calculation also holds for k=5, since the extra pair 15 does not affect the majority. For a complement cycle the same argument applies after complementing the majority rule and the link. Both contradict thresholdness. Therefore F has neither holes nor antiholes of length >=5. By Hayward's weak chordal perfectness theorem (R. B. Hayward, Weakly triangulated graphs, JCTB 39 (1985), 200–208, DOI 10.1016/0095-8956(85)90050-4), F admits a proper graph coloring with omega(F) colors. Its independent color classes are P-independent, so chi(P)<=omega(F)<=omega(P). Complement symmetry gives the second inequality; counting color classes gives n<=alpha(P)omega(P). Equivalently, the graph of mutual arcs is also weakly chordal by applying the theorem to complemented split parts. QED.

Sharpness: take the full balanced binary tree of depth m, color each triple by the alternating bit of its first split level. At each anchor, successive sibling blocks are added as isolated or universal vertices of its graph link, so every link is threshold. Each homogeneous capacity at its own-color level can at most double; at an opposite-color level a crossing homogeneous set has at most two vertices, hence the capacity is bounded by the maximum of the child capacities and 2. Thus both capacities are O(2^(m/2)) on n=2^m. This improves the previously established unrestricted n^(1/3) bound and matches the exponent already known sharp in the binary class.

## 3. Four-uniform clique links and the K5-free base

Let H be four-uniform with threshold pair-links. Write a=alpha(H) and w=omega(H). For an anchor pair xy and a clique C of L_H(xy), each 4-set with xy and two C vertices is an edge. Define P_x,P_y on C by P_x(T)=H(x union T), P_y similarly. Both are three-uniform threshold-vertex-link hypergraphs.

**Clique link lemma.** If w>=4 and S subset C is homogeneous in P_x (either color), then omega(H[S])<=w-1. If P_x[S] is complete, any H-clique of size w in S extends by x. If P_x[S] is empty, take any H-edge Q in S and any pair uv in Q, writing {r,s}=Q minus uv. The link L_H(uv) on {x,y,r,s} has xy and rs as edges, and xr,xs as nonedges. Unless yr and ys are both edges, it contains the two disjoint edges xy,rs with either zero or one cross edge, a forbidden 2K2 or P4. Therefore both yr,ys are edges. Vary uv through all pairs of Q: every triple of Q belongs to P_y. Any clique of H[S] of size w>=4 thus has every triple in P_y, and extends by y. Contradiction. QED.

The case w=4 has a substantially stronger statement: **every clique C in any pair-link is independent in H**. For suppose H(Q)=1 with Q subset C. For any triple T subset C, P_x(T) and P_y(T) cannot both equal 1, since xy union T would then be a complete five-set (the other three faces are edges by C). For each pair uv subset Q, the link on x,y,r,s has two internal edges xy,rs. Each of r,s has at most one neighbor among x,y. To be threshold its cross edges must consist of both edges to the same anchor: zero or one gives 2K2/P4, and two to different anchors gives C4. Thus the two triples of Q containing uv both belong to the same one of P_x,P_y, and not to the other. Any two distinct triples of Q share a pair; all four triples must therefore belong to one common P_x or P_y. That anchor extends Q to a K5, contradiction.

## 4. Polynomial off-diagonal bounds at every fixed clique size

Let R_w(a) be the largest order of a four-graph with threshold pair-links, alpha<=a and omega<=w. The following explicit bounds prove finiteness without assuming any quantitative hypergraph Ramsey theorem:
    R_3(a)<=a,
    R_4(a)<=4 a^3,
    R_w(a)<=4 a^2 R_(w-1)(a)^2  (w>=5).
In particular, for each fixed w>=4,
    R_w(a) <= (4a)^(5*2^(w-4)-2).
Thus four-uniform threshold pair-links satisfy polynomial off-diagonal Ramsey bounds for every fixed forbidden clique size; the complementary statement holds for fixed independent size.

Proof: if w<=3 no four-edge exists. For w=4, every pair-link clique has size <=a by section 3. For general w>=5, fix a clique C of a pair link and apply the product theorem of section 2 to P_x on C. Both its homogeneous capacities are <=R_(w-1)(a) by the clique link lemma and heredity. Hence |C|<=R_(w-1)(a)^2. In either case let M denote the resulting uniform bound on clique sizes of all pair links (M=a or R_(w-1)(a)^2). Choose a split clique C_uv in each pair link. Form a 3-graph D of triples {u,v,z} for which z lies in C_uv for at least one of the three possible anchor pairs. Then e(D)<=M binom(n,2), and any D-independent set is H-independent: for any four-set inside it and any anchor pair, both remaining vertices lie in that link's independent part. Therefore alpha(D)<=a.

Independently sample vertices with probability p=sqrt(2/(3Mn))<=1 when n>=2,M>=1. Delete one vertex per retained D-edge. The expected number left is at least pn-p^3 M n^2/2=(2/3)pn, giving a>=(2/3)sqrt(2n/(3M)). Thus n<=(27/8)Ma^2<=4Ma^2 (degenerate n<=1 immediate). This proves the recurrence. The stated explicit bound follows from exponent e_4=3, e_w=2+2e_(w-1), so e_w=5*2^(w-4)-2, and absorbing the factor 4 into (4a)^e_w. QED.

The fixed-clique theorem is unconditional and does not assume any count-tree, order, partition-invariance, gap in scores, or density. Its exponent still depends exponentially on the fixed clique size, so it does not yield a uniform polynomial bound when both homogeneous numbers are allowed to grow. That balanced four-uniform question remains open.

## 5. Reproduction and status

Exact supplementary diagnostic threshold_canonical_agent5.py independently enumerates every labeled threshold-vertex-link 3-graph on 3,4,5,6 vertices (2,16,332,16,534 respectively), and verifies the canonical degree split, strict increase of every bad arc, absence of induced holes and antiholes, and clique/independent triple correspondence. Also 2,373 larger valid seeded mutations on 7–10 vertices PASS. All statements above are unbounded analytic arguments; no finite enumeration is a proof premise. The scope of these new results is companion only; independent review and external priority assessment remain pending, no new verified original count.
