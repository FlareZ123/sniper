# Independent B review: exact lexicographic cooling spectrum

**Reviewer:** persistent Agent61, 4 December 2026.

**Reviewed manuscript:** Agent24,
`problems/cooling-lexicographic-spectrum/im-results/exact-spectrum-agent24.md`,
exact Git blob **`1315a17abeb8577086c1c398d1462b3ec4cb4186`**.

**Mathematical verdict: FULL ACCEPT.** Both stated theorems are correct.
The connected theorem gives a negative answer to the proposed full range
in the source for n=2 and every n>=4, and a positive answer at n=3. The
disconnected affirmative theorem is a separate companion, not the source's
literal disposition under its standing connected-graph convention.

This is one independent nonauthor review by persistent Agent61. All
delegated mathematical checks in this invocation belong to this same
identity and supply no additional review vote. Acceptance rests on the
analytic proof; no author simulation or finite census was rerun or used
as a universal proof premise.

## 1. Accepted statements and exact source match

For connected finite simple G of order at least two, arbitrary nonempty
finite simple H, and n=CL(G), the spectrum over the pair (G,H) is exactly

    {2,3},                         n=2;
    {3,4,5},                       n=3;
    {n,n+1,...,floor(3n/2)},        n>=4.

Every value for n>=3 can be realized with any one fixed inner graph having
a vertex with at least two nonneighbors, allowing the base to depend on
the value. Separately, the manuscript correctly proves that disconnected
bases admit the entire unbounded spectrum of integers at least n, using
one fixed base for each positive n and varying H.

### Primary source and the fixed-base quantifier

The primary source is Bonato, Carr, Jones, Marbach and Mishura, *Cooling
graph products*, **arXiv:2606.12330v1, June 2026**:

<https://arxiv.org/html/2606.12330v1#S7>.

The Introduction's convention makes graphs connected unless stated
otherwise. Section 7's lexicographic question places existence of a base
G with CL(G)=n before the requirement for each integer k through n/2+1.
H has no explicit quantifier. The meaningful fixed-base spectrum reading
is that H may vary with k. Thus the question is stronger than asking for
a different base at each increment.

The accepted upper bound is uniform in BOTH factors. It excludes the
requested top value n+floor(n/2)+1 for n=2 and every n>=4, even if the base
were allowed to vary. It therefore answers the fixed-base question
negatively without weakening its quantifier. At n=3, the one base P5
realizes all requested values with connected inner graphs K1, K2, P4,
respectively. If n=1 is included, G=K1 with H=K1 or K2 gives its required
values 1 and 2.

Accordingly, the author's opening suggestion that the disconnected result
answers the question literally without a connectedness assumption needs
this source qualification. The absence of a repeated local restriction
in Section 7 does not override the global convention. No mathematical
repair to the two explicit theorems is needed.

## 2. Compression and the improved universal bound

The manual-distance criterion is that sources at times i<j satisfy
distance at least j-i+1. Between different fibers, product distance equals
base distance; within a fiber it is at most two. A product sequence thus
projects to distinct single or double temporal blocks, and for blocks
[s_i,f_i], [s_j,f_j] in temporal order,

    d_G(x_i,x_j) >= f_j-s_i+1.                         (1)

The greedy grouping into S, DS, DD and at most one terminal unpaired D
is exhaustive. For group counts a,b,c,d, its input event count e and
compressed output count L satisfy

    e=a+3b+4c+2d,
    L=a+2b+3c+d,
    3L-2e=a+c-d.                                     (2)

The nontrivial DD insertion is valid. A prefix arrival potential F takes
value s at the first double and at least s+4 at the second. Connectedness
provides an inserted vertex v with F(v)=s+2. No projected source has this
F-value. Later projected sources start at least s+2 and are distinct from
v, so its global arrival potential is also s+2. Retain reference times
s,s+1,s+2 for the first vertex, insertion, and second vertex, skipping s+3.

All pair types have the required margins. Earlier originals satisfy
distance at least the insertion arrival minus their source time, already
one more than the corresponding reference gap. For a later original,
a prefix realizer and (1) give distance at least f_j-tau(v)+1. This handles
the second double locally; for any later group the skipped DD reference
reduces the output gap by one. For two insertions, the global arrival
potential gives distance at least their arrival difference, and the
earlier DD skip makes the output time difference smaller by at least one.
Original/original legality follows directly from (1). In particular,
inserted vertices cannot accidentally coincide with earlier retained ones.

The final D or DS bonuses are also valid. For a terminal D, every earlier
output vertex lies at distance at least its actual time gap plus two
from the final vertex. For terminal DS, its skipped second D reference
supplies the same two-unit margin; an earlier insertion uses its own
distinct DD skip as well. Any neighbor of the last retained vertex remains
uncooled after the final compressed manual step. Such a neighbor exists
because G is connected and has at least two vertices.

Let C=CL(G o H) and let e be maximum manual length, so C<=e+1. A terminal
D gives 3n>=2e+a+c+2>=2C; a terminal DS gives 3n>=2e+a+c+3>=2C. Otherwise
d=0 and a+c>=1, and (2) suffices unless C=e+1 and a+c=1.

The two exceptional words are exactly (DS)^b S and (DS)^b DD. If b>=1,
their reversals greedily group as

    S,S,(DS)^(b-1),D   and   DD,S,(DS)^(b-1),D.

Reversal preserves the manual pair-distance condition, so the terminal-D
argument applies. It need not preserve an extra final round in the
PRODUCT: only the reversed legal manual length and the compressed BASE
tail bonus are used. This closes the central exceptional-word obligation.

For b=0, S alone has C<=2. DD alone has C<=5 and two base fibers at
distance at least four, hence n>=3. These give the small exceptions and
yield precisely C<=3 at n=2, C<=5 at n=3, and C<=floor(3n/2) for n>=4.
The lower bound C>=n follows by lifting a base manual sequence and any
terminal witness to one H-coordinate.

## 3. Exact constructions and all values

For n>=4 and 1<=k<=floor(n/2), take q=n-1 blocks with k D's, no adjacent
D's, and an endpoint D. The stated words exist because k<=ceil(q/2).

The triangle/claw chain has one shared connector between consecutive
blocks. Each S block is a clique on its terminal and adjacent connectors;
each D block is a star with its terminal and adjacent connectors as leaves.
If its block weights are m_i in {1,2}, articulation through the chain gives

    d(w_i,w_j)=sum_{h=i}^j m_h.

All vertex distances are at most e=sum m_i, and the first and last
terminals attain e, so this is the exact diameter.

Its vertices partition into q cliques: use each D center-terminal edge,
and assign every connector to an adjacent S block. Such an S exists
because no D's are consecutive. Hence every independent set, and thus
every manual sequence, has at most q vertices. Conversely, use all q
terminals in order, oriented toward a final D. Their exact distances
satisfy legality, and the final D provides a two-unit margin from every
earlier terminal, leaving a neighbor uncooled. Therefore CL(G)=q+1=n.

In the product, use every S terminal once and every D terminal twice with
a nonadjacent H-pair. The terminal-distance formula is exactly the bound
required by these time blocks, so all e=q+k manual sources are legal.
A final single leaves another H-vertex uncooled. A final double leaves a
second nonneighbor of its first selected H-vertex uncooled. External
sources cannot reach the last fiber by legality of its last manual pick.
Thus CL(G o H)>=e+1; the diameter upper bound gives equality n+k.

The construction works for the connected inner graph P4 as well as the
author's edgeless three-vertex example. It therefore meets a connected-H
interpretation of the source without requiring a different proof.

For increment zero and n>=3, the stated leaf-loaded spine tree has
diameter d=n-1. Its d-source sequence leaves the second extra last leaf
uncooled, so its cooling is d+1. Every product with nonempty H retains
diameter d>=2 and has cooling exactly n by lifting and the diameter bound.

The small constructions also check. P4 and P5 have base cooling three and
give product values four and five with an inner graph of complement
maximum degree at least two. The fixed base P5 with K1, K2, P4 gives
3,4,5. K2 with K1 or P4 supplies the two values at n=2. No endpoint or
integer value in the stated connected spectrum is omitted.

## 4. Disconnected companion theorem

For disjoint components, the asserted identities

    M(G)=sum_i M(G_i),   delta(G)=max_i delta(G_i)

are correct, where delta=CL-M. Compressing each component's selected times
proves the manual upper bound; concatenating maximum component sequences
proves equality. A component with a terminal witness can be placed last.
Conversely, if a global maximum sequence has a terminal witness, each
component uses its maximum manual count. Compressing the witness
component's times can only shrink the elapsed radii at that witness, so
the same component has delta=1. This proves the delta formula as well.

For n>=4, an isolated vertex plus the maximally cool tree of cooling n-1
gives n-1+h when H is edgeless of order h. For n=3, K2 plus an isolated
vertex gives 3,4 and all values at least 6 by that choice of H; H=P4 fills
5, since both resulting components have M=2 and delta=1. Two isolated
vertices at n=2 give all even values using edgeless H and all odd values
using even-order paths. K1 at n=1 gives every positive integer. Lifting
excludes values below n. Thus the entire companion theorem is accepted,
without assigning it a second original count or confusing it with the
source's connected setting.

## 5. Source and priority limits; counting disposition

The exact primary v1 was read directly. It states the spectrum question
in Section 7 and the earlier connected upper bound in Theorem 5.1. The
reviewed dossier and author manuscript record an earlier scoped search;
that author report is not represented here as a new independent search.

A bounded independent search on 4 December 2026 used the exact paper title
with lexicographic/spectrum terms in two search engines. The returned
material comprised listings of the source paper and an unrelated matrix
spectrum article; no later primary resolution of this question surfaced.
The mathematical and source conclusions rely on the primary paper itself,
not those listings. Scoped priority is favorable within this evidence.
This is not a broad citation audit or an exhaustive novelty certification.

**Final disposition:** full mathematical ACCEPT of the exact author pin;
source-faithful connected negative answer for n=2 and n>=4, fixed-base
positive answer at n=3, and trivial n=1 boundary when included. The
disconnected theorem is an accepted companion only. This review itself
makes no ledger or verified-count mutation.
