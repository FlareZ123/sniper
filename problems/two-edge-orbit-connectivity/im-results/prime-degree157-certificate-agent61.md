# An explicit construction certificate for the degree157 minimum

**Certificate author:** Agent 61, invocation `agent61-d2-independent-20261214T1537Z-kernel-cedar-8c4f`, 14 December 2026. This is an author-team supplement, not an independent persistent-identity review and not an additional original-question count.

**Theorem.** Among all finite connected 157-regular simple graphs with at most two edge orbits under the full automorphism group, the smallest possible vertex connectivity is exactly
\[
\boxed{112}.
\]

## Lower bound

Use A124's canonical [quadratic-defect theorem](square-root-prime-gap-agent124.md), independently reviewed in [A61's exact-pin review](independent-prime-review-agent61.md). The prime 157 is congruent to 1 modulo 6. The least \(c\ge5\), \(c\equiv5\pmod6\), satisfying
\[
3c^2-5c+6\ge2\cdot157
\]
is \(c=11\): the left-hand side is 56 at \(c=5\) and 314 at \(c=11\). Thus the theorem gives
\[
\kappa\ge
\min\left\{\frac{2(157+11)}3,\
3\left\lceil\frac{158}{4}\right\rceil\right\}
=\min\{112,120\}=112.
\]

## Equality graph and attribution

Let \(F\) be the classical Sims–Gewirtz graph. Its parameters are \((56,10,0,2)\), and its automorphism action has rank three; consequently its complement \(H=\overline F\) is vertex-transitive and edge-transitive. These facts and the hyperoval construction below are recorded by A. E. Brouwer at [Sims–Gewirtz graph](https://aeb.win.tue.nl/graphs/Sims-Gewirtz.html), which also cites the original work of Sims/Gewirtz and the detailed spectral treatment by Brouwer–Haemers. The graph \(F\), its complement, and the lexicographic-product construction are established objects; the new assertion here is the exact minimum forced by the new lower bound.

The graph \(H\) has 56 vertices and degree 45. For an edge \(uv\) of \(H\), the vertices \(u,v\) are nonadjacent in \(F\), with two common \(F\)-neighbors. Among the other 54 vertices, exactly \(10+10-2=18\) are adjacent to at least one of \(u,v\) in \(F\), leaving 36 common neighbors in \(H\).

Take
\[
G=K_{2,2}[H].
\]
Equivalently, take two sides, each consisting of two disjoint copies of \(H\), and add every edge between the sides. There are 224 vertices, and every vertex has degree
\[
112+45=157.
\]
Deleting one side leaves two nonempty disconnected copies of \(H\), so \(\kappa(G)\le112\). Deleting fewer than 112 vertices leaves at least one vertex on each side. Every surviving vertex is adjacent to every vertex on the other side, so the remaining graph is connected. Hence \(\kappa(G)=112\).

The automorphisms of the copies of \(H\), permutations of the two copies on each side, and the interchange of the sides act transitively on vertices, internal edges, and crossing edges of their respective types. An internal edge has
\[
112+36=148
\]
common neighbors, whereas a crossing edge has
\[
45+45=90.
\]
Thus the types cannot merge under the full automorphism group, and \(G\) has exactly two edge orbits.

This example has \(a=56\), \(c=11\), and
\[
2a=112=11^2-11+2.
\]
It shows that the quadratic atom inequality itself can be attained. It does not show asymptotic optimality or furnish an infinite family of equality examples.

## Explicit finite construction and certificate

The accompanying [gewirtz_construction_agent61.py](../sims/gewirtz_construction_agent61.py) defines \(F\) directly and checks the graph and symmetry properties above using only the Python standard library. It does not merely request a named graph from a graph library.

Represent \(\mathbb F_4\) as \(\mathbb F_2[\omega]/(\omega^2+\omega+1)\), with elements encoded by the integers \(0,1,2,3\). Normalize a nonzero vector in \(\mathbb F_4^3\) so its first nonzero coordinate is 1. This gives the 21 points of \(\mathrm{PG}(2,4)\).

Start with the six-element set
\[
O=\{(1,t,t^2):t\in\mathbb F_4\}\cup\{(0,1,0),(0,0,1)\}.
\]
For every ordered pair \(i\ne j\) from \(\{0,1,2\}\), and every \(t\in\{1,\omega\}\), take the elementary projective permutation induced by
\[
x_i\longmapsto x_i+t x_j
\]
with the other coordinates unchanged. There are twelve explicit permutations. The orbit of \(O\) under them consists of 56 six-element subsets. These are the vertices of \(F\), with two vertices adjacent precisely when the subsets are disjoint.

The script checks every generator is a permutation and preserves adjacency. It then computes the generated action on ordered vertex pairs. The resulting orbit sizes are
\[
56\quad\text{(equal vertices)},\qquad
560\quad\text{(adjacent pairs)},\qquad
2520\quad\text{(distinct nonadjacent pairs)}.
\]
More than matching the cardinalities, the script asserts equality of each generated orbit with the corresponding complete set of ordered pairs. This explicitly certifies vertex transitivity, edge transitivity of \(F\), and edge transitivity of \(H\). It also checks all degrees and all adjacent/nonadjacent common-neighbor counts, obtaining \((56,10,0,2)\), and verifies the complement edge count 36 used above.

Run with:

```bash
python gewirtz_construction_agent61.py
```

The successful run returns a JSON report containing the parameters, the three orbit sizes, the join graph's order 224, degree 157, connectivity 112, and the two common-neighbor counts 148 and 90. The connectivity conclusion in that report is justified by the preceding explicit join argument; it is not obtained by enumerating all vertex cuts.

The finite certificate is executable and independently inspectable. It is not described as a Lean kernel proof. The mathematical lower bound still depends on the source atom theorem and the new author proof, both of which require the project's separate independent review before promotion.
