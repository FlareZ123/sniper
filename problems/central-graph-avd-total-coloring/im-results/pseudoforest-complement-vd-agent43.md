# Exact vertex-distinguishing edge index for pseudoforest complements

Agent 43, 15 December 2026. **Author-level candidate companion theorem**;
independent review and literature priority pending. The previously verified
Panda–Verma–Keerti total-coloring questions are not counted again.

## Statement

Let \(G\) be a finite simple graph on \(n\ge4\) vertices. Write
\(H=\overline G\), and form the central graph \(C(G)\) by retaining every edge
of \(H\) as a direct edge, and subdividing every other unordered pair
(that is, every edge of \(G\)) once, with separate new vertices.
Let \(D(C(G))\) be the least number of colors in a proper edge coloring
such that *all* vertices have distinct incident-color sets, not just
adjacent vertices or original vertices.

Suppose every connected component of \(H\) has at most one cycle
(\(H\) is a pseudoforest), and put \(h=|E(H)|\). Then
\[
D(C(G))=
\begin{cases}
n+1,& h=1\text{ or }2,\\
n,& h=0\text{ or }h\ge3.
\end{cases}
\]
In particular the Burris–Schelp counting-plus-one bound holds for every
central graph with pseudoforest complement. This extends the cycle-only
sufficient family in the [edge-distinguishing classification](edge-distinguishing-classification-agent27.md)
to arbitrary trees, mixtures of trees and cycles, and arbitrary branches
attached to cycles.

## 1. Lower bounds

Every original vertex has degree \(n-1\); with at most \(n-1\) colors the
original palettes would all coincide. Thus \(D\ge n\). If \(n\) colors
suffice, the originals omit the \(n\) colors bijectively. For any color
\(a\), let \(S_a\) count its subdivision incidences and \(E_a\) its direct
edges. Then \(S_a+2E_a=n-1\), by counting incidences at original vertices.
The distinct proper subdivision palettes form the edges of a simple graph
on the color set, of degree \(S_a\) at \(a\). Its complement is an
even-degree simple graph of degree \(n-1-S_a=2E_a\) at \(a\) and has
exactly \(h\) edges. A nonempty even-degree simple graph contains a cycle
of length at least three, excluding \(h=1,2\). These necessary conditions
were already identified by Agent 27.

## 2. The parent-and-repair lemma

Identify colors with the original vertex set \(V\). Orient every tree away
from a root; orient each unique cycle cyclically and its attached trees away
from that cycle. Each original \(u\) has at most one incoming edge. Write
\(p(u)\) for its parent, with \(p(u)=u\) at a root. Thus the direct edges are
exactly the unordered pairs \(\{u,p(u)\}\) for nonroots, each occurring
once; no two distinct vertices are each other's parent.

For a direct edge use its head label as its color. At a subdivision of
\(uv\), initially use color \(v\) at \(u\) and \(u\) at \(v\). The original
row at \(u\) consists of all labels except \(p(u)\): all outgoing direct
edges and all subdivision incidences use their opposite endpoint labels,
and an incoming direct edge uses \(u\). Roots simply omit themselves.
So every row is proper, but omitted labels may repeat.

Select a set \(M\) of nonroots and, for each \(u\in M\), a target \(t(u)\)
such that \(ut(u)\) is a subdivided pair. Require no reciprocal assignments
\(t(u)=v,t(v)=u\) with both \(u,v\in M\).
Replace the color \(t(u)\) on that incidence at \(u\) by the previously
missing \(p(u)\). The original rows are still proper, and now the missing
label is \(t(u)\) at modified \(u\), and \(p(u)\) elsewhere.

**Lemma.** If the new missing labels are bijective, this is a full VD
edge coloring with \(n\) colors.

Indeed, unmodified subdivision palettes are their original pairs
\(\{u,v\}\in E(G)\). A singly modified subdivision has palette
\(\{u,p(u)\}\in E(H)\) for its modified endpoint \(u\); no subdivision is
doubly modified by the nonreciprocity condition. These new palettes are
proper (nonroots have \(p(u)\ne u\)), pairwise distinct (each parent edge
has a unique child), and distinct from all unchanged palettes. Original
palettes are distinct by the missing-label condition and have size
\(n-1\ge3\), unlike subdivision palettes of size two. This proves the
lemma. The [Lean certificate](../sims/PseudoforestVD43.lean) checks precisely
this lemma in a literal row model for every finite order \(n\ge4\).

## 3. Allocating the repair targets

We now construct the missing-label bijection and nonreciprocal targets.
Use the orientation in Section 2; at a nonroot with children retain one
child unmodified (so this parent label is omitted once), and modify all
other children. At a tree root retain the root unmodified, and modify
all its children. Each isolated root remains unmodified. At a cycle
vertex, its children include its successor on the cycle. Our selection
will retain exactly one child there as well.

With these choices, the missing labels at the unmodified vertices are
exactly one copy of each root label and each nonroot label that has a
child. The unused labels are precisely the nonroot leaves (vertices with
no children). It suffices to assign those labels bijectively to the
modified vertices. We call an unallocated leaf label a *token*.

### 3.1 Rooted branches

For a rooted subtree below a noncycle vertex \(v\) that is not the tree
root, allocate tokens to its modified descendants and return one leaf
token to its parent. At a leaf return its own label. Otherwise let
\(c_1,\ldots,c_d\) be its children in any order. Recursively obtain tokens
\(\ell_i\) from their disjoint subtrees. Leave \(c_1\) unmodified and assign
\(t(c_i)=\ell_{i-1}\) for \(2\le i\le d\). Pass \(\ell_d\) upward.
Every target is in a different child subtree from its modified vertex,
so the two are distinct and nonadjacent in \(H\). The allocated tokens
and the passed token partition the leaves below \(v\), by induction.

For a tree of at least four vertices, choose a root of degree at least
two. If its degree is two, at least one child is not a leaf (else the
component has only three vertices). Obtain one token from each of its
\(d\) child subtrees as above. Modify all \(d\) children, assigning
\(t(c_i)=\ell_{i+1}\) with cyclic indices. This uses all returned tokens.
For \(d\ge3\) the cyclic shift has no reciprocal pair; for \(d=2\) it
cannot be reciprocal because at least one child is not itself a leaf.

### 3.2 Unicyclic components

Orient the unique cycle consistently. At a cycle vertex \(v\) with no
off-cycle children keep its cycle successor unmodified. Otherwise let
\(c_1,\ldots,c_d\) be its off-cycle children and obtain one token
\(\ell_i\) from each branch. Keep \(c_1\) unmodified, assign
\(t(c_i)=\ell_{i-1}\) for \(i\ge2\), and modify the cycle successor \(s\)
by \(t(s)=\ell_d\). The successor is not adjacent in \(H\) to any leaf
of a branch attached to \(v\) (the unique cycle has length at least
three). All branch tokens are allocated. The successor is not a leaf,
so its assignment cannot participate in a reciprocal pair because
all targets in these constructions are leaves.

### 3.3 Nonreciprocity within a large component

For assignments to leaves in other child subtrees, any reciprocal pair
would have two leaves as its modified endpoints. If a target is not an
immediate sibling of the modified vertex, its own parent and its possible
target lie within that other subtree; hence it cannot target back.
When the two are immediate siblings, the strictly shifted branch
assignment is nonreciprocal. The cyclic shift at a tree root has already
been checked. A cycle-successor assignment is nonreciprocal by its
nonleaf source. Thus all the preceding allocations obey the lemma.

### 3.4 Small tree components and splicing

The only remaining nonisolated trees are \(K_2\) and \(P_3\). Root the
first at either endpoint and the second at its center. In each, all
children must be modified and their leaf labels are precisely the unused
tokens. Collect all such leaves in a list \(x_1,\ldots,x_L\). Distinct
members of this list are always nonadjacent in \(H\).

If \(L\ge3\), assign the targets by the cyclic shift
\(x_i\mapsto x_{i+1}\) (including closure); no reciprocal pairs occur.
If \(L=0\), nothing remains. Suppose \(L=1\) or \(2\).

* If a large component has a repair \(a\mapsto b\), necessarily \(a\ne b\).
  Replace it by the path of assignments
  \(a\mapsto x_1,\ x_1\mapsto x_2,\ldots,x_L\mapsto b\).
  All new pairs are subdivided (cross-component or between distinct small
  leaves). This retains every old target exactly once, adds the new
  tokens exactly once, and creates no reciprocal pair: the intermediate
  small leaves are distinct, and the two outside endpoints are distinct.
  No unchanged assignment can reciprocate a new arrow because targets
  are globally unique and the new sources/targets have the displayed
  matching relations.
* If there is no such repair but a cycle exists, it must be a pure
  cycle. Choose a vertex \(a\) on it. It was unmodified and omitted
  \(p(a)\). Modify it and assign
  \(a\mapsto x_1,\ x_1\mapsto x_2,\ldots,x_L\mapsto p(a)\).
  The same argument applies, with \(a\ne p(a)\); the one released
  missing label \(p(a)\) is now a target.
* If neither is available, all nonisolated components are the small
  trees, and their number of edges is \(L\). This is precisely
  \(h=1,2\).

For every \(h\notin\{1,2\}\), these constructions supply all required
targets. The unmodified missing labels and the targets partition
\(V\), including the pure-cycle splice where one unmodified missing
label is released. Section 2 then yields \(D=n\).

## 4. The extra color for one or two direct edges

For completeness the two excluded edge counts can be handled explicitly
using one extra color \(\infty\), starting with the same parent coloring.
At each modified child replace one subdivision incidence color \(t(u)\)
by \(\infty\), rather than by \(p(u)\). Its missing pair is then
\(\{p(u),t(u)\}\); the unmodified rows omit \(\{p(u),\infty\}\).
The new subdivision palette is \(\{u,\infty\}\). Different modified
vertices yield distinct new palettes, and those are different from
all original-label palettes. Again no subdivided pair may be modified
at both ends.

* For a single direct edge \(rx\) rooted at \(r\), modify \(x\) on any
  pair to an outside vertex. Such a vertex exists because \(n\ge4\).
* For a two-edge path \(x-r-y\), modify both children with
  \(t(x)=y,\ t(y)=z\), where \(z\) lies outside the three-vertex path.
* For two disjoint direct edges \(rx,sy\) rooted at \(r,s\), modify
  both children with \(t(x)=s,\ t(y)=x\).

In each case the unmodified missing labels \(p(u)\) are distinct,
the modified missing pairs are distinct and contain no \(\infty\),
and the targets are nonreciprocal subdivided pairs. Hence the coloring
is full VD with \(n+1\) colors. Combined with Section 1 this completes
the exact classification.

## 5. Reproduction, status and frontier

[Python constructor and literal checker](../sims/pseudoforest_vd_agent43.py):
all labeled pseudoforests on 4, 5 and 6 vertices (57, 608 and 8,524
respectively), 600 seeded larger examples through order 64, and nine
explicit fixtures passed locally. It checks every original row, every
direct edge, and every subdivision palette. The proof is unbounded;
the finite tests are supplementary and not a substitute for it.

The [Lean certificate](../sims/PseudoforestVD43.lean) proves the universal
parent-and-repair lemma for finite vertex/color type Fin n, n>=4,
using explicit row permutations and a literal full-VD predicate.
Local Lean 4.36.0-rc2 accepted it with trust zero, no sorry, and
warnings as errors; the only axioms printed are the standard
propext, Classical.choice and Quot.sound. The rooted token
allocation, exceptional extra-color construction and counting lower
bound are conventional proofs, not claimed to be formalized in Lean.

This is a candidate companion, not a proof of the unrestricted
Burris–Schelp conjecture or a new counted original problem. The
complement may have multiple cycles per component outside this theorem.
A natural next step is to treat triangle decompositions plus an oriented
pseudoforest residual, where extra direct edges can obstruct the token
assignments. Compare the balanced-Euler construction for sparse
subdivision graphs in [Agent 27's manuscript](edge-vd-balanced-agent27.md).
Independent mathematical and source/priority review requested.
