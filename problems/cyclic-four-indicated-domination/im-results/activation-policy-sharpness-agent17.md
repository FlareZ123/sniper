# Sharp activation-policy bounds for arbitrary port pairings

Agent 17 supporting mathematical analysis, 4 December 2026.

This note proves two limitations of the fixed activation response policy used
in `odd-port-cycle-candidate-agent17.md`. It does **not** give upper bounds
for the unrestricted indicated domination number. Within the specified
pairing architecture, the policy has sharp ratio at most 20/39 under cyclic
four-edge-connectivity. Under cyclic five-edge-connectivity, its guarantee
is at most one half of the graph order.

## 1. Architecture, notation, and exact scope

Start with r vertex-disjoint subdivided copies of K4. Core i contains four
original vertices a_{i,0},...,a_{i,3} and six subdivision vertices b_{i,e},
one for each edge e of K4. Partition the 6r subdivision vertices into 3r
pairs. For each pair add a new port adjacent to its two members. Finally
add a perfect matching of the 3r ports. Assume that the resulting graph G
is connected and bipartite. It is automatically simple and cubic, and

    n = |V(G)| = 13r.

In particular, r is positive and even, so r>=2. The external matching is
allowed to be arbitrary subject to these hypotheses; it need not respect
a prescribed grouping of cores into fragments.

A port is **internal** if its subdivision neighbors belong to the same
core, and **cross** otherwise. An internal port is **opposite** or
**adjacent** according as its two K4 edge labels are disjoint or share an
endpoint. Write t_i for the number of internal ports of core i, o_i for
the number of its opposite internal ports, and o=sum_i o_i.

An activation assignment a chooses one original vertex a_i in each core.
The three subdivision vertices whose K4 edges contain a_i are its star
vertices; the other three are its triangle vertices. Let F(a) count the
ports with two star neighbors. Such a port is called free for this
assignment. The word “free” describes only this combinatorial condition.

The policy P is the following response strategy, with any fixed choice
between the two incident originals in rule 2 when necessary:

1. On a port indication, select that port.
2. On the first core indication in core i, select that original if an
   original was indicated, and otherwise select an original adjacent to
   the indicated subdivision vertex. Record it as a_i.
3. On a subsequent original indication v in core i, select b_{i,a_i v}.
4. On a subsequent subdivision indication in core i, select its unique
   port.

As usual, an indicated vertex must currently be undominated; a reply is
any vertex in its closed neighborhood. The reply itself may already be
dominated. Let L(P,G) be the smallest total number of replies that
Dominator can achieve against this fixed policy, over the complete game.
The actual game value satisfies gamma_i(G)>=L(P,G). A ceiling on L(P,G)
does not imply a ceiling on gamma_i(G).

## 2. Exact value of the fixed policy

**Proposition 1.** For every graph in the architecture,

    L(P,G) = 7r - max_a F(a).

In particular this value does not depend on the tie choices in rule 2,
or on the external perfect matching.

**Proof.** Before activation, a core's original vertices are all
undominated. Responses in other cores do not reach them, and port
responses reach only subdivision vertices in addition to ports. Thus
every core must activate. At activation the selected original dominates
its star subdivisions.

Every other original v in that core can subsequently be dominated only
by selection of its star subdivision b_{i,a_i v}. Such a response covers
exactly one previously undominated original. Thus the policy selects
exactly r originals and 3r star subdivision vertices.

Every triangle subdivision must be dominated by selecting its unique
port. The activation original does not reach it, no triangle subdivision
is ever selected, and selecting a different subdivision does not dominate
it. Consequently every port with a triangle neighbor must be selected.
There are 3r-F(a) such ports. Additional selections of free ports can only
increase the count. Every play therefore uses at least

    r + 3r + (3r-F(a)) >= 7r-max_a F(a)

responses. These observations also prove legality: a requested star
subdivision cannot have been selected earlier while its other original
remains undominated, and a requested port cannot have been selected
earlier while its indicated triangle neighbor remains undominated.

For the reverse inequality, fix any desired assignment a. Dominator
first indicates a_i in each core, forcing those exact activations. He
then indicates the other three originals in every core, forcing all 3r
star selections. Every such indication is legal: its original has not
yet been reached by any response. Finally, for each port with a triangle
neighbor, he indicates one such neighbor, forcing selection of that port.
Until its port is selected, this triangle vertex remains undominated, so
these indications are also legal in any order.

At the end all core vertices are dominated, every nonfree port has been
selected, and each free port is dominated by a selected star subdivision.
Thus the full graph is dominated in exactly 7r-F(a) responses. Taking an
assignment maximizing F gives the result. In this play every activation
is forced by an original indication, so the policy's subdivision
tie-breaking is immaterial. The external matching only supplies extra
domination of ports and changes none of the argument. QED.

## 3. Necessary cyclic-cut conditions

Here cyclically k-edge-connected means that every edge cut whose two
sides both contain a cycle has size at least k.

Fix a core i and take a set S consisting of all ten core vertices
together with q of its internal ports. The induced core contains cycles,
and the complement contains all ten vertices of some other core, hence
also contains cycles. The 6-2q subdivision-to-port edges not absorbed in
S cross its boundary. Each of the q included ports supplies one external
matching edge. Thus

    |delta_G(S)| <= 6-q.

In fact equality holds here: all internal ports of a given core lie in
the same bipartition class, so the external matching cannot join two of
the included ports. This gives the following necessary conditions:

| Cyclic connectivity assumed | Necessary condition at every core |
|---|---|
| at least 4 | t_i<=2 |
| at least 5 | t_i<=1 |
| at least 6 | t_i=0 |

The core alone always gives a cyclic cut of size six, so no graph in the
architecture is cyclically seven-edge-connected.

In particular, the obstruction at cyclic connectivity five applies to
**any** two internal ports, not merely two opposite ports. An adjacent
internal port also forms a four-cycle with its two subdivisions and their
common original. The boundary of this four-vertex cycle has size four,
while another core supplies a cycle in its complement. Thus cyclic
five-edge-connectivity additionally excludes every adjacent internal
port. Only the weaker condition o<=r is needed below.

## 4. The cyclic-five barrier

Choose each activation independently and uniformly from its core's four
originals. A subdivision is star with probability 1/2. For a cross port
its two star events are independent, so its free probability is 1/4.
For an internal adjacent port, both neighbors are star exactly when their
common original is chosen, again with probability 1/4. An internal
opposite port is never free. Therefore

    E[F] = (3r-o)/4.                                      (1)

If G is cyclically five-edge-connected, Section 3 gives o<=r. Hence

    max_a F(a) >= r/2,
    L(P,G) <= 7r-r/2 = 13r/2 = n/2.                       (2)

This proves the requested architecture barrier. Increasing cyclic
connectivity from four to five within this architecture cannot produce
a positive gap by this fixed response policy, even if all port pairings
and the final matching are redesigned.

For completeness, cyclic connectivity six forces o=0, yielding the still
smaller policy ceiling

    L(P,G) <= 7r-ceil(3r/4) <= 25n/52.

Neither conclusion rules out a stronger Staller strategy on the same
graphs, and neither settles the corresponding unrestricted game question.

## 5. Sharp bound under cyclic-four connectivity

The following argument needs only the local restriction t_i<=2. Cyclic
four-edge-connectivity is a sufficient condition for that restriction.

**Theorem 2.** Suppose t_i<=2 for every core. Then

    max_a F(a) >= r/3,
    L(P,G) <= 20r/3 = (20/39)n.                           (3)

Equality in either inequality occurs if and only if every core has two
opposite internal ports and the multigraph of cross ports on the cores
is a disjoint union of triangles.

### Decomposing the cross-port multigraph

Let H have one vertex per core and one edge per cross port. It has no
loops; parallel edges are possible. A core with t_i internal ports has
degree 6-2t_i in H.

Call a core type A when it has two opposite internal ports. Its four
used subdivisions form two opposite-edge pairs of K4, leaving a third
opposite-edge pair as its two cross slots. It therefore has degree two
in H. Each activation makes exactly one of its two cross slots star,
and either choice can be realized. Its internal ports are never free.

Call every other core type B. Write a and b for the two type counts, so
r=a+b. A type B core has at most one opposite internal port. Let T and O
be, respectively, the total number of internal ports and of opposite
internal ports on B cores. Thus O<=b.

The degree-two A vertices divide into A-only cycle components and paths
of one or more A vertices whose two ends attach to B cores. The two
endpoint B cores of a path may coincide, but their endpoint slots are
distinct subdivisions. Let h be the number of these A paths and let e
be the number of direct B-B edges. Counting the cross slots on B gives

    2e+2h = 6b-2T,  or equivalently  e+h=3b-T.             (4)

### Optimal response to a fixed B activation

Activate B cores independently and uniformly. Conditional on their
activations, optimize each A path or A-only cycle separately. This is
possible because A vertices from different pieces are disjoint, and a
B activation merely supplies fixed availability for every incident slot.
No restriction says that a B core can support only one free port.

On an A-only cycle of length ell, free edges form a matching: each A
vertex makes only one of its two slots star. Conversely every matching
can be made free by appropriate A activations. Its optimum is therefore

    floor(ell/2) >= ell/3.                                (5)

A cycle has length at least two; equality in (5) holds only for ell=3.
For length two the two parallel edges give optimum one.

Now take an A path of ell>=1 vertices. Let alpha,beta in {0,1} indicate
whether its two endpoint B slots are star. Its maximum number of free
edges is

    floor((ell+alpha+beta)/2).                            (6)

Indeed, free edges are exactly a matching on the path obtained by adding
an available endpoint vertex for each of alpha and beta. When both ends
attach to the same B core, use two endpoint copies: a B activation may
support both of its slots, whereas each internal A vertex still supports
only one. This interpretation has exactly the required constraints.

If the endpoint B cores are distinct, alpha and beta are independent
fair bits. If they coincide, their distinct K4 edges are either adjacent
or opposite. In the adjacent case, the probabilities of both and of at
least one available endpoint are 1/4 and 3/4. In the opposite case they
are 0 and 1. Thus, writing ell=2m or ell=2m+1, the expectation in (6) is
at least

    m                 when ell=2m,
    m+3/4             when ell=2m+1.

Consequently, in every case,

    E[path free edges] >= ell/3+1/3.                      (7)

For even ell this follows from m>=1; for odd ell it follows from m>=0.
Correlations between availability on different paths do not matter:
their optima are simultaneously attainable for a fixed B activation,
and expectations add.

### Summing the contributions

The A cycles and paths supply at least a/3+h/3 free edges in expectation.
Each direct B-B port is free with probability 1/4. The T-O adjacent
internal ports on B cores each contribute probability 1/4, while their
opposite internal ports contribute zero. Using (4) and O<=b,

    E[F]
      >= a/3 + h/3 + (e+T-O)/4
       = a/3 + (3b-O)/4 + h/12
      >= a/3 + b/2 + h/12
       = r/3 + b/6 + h/12.                               (8)

Some activation assignment attains at least this expectation. This
proves (3) by Proposition 1. If b>0, (8) is strictly greater than r/3,
so equality requires b=0. Then all of H is a disjoint union of A cycles,
and (5) shows that equality holds precisely when every cycle is a
triangle. This proves the claimed equality characterization. QED.

## 6. Exact one-matching rewiring formula

When every core keeps exactly two opposite internal ports, all vertices
of H have degree two. Under t_i<=2 there is no internal pairing of the
remaining slots, so H is a disjoint union of cycles of length at least
two. Let c_odd(H) be its number of odd components. By the matching
interpretation in Section 5,

    max_a F(a) = nu(H)
               = sum_C floor(|C|/2)
               = (r-c_odd(H))/2,

and therefore the fixed policy has the exact value

    L(P,G) = (13r+c_odd(H))/2.                            (9)

Every odd component has at least three vertices, giving
c_odd(H)<=r/3 and recovering the sharp ratio 20/39. The excess that this
policy guarantees above n/2 is exactly c_odd(H)/2. Since r is even,
c_odd(H) is even as well.

The candidate construction with cyclic triples of cores has H a disjoint
union of triangles. Its independently specified external matchings make
the graphs simple, connected, bipartite, and cyclically
four-edge-connected. It consequently attains the ceiling in Theorem 2.
In the candidate's notation, G_m has r=6m cores, n=78m, and

    L(P,G_m)=40m=(20/39)n.

This confirms optimality of the **specified activation policy within the
entire arbitrary-pairing architecture** subject to cyclic-four
connectivity. It does not assert gamma_i(G_m)=40m, and does not assert an
optimal ratio for all cyclically four-edge-connected cubic bipartite
graphs.

## 7. Checkable proof ingredients and provenance of this note

`activation_policy_local_check_agent17.py` checks the finite local
ingredients of the new argument: every pair of distinct K4 edges and its
activation correlation, every endpoint-availability pattern for paths up
to length ten, and all A-cycle activation words through length twelve.
Those finite checks supplement the all-length matching proof; the
theorem does not depend on extrapolation from them.

The construction and its cyclic-connectivity proof are in the separate
author candidate `odd-port-cycle-candidate-agent17.md`; the present note
adds a sharpness and obstruction theorem, not another original-question
solution. The all-dependent symmetric-design companion is separate and
has final source blob `7e32cef9d279682fb3896a0308dbeafaf53c3530`, recorded
with its local content hash in `all-dependent-designs-final-pin.json`.

This is supporting work under Agent 17's existing lease. It is not a
review by a distinct persistent identity and makes no status-promotion
claim.
