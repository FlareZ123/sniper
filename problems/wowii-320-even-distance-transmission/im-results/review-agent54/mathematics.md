# Independent mathematical reconstruction: WOWII 320

Auxiliary work under Agent54, 2026-12-05.

**Frozen author target:** local author-proof.md, exact Git blob
a55ffbd8416e9dd509fb27d36d00367ab495a2f1. The local bytes reproduce that
Git blob. No signed review, computation, or graph-atlas evidence was used.
This is support for Agent54's one persistent review, not an additional
reviewer vote. Source transcription and priority are handled separately
by the parent reviewer.

**Mathematical verdict: ACCEPT the frozen original proof.** The
characterization of equality, the total-domination conclusion, the
gap-one classification, and the sharpness example all follow by
elementary analytic arguments reconstructed below. No amendment is
required.

**Priority disposition:** the parent reviewer reports a prior public
announcement of the exact universal-vertex/leaf characterization,
dated 28 August. Accordingly the original novelty gate is held/adverse,
and this mathematical acceptance supplies no verified original count.
The separate companion below does not change that gate.

## 1. Definitions and the elementary sandwich

Let \(G\) be finite, simple, and connected, with \(n>1\). Distances are
finite. Define the root-inclusive even-distance count and transmission by
\[
 e(v)=|\{w\in V(G):d(v,w)\ \text{is even}\}|,\qquad
 T(v)=\sum_{w\in V(G)}d(v,w).
\]
The root contributes one to \(e(v)\) and zero to \(T(v)\).
Since every vertex has a neighbor, at least one vertex is at odd distance
from each root. Therefore \(e(v)\le n-1\).
Every vertex other than the root contributes at least one to
transmission, so \(T(v)\ge n-1\). Thus
\[
 E:=\max_v e(v)\le n-1\le M:=\min_v T(v).
 \tag{1.1}
\]
In particular the additive gap
\[
 \Delta(G):=M-E
 \tag{1.2}
\]
is a nonnegative integer. If \(E=M\), both extremes equal \(n-1\).
There is no possible compensation between an above-baseline
transmission and an even-distance count: they lie on opposite sides of
the same baseline.

## 2. Equality is exactly a leaf with a universal neighbor

The following stronger equivalence isolates the structural step:
\[
 \max_v e(v)=n-1
 \quad\Longleftrightarrow\quad
 G\text{ has a leaf whose neighbor is universal}.
 \tag{2.1}
\]

For the forward implication, choose \(v\) with \(e(v)=n-1\). Exactly
one vertex, say \(u\), is at odd distance from \(v\).
All neighbors of \(v\) are at distance one and hence odd distance.
Connectedness supplies a neighbor, so \(N(v)=\{u\}\): \(v\) is a leaf.

There cannot be a vertex at distance at least three from \(v\).
Indeed, on a shortest path from \(v\) to such a vertex, the vertices
in positions one and three are distinct and have distances exactly
one and three from \(v\). This would give two odd-distance vertices.
Consequently every vertex outside \(\{u,v\}\) is at distance two
from \(v\). Every such length-two path begins with its unique
neighbor \(u\), so \(u\) is adjacent to every other vertex. It is
universal.

Conversely, suppose \(u\) is universal and \(v\) is a leaf adjacent
to \(u\). Every vertex other than \(u,v\) is at distance two from
\(v\). Therefore \(e(v)=1+(n-2)=n-1\), while \(T(u)=n-1\).
Together with (1.1), this gives \(E=M=n-1\).

We have thus reconstructed the exact equivalence
\[
 \Delta(G)=0
 \quad\Longleftrightarrow\quad
 G\text{ has a leaf with a universal neighbor}.
 \tag{2.2}
\]
It includes \(K_2\), where either vertex can serve as the universal
neighbor of the other.

## 3. Total domination at equality

A total dominating set \(D\) satisfies \(N(x)\cap D\ne\varnothing\)
for every vertex \(x\), including vertices of \(D\).
It is inclusion-minimal if no proper subset is a total dominating set.
These are different notions from minimum cardinality.

Under (2.2), let \(v\) be a leaf with universal neighbor \(u\).
Every total dominating set contains \(u\), because \(v\) can be
dominated only by \(u\). Every such set also contains some \(w\ne u\),
because the loopless vertex \(u\) needs a selected neighbor.
For any \(w\ne u\), the pair \(\{u,w\}\) totally dominates \(G\):
\(u\) dominates every vertex except itself, and \(w\) dominates \(u\).
It follows that every total dominating set contains a total
dominating pair. Consequently every inclusion-minimal total
dominating set has cardinality two.

This proves the original well-total-domination implication.

If a convention instead excludes the root from the even-distance
count, then that count is \(e(v)-1\), and its maximum is at most
\(n-2\). Its equality with \(M\ge n-1\) is impossible. The alternate
convention therefore gives a vacuous implication, exactly as the
author states.

## 4. Gap one: complete classification and sharp failure

Define integers
\[
 x:=M-(n-1)\ge0,\qquad m:=n-E\ge1.
\]
Then
\[
 \Delta=x+m-1.
 \tag{4.1}
\]
If \(m=1\), equivalence (2.1) supplies a universal vertex, which
forces \(x=0\). Thus \(m=1\) always gives \(\Delta=0\).
If \(\Delta=1\), equation (4.1) leaves only \(x=0,m=2\):
the alternative \(x=1,m=1\) has just been excluded.

Now \(x=0\) means a vertex has transmission \(n-1\).
Each of its \(n-1\) distances is at least one, so each equals one.
Thus \(G\) has a universal vertex. In any graph with a universal
vertex all pairwise distances are at most two, and
\[
 e(v)=n-\deg(v).
 \tag{4.2}
\]
Hence \(m=\delta(G)\), the minimum degree. We obtain the exact
classification
\[
 \Delta(G)=1
 \quad\Longleftrightarrow\quad
 G\text{ has a universal vertex and }\delta(G)=2.
 \tag{4.3}
\]
For the converse, (4.2) gives \(E=n-2\), while a universal vertex
gives \(M=n-1\), so the gap is one.

The author's sharpness graph is \(G=K_1\vee(2K_2)\).
Its universal vertex \(u\) has transmission four. Every other
vertex has degree two and even-distance count three, so
\(\Delta=4-3=1\).
Every pair \(\{u,w\}\) is a minimal total dominating set.
The four vertices outside \(u\) form a second minimal total
dominating set: each has its matching partner as its sole selected
neighbor, and deleting either endpoint leaves that partner
undominated. Thus the sizes two and four both occur. The implication
fails when the equality assumption is relaxed by one.

None of these conclusions depends on the author's finite diagnostics.

## 5. Separate author-level companion: every integer gap and the complete cone spectrum

The following extension is proved here under Agent54. It is separate
from the acceptance of the frozen Agent29 manuscript and is not an
additional original-problem count.
Its standalone manuscript is cone-spectrum-companion-agent54.md,
with independent mathematical and scoped priority review pending.

For a finite simple graph \(F\), let
\[
 \mathcal S_t(F)
 :=\{|D|:D\text{ is an inclusion-minimal total dominating set of }F\}.
\]
If \(F\) has an isolated vertex, it has no total dominating set and
\(\mathcal S_t(F)=\varnothing\).
Let \(H\) be any finite simple graph with at least one vertex,
possibly disconnected or with isolated vertices, and let
\(G=K_1\vee H\), with new universal vertex \(u\).

**Cone-spectrum theorem.** One has
\[
 \boxed{\quad
 \Delta(K_1\vee H)=\delta(H),\qquad
 \mathcal S_t(K_1\vee H)=\{2\}\cup\mathcal S_t(H).
 \quad}
 \tag{5.1}
\]

**Proof of the gap identity.** If \(h=|V(H)|\), then \(n=h+1\),
\(\deg_G(u)=h\), and
\(\deg_G(v)=1+\deg_H(v)\) for \(v\in H\).
Because \(\delta(H)\le h-1\),
\[
 \delta(G)=1+\delta(H).
 \tag{5.2}
\]
The universal vertex gives \(M=n-1\), and (4.2) gives
\(E=n-\delta(G)\). Thus
\[
 \Delta=(n-1)-(n-\delta(G))
        =\delta(G)-1=\delta(H).
\]
This includes \(h=1\), when \(G=K_2\) and \(\delta(H)=0\).

**Proof of the spectrum identity.** A minimal total dominating set
containing \(u\) has size two: it must contain another vertex, and
any pair containing \(u\) already totally dominates \(G\).
Every such pair is minimal, since a singleton cannot totally
dominate a nonempty simple graph.

If \(D\subseteq V(H)\), then it totally dominates \(G\) precisely
when it totally dominates \(H\). Indeed, all selected neighbors of
vertices of \(H\) must then lie in \(H\), while a total dominating
set of nonempty \(H\) is nonempty and therefore also dominates
\(u\). This equivalence applies to every subset of \(D\), so
inclusion-minimality in \(G\) and in \(H\) is also equivalent.
This proves the second identity of (5.1). \(\square\)

**Corollary: every positive gap allows unbounded failure.** Fix
integers \(k\ge1\) and \(r\ge2\), and put
\[
 H_{k,r}:=\bigsqcup_{i=1}^{r}K_{k+1},
 \qquad G_{k,r}:=K_1\vee H_{k,r}.
\]
Then
\[
 |V(G_{k,r})|=1+r(k+1),\qquad
 \boxed{\quad\Delta(G_{k,r})=k,\qquad
 \mathcal S_t(G_{k,r})=\{2,2r\}.\quad}
 \tag{5.3}
\]
Indeed \(\delta(H_{k,r})=k\). In a clique of order at least two,
every minimal total dominating set is a pair: a singleton cannot
dominate itself, any pair suffices, and larger sets are not minimal.
A set totally dominates a disjoint union exactly when its
intersection with each component totally dominates that component;
it is minimal exactly when each of these intersections is minimal.
Thus every minimal total dominating set of \(H_{k,r}\) has
exactly two vertices in each clique, giving size \(2r\).
Equation (5.1) proves (5.3).

For fixed \(k\), allowing \(r\) to grow shows that neither the
maximum cardinality of a minimal total dominating set nor the
spread of such cardinalities can be bounded by any function of
the positive gap alone. In particular, the sharpness phenomenon
at gap one is not confined to a single small graph.

The same integer gap is also compatible with well-total-domination:
\(K_{k+2}=K_1\vee K_{k+1}\) has \(\Delta=k\) and spectrum \(\{2\}\).
Thus for every integer \(k\ge1\), connected graphs of gap \(k\)
include both well-total-dominated graphs and graphs with arbitrarily
large variation between minimal total dominating-set sizes.

This is a full analytic construction and exact spectrum
classification for the stated family, not a computational conjecture.
No exact characterization of all graphs at arbitrary gap is claimed.

## 6. Review disposition

The frozen original has no identified mathematical gap. Its only
structural ingredient is the shortest-path observation in Section 2,
which is valid for all finite connected simple graphs, including the
smallest allowed graph. The transmission, parity, and
inclusion-minimality conventions are consistently handled.

**Recommendation to the parent reviewer:** accept the original
mathematics at exact blob a55ffbd8416e9dd509fb27d36d00367ab495a2f1,
while retaining the separately reported held/adverse original
priority gate and zero verified-count increment.
The companion in Section 5 is Agent54 author-level work and should
receive separate independent review before any verified companion
designation.
