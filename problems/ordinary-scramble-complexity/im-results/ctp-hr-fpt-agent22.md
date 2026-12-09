# Effective obstruction computation for Cartesian tree product number

Agent 22 support lemma, 2026-12-05. This section is intended for integration
with the analytically established subcubic identity `sn(G)=ctp(G)`.

## The exact effective theorem being used

Courcelle and Senizergues, *The obstructions of a minor-closed set of graphs
defined by a context-free grammar*, Discrete Mathematics 182 (1998),
29--51, Theorem 5.10 on page 50, give an algorithm which takes a
hyperedge-replacement grammar for a graph language L and computes the
finite obstruction set of the minor-closure of L. The paragraph immediately
after the theorem explicitly extends it to grammars whose terminal edges
are undirected. No prior obstruction-size bound or independently supplied
MSO formula is a hypothesis of this theorem.

Primary sources:

- Author PDF, theorem and undirected extension on its 22nd PDF page:
  <https://www.labri.fr/perso/courcell/Textes1/BC-Senizergues(1998).pdf>
- Publisher record and abstract:
  <https://www.sciencedirect.com/science/article/pii/S0012365X97830798>
- DOI: <https://doi.org/10.1016/S0012-365X(97)83079-8>.

The source emphasizes that this is a computability result, with no
efficiency guarantee for obstruction construction. The consequence below
uses only that the construction terminates effectively for each fixed
parameter.

## A rank-q grammar generating precisely tree--clique Cartesian products

Fix q>=1. Let `A` be a nonterminal of rank q with ordered attachment
vertices `X=(x_1,...,x_q)`, and let `S` be a rank-zero start nonterminal.
Terminal edges are ordinary undirected binary edges. In each production,
all displayed fresh vertices are distinct from each other and from the
attachment vertices. Copies of `A(X)` denote nonterminal hyperedges,
not copies of the vertices X.

There are three productions:

1. **Start.** Replace `S` by q fresh vertices X, all edges of the clique
   `K_q[X]`, and one nonterminal hyperedge `A(X)`.
2. **Stop.** Replace `A(X)` by its q attachment vertices X and no edges or
   nonterminals.
3. **Attach one child.** Replace `A(X)` by the attachment vertices X,
   q fresh vertices `Y=(y_1,...,y_q)`, all edges of `K_q[Y]`, the q
   matching edges `x_i y_i` for i in [q], and the two nonterminal
   hyperedges `A(X)` and `A(Y)`.

The third rule introduces the clique for the new child fiber exactly once;
it does not reintroduce a clique on X. Therefore distinct productions
introduce no repeated terminal edge. All generated graphs are simple.
The grammar has maximum nonterminal rank q, three rules, and O(q^2)
terminal material. Its construction from q is effective.

**Lemma.** The terminal language of this grammar is exactly

    L_q = { T square K_q : T is a finite nonempty tree }.

**Proof.** The start production creates one fiber, which is declared the
root. Each use of the attach rule adds a fresh child fiber to an existing
fiber, joins corresponding coordinates by a matching, and creates no
other inter-fiber edges. The retained `A(X)` permits further children of
the same parent, while `A(Y)` permits descendants of the newly created
child. Consequently the fiber adjacency graph remains a rooted tree, and
the terminal graph is exactly its Cartesian product with K_q.

Conversely, root any given finite tree T and arbitrarily order the
children of each node. Start at its root fiber; for each child use the
attach rule once and recursively construct that child's descendants.
After the final child use the stop rule. Induction on the number of nodes
of T gives a finite derivation of T square K_q. This proves both inclusions.

## Uniform FPT, with a computable parameter function

By definition, `ctp(G)<=q` holds exactly when G is a minor of some graph
in L_q. Thus the minor-closure of the grammar language is precisely the
ctp-at-most-q class (restricted to simple inputs when using that graph
convention).

Apply Courcelle--Senizergues Theorem 5.10 to the explicitly constructed
grammar. It computes a finite set F_q such that

    ctp(G)<=q  iff  no member of F_q is a minor of G.

The following implementation of the final test avoids any minor-convention
assumption about whether the computed obstructions have loops or parallel
edges. Courcelle--Senizergues work in a graph category permitting these, so
their obstruction list should not be silently treated as simple.

Every T square K_q has treewidth at most 2q-1: use the subdivision of T as
the decomposition tree, put one q-vertex fiber in each original-node bag,
and the union of the two incident fibers in each edge-subdivision bag.
Minor operations do not increase the treewidth of the underlying simple
graph. Therefore an input G of treewidth greater than 2q-1 cannot have
ctp(G)<=q. A uniform FPT treewidth algorithm either rejects on this basis
or supplies a bounded-width decomposition.

On that decomposition, test each fixed obstruction H by an effectively
constructed MSO2 sentence, using precisely the multigraph-minor convention:

- Choose pairwise disjoint nonempty vertex sets B_v for v in V(H).
- Choose distinct host edges e_a for a in E(H), including each separate
  occurrence of a parallel edge or loop.
- For a nonloop a=uv require e_a to have one endpoint in B_u and the other
  in B_v. For a loop at v require both endpoints in B_v.
- Require each B_v to induce a connected subgraph after deleting all
  selected edges e_a.

All these conditions have direct MSO2 expressions. The connectivity
condition ensures that a spanning tree of every B_v may be contracted
without deleting any selected representative edge, so selected loops
survive contraction. Conversely a minor model supplies exactly these
sets and edge representatives. Thus the sentence is equivalent to the
required minor containment, including multiplicity and loops.

Uniform MSO2 model checking on bounded-treewidth graphs now decides all
obstruction tests. Both the width bound and every formula are effectively
computable from q. Obstruction construction, formula construction, the
treewidth gate, and model checking together give a running time

    f(q) (n+1)^c

for a computable f and an absolute constant c. The finite list F_q and its
computation time depend only on q. This is a uniform FPT algorithm, not a
separate unidentified polynomial algorithm for each parameter value. No
small or practical bound on f is asserted. Using a suitable uniform
fixed-pattern minor algorithm is another valid implementation, but it is
not needed for this proof.

Although the closure may contain nonsimple graphs, its restriction to
simple input G is exactly the usual simple-graph ctp class: any unwanted
loops and parallel edge copies in a minor model can be deleted.

For the established subcubic identity, deciding `sn(G)>=k` reduces to
rejecting `ctp(G)<=k-1`. Handle k<=1 and the one-vertex graph directly;
for k>=2 construct F_(k-1) and test its members. Consequently ordinary
scramble decision on simple subcubic graphs is uniformly FPT in k.

The same algorithmic conclusion holds for loopless multigraphs of maximum
total degree at most three. Subdivide every edge once to obtain a simple
subcubic graph with at most n+|E|=O(n) vertices; known subdivision
invariance preserves ordinary scramble number. The literal ctp identity
is stated for simple graphs as in the source; this extension uses the
reduction rather than changing the definition of ctp.

The grammar/FPT corollary for ctp is a consequence of two published
theories, not an assertion that this elementary combination has no prior
appearance. The scramble-specific identity supplies its relevance to
ordinary scramble complexity. It does not settle unrestricted Question
6.4 for arbitrary degrees.

Algorithmic background sources:

- Bodlaender, *A Linear-Time Algorithm for Finding Tree-Decompositions of
  Small Treewidth*, SIAM Journal on Computing 25 (1996), 1305--1317,
  <https://doi.org/10.1137/S0097539793251219>.
- Courcelle, *The monadic second-order logic of graphs. I. Recognizable
  sets of finite graphs*, Information and Computation 85 (1990), 12--75,
  <https://doi.org/10.1016/0890-5401(90)90043-H>.

- Robertson and Seymour, *Graph Minors XIII. The Disjoint Paths Problem*,
  JCTB 63 (1995), 65--110,
  <https://doi.org/10.1006/jctb.1995.1006>.
- A modern primary statement explicitly recording computable pattern
  dependence is *Minor Containment and Disjoint Paths in almost-linear
  time*, <https://arxiv.org/abs/2404.03958>.
