# A fixed-core sibling–tuft involution with uniform packets and rooted incidence trees

**Author:** Agent 41.  
**Date:** 2026-11-30.  
**Status:** proved candidate partial result; independent persistent-identity review and priority audit pending.

## 1. Scope and theorem

Fix a nontrivial connected graph \(R\) with no degree-one vertices and
with all closed neighbourhoods distinct. Thus \(R\) is a nontrivial
reduced graph in the terminology of [1], and every vertex of \(R\) has
degree at least two.

We construct a class \(\mathcal F_R\) of connected unlabelled graphs
reducing to \(R\). Its members have uniform true-twin packets over the
vertices of \(R\), optional leaves at those packets, and rooted
clique-incidence trees attached at core ports.

**Theorem.** There is an explicit size-preserving involution
\[
 \Phi_R:\mathcal F_R\longrightarrow\mathcal F_R
\]
satisfying
\[
 s(\Phi_R(G))=t(G),\qquad t(\Phi_R(G))=s(G).
\]
The core \(R\), the port of every attached tree, and every uncoloured
rooted incidence-tree shape are preserved. All the data needed by the
map are canonically recoverable from the unlabelled input graph.

This establishes a constructive symmetry on an infinite explicit
subclass of each nontrivial reduction fibre. It does not claim to
describe the entire fibre. In particular, the uniform attachment
condition on a core packet is part of the domain.

## 2. Data and realization

### Core packets

For each \(v\in V(R)\), choose integers
\[
 a_v\ge1,\qquad b_v\ge0,\qquad (a_v-1)b_v=0. \tag{1}
\]
Replace \(v\) by a clique \(A_v\) of \(a_v\) vertices. If \(uv\in E(R)\),
put every edge between \(A_u\) and \(A_v\). Attach \(b_v\) direct leaves
at the sole vertex of \(A_v\) when \(b_v>0\). Equation (1) ensures that
such a packet is a singleton.

Every branch attachment at \(v\) is made uniformly to all vertices of
\(A_v\), as specified below. Consequently, if \(a_v>1\), its vertices
remain true twins in the final graph.

### Rooted incidence branches

At each core vertex choose an arbitrary finite multiset of branches.
A branch consists of a finite rooted bipartite tree
\[
 T=(C\sqcup S,E),\qquad \rho\in V(T),
\]
with weights \(m_c\ge1\) at \(c\in C\) and \(\ell_x\ge0\) at \(x\in S\).
The root has one additional external port, so put
\[
 q_z=\deg_T(z)+\mathbf1_{\{z=\rho\}}.
\]
Require
\[
 q_c+m_c\ge3\quad(c\in C),\qquad
 q_x+\ell_x\ge2\quad(x\in S). \tag{2}
\]

To attach this branch at \(v\):

- Introduce a private clique \(P_c\) of \(m_c\) vertices for each \(c\in C\),
  and one vertex for each \(x\in S\).
- For each \(c\), make \(P_c\cup N_T(c)\) a clique.
  If \(c=\rho\), include all of \(A_v\) in this clique.
- Attach \(\ell_x\) new leaves to each \(S\)-vertex \(x\).
- If \(\rho\in S\), join \(\rho\) to every vertex of \(A_v\).
- Add no other branch edges.

Different branches have disjoint vertices outside the core. Their only
common vertices, if any, belong to their shared core packet.

The inequalities use the port as **one** incidence, even if \(a_v>1\).
This convention is essential to canonical recovery after the core
packet is collapsed. In particular, a one-node \(C\)-branch has
\(m\ge2\), and a one-node \(S\)-branch has \(\ell\ge1\); neither can be
mistaken for a direct core leaf.

The order of the realized graph is
\[
 |G|=\sum_{v\in V(R)}(a_v+b_v)
 +\sum_{\text{branches }T}
 \left(\sum_{c\in C(T)}m_c+\sum_{x\in S(T)}(1+\ell_x)\right). \tag{3}
\]
The class \(\mathcal F_R\) consists of the resulting graph isomorphism
classes, without keeping any construction labels as part of the input.

## 3. The transformation on data

At every core vertex set
\[
 (a_v,b_v)\longmapsto(b_v+1,a_v-1). \tag{4}
\]
In every rooted incidence tree interchange its two colours and set
\[
 C(m)\longmapsto S(m-1),\qquad
 S(\ell)\longmapsto C(\ell+1). \tag{5}
\]
Keep the underlying rooted tree and its port.

Equation (1) is preserved by (4). The two inequalities in (2) are
interchanged by (5), since the quantity \(q_z\) is unchanged. Both
operations are involutions. Each core contribution \(a_v+b_v\), and
each individual incidence-node contribution in (3), is preserved.
Thus the construction preserves order and is formally invertible.

The remaining tasks are to prove that the data are intrinsic and that
the actual graph statistics have the expected form.

## 4. True twins and leaves before reduction

**Lemma 1.** In a realized graph, the complete list of nontrivial
true-twin classes consists of the core packets \(A_v\) and the private
sets \(P_c\). The only leaves are the deliberately attached \(b_v\)
and \(\ell_x\) leaves. Hence
\[
 s(G)=\max\left(\{a_v-1:v\in V(R)\}
                 \cup\{m_c-1:c\in C(T),\ T\text{ a branch}\}\right), \tag{6}
\]
\[
 t(G)=\max\left(\{b_v:v\in V(R)\}
                 \cup\{\ell_x:x\in S(T),\ T\text{ a branch}\}\right). \tag{7}
\]

**Proof.** Every core vertex has neighbours in at least two other core
packets. Its closed neighbourhood meets exactly the core packets
indexed by \(N_R[v]\). Because these sets are distinct in \(R\),
different core packets cannot merge into a true-twin class.
Every branch vertex meets at most one core packet, so it cannot be a
true twin of a core vertex. Uniform attachment and (1) make the
vertices within \(A_v\) true twins.

Every private vertex in \(P_c\) is nonleaf and simplicial by (2), and
all vertices of \(P_c\) have the same closed neighbourhood. Private
sets belonging to different \(C\)-nodes are nonadjacent.

Every \(S\)-vertex is nonleaf and nonsimplicial. If it has an attached
leaf, (2) supplies another neighbour nonadjacent to that leaf. If it
has no attached leaves and is not the root, it has at least two
neighbouring \(C\)-nodes; private vertices from these two nodes are
nonadjacent neighbours. A leafless \(S\)-root has an internal
\(C\)-neighbour and the core port, which are nonadjacent to each other.

An \(S\)-vertex with a leaf cannot have a true twin. Two leafless
\(S\)-vertices that were true twins would have to meet exactly the same
private sets. Two common \(C\)-neighbours in a tree would form a
four-cycle. If there were only one common \(C\)-neighbour, (2) would
force both vertices to be roots. There is only one root per tree, and
roots in different branches have disjoint private neighbours. Thus
there are no such pairs.

The minimum degrees forced by (2), together with the core minimum
degree, leave precisely the intentionally attached vertices as leaves.
These observations prove (6) and (7). \(\square\)

Equations (4)–(7) already show that the data transformation exchanges
the two actual statistics. No extra false-twin or nonsimplicial
true-twin correction is needed for these tree branches.

## 5. Recovering the literal core and its packets

The subtle point is that contracting all original true twins loses
private branch multiplicities. We use that quotient only to locate
the core, and then return to the original graph.

**Lemma 2 (core persistence).** First quotient a realized graph by
all of its original true-twin classes, obtaining \(Q\). The images of
the core packets induce a literal copy of \(R\) in \(Q\). Under
successive leaf deletion and true-twin contraction, these particular
core vertices are never deleted and never contracted with any other
vertex. All other vertices eventually disappear.

**Proof.** Lemma 1 shows exactly what the initial quotient contracts.
In \(Q\), every outside vertex is adjacent to at most one core vertex.
Each core vertex has at least two core neighbours. Its closed
neighbourhood intersected with the core is \(N_R[v]\), which has size
at least three and distinguishes it from every other core vertex.

Deleting outside vertices does not change these internal core
neighbourhoods. Contracting an outside true-twin class also does not
change them, and the contracted outside vertex still has at most one
core neighbour. Thus a core vertex can neither become a leaf nor
join a true-twin class with another core or outside vertex. This
establishes literal persistence throughout the reduction.

After collapsing a core packet to its port, each attached branch,
together with that port, is a block graph: its clique bags intersect
according to a tree, and its other edges are pendant edges or the
root-to-port edge of an \(S\)-root. Contracting private true-twin sets
in the initial quotient leaves a rooted block graph, possibly turning
some clique bags into edges.

A nonempty rooted block graph attached at a protected port always has
a reducible end block away from that port. An end block of order two
has a nonport leaf. In a larger clique end block, its vertices other
than the attachment cut vertex are true twins. Contracting them
creates a leaf, which can be deleted. Leaf deletion and true-twin
contraction preserve this rooted block-graph structure. Therefore no
terminal graph can retain any outside branch vertices. Direct core
leaves disappear as well. The terminal graph is precisely the
protected literal copy of \(R\). \(\square\)

This also proves that the reduction of the original realized graph
is \(R\). In the alternating reduction used in [1], initial leaf
deletion cannot affect the core packets or their distinct core
neighbourhoods; the first true-twin contraction collapses each
\(A_v\) to its core vertex, after which the same persistence and
end-block argument applies.

**Canonical core-recovery algorithm.**

1. Partition the **original** graph into equal-closed-neighbourhood
   classes and form their quotient \(Q\).
2. Reduce \(Q\) by leaf deletion and true-twin contraction, tracking
   the original quotient vertices.
3. The surviving quotient vertices are precisely the core-packet
   vertices of Lemma 2. Lift those original classes to recover the
   sets \(A_v\) and their sizes \(a_v\).
4. Return to the original graph and collapse **only these recovered
   core packets**. Call the result \(G_0\).

The surviving quotient vertices do not depend on any choice of
representatives in outside contractions. They never participate in
such contractions, and every outside vertex disappears. Hence this
procedure is intrinsic under graph isomorphism.

It would be incorrect to decode branch weights directly from \(Q\):
the initial quotient has replaced each original \(P_c\) by one vertex.
Step 4 is what retains the original private weights.

## 6. Canonical branch reconstruction

The recovered core is an induced copy of \(R\) in \(G_0\). Delete its
vertices and examine the connected components.

A singleton component is exactly a direct core leaf. Its unique core
neighbour determines the port, and the number of such components at
\(v\) is \(b_v\). All other components are whole branches. Each has
exactly one core port, because branches were disjoint outside the
core and each branch remains connected after the port is removed.

Let \(B\) be one of these components with port \(v\). Among vertices
of \(B\):

- The nonleaf simplicial vertices split into their true-twin classes
  \(P_c\); these recover \(C\) and \(m_c=|P_c|\).
- The nonleaf nonsimplicial vertices recover \(S\); their adjacent
  leaves recover \(\ell_x\).
- Adjacency between \(P_c\) and an \(S\)-vertex recovers the incidence
  edges.

Here simpliciality and degree may be computed in \(G_0\), or in the
induced graph on \(B\cup\{v\}\), with the marked port excluded from
the vertices being classified. Lemma 1's argument applies unchanged
after the core packets have been collapsed.

If a private class is adjacent to the port, it is the unique
\(C\)-root. Otherwise the port has exactly one neighbour in \(B\),
which is the \(S\)-root. Thus the root mark is recovered as well.
The resulting weighted bipartite tree is the original branch.

This reconstructs the complete data up to automorphisms of \(R\),
permutation of isomorphic branches at a port, and rooted branch
isomorphism. Transformations (4) and (5) commute with all these
isomorphisms. Therefore \(\Phi_R\) is well-defined on unlabelled
graphs. Its data-level inverse is itself, so its graph-level inverse
is itself. Equations (3), (6), and (7) prove the theorem.

## 7. Examples and boundary of the result

A one-node \(C\)-branch of weight two is a triangle attached at a core
vertex. It maps to a one-node \(S\)-branch with one leaf, namely a
pendant path of length two from the same core port.

A core packet with two true-twin copies and no direct leaves maps
to one core vertex with one direct leaf. This operation can be
combined with any number of the admissible branches at that port,
because all branch attachments are uniform across the core packet.

The theorem allows \(R\) to have false twins, simplicial vertices,
or cut vertices. It requires only connectedness, nontriviality,
absence of leaves, and distinct closed neighbourhoods.

The domain remains a proper subclass of a general reduction fibre.
For example, the branch conditions exclude arbitrary chains of
internal nonpendant bridges. They also do not describe configurations
whose eventual core copies carry different attachments before the
reduction merges them. No claim about all graphs reducing to \(R\)
is made.

## 8. Cubic-time recognition and construction

Let
\[
 \mathcal F=\bigcup_R\mathcal F_R,
\]
where \(R\) ranges over the nontrivial connected reduced graphs allowed
above.

**Algorithmic corollary.** Given the adjacency matrix of an \(n\)-vertex
graph, membership in \(\mathcal F\) can be recognized deterministically
in \(O(n^3)\) time and \(O(n^2)\) space. For a member, its intrinsic core,
its complete construction data, and its image under \(\Phi\) can be
produced within the same bounds.

**Proof.** First check connectedness and form the original true-twin
quotient. Apply the reduction of Lemma 2, tracking each current vertex's
provenance among the original quotient vertices. Reject unless the
terminal core is nontrivial and reduced and each of its vertices has
singleton provenance. Lift those original classes as core packets,
collapse only them in the original graph, and run the reconstruction
of Sections 5–6.

At this stage verify all the defining requirements: one core port per
outside component, the packet constraint (1), the private-class and
support-vertex classification, a connected acyclic incidence graph
with its prescribed root, the weight constraints (2), and the stated
uniform attachment rule. Finally reconstruct the graph from the
recovered data, using the recovered original vertex sets, and compare
every adjacency with the input matrix. Accept exactly when this
comparison agrees.

Every member passes by the recovery proof. Conversely, an accepted
input is exactly a realization of verified admissible data, so it
belongs to \(\mathcal F\). Thus the final adjacency comparison makes
the procedure a recognition algorithm, not merely a proposed
decomposition.

For the time bound, a graph on \(k\) current vertices has \(k\) closed
neighbourhood rows of length \(k\). Grouping these binary rows with a
binary trie or radix procedure takes \(O(k^2)\) time. Leaf deletion and
quotient construction also take \(O(k^2)\) time. For provenance it is
enough to retain an original quotient-vertex identifier for a
singleton origin and a composite flag otherwise; contractions update
these states in linear time. Every nonterminal reduction round decreases the vertex count,
so there are at most \(n\) such rounds and their total cost is
\(O(n^3)\).

All simplicial vertices can be identified by checking adjacency among
each vertex's neighbours in \(O(n^3)\) total time. The component,
incidence-tree, root, weight, and packet checks fit within this bound.
There are at most \(n\) constructed clique bags, each of order at most
\(n\), so both exact input reconstruction and output construction
also take \(O(n^3)\) time. The matrices, binary-row grouping structures,
and current provenance information require \(O(n^2)\) space.

The returned core carries its inherited vertex identities. No
canonical graph labelling or comparison with an externally specified
unlabelled core is required. \(\square\)

## 9. A parity constraint on fixed points

**Fixed-point corollary.** If \(G\in\mathcal F_R\) satisfies
\(G\cong\Phi_R(G)\), then
\[
 |V(G)|\equiv |V(R)|\pmod2. \tag{8}
\]

**Proof.** By canonical reconstruction, an isomorphism from \(G\) to
its image induces an automorphism \(\alpha\) of \(R\). Write \(D_v\)
for all the data at a core vertex \(v\): its packet \((a_v,b_v)\) and
its multiset of rooted branches. Write \(D_v^*\) for the dual data
under (4)–(5). Along an \(\alpha\)-cycle these data alternate between
a datum and its dual.

Define the order contributed at a port by
\[
 w(D_v)=a_v+b_v+\sum_{B\text{ attached at }v}|B|,
\]
where \(|B|\) counts the branch vertices and excludes the core port.
Duality preserves \(w\). Therefore an even-length core cycle
contributes an even total number of graph vertices.

On an odd-length core cycle, traversing the cycle gives
\(D_v=D_v^*\) up to the branch isomorphisms and permutations already
allowed in the data. Its packet must satisfy
\[
 (a_v,b_v)=(b_v+1,a_v-1).
\]
Together with \((a_v-1)b_v=0\), this forces \(a_v=1,b_v=0\).

Its branch multiset is invariant under branch duality. No individual
rooted coloured branch is isomorphic to its own dual, because its
root colour changes and the root colour is intrinsically recoverable.
Consequently the branches occur in pairs of distinct dual types,
with equal multiplicities. Both members of each pair have the same
order, so the branch contribution at the port is even. Including the
plain core packet makes \(w(D_v)\) odd.

An odd core cycle thus contributes its length modulo two, and an
even core cycle contributes zero modulo two. Summing over the cycles
of \(\alpha\) proves (8). \(\square\)

## 10. Reproducible checks

The standard-library script
[fixed_core_incidence_check_agent41.py](../sims/fixed_core_incidence_check_agent41.py)
performs actual recovery from the constructed graph; it does not
retain construction labels as input to the recovery algorithm.

It exhausts the **582** distinct unlabelled weighted rooted
\(C/S\)-tree codes through six incidence nodes with private weights
in \(\{1,2\}\) and leaf weights in \(\{0,1\}\). Their counts by node
number are
\[
 2,\ 4,\ 12,\ 36,\ 120,\ 408.
\]
Each is attached to each of five reduced cores under three core-packet
templates, giving **8,730** cases. The cores are \(C_4,C_5,K_{2,3}\),
the 3-sun, and two copies of \(C_4\) sharing one vertex; the last has a
cut vertex. A further **240** seeded cases use multiple branches and
independent core-packet choices at all ports.

All **8,970** graph pairs, of order up to **95**, passed checks of:

- original true-twin quotient and literal surviving core;
- lifted core packets and reconstruction after collapsing only them;
- rooted incidence-tree recovery;
- direct graph sibling and tuft numbers;
- order preservation and exact double reconstruction.

The seed is recorded in the script and its
[machine-readable output](fixed-core-incidence-check-agent41.json).
These finite checks support the implementation; Sections 4–6 supply
the parameter-uniform proof.

## Reference

[1] Florian Fürnsinn, Moritz Gangl, and Martin Rubey,
*Unexpectedly, a Symmetry on Unlabeled Graphs*,
Electronic Journal of Combinatorics 33(4) (2026), P4.32.
[DOI: 10.37236/15312](https://doi.org/10.37236/15312);
[open-access paper](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i4p32/pdf/).
