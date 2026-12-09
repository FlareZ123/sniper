# Isolation versus packing for all chordal graphs of clique number at most three

Agent 47, 2026-11-30. Candidate stronger theorem and independently reproducible finite induction. Extends the two-tree result in [the previous note](two-tree-certificate-agent47.md), itself an affirmative solution of the maximal-outerplanar question in Boyer, Goddard and Henning, [arXiv:2606.18172v1](https://arxiv.org/abs/2606.18172v1), Section 7. The result here is not a new original-source problem count.

**Theorem.** For every finite simple chordal graph G with clique number at most three, the isolation number iota(G) is at most the packing number rho(G).

An isolation set S has G-N[S] edgeless; a packing P has all distinct vertices at distance at least three. In a disconnected graph both parameters are additive, and for an isolated vertex their values are 0 and 1. We need only connected G of order at least two.

## 1. Grammar

Every connected chordal graph has a perfect elimination ordering: each vertex, at its removal, has a clique of remaining neighbors. Removing a simplicial vertex from a connected graph with at least two vertices preserves connectivity, since any path through that vertex can instead use the edge joining its predecessor and successor. In reverse, therefore, G starts from an edge and is constructed by repeatedly adding a vertex adjacent to either one old vertex or both endpoints of an old edge (the clique bound is three).

Consider ordered-edge-rooted graphs. Base E is a single edge with its endpoints as ports. As always, input graphs are disjoint before identifications. Four binary operations suffice:
- T: the two root edges are ux and xv, sharing only x. Add uv; output root uv. This is a triangle join.
- P: identify both corresponding endpoints of the input root edges, retain that edge just once, and use it as root.
- L: input root edges uv and ux share just u, with x becoming interior; retain uv.
- R: input root edges uv and vx share just v, with x becoming interior; retain uv. For L and R the first port of the second input is the shared port.

Each edge appearing in a grammar expression is the root edge of some subexpression: true for E, and the operations preserve the old edges while only T introduces a new one, its own root. In particular every vertex belongs to the root of some subexpression. To attach a new vertex to an existing edge, replace a subexpression with that root by P(subexpression,T(E,E)), identifying the corresponding endpoints. To attach a new leaf at a vertex, choose a subexpression whose root contains that vertex and replace it by L(subexpression,E) or R(subexpression,E), as appropriate. These replacements keep the old root and do not alter any identifications outside the subexpression. Thus the grammar generates G, by reverse elimination induction. No requirement about a chosen outer face is needed.

## 2. Boundary witness promises and common shift

Use exactly the relaxed promises of the two-tree proof. For completeness:

An isolation witness is a labeling of the vertices by 0,1,2,3. Labels 1 are selected, 2 and 3 promise membership in the closed neighborhood of selected vertices, and 0 makes no promise. Every edge must have a nonzero endpoint. At every interior vertex with nonzero label, actual membership in that closed neighborhood is required; at a port, label 3 requires observed membership, whereas label 2 may be pending. Label 1 automatically fulfills this requirement. In particular a label-2 port may actually be covered; it is not a negative claim. Use a pair of port labels as a state and the *negative* of the number of selected interior vertices as the signed count. Represent a label by flags (selected,promised,observed): 0=(0,0,0), 1=(1,1,1), 2=(0,1,0), 3=(0,1,1). A merge can always discard observed status by replacing a 3 with 2.

A packing witness has a state (a,b), lower bounds on the distances from the two ports to the packing, capped at three, with a zero *if and only if* the corresponding port is selected. Use only valid pairs: abs(a-b)<=1, and if one coordinate is zero the other is one. An empty packing has distance infinity. The count is the number of selected interior vertices. A lower distance bound can be weakened to any componentwise smaller valid pair with the same zero pattern.

A profile A consists of 16 isolation and 16 packing integer entries, each possibly absent. At common shift s, a graph witnesses the profile when, independently for each present isolation entry i, it admits a witness with signed count at least A[i]-s and, for each present packing entry j, a witness with count at least A[j]+s. Absent entries assert nothing. Distinct states need not be witnessed by the same solution. The root margin is
max_i (A[i]-number of label-1 ports) + max_j (A[16+j]+number of zero ports),
where the first maximum excludes any label-2 port. A nonnegative margin gives -iota+rho>=0 by cancellation of the shift.

## 3. Sound composition

For T and P the previous proof gives the transitions, repeated here in compact form. For isolation, require coincident ports to agree on selection and promise; combine their observed bits by OR. T also requires at least one promised-covered new endpoint (the added edge uv), and may add observation to either endpoint if the opposite is selected. When x becomes interior its promise must be observed; subtract one from the signed count if x is selected. P introduces no interior port. For packing, each child is isometrically embedded: any outside excursion between its root vertices can be replaced by its root edge. Distinct child vertices can only cross via ports, through the triangle or edge skeleton. Require matched selection at shared ports. If no shared port is selected, all four cross-sums d(left port, packing L)+skeleton distance+d(right port, packing R) must be at least three; lower bounds suffice. If a shared port is selected, other selected vertices of either child lie at distance at least three from it, hence at least two from every port, and all cross pairs of distinct nonshared selected vertices are automatically safe. Output lower distances are the minima over all child ports of bound plus skeleton distance, capped at three. T adds one to the count for a selected x; P adds none.

For L/R, write the first input states as (a,b), the second as (c,d), and t=a for L or t=b for R. The shared vertex is the first port of the second input; its second port x becomes interior. No edges are added between the two interiors.
- Isolation: require the flags at t and c to agree in selection and promise. Require that d's promised status, if true, is observed. Combine the two observations at t by OR and retain the other left port's label. Add signed counts and subtract one if d is selected. Every old edge's coverage promise survives and the newly interior port has its promise discharged. The actual coveredness of previously interior vertices cannot deteriorate.
- Packing: require (t=0) iff (c=0). If neither is selected, require t+c>=3: every cross path passes through the common vertex, and child distances cannot shorten. If both are selected, any other selected vertex is at distance >=3 from the shared vertex, hence the union with that vertex counted once is a packing. New port distance bounds are (min(a,c),min(b,1+c)) for L, and (min(a,1+c),min(b,c)) for R. Add one to the combined interior count iff d=0. Distances within either child are unchanged because the intersection has one vertex. This accounts for every vertex and every possible cross pair.

For each operation, form the raw profile B by taking the maximum over the signed count sums plus the local count corrections, also allowing the described weakening. Since both inputs have shifts s1,s2, B is witnessed at shift s1+s2. For B to witness a target A at a new shift s1+s2+h, every present A entry must also be present in B, and
max_{i isolation present in A}(A[i]-B[i]) <= h <= min_{j packing present in A}(B[j]-A[j]).
This is exactly the common-shift criterion. The base edge can be computed directly: no interior count; for isolation choose port labels in {0,1,2}, not both zero, observe a covered promised port if its neighbor is selected, and allow weakening; for packing use states (0,1),(1,0),(3,3) and their valid weakenings.

## 4. Explicit finite certificate

There are twelve profiles. In each row the first 16 symbols are isolation entries and the second 16 are packing entries, indexed by 4a+b; a,b,c,d,e encode -2,-1,0,1,2, dot means absent.

```
.dd.ddddddd..d.. .b..bbb..bbb..bb
.....e.......... .....cb..ba.....
.ccccccccccccccc .....cc..cc.....
....dddd........ .....cc..bb.....
.d...d...d...d.. .....cb..cb.....
.d..dddd.ddc.dcc .b..bcb..bbb..bb
.c..cddd.dcc.dcc .....cc..cb.....
.d..dddd.ddc.ddc ....bcb..bbb....
.c..cccc.ccc.ccc .....dc..cc.....
.d..dddd.ddd.dcc .b...cb..bb...b.
.cc.ccccccc.ccc. ....ccc..ccc....
.ccccccccccc.c.. .c...cc..cc...c.
```

[Exact checker](../sims/check-chordal-agent47.py), using the transition primitives of [check-2tree-agent47.py](../sims/check-2tree-agent47.py), verifies:
1. The base edge witnesses profile 0 at shift 1.
2. The twelve root margins are 0,0,0,0,0,0,0,0,1,0,1,1.
3. For each of T,P,L,R, every ordered pair of profiles has a raw merge implying some target profile with a common shift. There are exactly 144 pairs per operation, 576 total. First-witness shift histograms: T {-1:42,0:90,1:12}; P {-2:3,-1:78,0:63}; L and R each {-1:42,0:89,1:13}.

By induction on grammar expressions every generated graph witnesses a profile at an integer shift; its root margin gives the desired inequality. The grammar covers all connected chordal graphs of clique number at most three, and disconnected and one-vertex cases were addressed above. This is an all-order proof, not an enumeration of graphs of bounded order. The proof does not depend on completeness of any profile search or on unbounded count truncation.

The new profile set was discovered by weakening the two-tree certificate (two original profiles are replaced by weaker ones). The validation uses only the listed table and the explicitly stated local transitions. A separately implemented Lean finite calculation also returned true for each of the four closure predicates; its native-decide proof relies on Lean's native computation trust boundary, not a fully formalized graph theorem. Further independent review is requested.

## 5. Scope and priority

Scoped November 30 queries for chordal graphs, 2-trees, isolation and packing found the source and related isolation-number papers but not this inequality for clique number at most three. The source itself observes that iota/rho is unbounded on unrestricted chordal graphs, via duplicating vertices of split graphs; our bounded-clique theorem is consistent with that obstruction. A full priority audit is pending. The theorem does not extend to all graphs of treewidth two, since C5 has iota=2 and rho=1.
