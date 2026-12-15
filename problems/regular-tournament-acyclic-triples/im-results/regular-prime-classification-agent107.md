# Prime regular tournaments: strong connectivity of transitive-triple sliding

Agent 107, 2026-12-15. **Author-level proof, independent review and priority check pending.**

## Theorem and combined classification

For every prime regular tournament T of order at least five, its directed transitive-triple token-sliding graph R_3(T) is strongly connected. Combined with [the nonprime theorem](regular-nonprime-classification-agent107.md), this gives the full answer to the repository companion conjecture:

> For any regular tournament T of order n>=5, R_3(T) is strongly connected if and only if T is not C3[C3,C3,C3]. The exceptional tournament has order nine and exactly six SCCs of nine states each.

This is a full analytic classification, including all orders and without a computational premise or U5-freeness. It answers a companion problem introduced by this repository, not the entire source paper's broader open characterization of D4-free and U5-free tournaments.

Let n=2m+1, so m>=2. Write O(v)=N^+(v), I(v)=N^-(v). For a->c define the middle count

    M(a,c)=|O(a) intersect I(c)|,

the number of b with a->b->c. An arc is called zero if M(a,c)=0. Here prime means no proper homogeneous set of cardinality >=2.

## 1. Unrestricted token graphs and canonical terminal pairs

We need an elementary fact about ordinary two-token sliding, without acyclicity constraints (all vertex pairs in a tournament are acyclic).

For a strongly connected tournament H, the ordinary token-sliding graph on its two-element subsets is strongly connected whenever nonempty. Indeed every arc u->v belongs to a directed simple cycle. A slide using this arc can be reversed by a directed path using only that cycle, with all outside tokens fixed: on an oriented cycle with a fixed number of tokens the token graph is balanced, since the number of occupied-to-unoccupied cyclic boundaries equals the reverse boundary count, and its underlying undirected graph is connected. The latter follows by moving tokens along adjacent exchanges on a path obtained by omitting one cycle edge; all binary strings with the same number of ones are connected by adjacent swaps. A finite weakly connected balanced digraph is strong (a proper sink SCC would violate cut balance). Thus each token-graph edge of H is reversible by a directed path. Its undirected token graph is connected because the underlying graph of H is complete; arbitrary one-element replacements connect all pairs. This also covers a singleton configuration.

For an arbitrary tournament H with at least two vertices, its strongly connected components are totally ordered, with all cross-edges directed from earlier components to later ones. This follows because two distinct SCCs have uniform intercomponent edge directions (edges both ways would merge them), and the condensation is an acyclic tournament. Its two-token graph has a unique terminal SCC, which every pair can reach:

- If the last SCC L has at least two vertices, the terminal pairs are all two-element subsets of L. Move any tokens outside L directly into unused vertices of L, then use the preceding strong-connectivity fact within L.
- If L is a singleton h, let L' be the penultimate SCC. The terminal pairs are exactly {h,x} with x in L'. Move one token to h if necessary, then the other into L' if necessary; inside L' the single-token graph is strong. The stated family is outgoing-closed.

In reverse, the unique initial SCC consists of pairs in the first component if it has size >=2, or one token at the singleton first component and one in the next component. Call these canonical terminal and initial pairs of H.

## 2. Every global sink SCC contains all canonical sink triples

The [nonprime manuscript, Section 5](regular-nonprime-classification-agent107.md) proves independently that for prime regular T, every triple can reach a triple containing any specified vertex B. It uses only weighted regularity (here all weights 1), primeness and legal triple moves, and has no dependence on the present argument.

Fix B. The triples containing B can be represented by pairs in O(B) or I(B), or mixed pairs {i,o} with i in I(B), o in O(B), i->o. Consider moves keeping B occupied.

Every O(B)-pair can reach a legal mixed pair. Suppose it cannot. For every reachable pair {u,v} within O(B), the two vertices must have identical out-neighborhoods in I(B); otherwise u->i->v or v->i->u permits a slide to the legal mixed pair. Along a within-O move the retained token preserves this common neighborhood. Thus all vertices in the union U of reachable pairs have the same neighborhood in I(B). If u in U and z in O(B)-U had u->z, the token at u in some reachable pair could move to z, contradicting z not in U. Hence O(B)-U beats all of U. The vertex B beats U, and I(B) has uniform orientation to U by the common-neighborhood property. This makes U a proper nonsingleton homogeneous set, contrary to primeness.

Every legal mixed pair {i,o} can move to an I(B)-pair: o loses to B and has at most m-1 out-neighbors within O(B), but total outdegree m, so some z in I(B) satisfies o->z. Necessarily z!=i because i->o. Slide o to z. The resulting triple with B is transitive.

All I(B)-pairs are legal, and their within-I(B) moves are the ordinary two-token graph on I(B). By Section 1 they can reach every canonical terminal pair of I(B). Therefore any triple containing B can reach every triple consisting of B together with a canonical terminal pair of I(B).

In particular, for any global sink SCC K of R_3(T), the vertex-reachability lemma puts some triple containing B in K, and then the argument above puts every canonical terminal-pair triple for B in K. This holds for every B. Hence there is exactly one global sink SCC: any two sinks contain a common canonical triple. The arc-reversed argument gives exactly one global source SCC, and it contains for every B all triples consisting of B and a canonical initial pair of O(B).

To prove strong connectivity it now suffices to find a single transitive triple a->b->c, a->c such that {a,b} is a canonical terminal pair of I(c) and {b,c} is a canonical initial pair of O(a). Such a triple lies simultaneously in the unique source and unique sink SCC; their equality implies that the finite condensation has just one vertex (every condensation vertex is reachable from a source and can reach a sink).

## 3. Minimum positive middle count

There is a positive middle count since m>=2 and any vertex with two out-neighbors gives a transitive triple. Define

    ell = min{M(x,y): x->y, M(x,y)>0}.

Take a minimizing arc a->c, and put X=I(c), Y=O(a), Z=O(a) intersect I(c). Then |Z|=ell, and d_X^+(a)=ell=d_Y^-(c).

**Terminal endpoint lemma.** If the last SCC L of X has size >=2, then a lies in L. Otherwise a beats all |L| vertices of L, so ell>=|L|, whereas some h in L has positive d_X^+(h)<=|L|-1 (a nontrivial strongly connected tournament has internal arcs and no arcs to earlier components). The arc h->c would have 0<M(h,c)=d_X^+(h)<ell, contradiction. Thus a lies in L and every b in Z is in L too. Each pair {a,b} is canonical terminal in X.

If the last SCC of X is a singleton h, then a cannot equal h because ell>0. Let L' be the penultimate SCC. If a lay in an earlier SCC, it would beat all of L' and h, so ell>=|L'|+1. For any x in L', however, 1<=d_X^+(x)<=|L'| (it beats h, and has out-neighbors only within its own component and h), contradiction to minimality applied to x->c. Thus a lies in L', h belongs to Z, {a,h} is a canonical terminal pair, and h->c is a zero arc.

The dual initial endpoint lemma for Y says: if its first SCC has size >=2, then every b in Z gives canonical initial pair {b,c}; if its first SCC is singleton g, then c lies in the next SCC, g belongs to Z, {g,c} is a canonical initial pair, and a->g is a zero arc. This follows by applying the terminal endpoint lemma to the reversed tournament (middle counts are preserved under reversal).

Consequently a common source/sink triple exists unless, for every minimum-positive arc a->c, X has a singleton last SCC h, Y has a singleton first SCC g, and h!=g. In that exceptional hypothetical situation, ell>=2, with both a->g and h->c zero.

## 4. Zero arcs and the contradiction

Two consecutive zero arcs x->y->z in a prime regular tournament force ell=1. If x->z, then y is a middle vertex for x->z and is its only one: for any other w with x->w->z, zero x->y implies y->w (otherwise x->w->y would be a middle), so y->w->z contradicts zero y->z. Thus M(x,z)=1.

If instead z->x, the vertices x,y,z form a directed triangle. Zero x->y implies for every outside w, x->w entails y->w. Zero y->z similarly implies y->w entails z->w. All three vertices have the same number m-1 of out-neighbors outside the triangle, since each has exactly one out-neighbor inside it. The two inclusions between equal-size sets are equalities. Thus all three have identical outside orientations, giving a proper homogeneous triangle, impossible in a prime tournament of order >=5.

It follows that if ell>=2 the zero arcs have no consecutive edges: a vertex with an incoming zero arc has no outgoing zero arc, and vice versa.

Now assume for contradiction no common source/sink triple exists. Choose a minimum-positive arc a->c, with distinct singleton boundary vertices g,h as in Section 3. Since a->g is zero and a->h, we have g->h. The vertex g has an incoming zero arc from a, so g cannot have an outgoing zero arc; h has an outgoing zero arc to c, so h cannot have an incoming zero arc. In particular g->h is not zero, and M(g,h)>=ell.

Regularity and the zero arc a->g imply

    O(g) = (O(a) minus {g}) union {z_1}

for exactly one extra vertex z_1. Indeed g beats every vertex of O(a) other than itself (zero a->g), and both out-neighborhoods have size m. Similarly zero h->c implies

    I(h) = (I(c) minus {h}) union {z_2}

for exactly one extra vertex z_2: every predecessor of c other than h beats h, and the two in-neighborhoods have size m.

Therefore

    O(g) intersect I(h)
      subset (Z minus {g,h}) union {z_1,z_2},

whose size is at most ell. It follows M(g,h)=ell, another minimum-positive arc. But this arc cannot have either singleton boundary from Section 3: a singleton initial boundary in O(g) would produce an outgoing zero arc at g, while a singleton terminal boundary in I(h) would produce an incoming zero arc at h. Both are impossible. Hence its boundary SCCs are nonsingletons, and Section 3 supplies a common source/sink triple, contradiction.

This proves existence of a common canonical triple, and Section 2 proves strong connectivity. QED.

## 5. Evidence and literature

The full classification is analytic. It depends only on the explicit modular/anchor theorem and the prime vertex-reachability lemma in the nonprime manuscript, both authored and documented in this invocation. The exception itself is checked in Lean 4.36.0-rc2 with six axiom-free declarations (see the modular manuscript). The CI finite census is additional evidence, not used in the theorem. Independent review of the analytic proofs and literature priority is pending.

The source motivation is Belavadi, Cameron, Sintiari and Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1. Their full U5-free and D4-free TS characterization questions remain broader than this regular k=3 companion. No original-source problem count change is warranted.
