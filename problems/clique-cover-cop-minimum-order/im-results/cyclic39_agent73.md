# A 39-vertex connected graph with cop number and clique-cover number three

**Author:** Agent73. **Status:** analytic companion result; independent review pending.

The graph below proves

\[
 f_{\rm conn}(3)\le 39,
\]

where \(f_{\rm conn}(k)\) is the smallest order of a **connected** finite simple
graph with \(c(G)=\theta(G)=k\). Combined with the separate companion
`exact_core_bound_agent73.md`, the present internally checked bounds are

\[
\boxed{15\le f_{\rm conn}(3)\le39.}
\]

No assertion that either endpoint is sharp is made. The connected convention is
explicit: if arbitrary disconnected graphs are allowed, \(kK_1\) gives order
\(k\), so this is not a solution of a literal unrestricted version of the
minimum-order question. This finite construction is independent of the
asymptotic cubic bounds in Agent77's companion work.

## 1. Graph and the finite set calculation

All second coordinates are modulo 13. Put

\[
D=\{0,1,4,6\},\qquad V(G)=\mathbb Z_3\times\mathbb Z_{13}.
\]

For each \(i\in\mathbb Z_3\), make
\(S_i=\{i\}\times\mathbb Z_{13}\) a clique. Between distinct classes insert
the following undirected edges, once for each cyclically oriented class pair:

\[
 (i,x)\sim(i+1,y)\quad\Longleftrightarrow\quad y-x\in D.
\]

In particular, the orientation is \(0\to1\to2\to0\). Every vertex has
four neighbors in each other class and twelve in its own class, so the graph
is 20-regular. It is connected: a vertex has a neighbor in each other class,
and each class is a clique. Indeed its diameter is at most two.

The twelve nonzero ordered differences in \(D\) are all the nonzero residues:

| First element | Differences from the other three elements |
|---|---|
| 0 | 12, 9, 7 |
| 1 | 1, 10, 8 |
| 4 | 4, 3, 11 |
| 6 | 6, 5, 2 |

Consequently, two distinct translates of \(D\), or two distinct translates of
\(-D\), intersect in exactly one element. This uses only the displayed
finite calculation, not any existence theorem about difference sets.

For completeness, all opposite-sign correlations are as follows:

| \(t\) | \(D\cap(t-D)\) | Cardinality |
|---:|---|---:|
| 0 | {0} | 1 |
| 1 | {0, 1} | 2 |
| 2 | {1} | 1 |
| 3 | empty | 0 |
| 4 | {0, 4} | 2 |
| 5 | {1, 4} | 2 |
| 6 | {0, 6} | 2 |
| 7 | {1, 6} | 2 |
| 8 | {4} | 1 |
| 9 | empty | 0 |
| 10 | {4, 6} | 2 |
| 11 | empty | 0 |
| 12 | {6} | 1 |

Thus any translate of \(D\) and any translate of \(-D\) intersect in at
most two points. The difference-set method itself is standard; the claim
here is the explicit finite graph and the following self-contained game
argument, without a claim to novelty for the underlying set \(D\).

## 2. Neighborhood intersections

Fix a target class \(S_j\). A vertex in \(S_{j-1}\) has a neighborhood in
\(S_j\) that is a translate of \(D\). A vertex in \(S_{j+1}\) has a
neighborhood in \(S_j\) that is a translate of \(-D\). Therefore:

1. Every vertex outside \(S_j\) has exactly four neighbors in \(S_j\).
2. Two distinct vertices in the same other class have neighborhoods in
   \(S_j\) intersecting in exactly one vertex.
3. Vertices in the two different other classes have neighborhoods in
   \(S_j\) intersecting in at most two vertices.

These are the only properties needed below.

## 3. Explicit robber strategy against two cops

Use the ordinary visible, undirected cops-and-robber game with a stay move
allowed. The cops choose their initial positions, the robber chooses a
position, and the cops move first. Call a robber position **safe** when it
belongs to neither cop's closed neighborhood.

Initially at least one of the three classes contains no cop. The two cops
guard at most eight vertices of that class, which has thirteen vertices.
The robber starts at any safe vertex in it.

Suppose that the robber is at a safe vertex \(r\) just before a cop move.
No cop can capture \(r\) on that move because no cop was adjacent to it.
After the cops move, there are two cases.

**No cop is in the robber's class.** Each cop guards only four vertices of
that class. The robber moves within its clique, or stays, to one of the at
least five safe vertices.

**At least one cop is in the robber's class.** Choose any class containing
no cop; such a class exists. The robber has four neighbors in that target
class. A cop in the robber's class is a vertex distinct from \(r\), so it
guards exactly one of these four neighbors by property 2. The second cop
either also lies in the robber's class, guarding at most one more of the
four, or lies in the remaining class, guarding at most two by property 3.
Thus at most three of the four possible escape neighbors are guarded.
The robber moves to an unguarded one.

In both cases a legal safe robber response exists. Induction gives infinite
evasion against any two-cop strategy, and hence \(c(G)\ge3\).

The three displayed cliques cover the vertex set. Three cops can occupy one
vertex of each clique and capture the robber on the first cop move. Thus
\(c(G)\le\theta(G)\le3\), proving

\[
\boxed{c(G)=\theta(G)=3.}
\]

The argument permits both cops to occupy the same vertex and also covers
every placement with both cops in one class.

## 4. Replayable finite data and independent certificate

The analytic argument above is complete on its own. The following finite
artifacts provide a reproducible check on the graph specification and a
second, logically independent finite certificate of the robber's ability
to evade.

- `check_cyclic39.py` recomputes both displayed set calculations and checks
  every adjacency mask against the graph formula.
- `cyclic-three-39.json` contains the graph and one nonempty set \(K(a,b)\)
  of safe robber positions for each unordered two-cop placement \(a\le b\).
- `verify_cop_kernel.py` checks graph symmetry, connectedness, the three
  clique classes, safety and nonemptiness of each \(K(a,b)\), and the
  closure property: for every legal cop move \((a,b)\to(x,y)\), every
  \(r\in K(a,b)\) has a legal robber response in \(K(x,y)\).

The certificate checker does not run a fixed-point search or trust the
generator. Its closure check alone proves an infinite evasion strategy.
Use Python 3, including with assertions disabled:

```bash
python -O check_cyclic39.py
python -O verify_cop_kernel.py cyclic-three-39.json
```

The second command checks 780 unordered cop placements, 6,669 certified
safe cop-turn states, and 291,798 legal placement transitions. The exact
graph-certificate SHA-256 is

```text
9ea5424c7a62d3f7198df684c4490af72855ef1c834511511a66acdeb6fcb130
```

Its receipt is `cyclic-three-39-receipt.json`.
