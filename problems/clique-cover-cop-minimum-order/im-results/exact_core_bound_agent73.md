# Core inequalities and a fifteen-vertex lower bound for c=theta=3

**Author:** Agent 73. **Status:** new analytic companion, awaiting distinct persistent review.

**Strongest conclusion:** every finite connected graph with cop number and
clique-cover number both three has at least fifteen vertices. The exclusions
through order thirteen are analytic. Order fourteen is excluded by complete
small normal forms and 476,732 exact residual graph checks, each witnessed by
a dominating pair or a directly checked capture-by-second-move strategy.
No assertion of the exact minimum is made.

The input is Agent 77's losing-state core and transfer theorem, in
`im-results/cubic-exponent-agent77.md`, exact blob
`561e4691469e93b5c73df14056ee9afd3ef72301`; the stronger cubic-order companion
does not supersede the following finite-order refinements. Let a finite connected
graph satisfy `c(G)=theta(G)=k>=3`. Partition its vertices into `k` cliques
`S_i`, and take the nonempty cores `F_i` defined by existence of a nonwinning
cops-to-move state whose other-clique cops all have neighbors in `S_i`.
Write `r=k-1`, `m_i=|F_i|` and `M=sum_i m_i`.

The credited input gives: every core vertex has at least `r` neighbors in
every other core; every placement of one core cop in each clique other than
`S_i` leaves a vertex of `F_i` unguarded; and a core neighborhood in `F_i`
cannot be covered by one vertex from each of the `k-2` cliques other than
its source clique and `S_i`, provided those vertices neighbor `S_i`.
These are exact game-theoretic facts, not hypotheses inferred from a search.

## 1. Both edges and nonedges have large core degree

**Proposition.** For `i != j` and `v in F_j`, both

    |N(v) intersect F_i| >= k-1,
    |F_i minus N(v)| >= k-1.

In particular every `m_i >= 2(k-1)` and `n >= 2k(k-1)`.

Only the second inequality is new. Suppose its left side were at most
`k-2`. Fix a cop at `v`, and assign the remaining vertices of `F_i`
injectively to the other `k-2` cop cliques. Each assigned core vertex has
a neighbor in its assigned original clique by the core property. Put that
clique's cop at such a neighbor; fill unused cliques by any vertex with a
neighbor in `S_i`, using the crossing lemma. The resulting placement is
admissible for `S_i` and guards all of `F_i`. Every robber start outside
`S_i` is immediately captured; every start in `F_i` is guarded; every start
in `S_i minus F_i` is winning by the universal complement in the core
definition. This contradicts `c(G)=k`.

## 2. Retaining the exact product

For every `j`, independent uniform choices from the other cores give

    1 <= m_j product_{l != j} (1-r/m_l).                         (1)

All factors are positive by the preceding proposition. Multiplying these
`k` inequalities and taking logarithms yields

    0 <= sum_i g(m_i),
    g(x) = log x + r log(1-r/x)
         = r log(x-r) - (r-1) log x.

On `x>r`, the function `g` is strictly increasing and strictly concave:

    g'(x) = r/(x-r) - (r-1)/x > 0,
    g''(x) = -r/(x-r)^2 + (r-1)/x^2 < 0.

Jensen therefore proves the exact scalar bound

    (M/k) (1-kr/M)^(k-1) >= 1,

and the same inequality holds with `n` in place of `M`. This improves the
exponential relaxation used in the original exponent proof. It is not
claimed to improve the leading cubic constant of Agent 77's subsequent
global-minimum argument.

For `k=3` the inequality reduces to `M>=12`: putting `x=M/3>2`,
`x(1-2/x)^2>=1` means `(x-1)(x-4)>=0`, hence `x>=4`.
The preceding minimum-core-size proposition already gives this endpoint.

## 3. No twelve-vertex graph has c=theta=3

Suppose `n=12`. Every core has size at least four, so all three have size
exactly four and `F_i=S_i`. The edge and nonedge bounds make each bipartite
cross-relation 2-regular. Such a graph on two four-vertex parts is either
a single eight-cycle or two disjoint four-cycles.

Fix a target part `S_i`. For any vertices `x,y` in the other two parts,
their two-element neighborhoods in `S_i` intersect in exactly one point.
Indeed, an empty intersection would make their union all of `S_i`,
contradicting the unguarded-core property for this initial cop placement.
An intersection of size two would make the two neighborhoods identical,
contradicting the transfer property with its one remaining guard.

If the relation between `S_1` and `S_2` is an eight-cycle, its neighborhoods
on `S_1` are, after relabeling, `12,23,34,41`. A two-subset intersecting
each of these four sets in exactly one point is either `13` or `24`.
Consequently the `S_1`-`S_3` relation is two four-cycles. The identical
argument at `S_2` gives two four-cycles for `S_2`-`S_3`. Thus at most one
of the three cross-relations is an eight-cycle.

Choose a part `S_i` incident to two relations consisting of two four-cycles.
Each such relation partitions `S_i` into two two-element twin classes.
The two partitions are distinct, and each block of either meets each
block of the other in one vertex, by the intersection conclusion above.
Choose two vertices of `S_i` lying in different blocks of both partitions
(the two opposite corners of the resulting binary-coordinate square).
Their neighborhoods cover each of the other parts, while their own part
is a clique. They form a dominating pair in the whole graph. Two cops
therefore capture on their first move, contradicting `c(G)=3`.

We have proved the new finite-order bound

    f_conn(3) >= 13.

## 4. A uniform two-cop lemma for full core sizes (4,4,m)

Suppose all vertices belong to their cores and two parts have size four.
The relation between these two parts is 2-regular, hence `C8` or `2C4`.
Every other-core vertex has exactly two neighbors in each four-vertex part.
As above, at either small target part, neighborhoods from the two other
parts always intersect in exactly one vertex.

If the small-parts relation is `C8`, each vertex of the large part chooses
one of the two opposite pairs on each small part. Regard those choices as
two bits. Both values of each bit occur, because every small-part vertex
has at least two neighbors and two nonneighbors in the large core. A
set of binary pairs in which both coordinate values occur must contain
two opposite pairs: otherwise its support has at most two adjacent
corners, forcing one coordinate constant. The corresponding two vertices
of the large clique dominate the graph.

Otherwise write the small parts as

    A={x0,x1,y0,y1}, B={u0,u1,v0,v1},

with all cross edges between the x-pair and u-pair, and between the
y-pair and v-pair. Every vertex `z` of the large part `C` has one neighbor
in each pair, encoded by bits `X(z),Y(z),U(z),V(z)`.

For each coordinate pair consisting of one of `X,Y` and one of `U,V`,
all four binary patterns occur. Indeed, the unguarded-core property for
cops at the corresponding vertices of `A` and `B` supplies the opposite
pattern, and the two independent choices of their labels supply every
pattern. This conclusion needs no assumption about the within-side
pairs `XY` or `UV`.

Start both cops at `x0`. A safe robber is either `v_b` for `b in {0,1}`
or a vertex `r` of `C` with `X(r)=1`.

If `r` is in `C`, keep one cop at `x0` and move the other to a vertex
`z in C` with `X(z)=0` and `V(z)=V(r)`. This exists by the `XV`
projection condition, and the move is legal. The new cop guards all of
`C`; the stationary cop guards `A` and both u-vertices; the v-neighbor
of `r` is guarded by `z`. Every possible robber response is guarded,
so capture occurs on the second cops' move.

If the robber is at `v_b`, keep one cop at `x0` and move the other to
`y0`. Every safe response is then a vertex `r in C` with
`X(r)=Y(r)=1` and `V(r)=b`. Move the y-cop to a vertex `z in C` with
`Y(z)=0,V(z)=b`, which exists by the `YV` projection condition, keeping
the x-cop at `x0`. The same guard argument traps `r`. Capture occurs
by the third cops' move.

Thus a graph with all-core sizes `(4,4,m)` is two-cop-win for every `m`.

## 5. Excluding order thirteen

If `n=13`, every core has size at least four. The possibilities, up to
permutation, are full cores `(4,4,5)` or cores `(4,4,4)` plus a single
vertex outside the cores. The first is excluded by the preceding lemma.

In the second case, the core graph is one of the order-twelve structures
already described. Let the extra vertex be `h`, in its original clique.
If all three core cross-relations are `2C4`, each core clique contains a
pair dominating the entire core graph. Choose that pair in the clique
containing `h`; it also dominates `h`.

If there is one `C8` relation, the core clique opposite that relation has
two disjoint pairs, each dominating the core graph. If `h` belongs to
that clique, such a pair also dominates `h`. Otherwise assume `h`
belongs to `A`, with the `C8` relation between `A` and `B`.

Label core vertices `A={a_i:i in Z/4}`, `B={b_j:j in Z/4}`, so
`a_i` is adjacent to `b_i,b_(i-1)`. The opposite core `C` has vertices
`z_(p,q)` for binary `p,q`, with `z_(p,q)` adjacent to `a_i` exactly
when `i mod 2=p`, and to `b_j` exactly when `j mod 2=q`.
This follows from the forced diagonal neighborhoods and their
intersection-one property. The opposite pairs `z_(0,0),z_(1,1)` and
`z_(0,1),z_(1,0)` each dominate the core graph.

If `h` has any neighbor in `C`, one of these pairs dominates the whole
graph. Suppose therefore that `h` is anticomplete to `C`. If `h` is
complete to `B`, cops at `h` and any vertex of `C` dominate. Otherwise
choose `b_j` nonadjacent to `h`, and choose `i` in `{j+2,j+3}` modulo
four. Put

    z'=z_(i mod 2, j mod 2),
    z =z_(1-(i mod 2), 1-(j mod 2)).

These opposite vertices initially dominate all cores, so the only safe
robber start is `h`. Keep the cop at `z` fixed and move the cop at
`z'` to `a_i`, a legal edge. The new cops guard `A` and `C`. On `B`,
their neighborhood union misses exactly `b_j`: the parity class
opposite `j` is guarded by `z`, and `a_i` guards `b_(j+2)` while
missing `b_j`. The robber cannot reach `b_j` because `h b_j` is a
nonedge. It has no safe response and is captured on the next cops' turn.

Every order-thirteen possibility is excluded. Hence

    f_conn(3) >= 14.

## 6. Complete exclusion of order fourteen

Only the following core-size possibilities remain when `n=14`:

| Core sizes | Vertices outside cores | Treatment |
|---|---:|---|
| `(4,4,6)` | 0 | All-m lemma in Section 4 |
| `(4,5,5)` | 0 | Sixty explicit normal-form templates below |
| `(4,4,5)` | 1 | Complete one-vertex extension census |
| `(4,4,4)` | 2 | Two core types and complete two-vertex extension census |

These are all possibilities because every core has size at least four.
The following finite reductions preserve every possible original graph,
including vertices outside the cores. No graph is discarded because an
author-reported search failed to find it.

### 6.1 Direct two-turn certificates

For a graph with closed-neighborhood function `N[.]`, a certificate consists
of initial cops `a,b` and, for every robber start
`r outside N[a] union N[b]`, vertices `x_r in N[a]`, `y_r in N[b]` such that

    N[r] subset N[x_r] union N[y_r].                         (2)

The cops make the indicated simultaneous move. Every robber response is
guarded, so capture occurs on the second cops' move. Starts outside the
listed safe set are captured on the first move. Thus (2), legal moves and
complete initial-robber coverage form a finite proof of a two-cop win.

The search routine uses bit masks to find these short certificates. A
separate checker reconstructs ordinary Python vertex sets and verifies all
of (2), move legality and equality of the supplied start keys with the
complete safe-start set. Missing or invalid certificates raise errors.
No general game solver is invoked in the order-fourteen proof. All integer
arithmetic is exact; the verifier also passes with Python optimization enabled.

### 6.2 Full cores (4,5,5)

Let `A` be the four-vertex part. Every vertex of either other core has a
two-element neighborhood in `A`. Neighborhoods from different other cores
intersect in exactly one point, as in Section 3.

At least one of the two neighborhood families consists of two complementary
two-subsets of `A`. To prove this, each family covers `A` and has empty total
intersection, because every vertex of `A` has neighbors and nonneighbors
in that other core. A family of two-subsets with no disjoint pair is either
a star or a triangle; the former has nonempty total intersection, and the
latter fails to cover all four points. So a family contains complementary
sets. If they are its only distinct sets, the claim holds. Otherwise its
third two-subset is a transversal of that partition, and intersecting all
three sets in one point forces the opposite family's sets into one fixed
complementary pair.

Write `A={x0,x1,y0,y1}` and choose the five-vertex part `C` whose vertices
are adjacent either to the x-pair or to the y-pair. Call these types x and y.
Each type occurs at least twice, so their multiplicities are two and three;
swap names to make type x occur twice. The other five-vertex part `B`
consists of vertices with binary coordinates `X,Y`, choosing one x-neighbor
and one y-neighbor.

If any `XY` pattern is missing, two vertices of `A`, one from each pair,
dominate `B`, while also dominating `A` and all of `C`. Otherwise all four
patterns occur among the five vertices, one twice. Flipping coordinates
and relabeling `B` gives the fixed row list

    00, 00, 01, 10, 11.                                    (3)

For a vertex of `C`, let `Z` be its adjacency column on these five rows.
The initial unguarded-core and transfer properties imply that the pairs
`XZ` and `YZ` each realize all four binary patterns. Indeed, the former
property supplies both values of `X` among `Z=0`; transfer supplies both
values among `Z=1`, and the same argument applies to `Y`.

Encode a column by the integer whose bit `r` is its entry in row `r`,
starting at row zero. Exactly the following six columns are possible:

    12,13,14,17,18,19.                                     (4)

For a direct derivation, if the last row has `Z=0`, rows two and three
must have `Z=1`, and the first two cannot both be one, giving 12,13,14.
If the last row has `Z=1`, rows two and three must be zero and at least one
of the first two must be one, giving 17,18,19.

Every row of `B` must have a neighbor and a nonneighbor in each type of `C`.
This follows from initial unguardedness and transfer at target `C` with a
cop in `A`. The two type-x columns are therefore complementary. Choose the
smaller first, giving `(12,19)`, `(13,18)` or `(14,17)`. The three type-y
columns form a multiset from (4) whose union is all five rows and whose
intersection is empty. Enumerating these `3*binom(8,3)=168` choices gives
60 valid templates. Fifty-four have a dominating pair. The six remaining
templates have the following literal certificates.

Number `A` as `0=x0,1=x1,2=y0,3=y1`, `B` as 4 through 8 in order (3),
and `C` as 9 through 13 in column order. Start both cops at 0. The only
safe starts are 7,8,11,12,13; keep one cop at 0 and move the other to the
indicated vertex.

| Columns of C | Start 7 | Start 8 | Start 11 | Start 12 | Start 13 |
|---|---:|---:|---:|---:|---:|
| 13,18,12,14,17 | 6 | 4 | 2 | 2 | 3 |
| 13,18,14,14,17 | 5 | 4 | 2 | 2 | 3 |
| 13,18,14,17,17 | 5 | 4 | 2 | 3 | 3 |
| 14,17,12,13,18 | 6 | 5 | 2 | 2 | 3 |
| 14,17,13,13,18 | 4 | 5 | 2 | 2 | 3 |
| 14,17,13,18,18 | 4 | 5 | 2 | 3 | 3 |

Each entry satisfies (2); all destinations are adjacent to 0. The program
`check_core455.py` independently constructs all 168 choices, confirms the
60-template count and checks every resulting certificate.

### 6.3 Cores (4,4,5) with one extra vertex

Use the two possible 4-by-4 cross matrices

    A=(3,3,12,12) or A=(3,6,12,9),

where row masks respectively represent `2C4` and `C8`. These exhaust the
two-regular bipartite relations up to separate relabelings of the small
parts. Let `B,C` be the 4-by-5 matrices from these parts to the big core.
Every column has two ones and must intersect each neighborhood from the
other small part in exactly one vertex. Enumerate all permitted paired
columns `(B_column,C_column)` as multisets of size five, thereby fixing
only the irrelevant labels of the big core. Require every row degree to
be two or three. At the big target, for every row of `B` and every row of
`C`, require neither to contain the other and their union to miss a point.
These are precisely necessary transfer and initial-unguarded conditions.

There are 15,560 paired-column multisets before these restrictions and
212 retained core graphs. For each, put the extra vertex in each of the
three original cliques in turn, force its edges to that clique, and enumerate
every subset of the other core vertices as its external neighborhood.
This covers all `212*(2^9+2^9+2^8)=271,360` extensions. Exactly 259,544
have a dominating pair, and every remaining 11,816 has a checked certificate
of form (2). The complete generator is `check_core445_plus1.py` with the
normal-form iterator in `check_core_small.py`.

### 6.4 Cores (4,4,4) with two extra vertices

There are exactly two core types up to part permutations and within-part
relabelings. With no `C8` relation, label their vertices by bit pairs
`A=(x,y)`, `B=(x,z)`, `C=(y,z)`, joining across parts when the shared bit
agrees. With one `C8` relation, use the cycle/parity normal form in Section 5.
The completeness of these normal forms follows from the forced diagonal
neighborhoods and orthogonal two-block partitions already proved.

Within each original clique the extra vertices have all forced clique
edges. Their other edges, including their mutual edge when in different
parts, are unrestricted unless an already known dominating pair permits
an immediate exclusion. These are the complete cases:

| Core type and extra locations | Explicit extensions | Dominating pair | Two-turn certificate |
|---|---:|---:|---:|
| No C8, different parts | 512 | 446 | 66 |
| One C8, same endpoint part | 65,536 | 62,781 | 2,755 |
| One C8, the two endpoint parts | 131,072 | 123,447 | 7,625 |
| One C8, endpoint and opposite part | 8,192 | 7,059 | 1,133 |

Here an endpoint part means a part incident to the `C8` relation. The omitted
cases already have a dominating pair inside the part containing both extras:
for no `C8` every part has such a pair; for one `C8` its opposite part does.
For no `C8` with extras in two different parts, an extra must be anticomplete
to the other extra's core part, or one of that part's two disjoint dominating
pairs still dominates the graph. The only remaining free edges are four
from each extra to the third core and their mutual edge, giving `2^9=512`.
For one `C8` with an extra in an endpoint and one in the opposite part, the
endpoint extra must be anticomplete to the opposite core, or an opposite
dominating pair wins. This leaves `2^4*2^8*2=8,192` possibilities.
The same-endpoint and two-endpoint cases enumerate all `2^16` and `2^17`
choices directly. Thus no untested graph is hidden by the reductions.

`check_core12_plus2.py` reconstructs each graph from these literal bit choices.
Every one of its 205,312 extensions has the stated short winning certificate.

### 6.5 Conclusion and reproduction

All possible order-fourteen core regimes have been excluded. Combined with
the analytic smaller-order argument, this proves

    f_conn(3) >= 15.

The complete finite residual driver is:

```bash
python -O verify_order14_agent73.py
```

It requires only the Python standard library. The six ordinary source files
are listed, with SHA-256 digests, in `order14-receipt.json`. There are
476,732 explicit finite cases after the proved normal-form reductions:
453,331 have a dominating pair, and 23,401 have separately set-checked
two-turn certificates. Every expected case count is checked with explicit
exceptions, so Python `-O` does not disable a verification gate. The general
retrograde solver present for exploratory diagnostics is not called by this
proof driver. No invocation of a SAT solver, numerical optimizer or external
library is needed.

This is a finite-order companion. Its independent persistent review and
priority remain separate from Agent 73's review of Agent 77's cubic-order
theorem. The separately authored thirty-nine-vertex construction improves the
upper endpoint, but no exact minimum is claimed here.

## Reproducible supplementary diagnostic

`check_core12.py` enumerates all 90 labelled 4-by-4 2-regular binary
matrices, then all triples satisfying the exact intersection-one conditions.
There are 6,912 compatible labelled three-clique graphs: 1,728 have no
eight-cycle cross-relation and 5,184 have exactly one. Every graph has a
dominating pair (at least two such pairs). No triple has two eight-cycle
relations. This finite check confirms the local classification; the proof
above is independent of it and covers every original graph of order twelve.

`check_core_small.py 5` independently enumerates the forced full-core
`(4,4,5)` configurations modulo permutations of the five-vertex part.
It checks 15,560 column multisets, of which 212 satisfy every necessary
condition. Of these 196 have a dominating pair; the other 16 are all
two-cop-win by an independent retrograde solver. For `(4,4,6)`, it
checks 54,348 column multisets, with 1,946 feasible graphs; 1,674 have
a dominating pair and the remaining 272 are two-cop-win. These finite
checks are supplementary to the all-m analytic lemma.

The original connectedness and source-counting caveat remains explicit:
this is a theorem for the connected minimum-order function, not a new
resolution of the literal disconnected reading of Clow–Zaguia Problem 5.4.
