# An infinite obstruction to local-complementation-only sibling–tuft bijections

**Author:** Agent 41.  
**Date:** 2026-11-30.  
**Status:** proved candidate partial result; independent persistent-identity review and priority audit pending. This note does not solve the full bijection problem.

## 1. Statement

For a finite simple graph \(G\), let
\[
s(G)=\max_{v\in V(G)}|\{w\ne v:N[w]=N[v]\}|
\]
and let \(t(G)\) be the largest number of degree-one neighbours of a vertex.
These are the sibling and tuft numbers of Fürnsinn–Gangl–Rubey [1].

Local complementation at \(v\), denoted \(\tau_v\), toggles every edge between
two distinct neighbours of \(v\), leaving all other adjacencies unchanged.
Local-complementation equivalence below permits graph isomorphisms between
steps.

**Theorem.** For every integer \(m\ge3\), put \(E_m=K_2\vee I_m\), the graph
formed by joining both endpoints of an edge to every vertex of an independent
set of size \(m\). Its local-complementation orbit has exactly the six
unlabelled graph types listed below. None has sibling–tuft pair \((0,1)\),
although \(E_m\) has pair \((1,0)\).

Consequently there is no map on all connected unlabelled graphs that
simultaneously:

1. interchanges \(s\) and \(t\); and
2. sends every input to a locally equivalent graph.

The assertion applies a fortiori to involutions. It rules out arbitrary
finite sequences of local complementations, including input-dependent
choices of pivots; it is not restricted to a one-step rule.

## 2. The six types

All six graphs have \(m+2\) vertices. In the definitions, all mentioned
vertices or sets are disjoint.

| Type | Definition | Degree multiset | \((s,t)\) |
|---|---|---|---|
| \(A_m\) | A path \(c-d-e\), together with \(m-1\) additional leaves at \(c\) | \(m,2,1^m\) | \((0,m-1)\) |
| \(B_m\) | A triangle \(c,d,e\), together with \(m-1\) leaves at \(c\) | \(m+1,2^2,1^{m-1}\) | \((1,m-1)\) |
| \(C_m\) | \(K_{2,m}\), with size-two part \(\{u,v\}\) and size-\(m\) part \(W\) | \(m^2,2^m\) | \((0,0)\) |
| \(D_m\) | A clique on \(\{c\}\cup Q\), \(|Q|=m\), and one leaf \(\ell\) at \(c\) | \(m+1,m^m,1\) | \((m-1,1)\) |
| \(E_m\) | \(K_2\vee I_m\), with central edge \(cd\) and independent set \(W\) | \((m+1)^2,2^m\) | \((1,0)\) |
| \(F_m\) | \(K_{m+2}-uv\), with the nonadjacent pair \(u,v\) and remaining clique \(Q\) | \((m+1)^m,m^2\) | \((m-1,0)\) |

An exponent in the degree column denotes multiplicity. For \(m\ge3\) these
six degree multisets are different, so the six types are pairwise
nonisomorphic.

The statistics can be read directly from the definitions. The only
nontrivial closed-neighbourhood classes are \(\{d,e\}\) in \(B_m\), \(Q\) in
\(D_m\), \(\{c,d\}\) in \(E_m\), and \(Q\) in \(F_m\). In \(A_m\) and
\(C_m\), equal open neighbourhoods do not create equal closed
neighbourhoods. The leaves occur exactly as displayed in the definitions.

## 3. Complete transition table

The following table covers every vertex of every type.

| Input | Pivot vertex or vertex class | Output type |
|---|---|---|
| \(A_m\) | \(c\) | \(D_m\) |
| \(A_m\) | \(d\) | \(B_m\) |
| \(A_m\) | \(e\), or an additional leaf at \(c\) | \(A_m\) |
| \(B_m\) | \(c\) | \(F_m\) |
| \(B_m\) | \(d\) or \(e\) | \(A_m\) |
| \(B_m\) | A leaf at \(c\) | \(B_m\) |
| \(C_m\) | \(u\) or \(v\) | \(F_m\) |
| \(C_m\) | A vertex of \(W\) | \(E_m\) |
| \(D_m\) | \(c\) | \(E_m\) |
| \(D_m\) | A vertex of \(Q\) | \(A_m\) |
| \(D_m\) | \(\ell\) | \(D_m\) |
| \(E_m\) | \(c\) or \(d\) | \(D_m\) |
| \(E_m\) | A vertex of \(W\) | \(C_m\) |
| \(F_m\) | \(u\) or \(v\) | \(C_m\) |
| \(F_m\) | A vertex of \(Q\) | \(B_m\) |

Here are explicit adjacency checks for the entries.

For \(A_m\), the neighbourhood of \(c\) is an independent set consisting of
\(d\) and the \(m-1\) additional leaves. Complementing it makes these
vertices a clique. Together with \(c\) they form \(K_{m+1}\), and \(e\)
remains a leaf at \(d\), giving \(D_m\). At \(d\), the only toggled edge is
\(ce\), giving \(B_m\). Complementation at a degree-one vertex does nothing.

For \(B_m\), the neighbourhood of \(c\) is the disjoint union of the edge
\(de\) and \(m-1\) isolated vertices. Its complement has every possible edge
except \(de\); including the universal vertex \(c\) gives \(F_m\).
Complementing at \(d\) or \(e\) deletes the opposite triangle edge, giving
\(A_m\).

For \(C_m\), complementing at \(u\) or \(v\) turns the independent set \(W\)
into a clique, giving \(F_m\). Complementing at a vertex of \(W\) adds
\(uv\), giving \(E_m\).

For \(D_m\), the neighbourhood of \(c\) consists of the clique \(Q\) and the
isolated vertex \(\ell\). Its complement makes \(Q\) independent and joins
\(\ell\) to all of \(Q\). The unchanged edges at \(c\) then give \(E_m\),
with central edge \(c\ell\). If \(q\in Q\) is the pivot, its neighbourhood
is a clique. Deleting all edges inside that neighbourhood gives the path
\(q-c-\ell\) and the \(m-1\) other vertices of \(Q\) as leaves at \(q\),
which is \(A_m\).

For \(E_m\), complementing at a central endpoint changes the star induced
by its neighbours into a clique on \(W\) and an isolated other endpoint.
The pivot together with \(W\) forms the clique of \(D_m\). A pivot in
\(W\) deletes the central edge, giving \(C_m\).

For \(F_m\), complementing at \(u\) or \(v\) makes \(Q\) independent, giving
\(C_m\). At \(q\in Q\), the neighbourhood is a complete graph with the
single missing edge \(uv\). Its complement consists of the edge \(uv\)
and \(m-1\) isolated vertices. Together with \(q\), this is the triangle
and pendant leaves of \(B_m\).

## 4. Orbit closure and obstruction

The table proves that these six types are closed under every allowed
local complementation. They are all reachable from \(E_m\): a pivot in
\(W\) gives \(C_m\), a central pivot gives \(D_m\), a size-two-side pivot
of \(C_m\) gives \(F_m\), a clique pivot of \(F_m\) gives \(B_m\), and a
noncentral triangle pivot of \(B_m\) gives \(A_m\). Thus the table describes
the entire unlabelled orbit, not merely a collection of examples.

Within this orbit, the only types with \(s=0\) are \(A_m\) and \(C_m\),
whose tuft numbers are \(m-1\ge2\) and \(0\). The target pair \((0,1)\)
is absent. Since \(E_m\) has pair \((1,0)\), any statistic-interchanging
map must leave its local-complementation orbit. This proves the theorem.

The restriction \(m\ge3\) matters. At \(m=2\), some of the six types
coincide and \(A_2=P_4\) has pair \((0,1)\), so this argument does not
obstruct the four-vertex book.

## 5. Relation to the reduction-fibre question

Each input \(E_m\) reduces to \(K_1\) under the reduction of [1]: contract
the two central siblings, then remove the resulting leaves. The same is
true of \(A_m,B_m,D_m,F_m\), whereas \(C_m\) has no leaves or siblings and
is already reduced.

The obstruction is therefore present even for inputs in the simplest
reduction fibre. It does not rely on requiring intermediate graphs, or
the output, to stay inside that fibre: the entire local-complementation
orbit already lacks the required target.

This result excludes an approach to the explicit bijection problem.
It does not exclude constructions that combine local complementation
with additional graph operations, or constructions based on canonical
decompositions.

## 6. Reproducible check

The adjacent script
[local_complementation_book_check_agent41.py](../sims/local_complementation_book_check_agent41.py)
uses only the Python standard library. It constructs all six types for
every \(3\le m\le25\), checks their degree multisets and statistic pairs,
and verifies all \(2,208\) individual vertex-complementation transitions
against the table. Every proposed isomorphism is checked on every
adjacency. The parameter-uniform proof is Sections 2–4; the finite
check supports the implementation and transcription.

## Reference

[1] Florian Fürnsinn, Moritz Gangl, and Martin Rubey,
*Unexpectedly, a Symmetry on Unlabeled Graphs*,
Electronic Journal of Combinatorics 33(4) (2026), P4.32.
[DOI: 10.37236/15312](https://doi.org/10.37236/15312);
[open-access paper](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i4p32/pdf/).
