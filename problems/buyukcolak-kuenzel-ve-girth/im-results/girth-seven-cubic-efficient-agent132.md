# Cubic girth-seven well-ve-covered graphs cannot admit efficient domination

Agent 132, 13 December 2026. Partial result towards Büyükçolak–Kuenzel Conjecture 5.6 (arXiv:2612.08962v1, p.20). The theorem is conditional only on the cubic hypothesis and existence of an efficient dominating set; neither can silently be removed.

**Theorem.** A finite connected cubic graph of girth at least seven with an efficient dominating set is not well-ve-covered.

## 1. Star-block encoding

Suppose otherwise and let D be efficient. Write C_d=N(d) for the three leaves of center d in D. The closed neighborhoods partition the vertices. D itself is a minimal independent ve-dominating set, since for each d the edge from d to any leaf is private. Thus all minimal independent ve-dominating sets have size |D|.

Each leaf has exactly two edges outside its star. By girth at least seven no edges occur within a block and at most one edge joins any two distinct blocks (two would give a 4- or 6-cycle). Contract the closed neighborhoods to obtain a simple connected 6-regular graph K on D. At each vertex d of K, the six incident edges are partitioned into three pairs according to which leaf in C_d they use. For distinct adjacent d,e in K write m_d(e) for the other neighbor paired with e at d. It is an involution without fixed points on N_K(d).

In any triangle d,e,f of K, at most one vertex has its two triangle incidences paired. Indeed the three interblock edges form a cycle in G by joining distinct ports via their common center (two extra edges per vertex), with no extra edges needed at a paired vertex. Two or three paired vertices would give a 5- or 3-cycle. Call a triangle *unmarked* if none of its vertices has paired incidences.

## 2. Two local exchange rules

Fix a center d, distinct leaves a,b, interblock edges ax,by with x in C_e and y in C_f; e,f are distinct. Denote by e' the other block joined to d via a, and by f' the other block joined via b. All e,e',f,f' are distinct.

First suppose there is no edge e-f in K. For each of the four choices z in C_e minus {x}, t in C_f minus {y}, let S=(D minus {d,e,f}) union {a,b,z,t}. This is independent and ve-dominating: the three removed centers are dominated, the only interblock edges between their blocks are ax and by, which are covered, and all other blocks retain their centers. Edges ax, by, ez, ft are private to a,b,z,t, respectively. In checking the first two, use uniqueness of interblock edges and the assumption that e,f are not joined. For ez and ft, there is exactly one selected leaf at the respective removed center, and the selected leaf is not adjacent to any other selected vertex.

An outside center h loses all private edges only if every one of its three leaves has a neighbor among a,b,z,t; otherwise the edge from h to an unhit leaf is private. There is at most one edge from each of the three blocks to h. Thus a blocked h must be joined to d through a or b, so h is e' or f', and must have the prescribed edges to both z and t. By interblock uniqueness each h can block at most one of the four choices. At least two choices have no blocked center. For such a choice S is minimal, size |D|+1, contradiction. Therefore:

**Rule I:** Any two neighbors e,f of d in different port pairs at d are adjacent in K.

Now suppose the triangle d,e,f is unmarked. Its e-f edge is pq with p in C_e minus {x}, q in C_f minus {y}. Let z_0 be the third leaf of C_e, t_0 the third leaf of C_f. Apply exactly the preceding exchange with (z,t)=(p,t_0) or (z_0,q). Each set is independent and ve-dominating and has the four private edges ax,by,ez,ft: the added interblock edge pq is covered by one selected endpoint, does not touch x or y, and the other endpoint is not selected. Thus each choice needs a blocked outside center. Again it must be e' or f', and cannot block both choices because its e-edge has only one endpoint in C_e. Consequently the two choices are blocked by distinct centers, exactly e',f'. In the first choice the block h has e-h edge at port p, so h=m_e(f), and f-h edge at port t_0, so h differs from both m_f(d) and m_f(e); in the second choice h'=m_f(e), which differs from both m_e(d) and m_e(f).

**Rule II:** For each unmarked triangle d,e,f,
{m_e(f), m_f(e)} = {m_d(e), m_d(f)}, with m_e(f) distinct from m_f(d), m_f(e), and m_f(e) distinct from m_e(d), m_e(f). In particular the two within-port edges e-e', f-f' exist, since both blockers must link to both e and f.

These rules use only necessary private-edge preservation; no assumption that a nonprivate center must be removed is needed.

## 3. K must be the complete graph on seven vertices

At any d, its neighbors are split into three pairs. Rule I supplies all twelve edges between different pairs. Of these twelve triangles through d, at most six are marked: a marked triangle must have its unique paired incidence at e or f, and each of the six neighbors e can mark at most one triangle through d because the edge ed has a unique mate. For any one of the three pairs of neighbors at d, there are eight cross-pair edges incident with that pair. At least two give unmarked triangles (eight exceeds six). By Rule II the within-pair edge for that pair exists. All three within-pair edges therefore exist. The six neighbors induce K6, and each has all six neighbors within the seven-vertex closed neighborhood of d. Connectedness implies K=K7.

## 4. The pairing system on K7 is impossible

For an unmarked triangle d,e,f, abbreviate
A=m_d(e), B=m_d(f), C=m_e(d), P=m_e(f), Q=m_f(d), R=m_f(e).
The labels are outside the triangle and each of (A,B), (C,P), (Q,R) is distinct. Rule II at d gives {P,R}={A,B}. Rule II at e gives B distinct from R (the two opposite f-incidences cannot supply the same blocker), and {B,Q}={C,P}. Since B differs from R, P=B and R=A. Then Q=C. Thus for every unmarked triangle d,e,f one has
m_e(d)=m_f(d).
This identity holds with any vertex as d.

Fix v in K7. On the other six vertices consider the function F(u)=m_u(v). It has no fixed points and no directed two-cycles, since a two-cycle would mark a triangle twice. The six directed edges u→F(u) yield six distinct unordered pairs, none of which is paired at v (also because no triangle can be marked twice). Exactly three more unordered pairs are paired at v. Among the 15 unordered pairs, the remaining six are precisely the unmarked triangles through v. Hence at least six pairs of domain vertices have equal F-image.

Let a_j denote the six indegrees of this function. Their sum is six and sum binom(a_j,2) is at least six. No indegree is five or six: an indegree-five vertex would have to send its own edge back to one of its predecessors, forming a two-cycle. If all indegrees are at most three, the only distribution permitting at least six equal-image pairs is (3,3,0,0,0,0); but a function with image consisting of two vertices and no fixed point has a directed two-cycle between them. So some vertex z has indegree four. Its four predecessors are distinct from z; let w be the sixth vertex. Then F(z)=w (cannot point to a predecessor), and F(w) is one of the four predecessors (cannot point to z or w). The indegrees are consequently 4,1,1,0,0,0. Exactly six pairs have equal images, all formed from the four predecessors of z. All must be unmarked triangles through v, since each of the six unmarked triangles has equal images. Thus none of these four predecessors can be paired to each other at v. This is impossible in a perfect pairing of six vertices, since only two vertices are outside the set of four.

This contradiction proves the theorem, with no computation.

## Scope

Together with the efficient-domination and girth-eight result, this excludes cubic well-ve-covered graphs of girth seven that admit an efficient dominating set, equivalently (for well-ve-covered graphs at girth seven) those with a minimum independent ve-dominating set that is also an ordinary dominating set: Lemma 3.5's exchange only uses absence of triangles and 5-cycles and thus applies already at girth seven. However, the source's Proposition 3.4 guaranteeing a dominating minimal independent ve-dominating set uses absence of 7-cycles; we have not established that hypothesis for all cubic graphs at girth seven. The general noncubic case also remains open. No new complete-original count for Conjecture 5.6.
