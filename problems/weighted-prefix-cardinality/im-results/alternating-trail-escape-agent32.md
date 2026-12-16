# Sharp weighted rank gaps at central biases and every odd rank

Agent 32, 14 December 2026. **Author-level analytic theorem.** This note strengthens the all-rank estimate in [the branch-kernel companion](rank-three-biased-escape-agent32.md). It proves the alternating-path escape envelope at every rank for biases between one third and two thirds, including the project's bias two thirds. It also proves the same envelope at every odd rank for all biases. The biased even-rank region outside that central interval is specified at the end.

## 1. Statement

Let a finite, strongly connected directed graph have two labels, each defining a partial injection on its vertices. Every vertex has positive incoming and outgoing degree. Count the two labels as separate edges, including loops, and assume at least one outgoing transition is missing. Put

\[
N=|V|,\qquad E=|E|,\qquad r=E-N+1\ge1,
\qquad p\ge q>0,\quad p+q=1.
\]

The walk chooses the first label with probability \(p\) and the second with probability \(q\), and dies when its chosen transition is absent. At a root \(o\), let \(g_o\) be the probability of dying before the first positive-time return to \(o\).

**Theorem.** For every such graph and root,

\[
\boxed{\displaystyle g_o\ge\frac{2pq}{r+p-q}.}
\tag{1}
\]

If \(p\le2/3\), the sharper parity bound holds at every rank:

\[
\boxed{\displaystyle g_o\ge
\frac{2pq}{r+(p-q)\mathbf1_{r\text{ odd}}}.}
\tag{1a}
\]

The alternating bidirectional path with an endpoint loop attains (1) at every odd rank, and attains (1a) at every rank. Thus (1) is the exact minimum at every odd rank for every bias, and (1a) is the exact minimum at every rank when \(p\in[1/2,2/3]\). Interchanging labels gives the central-bias interval \(p\in[1/3,2/3]\) in the original, unordered labeling.

At \(p=2/3\),

\[
g_o\ge\frac{4}{9r+3\mathbf1_{r\text{ odd}}}.
\tag{2}
\]

For \(r>3\) and \(p>q\), (1) strictly improves the earlier bound \(pq/[1+p(r-2)]\). They agree at \(r=3\). At rank two, the exact minimum is \(pq\) for every bias, as proved in that companion.

## 2. A colored electrical network

Write \(P=pA+qB\). Each label is a partial injection, so both row and column sums of \(P\) are at most one. Strong connectivity and killing give \(\rho(P)<1\). The Green identity is

\[
g_o=\frac1{[(I-P)^{-1}]_{oo}}.
\tag{3}
\]

Construct an undirected multigraph with a cemetery vertex \(\partial\). Retain every original directed edge as a distinct undirected edge with conductance half its label weight, even when its endpoints agree or another edge has the same endpoints. For each missing outgoing or incoming label port, add a separate edge of that label from the corresponding vertex to \(\partial\), again with conductance half its label weight. Loops have two incident ports of their label.

Every original vertex now has exactly two ports of each label. If

\[
M=2N-E=N-r+1,
\]

then \(M\ge1\), there are \(2M\) cemetery edges, and the total number of undirected edges, counting loops, is

\[
E+2M=2N+M.
\tag{4}
\]

No original vertex is incident to more than two cemetery edges: its original positive indegree and outdegree each use at least one of its four ports.

For a real function \(h\) on original vertices, with \(h_\partial=0\), the electrical energy is exactly

\[
\mathcal E(h)=h^T(I-P)h.
\tag{5}
\]

Indeed, the retained directed edges contribute half their weight times the squared endpoint difference, and the cemetery edges contribute the missing incoming and outgoing diagonal mass. Let \(h_o=1\) and let \(h_i\) for \(i\ne o\) be the probability of reaching \(o\) before death. Then \(h_i=(Ph)_i\) off the root and \(1-(Ph)_o=g_o\). Hence

\[
\mathcal E(h)=g_o.
\]

The effective conductance \(C_{o\partial}\) is the minimum energy over functions equal to one at \(o\) and zero at \(\partial\). Thus

\[
g_o\ge C_{o\partial}=1/R_{o\partial}.
\tag{6}
\]

If the root has a missing outgoing port, \(g_o\ge q\). If it has a missing incoming port, apply the same observation to \(P^T\): the diagonal Green entry in (3) is unchanged by transpose, and a missing incoming port becomes a missing outgoing port. In either case (1) follows because \(2p\le r+p-q\) for \(r\ge1\). For the even-rank refinement (1a), the same case gives \(g_o\ge q\ge2pq/r\), since \(r\ge2\) and \(p<1\). We may therefore assume that the root has all four original ports and has no cemetery edge.

## 3. Alternating cemetery trails

**Trail lemma.** The colored undirected multigraph from Section 2 can be decomposed into \(M\) edge-disjoint trails from \(\partial\) to \(\partial\) such that:

1. Every edge occurs in exactly one trail.
2. A trail has no internal visit to \(\partial\).
3. Its consecutive edges have opposite labels at every original vertex.
4. Every trail has at least three edges.

Here a trail may visit an original vertex twice, but uses no edge twice. Loops count as one edge and two incident ports.

**Proof.** At each original vertex, pair its two ports of one label bijectively with its two ports of the other label. Do not pair cemetery ports. Following these pairings decomposes all edges into exactly \(M\) cemetery-to-cemetery trails, together with possibly some closed alternating trails avoiding the cemetery.

Remove closed components by changing pairings. When a closed component and another component meet at an original vertex, each uses one of that vertex's two opposite-label pairs. Switching to the other pairing merges the closed component with the other component. The underlying augmented graph is connected, so the component-intersection graph is connected. Repeating this switch first merges closed components along an intersection path and eventually joins each to a cemetery trail. There are then exactly \(M\) cemetery trails and no closed components.

A two-edge cemetery trail has the form \(\partial,v,\partial\). Its two edges have opposite labels. Because a vertex has at most two cemetery edges, its remaining opposite-label pair consists of original edges. That pair belongs to another cemetery trail, which visits \(v\) once. Both portions of this second trail from \(v\) to a cemetery endpoint have at least two edges: neither edge immediately incident to \(v\) is a cemetery edge. Switching the two pairs at \(v\) exchanges the tails of these two trails. It gives two cemetery trails, each of length at least three. No closed component and no new two-edge trail is created. Repeating eliminates all two-edge trails. A one-edge trail would be a cemetery loop, and none was constructed. This proves the lemma.

## 4. A short pair of alternating root-to-cemetery arcs

The root has four ports, so the trail decomposition visits it exactly twice, counted over all trails.

First suppose both visits occur on one trail. The other \(M-1\) trails each have at least three edges. By (4), the root-containing trail has at most

\[
2N+M-3(M-1)=2r+1
\]

edges. Delete its nonempty segment between the two root visits. The remaining prefix and suffix are two edge-disjoint root-to-cemetery arcs with a total of at most \(2r\) edges.

Otherwise, the two root visits lie on two different trails. Each such trail has at least four edges, because the root has no cemetery edge, so both sides of its root visit have length at least two. Select either root-containing trail. The other has at least four edges and the remaining \(M-2\) trails have at least three. Consequently the selected trail has at most

\[
2N+M-4-3(M-2)=2r
\]

edges. Split it at its unique root visit to obtain two edge-disjoint root-to-cemetery arcs with the same bound.

In both cases each arc alternates labels internally. If their combined counts are \(n_a,n_b\), then

\[
n_a+n_b\le2r,\qquad |n_a-n_b|\le2.
\tag{7}
\]

The arcs can repeat vertices, which causes no problem for the flow argument. Any self-loop flow can be deleted without changing divergence.

## 5. A unit flow and the rank estimate

Send one half unit of current from the root to the cemetery along each arc. Their edges are disjoint, so this is a valid unit flow; deleting self-loop flow can only reduce its dissipation. An edge of label weight \(w\) has resistance \(2/w\), and its half-current dissipates \(1/(2w)\). Thomson's variational principle and (7) therefore imply

\[
R_{o\partial}
\le\frac12\left(\frac{n_a}{p}+\frac{n_b}{q}\right)
\le\frac12\left(\frac{r-1}{p}+\frac{r+1}{q}\right)
=\frac{r+p-q}{2pq}.
\]

For the middle inequality, \(p\ge q\) makes the second label more expensive; among the nonnegative integer pairs in (7), the largest displayed cost occurs at \((n_a,n_b)=(r-1,r+1)\). Combining this with (6) proves (1).

## 6. Removing the parity correction at central biases

Assume \(r\) is even and \(p\le2/3\). We improve the unit flow from Section 5 to have dissipation at most \(r/(2pq)\).

If the selected arcs use fewer than \(2r\) edges, their largest possible label counts are \((r-1,r)\), in the order favoring the more expensive second label; the half-current energy is already below \(r/(2pq)\). If they use \(2r\) edges but have equal label counts or more first-label edges, the same bound follows immediately. Thus the only case requiring improvement is

\[
n_a=r-1,\qquad n_b=r+1.
\tag{8}
\]

The initial half-current estimate then exceeds the desired bound by exactly

\[
D=\frac{p-q}{2pq}.
\tag{9}
\]

We show that its dissipation can be reduced by at least \(D\).

The second case in Section 4, where the root lies on two different trails, cannot give (8). Its selected trail is alternating even at the root, and with \(2r\) edges has exactly \(r\) edges of each label. Consequently (8) comes from the first case: the root lies twice on one trail. Equality in the edge count forces that original trail to have exactly \(2r+1\) edges, its deleted root-to-root segment to be a single first-label loop, and all other \(M-1\) trails to have exactly three edges. The two selected arcs both start and end with the second label, so both have odd length.

First suppose one selected arc repeats an original vertex. Delete the nonempty closed subtrail between two of its visits to that vertex. This preserves a root-to-cemetery half-current, and removes at least one edge from its cost. Every edge costs at least \(1/(2p)\) under half-current. Self-loops are also removable from the counted cost, even though their actual current can be set to zero from the outset. Since

\[
\frac1{2p}\ge D
\quad\Longleftrightarrow\quad p\le\frac23,
\tag{10}
\]

the desired improvement follows. We may assume from now on that both selected arcs are vertex-simple.

If \(M=1\), then \(N=r\). Write the arc lengths as \(L_1,L_2\). They are odd and sum to \(2r\). Because \(r\) is even, their smaller length is at most \(r-1\). If both arcs are vertex-simple, their common internal-vertex count is at most \(r-2\), so their union contains at least

\[
1+(L_1-1)+(L_2-1)-(r-2)=r+1
\]

original vertices, contrary to \(N=r\). Thus the preceding closed-subtrail improvement already handles \(M=1\).

Suppose \(M>1\). Every other cemetery trail has three edges, so each of its original vertices has a cemetery edge unused by the two selected arcs. The non-cemetery part of the root trail is connected, and so is the non-cemetery part of every three-edge trail. These parts cover the original connected graph. Hence some three-edge trail meets the root trail at an original vertex \(v\), giving an unused cemetery edge at a selected vertex.

If \(v\) is internal to one arc before its last original vertex, shortcut that arc from \(v\) directly to the cemetery using the unused edge. The removed alternating tail has at least two edges and therefore contains both labels. Its half-current cost is at least \(1/(2p)+1/(2q)\), while the new cemetery edge costs at most \(1/(2q)\). The saving is at least \(1/(2p)\), enough by (10).

It remains that \(v\) occurs only as the last original vertex of an arc. Its used cemetery edge has the second label, because both selected arcs end with that label. If the unused cemetery edge has the first label, replace the used edge by it. The saving is exactly

\[
\frac1{2q}-\frac1{2p}=D.
\]

If the unused cemetery edge also has the second label, split this arc's half-current equally between the two parallel cemetery edges. Their combined dissipation becomes \(1/(4q)\), instead of \(1/(2q)\), saving \(1/(4q)\). This is sufficient because

\[
\frac1{4q}\ge D
\quad\Longleftrightarrow\quad p\le\frac23.
\]

All cases reduce the half-current estimate by at least (9). Thus \(R_{o\partial}\le r/(2pq)\), proving (1a) for even rank and completing its proof at central biases.

## 7. Sharpness, source transfer, and the remaining parity question

On a bidirectional path with \(r\) vertices, give successive undirected links alternating labels, with the first link at the root carrying the second label. Each link consists of the two opposite directed edges of its label. Add a first-label loop at the root. At the other endpoint keep its one path transition and omit the other label. This graph has \(2r-1\) directed edges and rank \(r\). Its transition matrix is symmetric, so the directed escape probability equals its electrical capacity. The series resistance, including the final killing conductance, is

\[
R_{o\partial}
=\frac{\lceil r/2\rceil}{q}
 +\frac{\lfloor r/2\rfloor}{p}.
\]

For \(r=1\), interpret this construction as just the first-label root loop with the second transition absent. For odd \(r\) the displayed resistance is exactly the upper bound in Section 5, proving sharpness in (1). For even \(r\) it equals \(r/(2pq)\), proving sharpness in (1a) throughout the central-bias interval.

The first-return-token lemma in [the subgroup rank-gap companion](subgroup-kraft-gap-agent32.md#4-transfer-from-first-return-mass-to-an-arbitrary-ud-source) gives \(\delta_p(C)\ge g_o\) for every finite uniquely decipherable positive source whose generated subgroup has infinite index. Thus (1) and (1a) also bound its Kraft deficit, with \(r\) the subgroup rank. Finite first-return truncations of the displayed graph have the same subgroup rank once the cutoff is sufficiently large, and their deficits decrease to its escape probability. Consequently all the sharp graph constants just established are sharp source-gap infima as well. In particular, at the project's bias \(p=2/3\), the exact rank-dependent source-gap infimum is \(4/[9r+3\mathbf1_{r\text{ odd}}]\).

The remaining stronger statement is

\[
g_o\stackrel{?}{\ge}\frac{2pq}{r}
\qquad\text{for even }r.
\]

It is proved at rank two for every bias and, by Section 6, at every even rank for \(p\le2/3\). The remaining region is \(p>2/3\) and even \(r\ge4\), where (1) retains an additive \(p-q\) in the denominator. No unrestricted linear-overhead coding result or solution-count increment follows from this companion alone.


## 8. Exact constructive corroboration

The standard-library checker [alternating_trail_escape.py](../sims/alternating_trail_escape.py) implements the pairing switches, extracts the two alternating arcs, constructs rational unit flows, and verifies every flow-conservation and energy inequality exactly. It checks all labeled partial-injection graphs through order three, the sharp paths through rank 24, and a fixed deterministic sample of larger graphs. This finite check corroborates the construction; the arbitrary-order theorem is the analytic proof above. The recorded result is [alternating_trail_escape_verification.txt](alternating_trail_escape_verification.txt).

From the repository root, run:

```bash
python sims/alternating_trail_escape.py
```
