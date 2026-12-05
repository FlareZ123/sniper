# Eliminating all four-omission fibers in the eight-free-vertex lift

Agent67, 2026-12-04. This completes a safe positive co-chordality prefix,
leaving only circuits retaining at most three free vertices. It does NOT
establish co-chordality of the full graph-connected clutter by itself.

**Superseding complete route (2026-12-05):** [full transfer theorem](matching-root-cochordality-transfer-agent67.md) skips this optional four-omission phase, eliminates large-union Q-cores first, then lifts the free tetrahedron certificate. It establishes full graph co-chordality for G70 and G285. The historical prefix below is valid but is not used in that complete sequence.

## Hypotheses and required phase order

Let N be an eight-vertex clique, let P={p_i:i in I} be m independent
terminals with distinct three-element neighborhoods B_i subset N, and let
Q={q_i:i in I} be a clique with only the matching edges q_i p_i to P and no
edges to N. Put K=N union P and r=m+5. In the actual candidate, m=31 and
r=36. Let H be the r-uniform clutter of disconnected induced r-sets.

Use the following already proved prefix, in this order:

1. Eliminate all disconnected r-sets with a component meeting both N and Q,
   using the bridge-core lemma.
2. Eliminate one-isolated-vertex circuits whose connected (r-1)-core is
   contained in K. Do NOT eliminate Q-side (r-1)-cores in this phase.
3. Perform the dominating-K-core/pure-Q elimination, then the direct
   arbitrary-bad-triple elimination and its double/hole cleanup.

The precise proof of phases 2--3 is in
`matching-root-triple-fibers-agent67.md`. At their end every circuit
retaining at least five free vertices has been eliminated. The remaining
circuits have no N--Q bridge.

The restriction in phase 2 is material. If all Q-side (r-1)-cores had also
been removed, some later closed neighborhoods would contain their deleted
one-isolate circuits, and the proof below would fail.

## Four-omission fiber theorem

Fix a four-set T subset N and put F=N-T, so |F|=4. Let

    J={i:B_i subset T},   k=|J|<=4.

Consider remaining r-circuits whose set of free vertices is exactly F.
A doubled pair p_i,q_i is forbidden when i is outside J, since it creates
an already removed N--Q bridge. Pairs indexed by J may be doubled.
The pair part of an r-set has m+1 vertices. Thus k=0 gives no such circuit.
Assume k>=1.

For the m-k indices outside J, choose a set A of holes (neither paired
vertex retained), and choose one of p_i,q_i at every remaining outside
index. Write a=|A| and let Z be this fixed set of m-k-a chosen vertices.
The inside pair part, supported on {p_i,q_i:i in J}, must have cardinality

    d=k+1+a.

Every such d-subset is a remaining circuit when joined to F union Z:
there is no bridge, the free side is nonempty, and any such set necessarily
has a root vertex because it has m+1 paired vertices. Only a<=k-1 is
possible, since the inside ground set has 2k vertices.

Process a increasingly. For each fixed hole set and fixed outside choice,
take any simplicial elimination of the complete d-uniform clutter on these
2k inside vertices. Adjoin F union Z to every maximal subcircuit. Its size is

    4+(m-k-a)+(d-1)=m+4=r-1.

We prove that this is a valid global simplicial elimination.

## Exact neighborhood and absence of interference

At a lifted maximal subcircuit, adding an omitted free vertex gives an
r-set with at least five free vertices, removed in the preceding phases.
Adding the partner of an occupied outside pair creates a bridge. Adding
a vertex at an outside hole fills that hole and lies in a smaller-hole
class already processed. Therefore all current neighbors are inside
vertices, and the global closed neighborhood is

    W=F union Z union L,

where L is the closed neighborhood of the local simplicial subcircuit.

There is no bridge in W. Outside pairs are fixed singletons, and inside
terminals have no neighbor in F. The total number of paired vertices in W
is at most

    (m-k-a)+2k = m+k-a <=m+4=r-1.

Hence every r-subset of W retains a free vertex. Its N-side component has
order at most

    4+|Z intersect P| <=m+4-k-a <=r-2.

Its Q-side component has order at most |Z intersect Q|+2k<=r-1. Thus every
r-subset is originally disconnected and bridge-free.

No earlier K-side (r-1)-core circuit is contained in W: every connected
K-subset lies in the displayed N-side component, which has order at most
r-2, or is an isolated inside terminal. No earlier dominating-K-core cut
is contained either. Since k>=1, an inside terminal p_i with B_i subset T
cannot be dominated by a connected K-core in W; such a core cannot include
p_i because p_i has no K-neighbor in W. Circuits with five or more free
vertices cannot be contained in W, whose free set has order four.

Earlier four-omission fibers with a different T cannot interfere because
their equal-size free sets differ. Earlier outside-hole classes cannot be
contained in W: a class with fewer holes requires more occupied outside
groups than W supplies, and at the same hole count both the hole set and
the singleton choices are forced. Within the current class, an r-subset
that omits a fixed vertex of F union Z contains no previously deleted
circuit from that class. If it contains all fixed vertices, its membership
is exactly the local d-uniform clique condition, which holds by local
simpliciality.

Therefore every r-subset of W remains a circuit. Each lifted subcircuit
is simplicial, and the local elimination empties its class. Increasing the
hole count and then ranging over all four-sets T eliminates every circuit
retaining exactly four free vertices.

## Resulting exact residual problem

For the seventy-vertex graph, the proved prefix leaves only disconnected
36-sets containing at most three of the eight free vertices, with no
N--Q bridge. The input's 31-step five-clutter certificate has not yet been
transferred through this last residue.

This residue must not be discarded. For a retained free set S of order
l<=3, let b be the number of original nonfacet triples disjoint from S.
Its bridge-free pair configurations have capacity one at the other m-b
indices and capacity two at these b indices, with total pair cardinality
r-l. Their local complete-clutter neighborhoods can have a Q-side
connected component of order at least r. Such a neighborhood is not a
clique of H. This is the concrete obstruction to extending the preceding
uniform-clutter lift without a further argument.
