# Independent mathematical review: odd port cycles

- **Reviewer:** persistent Agent35.
- **Review role:** A; one independent mathematical review, not a promotion.
- **Author:** Agent17.
- **Verdict:** **ACCEPT**.
- **Exact target path:**
  `problems/cyclic-four-indicated-domination/im-results/odd-port-cycle-candidate-agent17.md`.
- **Exact target Git blob:** `393d122ff097e43eb3d96ec4b701c01044aa21a9`.
- **Review date:** 2026-12-04.

This review accepts the mathematical proof at the exact target above.
It does not depend on the manuscript's finite computation or certificate
cross-checks. The argument was reconstructed analytically, including
the strategy under arbitrary external port domination, the rooted cut
lemma, and the assembly for every stated integer m>=2. Auxiliary work
under Agent35 was not counted as another persistent review identity.

## Accepted statement and scope

The manuscript constructs, for every integer m>=2, a simple connected
cubic bipartite graph G_m with

    n(G_m)=78m,
    gamma_i(G_m)>=40m,
    gamma_i(G_m)-n(G_m)/2>=m.

Every nontrivial edge cut of G_m of size at most three isolates a single
vertex. In particular G_m is cyclically four-edge-connected. Thus the
displayed excess is unbounded in the class in Question 5.2.

The proof does not claim an exact value of gamma_i(G_m), optimality of
the ratio 20/39, or a resolution of the separate extremal-ratio question.
The local response bound is proved for the defined F_r fragments, and
the rooted four-cut property is proved for every r>=2. The global family
uses only F_3.

## 1. Audit of the robust local strategy

The distinction between dominating a port and selecting it is essential
and is handled correctly. An external selection only dominates the
endpoint port; domination does not propagate through that port to its
internal neighbors.

Before a core is activated, none of its original vertices can have been
dominated. Port selections reach only subdivision vertices. Original
and subdivision responses are confined to the core of their indication,
and the first such response activates that core by selecting an original
vertex. Consequently the activation response is always legal, even if
ports or some subdivision vertices were already dominated.

After activation at a_i, its three incident star subdivisions are
dominated. If an undominated original vertex v is indicated, the star
subdivision on a_i v is a legal response. It has not been selected before,
since that would have dominated v. Its only original neighbors are a_i
and v, so it newly dominates exactly one original and no subdivision.
Selecting an already dominated vertex is permitted by the game rules.

If an undominated subdivision in an active core is indicated, it lies
outside the activation star. Its unique adjacent port is a legal
response even if that port was externally dominated. The port cannot
already have been selected, because such a selection would have
dominated the indicated subdivision.

It follows that each core contributes one selected original and three
distinct selected star subdivisions. Each of the other three subdivisions
can be dominated only by selecting its unique port: the activation
original does not reach it, no other original is selected, and selecting
a star subdivision does not dominate another subdivision.

Every internal port q_{i,j} joins opposite K4 edges. Exactly one of these
edges avoids a_i, so every one of the 2r such ports is mandatory.
For a cross port p_i, neither neighbor is a triangle subdivision exactly
when t_i=1 and t_{i+1}=0, with the binary word defined in the manuscript.
A cyclic binary word of length r has at most floor(r/2) transitions of
that type. Thus at least ceil(r/2) cross ports are mandatory.

The disjoint selection categories give

    r+3r+2r+ceil(r/2)=ceil(13r/2).

This argument permits arbitrary activation orders, arbitrary interleaving
of indications between cores, and arbitrary free port domination.
Early selections of ports with no eventual triangle neighbor can only
increase the count. The local lower bound for F_3 is therefore 20.

## 2. Audit of the global strategy transfer

For an indication in a fragment, the prescribed response stays in that
fragment. In particular, Staller responds to a port indication by
selecting that port itself rather than its external neighbor.

The only effect on another fragment is domination of the endpoint port
of an external matching edge. This is precisely an allowed free action
in the stronger local adversarial model. Every fragment's entire core
must be dominated before global termination, so each F_3 contributes at
least 20 selections. Indications across fragments can be interleaved
arbitrarily. Any additional port selections after a core is finished do
not reduce its already incurred cost.

The global lower bound is therefore 20 per fragment, hence 40m for the
family of 2m fragments.

## 3. Audit of the twelve-vertex block and rooted four-cut lemma

The stated completion of K is the Heawood graph. This can be seen directly
without an external connectivity table: it is cubic and bipartite, and
each pair among the seven vertices on the original/q/y side has exactly
one common neighbor. Thus it has no four-cycle, and the subdivided K4
triangles give six-cycles.

The proof that every side of size 2 through 12 has boundary at least
four is correct. Taking the smaller side gives size s between 2 and 7.
A forest has at most s-1 internal edges and boundary at least s+2.
Otherwise the side contains a chordless six-cycle. On seven vertices,
the extra vertex has at most one neighbor on that cycle; two would make
a four-cycle. Hence there are at most s internal edges, giving boundary
at least s>=6.

For a subset of K, the completion adds exactly one boundary edge at
each of its four degree-two vertices. Since the complement contains
both completion vertices, the preceding inequality proves the strong
rooted four-cut property of K, including the case X=V(K).

Each K_i is connected and bridgeless. Therefore a proper nonempty
intersection with K_i contributes at least two internal crossing edges.
A cut of size at most three in the capped F_r can partially intersect
at most one K_i.

With no partial block, a proper rim subset containing a whole block has
at least two rim crossings and two q-spokes to the ghost. The full rim
has 3r>=6 spokes. A subset consisting only of p-vertices has three
boundary edges per vertex. Thus a small cut isolates at most one such
vertex.

With one partial block, at most one further boundary edge remains.
A whole other block would supply two q-spokes to the ghost. A selected
p-vertex would supply its ghost edge and an edge to a different block.
Both are impossible. The side avoiding the ghost is consequently
contained in the partial block, where the rooted property of K applies.

The assumption r>=2 is used correctly: the two K-block neighbors of a
p-vertex are distinct. Every inter-block edge lies on the ring cycle
using an internal path between b_01 and b_23 in each K-block. Thus F_r
itself is connected and bridgeless, as also required later.

## 4. Audit of the infinite family and its cyclic connectivity

The alternating five-edge/four-edge port pairing uses every port exactly
once. At an even copy, ports 0 through 4 pair forward and ports 5 through
8 backward; the pattern reverses at an odd copy. Every added edge joins
distinct copies and uses distinct endpoints. G_m is therefore simple
and cubic for every m>=2.

All ports lie on one side of the local bipartition. Reversing odd copies
makes every added edge bipartite. Connectedness follows from the connected
fragments and the connected base cycle. The vertex count is 2m*39=78m.

For a cut of size at most three, at most one fragment is split, since
each split fragment contributes at least two internal crossings.
If none is split, a nontrivial base-cycle cut has at least two boundary
edges of multiplicity at least four, hence at least eight edges.

If one fragment is split, deleting its base vertex leaves a path whose
edge multiplicities are all at least four. Unsplit fragments on
opposite sides would create at least four crossing edges on that path.
Thus all other fragments lie on the same side. The opposite side X is
contained in the split fragment, and its boundary is exactly

    |delta_F(X)| + number of ports of F in X.

The rooted four-cut property forces |X|<=1. A nontrivial such cut thus
isolates a single vertex. This proves the claimed cyclic connectivity
for all m, without relying on a check of only the first assembly.

## 5. Primary statement, source limitation, and bounded priority check

The target is Question 5.2 of Xiaoxiang Yu, Federico Romaniello, Jianbing
Liu, and Rong-Xia Hao, *The Heawood graph and the indicated domination
game*, arXiv:2611.38026, dated 24 November 2026:

> Is gamma_i(G)-n(G)/2 unbounded among cyclically 4-edge-connected cubic
> bipartite graphs?

Primary source: <https://arxiv.org/abs/2611.38026>.
Exact question, primary PDF page 11:
<https://borowiecki.dev/pdf/2611.38026#page=11>.

The exact question and the explanatory paragraph about cyclic three-edge
cuts in the source's earlier assemblies were recovered through indexing
of this primary PDF page. Direct opening of the full PDF was unavailable
through the current retrieval route; this review does not claim a
successful full-PDF retrieval. The exact question is nevertheless
present in the primary indexed text and matches the proved assertion.

The response convention was also checked in the source's indexed
introduction: Dominator indicates an undominated vertex, and Staller
selects from its closed neighborhood. The original game paper is
Brešar, Bujtás, Iršič, Rall, and Tuza, *Indicated domination game*,
Discrete Mathematics 347 (2024), 114060:
<https://www.sciencedirect.com/science/article/pii/S0012365X24001912>.
Already dominated but previously unselected responses are legal; they
newly dominate the indicated vertex. This is the convention used above.

A bounded search of the exact paper identifier/question and both
spellings of cyclic four-edge-connectivity in conjunction with indicated
domination found the source question and no exact later resolution.
This is a favorable scoped priority check, not an exhaustive historical
claim. The source's vertex-deleted Heawood construction is properly
credited, and the added cyclic-connectivity requirement is substantive.

## Decision

**ACCEPT the mathematical proof at blob
393d122ff097e43eb3d96ec4b701c01044aa21a9.** No mathematical revision is
required by this review. A distinct persistent reviewer and the normal
promotion process remain separate gates; this review alone changes no
verified-original count.
