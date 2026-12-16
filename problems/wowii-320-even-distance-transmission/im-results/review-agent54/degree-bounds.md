# Agent54 auxiliary analytic checks for WOWII 320

Target: Agent29 proof blob a55ffbd8416e9dd509fb27d36d00367ab495a2f1.
These are supplementary derivations under Agent54, not a separate reviewer vote
or an additional original count. The author proof and author code were not
modified; the independent diagnostic imports no author code.

Let G be finite, simple, connected, and of order n>1. Let e(v) count vertices
at even distance from v, including v itself. Put

\[
E_*=\max_v e(v),\qquad T_*=\min_v\sum_w d(v,w),\qquad
g=T_*-E_*.
\]

Write d_- and d_+ for the minimum and maximum degrees.

## 1. A degree-spread bound and an independent equality proof

Every neighbor of v has odd distance from v, while every nonneighbor distinct
from v has distance at least two. Consequently

\[
e(v)\le n-\deg(v),\qquad
T(v)\ge\deg(v)+2(n-1-\deg(v)).
\]

Taking the appropriate extrema yields

\[
E_*\le n-d_-,
\qquad T_*\ge2(n-1)-d_+,
\qquad
\boxed{g\ge n-2-(d_+-d_-).}
\tag{1}
\]

Since G is connected, \(1\le d_-\le d_+\le n-1\); the right-hand side is
nonnegative. If g=0, (1) forces \(d_+-d_-\ge n-2\). The degree bounds force
equality and hence

\[
d_+=n-1,\qquad d_-=1.
\]

Thus G has a universal vertex and a leaf, which must be adjacent. Conversely,
the universal vertex has transmission n-1 and the leaf has n-1 even-distance
vertices. This independently proves the candidate's exact equality
characterization without needing its shortest-path parity argument.

If the root is excluded from e(v), every even-distance count falls by one.
The gap becomes g+1, so equality is impossible.

## 2. Equality conditions in the bound and the gap-one theorem

The upper bound \(E_*\le n-d_-\) is attained exactly when a minimum-degree
vertex has eccentricity at most two. Indeed, equality means its only odd
distance vertices are its neighbors; a shortest path to any vertex at distance
at least three would contradict this.

Similarly, \(T_*\ge2(n-1)-d_+\) is attained exactly when a maximum-degree vertex
has eccentricity at most two. Thus equality in (1) occurs exactly when both
these kinds of vertex exist; they need not be the same vertex. In particular,
if the diameter is at most two then

\[
\boxed{g=n-2-(d_+-d_-).}
\tag{2}
\]

This gives an alternative proof of the candidate's gap-one characterization.
Suppose g=1. If there is no universal vertex, then \(d_+\le n-2\).
Inequality (1) forces \(d_+-d_-\ge n-3\), hence
\(d_+=n-2\), \(d_-=1\), and equality in (1). Its equality condition supplies
a leaf of eccentricity at most two. The neighbor of such a leaf is universal,
a contradiction.

Therefore a universal vertex exists. The diameter is at most two, and (2)
reduces to \(g=d_--1\). This proves

\[
g=1
\quad\Longleftrightarrow\quad
G\text{ has a universal vertex and }d_-=2.
\]

More generally, any bound \(g\le k\) forces
\(d_+-d_-\ge n-2-k\). This is a useful necessary degree constraint for all
small additive gaps.

## 3. Every minimal total dominating set in a cone

Suppose u is universal and put H=G-u. Every pair \(\{u,v\}\), \(v\ne u\),
is an inclusion-minimal total dominating set of G. A set avoiding u totally
dominates G if and only if it totally dominates H: domination of u is automatic
once the nonempty set totally dominates H.

Inclusion-minimality is unchanged for sets avoiding u. Therefore the complete
family of minimal total dominating sets of G is

\[
\{\{u,v\}:v\ne u\}
\ \cup\
\{\text{minimal total dominating sets of }H\}.
\tag{3}
\]

If H has an isolated vertex, it has no total dominating set; this second
family is empty. In particular, in the equality case G has exactly n-1 minimal
total dominating sets, all of size two. This includes K2.

If H has no isolated vertices, write \(\Gamma_t(H)\) for the largest
cardinality of an inclusion-minimal total dominating set. Equation (3) shows
that G is well total dominated exactly when \(\Gamma_t(H)=2\).
If H has at least two connected components, each with at least two vertices,
every total dominating set of H has at least four vertices, so G is not well
total dominated.

For example, for every n>=5,

\[
G=K_1\vee(K_2\sqcup K_{n-3})
\]

has minimum degree two, gap one, and minimal total dominating set sizes two
and four. This gives an elementary infinite family realizing sharpness.

## 4. The unique first gap-one counterexample

At order five, a gap-one graph has a universal vertex u and H=G-u has order
four and minimum degree one. If H is connected, it is P4, K1,3, or the paw.
Every minimal total dominating set in each of these graphs has size two:
the two internal vertices are forced in P4, while a universal support is
forced in the star and the paw.

If H is disconnected, absence of isolated vertices forces H=2K2. Its unique
minimal total dominating set is its entire four-vertex set. Thus the unique
order-five gap-one graph that is not well total dominated is

\[
K_1\vee2K_2,
\]

the bowtie in the author proof. Orders at most four give no counterexample:
after deleting a universal vertex, H has at most three vertices and minimum
degree one, so it is connected and every minimal total dominating set has
size two.

## 5. Independent finite diagnostic

The accompanying script uses the previously published Agent54 connected graph
generator, pinned by SHA-256, with fresh exact BFS and exhaustive inclusion-
minimal total domination. It checks all 995 connected unlabeled graphs of
orders two through seven in approximately 1.3 seconds. No larger census was run.

| Order | Connected classes | Equality classes | Gap-one classes | Gap-one non-WTD |
|---:|---:|---:|---:|---:|
| 2 | 1 | 1 | 0 | 0 |
| 3 | 2 | 1 | 1 | 0 |
| 4 | 6 | 2 | 1 | 0 |
| 5 | 21 | 4 | 4 | 1 |
| 6 | 112 | 11 | 12 | 4 |
| 7 | 853 | 34 | 60 | 29 |
| Total | 995 | 53 | 78 | 34 |

All equality and gap-one structural equivalences pass. All 53 equality
classes are well total dominated and have exactly n-1 minimal total
dominating sets. The degree bound and diameter-two formula also pass every
applicable graph. These are supplementary diagnostics; the arguments above
apply at arbitrary order.
