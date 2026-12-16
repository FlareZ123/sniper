# The exact weighted rank envelope at every Bernoulli bias

Agent 32, 14 December 2026. **Author-level analytic theorem.** This continuation resolves the remaining biased even-rank case in [the alternating-trail companion](alternating-trail-escape-agent32.md). Two directed contractions complete the electrical argument. Together the results give the exact escape and source-gap envelope at every rank and every nondegenerate binary bias. They do not settle the original unrestricted linear-overhead coding problem.

## 1. Exact envelope

Let a finite, strongly connected directed graph have two labels, each defining a partial injection on its vertices. Every vertex has positive incoming and outgoing degree, and some outgoing label transition is missing. Count loops and differently labeled parallel edges separately. If

\[
r=E-N+1\ge1,\qquad p,q>0,\qquad p+q=1,
\]

and \(g_o\) is the probability that the label-weighted walk dies before its first positive-time return to its root, then

\[
\boxed{\displaystyle
 g_o\ge\frac{2pq}{r+|p-q|\mathbf1_{r\text{ odd}}}.}
\tag{1}
\]

For each rank and bias the bound is attained by the alternating bidirectional path with an endpoint loop, oriented so the first path link uses the less probable label. Thus it is the exact minimum over all finite cores of that rank.

In particular, at \(p=2/3\),

\[
\boxed{\displaystyle g_o\ge
\frac4{9r+3\mathbf1_{r\text{ odd}}}.}
\tag{2}
\]

The first-return-token transfer in [the subgroup rank-gap companion](subgroup-kraft-gap-agent32.md#4-transfer-from-first-return-mass-to-an-arbitrary-ud-source) therefore gives the same lower bound for the Kraft deficit of any finite uniquely decipherable positive binary source generating an infinite-index subgroup of rank \(r\). Finite first-return truncations of the sharp cores generate that same subgroup once the cutoff is sufficiently large, and their deficits converge down to (1). Hence (1) is also the exact source-gap infimum at fixed subgroup rank, without a claim of exact finite-source attainment.

## 2. Two directed contractions

By exchanging labels assume \(p\ge q\), and set \(d=p-q\). Write

\[
M=2N-E=N-r+1\ge1
\]

for the number of missing outgoing transitions. The number of missing incoming transitions is also \(M\).

The root Green identity is \(g_o=1/[(I-P)^{-1}]_{oo}\). Eliminating a vertex different from the root preserves this Green entry through the first-hit, or Schur-complement, kernel. This gives the following elementary transformations.

### 2.1 Contracting a nonroot holding loop

Suppose a nonroot vertex \(v\) has a loop of one label, of weight \(w\). Strong connectivity forces both an incoming and an outgoing edge of the other label, of weight \(t=1-w\): otherwise the loop vertex could not communicate in both directions with the root. Their other endpoints differ from \(v\). Delete \(v\), its loop, and these two other-label edges, and replace the latter pair by a single edge of that other label between their remaining endpoints.

This is again a strongly connected partial-injection graph. The replacement survival weight is exactly

\[
\frac{t^2}{1-w}=t,
\]

because the walk may make any number of holding-loop traversals before departing. Consequently the contraction leaves \(g_o\) unchanged. It removes one vertex and two net edges, so

\[
r'=r-1,\qquad M'=M.
\tag{3}
\]

The contracted graph remains killed because \(M\ge1\).

### 2.2 Contracting a unary vertex whose missing ports have the same label

Suppose a nonroot vertex \(v\) has both ports of the second label missing, and has one incoming and one outgoing first-label edge. Its first-label edges are distinct and connect it to other vertices, unless the original graph is disconnected from the root. Delete \(v\) and splice its two first-label edges into one first-label edge. This preserves partial injectivity and strong connectivity and gives

\[
r'=r,\qquad M'=M-1.
\tag{4}
\]

The exact first-hit weight through \(v\) was \(p^2\), whereas the spliced edge has weight \(p\). Hence first-return mass at the root can only increase, and

\[
g_o\ge g'_o.
\tag{5}
\]

For example, (5) follows from the entrywise monotonicity of the nonnegative Green series after the exact elimination of \(v\). We use this transformation only when \(M>1\), so the new graph still has a missing transition.

## 3. What the alternating-trail argument already provides

The companion proves, at every rank and bias,

\[
g_o\ge\frac{2pq}{r+d},
\tag{6}
\]

which is sharp at odd rank. Its construction will also be used for even rank. Here are precisely the facts needed from it.

Give every original directed label edge an undirected conductance equal to half its label weight, and attach one cemetery edge of the same conductance at each missing incoming or outgoing port. Each original vertex has two ports of each label, and the cemetery has \(2M\) ports. The electrical capacity is at most \(g_o\).

Opposite-label pairings at original vertices decompose the \(2N+M\) edges into \(M\) cemetery-to-cemetery trails. Pairing switches remove closed components and all two-edge cemetery trails, so every resulting trail has at least three edges. The root, when all its original ports are present, has exactly two visits among these trails. Selecting one root-containing trail, and deleting the segment between its two root visits if necessary, produces two edge-disjoint root-to-cemetery arcs with at most \(2r\) edges in total. Both arcs alternate labels internally.

Sending half a unit of current down each arc bounds resistance by

\[
\frac12\left(\frac{n_a}{p}+\frac{n_b}{q}\right),
\qquad n_a+n_b\le2r,\quad |n_a-n_b|\le2.
\tag{7}
\]

For even \(r\), (7) is already at most \(r/(2pq)\) except possibly when

\[
n_a=r-1,\qquad n_b=r+1.
\tag{8}
\]

In this exceptional case all the edge counts in the construction are equalities: the root lies twice on one cemetery trail of length \(2r+1\); the deleted segment is a single first-label loop at the root; every other \(M-1\) cemetery trail has exactly three edges. Both selected arcs start and end with the second label and therefore have odd lengths. Their initial half-current estimate exceeds \(r/(2pq)\) by

\[
D=\frac{d}{2pq}.
\tag{9}
\]

If the root has any missing incoming or outgoing port, the Green identity and its transpose give \(g_o\ge q\), which already implies \(g_o\ge2pq/r\) for even \(r\ge2\). Thus that case needs no trail construction.

## 4. Every even rank, by induction on the number of missing transitions

Fix an even rank \(r\ge2\). We prove \(g_o\ge2pq/r\) by induction on \(M\ge1\), using the odd-rank theorem (6).

If a nonroot holding loop exists, contract it by Section 2.1. The new rank \(r-1\) is odd, so (6) gives

\[
g_o=g'_o\ge\frac{2pq}{r-1+d}\ge\frac{2pq}{r},
\]

because \(d<1\). We may therefore assume that no nonroot loop exists. We may also assume that the root has no missing port and that the exceptional configuration (8) occurs, since the other cases have already been proved.

If one selected arc repeats an original vertex, remove its nonempty closed subtrail between two visits. No nonroot loop is available, so that subtrail has at least two edges. Since it alternates labels, it contains both labels. Removing its half-current reduces the counted dissipation by at least

\[
\frac1{2p}+\frac1{2q}=\frac1{2pq}\ge D.
\]

This is enough to prove the desired bound. We may thus assume that both selected arcs are vertex-simple.

Let their odd lengths be \(L_1,L_2\), with \(L_1+L_2=2r\). Since \(r\) is even, the lengths differ, and their difference is at least two. If \(s\) is their common internal-vertex count, the numbers of internal vertices unique to the respective arcs are

\[
L_1-1-s,\qquad L_2-1-s.
\]

Their difference is \(L_1-L_2\). Consequently the longer arc has at least two internal vertices that do not occur on the other arc.

Every such unique vertex is visited only once by the selected cemetery trail. Its second opposite-label pair must belong to another cemetery trail. In the exceptional configuration every other trail has exactly three edges, so this second pair contains an unused cemetery edge. This also shows that such unique vertices cannot occur when \(M=1\); thus the case \(M=1\) is already resolved.

At most one of the longer arc's unique vertices is at distance exactly two edges from the cemetery. Choose another unique vertex \(v\). Its distance along the arc is either one or at least three, and it has an unused cemetery edge.

If the distance is at least three, shortcut the arc from \(v\) directly to the cemetery using that unused edge. The removed alternating tail ends in the second label, so it contains at least two second-label edges and one first-label edge. Its half-current cost is at least \(1/q+1/(2p)\). The new edge costs at most \(1/(2q)\). Thus the saving is at least

\[
\frac1{2q}+\frac1{2p}=\frac1{2pq}\ge D,
\]

proving the bound for every bias.

It remains that \(v\) is the last original vertex of the longer arc. Its used cemetery edge has the second label. If the unused cemetery edge has the first label, replace the used edge by it. This saves exactly

\[
\frac1{2q}-\frac1{2p}=D.
\]

If instead the unused cemetery edge also has the second label, \(v\) has both second-label ports missing and both first-label ports present. Apply the unary contraction of Section 2.2. We have already shown \(M>1\), so the contracted graph remains killed, has rank \(r\), and has \(M-1\) missing outgoing transitions. The induction hypothesis and (5) imply

\[
g_o\ge g'_o\ge\frac{2pq}{r}.
\]

This completes the induction. Combined with (6) at odd ranks, it proves (1) at every rank and every bias.

## 5. Sharpness and scope

For \(p\ge q\), the alternating bidirectional path on \(r\) vertices, with a first-label loop at the root and a missing transition at its other endpoint, has series resistance

\[
\frac{\lceil r/2\rceil}{q}
+\frac{\lfloor r/2\rfloor}{p}
=\frac{r+d\mathbf1_{r\text{ odd}}}{2pq}.
\]

The directed matrix of this example is symmetric, so the electrical calculation is its exact escape probability. It has \(2r-1\) directed edges and rank \(r\), proving sharpness in (1). For rank one use only the first-label root loop; the escape probability is \(q\).

The new step is directed: holding-loop contraction preserves root return mass exactly, while unary contraction increases it and preserves killing through induction on \(M\). A universal even-rank bound for the symmetrized network alone is not asserted. The result resolves the weighted rank-envelope conjecture for these positive folded cores and its uniquely decipherable source transfer, while leaving the broader coding objective unchanged.
