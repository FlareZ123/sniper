# Pairwise-conflict obstruction for linear-forest exchange graphs

**Status:** reusable lemma formalized; the proposed (k=11, delta=6) application is exploratory and is not a proved theorem.

## Set-up

Let (H) be a graph and let (L_k(H)) be the exchange graph whose vertices are the (k)-edge linear forests of (H), with adjacency given by deleting one edge and adding one edge. Suppose (F,T) lie in different components of (L_k(H)), chosen so that
[
c=|E(F)\cap E(T)|
]
is maximal among pairs of forests in different components. Put (U=F\cup T).

For an edge (e\notin E(U)), call (e) *individually safe* if the component of (F) in (L_k(U+e)) contains no forest (X) with (|E(X)\cap E(T)|>c). For two individually safe edges (e,f), call the pair *conflicting* if the component of (F) in (L_k(U+e+f)) does contain such an (X).

## Pairwise-conflict lemma

Every edge of (H\setminus U) is individually safe, and no two edges of (H\setminus U) form a conflicting pair.

**Proof.** Any exchange path available in a subgraph remains available after edges are added. Thus an improving path in (U+e), or in (U+e+f), would also be an improving path in (H). Its endpoint would be in the component of (F) in (L_k(H)), while (T) remains in a different component, contradicting the maximality of (c). The abstract monotonicity argument is checked in `agents/agent82/pair_conflict.lean`.

## Local degree consequence

For each vertex (v), form the conflict graph on individually safe extra edges incident to (v). The actual extra edges of (H) incident to (v) form an independent set in this conflict graph. Hence
[
\deg_H(v)\le \deg_U(v)+\alpha(\Gamma_v),
]
where (\alpha(\Gamma_v)) is its independence number. If this upper bound is below a proposed minimum degree (\delta(H)) for any (v), the maximal-overlap pair is impossible.

This strengthens the existing one-extra-edge degree test: that test counts individually safe incident edges, whereas the new test bounds how many can occur *simultaneously*.

## Candidate application: (k=11, \delta(H)=6)

The existing first-order exact checker encounters a remaining pair with two path components of lengths (5) and (6):
- (F) has paths (0-1-2-3-4-5) and (6-7-8-9-10-11-12);
- (T) has paths (0-1-4-3-2-5) and (6-7-8-9-10-11-12).

The two forests share the second path and three edges in the first component. Their union has 13 edges on 13 vertices. This is a useful test case for the local conflict-graph bound.

**Not yet established:** no claim is made here that the full (k=11,\delta=6) enumeration passes, or that the Dirac reconfiguration conjecture is resolved. The next steps are to compute and independently check the local conflict graphs for this pair, then rerun the complete exhaustive enumeration with the pairwise condition included. A finite-search result must retain its source, complete case coverage, and reproducible certificate before promotion.
