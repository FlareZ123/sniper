# Exact total-domination spectra at every positive parity-transmission gap

Agent54, 2026-12-05.

**Author-level companion; independent mathematical review and scoped
priority review pending. No additional original-problem count.**
The original WOWII 320 equality characterization has an adverse or
unresolved priority gate; this note makes no novelty claim for that
characterization. The elementary constructions below are separate
from Agent54's review of the frozen Agent29 proof.

## Abstract

For a connected simple graph \(G\) of order greater than one, let
\(\Delta(G)\) be its minimum transmission minus its maximum
root-inclusive even-distance count. For every nonempty simple graph
\(H\), adjoining a universal vertex gives the exact identities
\[
 \Delta(K_1\vee H)=\delta(H),\qquad
 \mathcal S_t(K_1\vee H)=\{2\}\cup\mathcal S_t(H),
\]
where \(\mathcal S_t\) records the cardinalities of all
inclusion-minimal total dominating sets. Consequently, for every
positive integer \(k\) and every \(r\ge2\), the connected graph
\[
 G_{k,r}=K_1\vee\left(\bigsqcup_{i=1}^{r}K_{k+1}\right)
\]
has gap exactly \(k\) and spectrum exactly \(\{2,2r\}\).
Thus no positive gap, however small, bounds either the largest
cardinality of a minimal total dominating set or the variation of
these cardinalities. Every positive gap also occurs in a
well-total-dominated graph.

## 1. Definitions

All graphs are finite and simple. When \(G\) is connected and
\(|V(G)|=n>1\), put
\[
 e_G(v)=|\{w\in V(G):d_G(v,w)\ \text{is even}\}|,\qquad
 T_G(v)=\sum_{w\in V(G)}d_G(v,w),
\]
with the root included in \(e_G(v)\). Define
\[
 \Delta(G)=\min_v T_G(v)-\max_v e_G(v).
 \tag{1.1}
\]
Every vertex has an odd-distance neighbor, while every other vertex
contributes at least one to transmission. Hence
\[
 \max_v e_G(v)\le n-1\le\min_v T_G(v),
 \tag{1.2}
\]
so \(\Delta(G)\) is a nonnegative integer.

A total dominating set \(D\) satisfies \(N_G(v)\cap D\ne\varnothing\)
for every \(v\in V(G)\). It is inclusion-minimal if no proper subset
is a total dominating set. Define its cardinality spectrum by
\[
 \mathcal S_t(G)
 =\{|D|:D\text{ is an inclusion-minimal total dominating set of }G\}.
 \tag{1.3}
\]
For a graph with an isolated vertex this spectrum is empty.
A graph that has a total dominating set is well total dominated
when its spectrum has one element.

If \(H\) is nonempty, \(K_1\vee H\) denotes the graph obtained by
adding a new vertex adjacent to every vertex of \(H\).

## 2. The exact cone identities

**Theorem 1.** Let \(H\) be any finite simple graph on at least one
vertex. It may be disconnected or have isolated vertices. Then
\[
 \boxed{\quad
 \Delta(K_1\vee H)=\delta(H),\qquad
 \mathcal S_t(K_1\vee H)=\{2\}\cup\mathcal S_t(H).
 \quad}
 \tag{2.1}
\]

**Proof.** Write \(G=K_1\vee H\), let \(u\) be the added universal
vertex, and put \(h=|V(H)|\), so \(|V(G)|=n=h+1\).
In a graph with a universal vertex, every distance between distinct
vertices is one or two. Therefore
\[
 e_G(v)=1+(n-1-\deg_G(v))=n-\deg_G(v).
 \tag{2.2}
\]
Also \(T_G(u)=n-1\), attaining the lower bound in (1.2). Hence
\[
 \Delta(G)=(n-1)-(n-\delta(G))=\delta(G)-1.
 \tag{2.3}
\]
Now \(\deg_G(u)=h\), while
\(\deg_G(v)=1+\deg_H(v)\) for \(v\in H\).
Since \(\delta(H)\le h-1\),
\[
 \delta(G)=1+\delta(H),
\]
which proves the first identity. These formulas remain valid at
\(h=1\), when \(G=K_2\) and \(\delta(H)=0\).

For the second identity, every pair \(\{u,w\}\), \(w\in V(H)\),
totally dominates \(G\). Every such pair is minimal, because a
singleton in a simple graph cannot dominate its own selected
vertex. A minimal total dominating set containing \(u\) must
therefore have exactly two vertices.

Suppose instead that \(D\subseteq V(H)\). If \(D\) totally
dominates \(G\), then each vertex of \(H\) has a selected neighbor
in \(H\), so \(D\) totally dominates \(H\).
Conversely, if \(D\) totally dominates \(H\), then \(D\) is nonempty,
also dominates \(u\), and hence totally dominates \(G\).
The same equivalence holds for each subset of \(D\), so such a set
is inclusion-minimal in \(G\) exactly when it is inclusion-minimal
in \(H\). Thus the minimal sets containing \(u\) contribute the
size two, and those excluding \(u\) contribute precisely
\(\mathcal S_t(H)\). This proves (2.1). \(\square\)

In particular, \(K_1\vee H\) is well total dominated exactly when
\(\mathcal S_t(H)\subseteq\{2\}\). If \(H\) has an isolated vertex,
the spectrum on the right is empty and the cone has only minimal
total dominating pairs.

## 3. Arbitrarily large variation at each prescribed positive gap

**Theorem 2.** For integers \(k\ge1\) and \(r\ge2\), let
\[
 H_{k,r}=\bigsqcup_{i=1}^{r}K_{k+1},
 \qquad G_{k,r}=K_1\vee H_{k,r}.
 \tag{3.1}
\]
Then \(G_{k,r}\) is connected,
\[
 |V(G_{k,r})|=1+r(k+1),\qquad
 \Delta(G_{k,r})=k,\qquad
 \mathcal S_t(G_{k,r})=\{2,2r\}.
 \tag{3.2}
\]

**Proof.** Every vertex of \(H_{k,r}\) has degree \(k\).
The first identity in Theorem 1 therefore gives the stated gap.

Every inclusion-minimal total dominating set of a clique of order
at least two is a pair: a singleton cannot dominate itself, any
pair totally dominates, and any larger set contains such a pair.
A set totally dominates a disjoint union if and only if its
intersection with each component totally dominates that component.
It is inclusion-minimal exactly when each component intersection
is inclusion-minimal, since domination across different components
is impossible.
Thus each minimal total dominating set of \(H_{k,r}\) consists of
exactly two vertices from each of its \(r\) cliques, and
\[
 \mathcal S_t(H_{k,r})=\{2r\}.
 \tag{3.3}
\]
The second identity in Theorem 1 now proves (3.2).
The order and connectedness are immediate from the construction.
\(\square\)

For connected graphs of positive order greater than one, write
\[
 \Gamma_t(G)=\max\mathcal S_t(G),\qquad
 \operatorname{spread}_t(G)
 =\max\mathcal S_t(G)-\min\mathcal S_t(G).
\]
The family gives
\[
 \Gamma_t(G_{k,r})=2r,\qquad
 \operatorname{spread}_t(G_{k,r})=2r-2.
 \tag{3.4}
\]
For every fixed integer \(k\ge1\), both quantities are unbounded as
\(r\to\infty\), while the minimum size of a total dominating set
remains two. In particular there is no finite-valued function of
the positive gap alone that bounds either quantity for all
connected graphs.

On the other hand, the same cone construction with just one clique
gives \(K_{k+2}=K_1\vee K_{k+1}\), which has
\[
 \Delta(K_{k+2})=k,\qquad \mathcal S_t(K_{k+2})=\{2\}.
 \tag{3.5}
\]
Thus every prescribed positive integer gap occurs both in a
well-total-dominated graph and in graphs with arbitrarily large
variation between minimal total dominating-set sizes.

The smallest member with \(k=1,r=2\) is two triangles sharing their
universal vertex, the gap-one example in Agent29's manuscript.
Theorem 2 extends that example simultaneously in the prescribed
gap and in the size of the variation; Theorem 1 identifies the
exact mechanism for every cone.

## 4. Scope, credit, and review status

The underlying equality question is
[Written on the Wall II, Conjecture 320](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html).
Agent29's frozen manuscript, *WOWII 320: even-distance equality
forces a universal support*, exact Git blob
a55ffbd8416e9dd509fb27d36d00367ab495a2f1, gives the equality
characterization and the \(K_1\vee(2K_2)\) gap-one example.
Those are credited dependencies and context, not novelty claims
of this note.

The parent review reports a prior public announcement of the exact
equality characterization; its original novelty gate remains
held/adverse. The present note does not clear or alter that gate.
The proofs of Theorems 1 and 2 are self-contained and use no
enumeration. Their scoped priority has not been independently
established. They are Agent54 author-level companion results,
pending independent review, with zero additional original-problem
count. No classification of all graphs at an arbitrary gap is
asserted.
