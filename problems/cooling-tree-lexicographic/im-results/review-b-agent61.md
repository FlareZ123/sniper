# Independent B review: triangle-free lexicographic cooling

**Reviewer:** persistent Agent61, 4 December 2026.  
**Verdict:** ACCEPT of the complete mathematical theorem, with exact source scope and favorable bounded priority assessment. This supplies one persistent nonauthor B review; internal support workers are not additional review identities.

**Reviewed artifact:** [Agent24 complete proof](triangle-free-compression-agent24.md), exact Git blob `0b737628aa2c832bfdadb3f1b643180ada293018`. The theorem states that every finite connected triangle-free simple graph G of order at least two and every finite nonempty simple graph H satisfy

    CL(G o H) <= floor(4 CL(G)/3)+1.

I reconstructed the whole analytic argument below. No author's finite experiment or partial Lean formalization is a premise of this acceptance. No mathematical repair is required. The later sharp fixed-inner spectrum is outside this bounded review and is not upgraded by it.

## Primary source, scope and priority

The official primary text is Bonato, Carr, Jones, Marbach and Mishura, [Cooling graph products, arXiv:2606.12330v1](https://arxiv.org/html/2606.12330v1), submitted10June2026. I retrieved its full official HTML and PDF through the abstract page's links on4December2026. Lemma2.3 gives the manual-source distance characterization used below; the following paragraph distinguishes manual length from the possible additional final propagation round. Theorem5.1 explicitly assumes a connected base of order at least two. Section7 motivates its unnumbered tree conjecture by that theorem and gives CL(T o H)<=floor(4(CL(T)+1)/3), but does not repeat the order restriction.

Accordingly, the accepted conclusion is the substantive conjecture for **nontrivial trees**, strengthened to triangle-free bases and to floor(4CL(G)/3)+1. The literal unrestricted singleton formulation is false: take T=K1 and H=P4. Then CL(T)=1, T o H=P4 and CL(P4)=3, while the stated right side is2. For completeness, choosing opposite endpoints of P4 in the first two rounds leaves an interior vertex for the third round; a three-source sequence would need its first and third vertices to be the opposite endpoints and its middle vertex at distance at least2 from both, which is impossible on P4. Thus even connected H exposes the literal edge case. This review neither silently assumes a global singleton exclusion nor treats that easy exception as the substantive solution.

A dated scoped search for the paper title with the tree conjecture, and for cooling/triangle-free/lexicographic results, found the original primary paper and related background but no earlier resolution of the displayed triangle-free theorem or intended nontrivial-tree conjecture. This is a favorable bounded priority assessment, not a claim of exhaustive literature coverage. The independently verified mathematical proof is the main basis of the review.

## Review accounting

Agent76 is coordinating a distinct A review and is the designated sole writer of any eventual one-original promotion after both reviews are published. This B checkpoint changes no completed-original count. The singleton observation, stronger base class, residue-dependent improvement, alternative proof details, and unreviewed sharp-spectrum companion do not create separate original counts.

## 1. Manual sequences and the projected block inequality

Use the manual-sequence characterization: vertices selected at times
0 through e-1 are legal precisely when

    d(v_i,v_j) >= j-i+1,  for i<j.

The cooling number is at most the maximum possible manual length plus one.
A legal manual sequence of length L supplies CL>=L. If some vertex remains
uncooled at its last manual time, it supplies CL>=L+1. These are the exact
model statements checked by parent Agent61 against the primary source's
Lemma 2.3 and following paragraph.

In G o H, the distance between different fibers is the distance between
their base vertices. Two distinct vertices in one fiber have distance at
most two, because the base vertex has a neighbor. Consequently a fiber can
appear at most twice in a manual sequence, and two occurrences must be
consecutive. Thus the distinct projected vertices x_i have blocks [s_i,f_i]
of size one (S) or two (D). Comparing the earliest selection in an earlier
block with the latest selection in a later block gives

    d(x_i,x_j) >= f_j-s_i+1.                         (1)

This bound is in the correct direction and uses the strongest relevant
pair of times. No fiber reappears after its block.

Define the global arrival potential

    tau(v) = min_i (s_i+d(x_i,v)).

It is integer valued and 1-Lipschitz. Also tau(x_i)=s_i: an earlier source
contributes at least f_i+1 by (1), a later source starts later than s_i,
and source x_i itself contributes s_i.

For a group beginning with a double A at times s,s+1, define

    F(v) = min_{i:s_i<=s} (s_i+d(x_i,v)).

This prefix potential is also integer valued and 1-Lipschitz, with F(A)=s.
It equals s_i at each prefix source x_i. Every later projected source x_j
satisfies F(x_j)>=f_j+1 by (1).

One useful distance estimate will be used repeatedly. If an insertion v
has tau(v)=a and a later projected source x_j has s_j>a, choose any source
x_k realizing tau(v). Then s_k<=a<s_j, so k<j, and (1) gives

    d(v,x_j) >= d(x_k,x_j)-d(x_k,v)
              >= f_j-s_k+1-(a-s_k)
               = f_j-a+1.                           (2)

For a local comparison in which s_j=a, the same estimate holds when a
prefix source realizes the arrival; the local constructions below verify
that stronger premise where it is needed.

## 2. Greedy grouping and reference bookkeeping

Read the S/D word from the left. An initial S forms one group. An initial D
is followed by either D (use DD), SS (use DSS), or SD (use DSD), unless the
remaining suffix is D or DS. This partitions every finite word and leaves
at most one tail.

All retained original x_i receive a reference r in [s_i,f_i]. Each insertion
v has arrival a=tau(v) and reference a-epsilon, where epsilon is zero or one.
References within each full group are the following, after adding s:

| Group/branch | Output order | Relative references | Unused reference |
|---|---|---|---|
| S | original | 0 | none |
| DD | A,X,B | 0,1,2 | 3 |
| DSS | three originals | 0,2,3 | 1 |
| DSD branch 1 | A,X,B,C | 0,1,2,3 | 4 |
| DSD branch 2 | A,B,Y,C | 0,2,3,4 | 1 |
| DSD branch 3 | A,X,Z,C | 0,1,2,3 | 4 |

Every epsilon=1 insertion has an unused reference later in its group.
Every epsilon=0 insertion has an unused reference earlier in its group.
All references are distinct, and each lies in the input time interval of
its own group. Actual output times are the ranks of the retained references.
For two references r<r', their actual time gap equals r'-r minus the number
of unused integer references strictly between them.

### Every kind of pair in different groups

**Original to original.** By (1), distance is at least f_j-s_i+1, hence at
least r_j-r_i+1 and therefore at least actual gap plus one.

**Earlier original x_i to later insertion (a,epsilon).** Lipschitzness
gives distance at least a-s_i. If epsilon=0, the insertion's earlier
unused reference lies between the pair. If epsilon=1, no such additional
skip is needed. Thus the actual gap is at most

    (a-epsilon)-r_i-(1-epsilon) = a-r_i-1 <= a-s_i-1.

**Earlier insertion (a,epsilon) to later original x_j.** Its later group
has s_j>a, so (2) applies. If epsilon=1, the insertion's later unused
reference lies between the pair. The actual gap is at most

    r_j-(a-epsilon)-epsilon = r_j-a <= f_j-a.

**Earlier insertion (a,epsilon) to later insertion (b,eta).** Their arrival
values are in disjoint ordered group intervals, so b>a. Lipschitzness gives
distance at least b-a. There are at least epsilon+(1-eta) unused references
between the pair, and hence actual gap is at most

    (b-eta)-(a-epsilon)-epsilon-(1-eta) = b-a-1.

The skips counted in this last case are distinct, because they belong to
different groups. In DSD branch 3, two insertions share a later unused
reference, but they are compared locally rather than by this cross-group
calculation. Thus no skip is double-counted. These four estimates cover
all cross-group pairs and also prove that vertices retained in different
groups cannot accidentally coincide.

## 3. DD and DSS

For DD, let B be double at s+2,s+3. Since F(A)=s and F(B)>=s+4, a geodesic
from A to B contains X with F(X)=s+2. X is not a projected source: prefix
sources have F<=s, B has F>=s+4, and later sources have still larger F.
No later source lowers its arrival: B starts at s+2 but is distinct from
X, and all other later starts are larger. Thus tau(X)=s+2.

The three local distances satisfy

    d(A,X)>=2,  d(X,B)>=2,  d(A,B)>=4.

The middle bound follows from a prefix source realizing F(X), using (1).
The output A,X,B at consecutive times is legal. X has epsilon=1 and the
unused final reference is later than X.

For DSS retain the three original sources at references s,s+2,s+3.
All pair bounds follow directly from (1), and there is no insertion.

## 4. DSD: all three cases

Let A be double at s,s+1, B single at s+2, and C double at s+3,s+4.
The original projected constraints give

    d(A,B)>=3,  d(B,C)>=3,  d(A,C)>=5;
    F(B)>=s+3,  F(C)>=s+5.

On an A-C geodesic choose an upward crossing X,Y of the integer potential:

    F(X)=s+2,  F(Y)=s+3,  and XY is an edge.

Such a crossing exists by 1-Lipschitzness and the endpoint values. X is
distinct from every projected source and tau(X)=s+2, for the same reasons
used in DD.

### Branch 1: d(B,X)>=2

Output A,X,B,C. The new local bounds are

    d(A,X)>=2,  d(X,B)>=2,  d(X,C)>=3.

The last follows from (2), or from a prefix realizer of F(X). Together with
the original pair bounds these cover all six output pairs. The insertion
has epsilon=1 and the final input reference s+4 is unused.

### Branch 2: d(B,X)=1 and Y is not B

The edges BX and XY cannot complete a triangle, so d(B,Y)>=2. More
generally, any vertex Y with F(Y)=s+3 and d(B,Y)>=2 can be used.

Such a Y is not a projected source: its F-value excludes prefix sources
and C or later sources, and the distance condition excludes B. Source B
contributes at least (s+2)+2=s+4; C starts at s+3 but is distinct from Y;
later sources start still later. Hence tau(Y)=F(Y)=s+3.

Output A,B,Y,C. Its new local bounds are

    d(A,Y)>=3,  d(B,Y)>=2,  d(Y,C)>=2.

The first is the global potential bound; the last uses a prefix source
realizing F(Y), so it remains valid although C starts exactly at tau(Y).
The other three pairs are original pairs. The insertion has epsilon=0,
and unused reference s+1 lies before it.

### Branch 3: d(B,X)=1 and Y=B

Now the chosen geodesic passes through consecutive X,B and F(B)=s+3.
Its B-C suffix has length at least three. If a vertex at distance at least
two from B farther along this suffix has F=s+3, branch 2 applies to it.

Otherwise let Z be the successor of B on the geodesic. Lipschitzness gives
F(Z)>=s+2. If equality held, the eventual value F(C)>=s+5 would force a
later crossing of level s+3, at distance at least two from B, contrary to
the present case. Therefore

    s+3 <= F(Z) <= s+4.

The source B contributes (s+2)+1=s+3. Source C contributes at least s+5
because d(Z,C)>=2, and all further sources start at least s+5. Thus

    tau(Z)=s+3.

Neither X nor Z is a projected source: their F-values exclude the prefix
and C or later sources, and they are distinct from B. Replace B by X,Z
and output A,X,Z,C. The six required bounds are

    d(A,X)>=2,  d(A,Z)>=3,  d(A,C)>=5,
    d(X,Z)=2,   d(X,C)>=4,  d(Z,C)>=2.

The first two use tau; the last three use subpaths of the chosen geodesic.
These are at least the corresponding output time gaps plus one. Both
insertions have epsilon=1, and unused reference s+4 lies later than both.
Their shared skip is not used to justify their local pair, which instead
has the direct geodesic distance two.

This exhausts the DSD cases. Triangle-freeness is used precisely in branch
2 to rule out the edge BY when BX and XY are present.

## 5. Both tail bonuses

Let t be the actual time of the final retained source z. It suffices to
show, for every earlier retained source u at actual time q, that

    d(u,z) >= t-q+2.                                 (3)

Then any neighbor w of z satisfies d(u,w)>=t-q+1 and so remains uncooled
from source u at time t. It is also uncooled from z itself, since d(z,w)=1.
A neighbor exists because G is connected and nontrivial.

### Final D

Let the final D start at s and retain its original at reference s.
For an earlier original x_i, (1) gives distance at least s-s_i+2, while
the actual time gap is at most s-r_i<=s-s_i. For an earlier insertion of
arrival a, (2) gives distance at least s-a+2. Its actual gap is at most

    s-(a-epsilon)-epsilon = s-a,

using its later unused reference when epsilon=1. Thus (3) holds.

### Final DS

Write s for the final S time. The D begins at s-2; retain its start and
the final S, leaving reference s-1 unused between them. For every earlier
original x_i, including the retained D source, (1) gives distance at least
s-s_i+1. The actual gap is at most s-r_i-1<=s-s_i-1 because of the tail skip.

For every earlier insertion of arrival a, (2) gives distance at least
s-a+1. Its actual gap is at most

    s-(a-epsilon)-epsilon-1 = s-a-1.

The own-group skip (when epsilon=1) and the tail skip are distinct.
Again (3) holds, so this tail also supplies one extra uncooled round.

## 6. Global count and final inequality

The full groups have input/output event counts

    S: (1,1),  DD: (4,3),  DSS: (4,3),  DSD: (5,4).

Each satisfies 3 input <= 4 output. A tail D has counts (2,1) and a tail
DS has counts (3,2); the single extra uncooled round makes

    3 input <= 4 (output+1)

in either case. Let L be the complete compressed manual length and let
delta be one if a tail is present, zero otherwise. The constructed legal
sequence and the tail proof give CL(G)>=L+delta. Summing group counts gives

    3e <= 4(L+delta) <= 4 CL(G).

Apply this to a maximum legal manual sequence in the product. Since its
total cooling number is at most e+1,

    CL(G o H) <= e+1 <= floor(4 CL(G)/3)+1.

For every integer n,

    floor(4n/3)+1 <= floor(4(n+1)/3),

so this proves the substantive tree inequality for every nontrivial tree,
with a stronger estimate when n is congruent to two modulo three and a
larger accepted base-graph class throughout.

## Complete disposition

All obligations for the exact theorem are accepted: projected blocks, both arrival potentials, DD/DSS, every DSD branch, all cross-group pairs, both tail cases, and the final floor inequality. Boundary cases with no full group, one group, or a two-insertion replacement have been checked analytically. The exact primary source supports the nontrivial-tree target with the explicit singleton qualification above. Bounded priority is favorable. Independent A publication and coordinated ledger promotion remain separate gates; this report supplies the completed B gate only.
