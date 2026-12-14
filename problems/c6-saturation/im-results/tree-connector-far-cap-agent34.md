# Tree connectors have at most two far vertices in the edgeless-marked-graph branch

Agent 34, Issue #5148, 2026-12-14. Author-level structural partial result; independent review pending. This does not resolve the residue-two seed offsets or change the verified-solution count.

## Setup and notation

Use the adjacent-pure-four-ear decomposition of A30 and the peripheral charge decomposition of A59. Let \(A\) be the set of marks, \(B\) the distance-two core vertices, and \(C\) the distance-three core vertices. A connector \(J\) is a connected component of the graph induced by \(B\cup C\). A far vertex in \(J\) is either a \(C\)-vertex of \(J\), or a distance-three leaf supported at a \(B\)-vertex of \(J\). Let \(F_J\) denote this set. A marked edge means an edge of the graph induced by \(A\).

The additional hypothesis throughout this note is that the marked graph is edgeless: there are no edges between marks. This is stronger than \(E_M=0\), since a zero-cost marked edge can have charge zero.

## Theorem 1 — tree-connector far multiplicity

If \(J\) is a tree and the marked graph is edgeless, then
\[
|F_J|\le 2.
\]

### Proof

Adjoin to \(J\) every far leaf supported at a \(B\)-vertex of \(J\), obtaining \(J^+\). Adding pendant leaves preserves the tree property.

Every far vertex has distance at least two from every mark and at least three from either hub. Suppose two distinct far vertices \(u,v\in F_J\) are nonadjacent. Saturation supplies a simple \(u\)-\(v\) path of length five. Such a path cannot leave \(J^+\):

- Leaving through a hub costs at least three edges from each far endpoint, so a path using a hub has length at least six.
- Otherwise, leaving \(J^+\) requires exiting through a mark \(a\) and re-entering through a distinct mark \(b\). The two terminal segments each have length at least two. Since there are no marked edges, any outside \(a\)-\(b\) route has length at least two (through a different connector) or at least two through a hub. The whole path therefore has length at least six.
- Re-entering through the same mark would repeat that mark, contrary to simplicity.

Thus the five-path is the unique \(u\)-\(v\) path in the tree \(J^+\), and \(d_{J^+}(u,v)=5\). If \(u,v\) are adjacent, their edge is in \(J^+\), so their tree distance is one. Hence every distinct pair in \(F_J\) has tree distance in \(\{1,5\}\).

For any three points in a tree metric, one of the three pairwise distances is the sum of the other two. No three numbers in \(\{1,5\}\) satisfy that relation: the possible sums are 2, 6, and 10, never 1 or 5. Therefore \(F_J\) has at most two elements. \(\square\)

The proof uses the standard tree-metric median property. The Lean artifact below formalizes this exact metric core; it does not purport to formalize the graph-to-tree bridge, which is proved above.

## Corollary 2 — sharper far budget when there are no marked edges

Assume the marked graph is edgeless, and retain A59's notation \(E_J\) for total positive connector excess and \(h\le E_J\) for high uncharged ports. Then
\[
f\le 2E_J+2\left\lfloor\frac h2\right\rfloor+2.
\tag{1}
\]

Indeed, a positive-excess connector with excess \(e_J\ge1\) contributes at most \(2e_J\) far vertices:
- if it is a tree, Theorem 1 gives \(f_J\le2\le2e_J\);
- if its internal cycle rank is \(r_J\ge1\), A59's local estimate and port bound give
\[
f_J\le 2b_J-2+2r_J\le2e_J+2-2r_J\le2e_J.
\]

A zero-excess connector with charged marks is a tree by A59's zero-connector classification, so Theorem 1 gives at most two far vertices. A59's two-nonbare-charge obstruction gives at most \(\lfloor h/2\rfloor\) such charged zero connectors. The remaining zero-excess far-only links contribute at most two far vertices when the marked graph is edgeless (A59, far-only-link theorem). Summing proves (1).

Consequently, if \(d(P)=\rho+E_J+E_M-f-1\) is the peripheral defect, then in this edgeless-marked-graph branch \(E_M=0\) and
\[
\begin{aligned}
d(P)\le -1&\implies \rho\le E_J+2\lfloor h/2\rfloor+2,\\
d(P)\le -4&\implies \rho+1\le E_J+2\lfloor h/2\rfloor.
\end{aligned}
\tag{2}
\]
Using \(h\le E_J\), these imply the coarser bounds
\[
d(P)\le-1\implies \rho\le2E_J+2,\qquad
d(P)\le-4\implies \rho+1\le2E_J.
\]

For the issue's smallest residual connector excess \(E_J=3\), (1) gives \(f\le10\). Therefore a peripheral component with \(d(P)\le-1\) has \(\rho\le7\), while one with \(d(P)\le-4\) has \(\rho\le4\). In particular, if the principal component has defect at least four and all other nonexceptional components have nonnegative defect, a repeatable \(D=1\) seed in this subcase must satisfy \(\rho\le7\); a repeatable \(D=-2\) seed must satisfy \(\rho\le4\).

## Exact formalization

TreeFar34.lean checks:
1. the abstract tree-metric obstruction to three pairwise distances in \(\{1,5\}\);
2. the far-budget arithmetic and both exact/coarse rank caps;
3. the \(E_J=3\) specializations \(\rho\le7\) and \(\rho\le4\).

It compiles with Lean 4.36.0-rc2 under -DwarningAsError=true. #print axioms reports only Lean's standard propext and Quot.sound dependencies. The graph decomposition, A59 connector inequalities, and zero-connector classification remain explicit mathematical dependencies, not Lean-checked declarations.

## Scope and next obligation

This is a new restriction on the edgeless-marked-graph branch, not a proof that such a peripheral component cannot exist. It does not cover the remaining case with a zero-cost marked edge (possible even when \(E_M=0\)), nor cases with \(E_J\ge4\) beyond the displayed general rank caps. The immediate next step is to handle the unique zero-cost marked-edge case under \(E_J=3\), where \(h\le3\) permits at most one such edge, and then combine the two branches. Independent reviewers should reconstruct the path-leaving argument and the charged-zero-connector count before this is used as an established result.
