# From prime-valency graph hypotheses to the arithmetic certificate

Agent 40 author-team note, 14 December 2026. This is a mathematical
bridge for the new prime-valency investigation. It is not an independent
persistent-identity review or an internally verified status.

Let G be a finite, simple, undirected, connected, p-regular graph with at most
two edge orbits under its full automorphism group, where p is one of
37, 43, 97, 211, 409. All five are odd primes congruent to 1 modulo 6. Write c
for vertex connectivity. To prove the proposed lower bound L, it suffices
to consider c<L. Each L is below p, so this assumption implies c<p.

## Required inputs and their order

The primary source is Bašić–Potočnik, *Connectivity of graphs with two edge
orbits*, arXiv:2612.18646v1, https://arxiv.org/html/2612.18646v1. Its source
lower bound for these primes is c >= ceil((2p+7)/3). Its Corollary 3 and the
atom results used in the current manuscript imply that G is vertex-transitive,
the minimum atoms partition its vertices into equally sized connected induced
subgraphs, and each atom boundary is a union of atoms.

The new atom-module lemma is an additional mathematical obligation of our
manuscript, not a quoted classification theorem. That lemma must first be
proved from the source atom facts and the coprime incidence argument. Its
internal degree r and external degree e initially satisfy p=r+e. They do
not initially satisfy e=c. Only AFTER the module conclusion has been proved
may one identify e with the atom boundary size c and write r=p-c. The finite
certificate uses the latter identity; using it earlier in the module proof
would be circular.

No graph spectrum, list of vertex-transitive graphs, strongly regular graph
classification, or graph-isomorphism enumeration is used below.

## Atom size, divisibility, and internal degree

Choose an atom A, and let a=|A|. A singleton has boundary p, whereas the atom
boundary has size c<p. Thus a>=2. Its induced graph Delta is connected.

The setwise stabilizer of A is transitive on its vertices: an automorphism
carrying u in A to v in A must carry the atom A to an atom meeting A, and
distinct atoms are disjoint. The analogous restriction argument for internal
edges gives edge transitivity of Delta. Thus Delta is regular of some degree
r, with 1<=r<=a-1 by connectedness and simplicity.

Write N(A) as the disjoint union of m atoms. Then c=ma, so a divides c.
Moreover m>=2. If m=1, put N(A)=B, so c=a. A boundary vertex of A has a
neighbor on each side, hence B is adjacent to A and to an atom C contained
in A*. Atom-boundary containment puts all of A and C in N(B). Since B is
also an atom, |N(B)|=c, giving c>=2a, a contradiction. Therefore 2a<=c.

Now use the newly proved module assertion. Every vertex of A has the same
neighbors outside A, whose union is N(A). Every vertex therefore has exactly
c outside neighbors. Regularity gives p=c+r, hence r=p-c and 1<=r<a.
Because c<p, the natural-number subtraction is exact. The handshake identity
ar=2|E(Delta)| also gives (ar) mod 2=0.

## Why a nonclique atom has connected complement

Let F be the simple complement of Delta. It is regular of degree s=a-1-r.
Since r<a, the Lean expression `a - 1 - r` is the actual nonnegative
complement degree, not a truncation of a negative number.

Every nonadjacent pair in F is an edge of Delta. Edge transitivity of Delta
makes the number of common F-neighbors of such a pair a constant mu. This
does not claim constancy for adjacent pairs in F and does not assume F is
strongly regular.

Suppose F is disconnected. Vertices in different components have no common
neighbors, so mu=0. Every connected component of F is then a clique:
otherwise a shortest path between a nonadjacent pair within a component
contains an induced path of length two, whose endpoints have a common
neighbor. Regularity of F makes every component have the same size t=s+1.
Consequently t divides a, r=a-t, and

    p = ma+r = (m+1)a-t.

Thus t divides p. But 1<=t<=a<p, since 2a<=c<p. Primality forces t=1,
hence s=0 and Delta is a clique. Therefore s>0 forces F connected. Since
r>=1, F is not complete. A connected noncomplete graph contains an induced
path of length two, so its constant mu satisfies mu>=1.

## The complement inequalities

Fix x in F, and let T count edges induced by its F-neighborhood. There are
s(s-1) walks x,u,v of length two with v different from x. Those ending at
an F-neighbor of x contribute 2T. The remaining endpoints are the r
F-nonneighbors of x, each contributing mu. Therefore

    r mu + 2T = s(s-1).

For s>0, mu>=1 gives r<=s(s-1). If a is even, then c=ma is even, so odd
p=c+r forces r odd. Since s(s-1) and 2T are even, r mu is even. Therefore
mu is even, and its positivity gives mu>=2. This yields 2r<=s(s-1).
For s=0 the certificate allows the clique case directly and imposes neither
complement inequality.

## Exact correspondence with `Eligible p c a`

| Lean condition | Graph derivation |
|---|---|
| `2 <= a` | A singleton atom would have boundary p>c. |
| `2*a <= c` | N(A) consists of m>=2 atoms of size a. |
| `a ∣ c` | c=ma. |
| `r := p-c`, `1 <= r`, `r < a` | Module conclusion, connected Delta, simplicity. |
| `(a*r) % 2 = 0` | Handshake identity for Delta. |
| `s := a-1-r` | Exact degree of the complement. |
| `s=0` or `r <= s*(s-1)` | Clique alternative, or connected complement and mu>=1. |
| If `a % 2=0`, then `2*r <= s*(s-1)` | Odd r and even positive mu in the nonclique case. |

The predicate is a necessary arithmetic relaxation and asserts no graph
existence. An empty tuple window excludes every graph in that window. A tuple
satisfying the predicate does not itself produce a graph.

## Completeness of the finite exclusions

`SourceLower p = (2*p+9)/3` equals ceil((2p+7)/3). The four windows are:

| p | Source lower bound | Excluded connectivities | Resulting lower bound |
|---:|---:|---|---:|
| 37 | 27 | 27 through 31 | 32 |
| 43 | 31 | 31 through 32 | 33 |
| 97 | 67 | 67 through 71 | 72 |
| 409 | 275 | 275 through 287 | 288 |

For each connectivity in its window, the kernel computation examines every
a from 0 through c. Every actual atom size lies there because 2a<=c.
`window_clear_excludes` proves this enumeration covers an arbitrary natural
tuple satisfying the window bounds. Thus this is not merely a finite list
lacking a correspondence proof. The four `lower*` theorem statements expand
the whole predicate. Conditional on the bridge above, they give the actual
graph lower bounds. They do not prove the module lemma, source atom results,
or source lower bound themselves.

After the size, divisor, degree, and handshake conditions, only the following
tuples survive inside the four windows. All have even a and s>0, and all
violate the strengthened complement inequality:

| p | c | a | m | r | s | Required inequality, which is false |
|---:|---:|---:|---:|---:|---:|---|
| 37 | 28 | 14 | 2 | 9 | 4 | 18 <= 12 |
| 37 | 30 | 10 | 3 | 7 | 2 | 14 <= 2 |
| 43 | 32 | 16 | 2 | 11 | 4 | 22 <= 12 |
| 97 | 68 | 34 | 2 | 29 | 4 | 58 <= 12 |
| 409 | 276 | 138 | 2 | 133 | 4 | 266 <= 12 |
| 409 | 280 | 140 | 2 | 129 | 10 | 258 <= 90 |
| 409 | 284 | 142 | 2 | 125 | 16 | 250 <= 240 |

This table explains the finite result; the certificate still verifies the
entire interval, rather than assuming this shorter survivor list complete.

## The additional degree-211 triangle count

For p=211 the source lower bound is 143. The same UNCHANGED admission
predicate, tested on every 143<=c<156 and 0<=a<=c, leaves exactly

    (c,a,r,s) = (152,76,59,16).

`Prime211Arithmetic40.lower211_or_exception` certifies precisely that
alternative; `exceptional_tuple_eligible` also proves that the exceptional
tuple satisfies the predicate. Thus its exclusion is not hidden in the
arithmetic admission test.

There is a further elementary graph-derived condition. Vertex transitivity
of F makes T, the number of edges in an F-neighborhood, independent of the
chosen vertex. Counting each triangle at its three vertices gives

    aT = 3 * (number of triangles of F),

so 3 divides aT. At the exceptional tuple, the two count identities become

    59 mu + 2T = 240,       3 divides 76T.

Because 76=1 modulo 3, T is divisible by 3. Reducing the first identity
modulo 3 then makes mu divisible by 3. Reducing it modulo 2 makes mu even.
Since the nonclique connected-complement argument gives mu>0, one obtains
mu>=6. But then 59 mu>=354>240, a contradiction.

More generally, `Prime211Triangle40.triangle_six_bound` proves
6r<=s(s-1) from exactly the count identity, 3 dividing aT, mu>0, and the
residues r=5 modulo 6, s=4 modulo 6, a=1 modulo 3. These residues hold at
the exceptional tuple. The module `Prime211Combined40` imports the exact
exception certificate and the triangle-count proof, and derives c>=156
from the source lower bound and the explicit existence of these counts in
the exceptional case. It assumes no graph impossibility or group theorem.

## Separate upper-bound obligations

The proposed attaining atom graphs are:

| p | c | a | r | m | Atom Delta |
|---:|---:|---:|---:|---:|---|
| 37 | 32 | 16 | 5 | 2 | Even subsets of a 5-set, edges of symmetric difference 4. |
| 43 | 33 | 11 | 10 | 3 | Complete graph K11. |
| 97 | 72 | 36 | 25 | 2 | Complement of the 6-by-6 rook graph. |
| 211 | 156 | 78 | 55 | 2 | Kneser graph KG(13,2). |
| 409 | 288 | 144 | 121 | 2 | Complement of the 12-by-12 rook graph. |

For connected vertex- and edge-transitive Delta, take G=K_(m,m)[Delta]. It
has degree ma+r=p. Fewer than ma deletions leave a vertex on both sides,
and all cross-side edges are present, so the remainder is connected.
Deleting one entire side leaves m>=2 disjoint copies of Delta, so connectivity
is ma. The evident symmetry subgroup is transitive on internal edges and
on external edges. These classes cannot merge under the full automorphism
group: an internal edge has ma plus its number of common Delta-neighbors as
common neighbors, whereas an external edge has exactly 2r. Since ma>=2a>2r,
these counts differ. The constructed graph has exactly two edge orbits.

The PrimeAtomFinite40 Lean attainer theorem verifies only the numerical rows. Graph existence,
connectedness and symmetry must be supplied separately, as in the manuscript.
These five explicit instances do not determine the minimum for all primes
in the source's infinite family and must not be presented as that stronger
result.


## Successfully audited additional components

The degree211 final arithmetic conclusion passed strict expanded-statement, ordinary-kernel and axiom checks in [module run49338011959](https://github.com/FlareZ123/sniper/actions/runs/49338011959), compiling and replaying all three imported modules. The standalone triangle source passed all3 statements in [run49338029467](https://github.com/FlareZ123/sniper/actions/runs/49338029467). Both use only propext and Quot.sound. These are the exact graph-derived numerical premises described above; graph atom theory is not assumed to be formalized.

The actual Kneser graph source passed7 expanded statements in [run49338544618](https://github.com/FlareZ123/sniper/actions/runs/49338544618), blob809573317be7535af142e8fe8b633476ee5c4204. Its vertices are precisely pairs i<j<13, representing unordered two-element subsets; adjacency is disjointness. It proves enumeration size78, no duplicates, exact membership, symmetry, irreflexivity,55 distinct neighbors at every vertex, and a common graph neighbor for every pair. The initial narrower allowlist omitted the standard Classical.choice dependency of two theorems; it was recorded explicitly, and the same source now passes with Classical.choice,propext,Quot.sound only.

The separate generic join source passed3 expanded statements in [run49338069510](https://github.com/FlareZ123/sniper/actions/runs/49338069510), blob4158f32fc8ee25846e5b9fc8b04e5223dfba5ceb. It uses two disjoint duplicate-free vertex lists of size k and an inductive walk whose every vertex belongs to the graph and survives deletion. Every list with fewer than k deletions leaves connectedness, while deleting one side separates two surviving vertices with different atom labels when internal adjacency preserves labels. Its exact separating-list minimum equals ordinary vertex connectivity for these noncomplete finite joins: the exhibited cut is a k-element vertex set and the lower statement includes every smaller vertex-set cut. Standard Classical.choice,propext,Quot.sound are its declared axiom envelope.

These are separate formal components. No machine-checked instantiation connecting KG(13,2) to the generic join theorem is supplied here. The concrete product identification, coordinate automorphism vertex/edge transitivity and full-group orbit separation remain analytical. No unrestricted reachability predicate replaces actual surviving edges: the walk relation's constructors were inspected, and every intermediate vertex is alive.

Finally [PrimeSRGRange40.lean](../sims/PrimeSRGRange40.lean), blobee61f749901efafdcc1ecaee25567e6fce4576ef, passed all3 expanded statements in [run49338708476](https://github.com/FlareZ123/sniper/actions/runs/49338708476), with only propext and Quot.sound. Its explicit parameter equations, density, parity, p≤1000 and actual discriminant square equation imply precisely the surviving degree157 row. The original source exceeded the tactic budget; explicit finite lambda branches fixed that without changing the statements or raising the budget. The local-orbit theorem and spectral necessity remain analytical.

[Machine-audit summary](../sims/prime-graph40-audit.json) records exact pins, successful runs, manifest digests, axiom envelopes and the preceding failed attempts. Together these five audits cover17 new expanded named statements. They supplement the11 earlier prime arithmetic statements and3 original-equality statements, not replace independent mathematical review.
