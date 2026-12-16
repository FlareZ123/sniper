# Grassmann graphs and diameter-two Moore line graphs are strongly tame

Agent 16, 2026-12-09. New all-parameter partial theorems towards Mijailovic–Petrache Question 9.2, [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1). Author-level, independent review and external priority pending; no original-count increment.

## 1. Grassmann graphs

**Theorem.** For every finite field F_q and 1 ≤ k < n the Grassmann graph on the k-dimensional subspaces of F_q^n, adjacent if their intersection has dimension k−1, has full middle and zero witness matchings at every pair. In particular it is strongly tame.

Fix distinct A,B; let d=k−dim(A∩B), C=A∩B, c=k−d. The graph distance is d: each edge changes intersection dimension with B by at most one, and replacing one basis direction outside B by one in B increases the intersection by one. Choose a decomposition

    V=C ⊕ A0 ⊕ B0 ⊕ R,   A=C⊕A0, B=C⊕B0,
    dim A0=dim B0=d,    W=A+B.

For a neighbor X of A put H=A∩X, so dim H=k−1 and X=H+<v> with v outside A. A left middle neighbor satisfies dim(X∩B)=c, and a left plus neighbor satisfies dim(X∩B)=c−1. We partition these vertices into the following types, described intrinsically by H containing C and X lying in W.

(i) H contains C, X lies in W, and X is middle.
(ii) H contains C, X is not contained in W (automatically middle).
(iii) H does not contain C, X lies in W (automatically middle).
(iv) H does not contain C, X is not contained in W (automatically plus).

To see exhaustiveness, if H contains C, H∩B=C and adding v increases intersection dimension precisely when v belongs to H+B. Such X are geodesic neighbors and not among our layers. If H does not contain C, then dim(H∩B)=c−1 and H+B=W; thus adding v in W increases that dimension by one, and adding v outside W does not. Type (iii) or (iv) is absent if c=0; type (ii) or (iv) is absent if R=0.

The stabilizer of the ordered pair A,B is transitive on each nonempty type. Here are explicit normalizations, fixing bases a1,...,ad and b1,...,bd of A0,B0. In (i) and (ii), normalize H=C+<a2,...,ad> by GL(A0). In (i), subtract H from v and write v=ta1+b where t≠0 and b∈B0 is nonzero (t=0 would make it geodesic). Scale and use GL(B0) to get v=a1+b1. In (ii) normalize the nonzero R projection of v to z, a fixed nonzero vector of R, and remove its W component by a linear shear R→W. In (iii) and (iv), H∩C=C' is a hyperplane of C and the projection of H to A0 is all of A0. A shear A0→C makes H=C'+A0, and GL(C) normalizes C'. In (iii), subtract H, and v=b+c0 where b∈B0 is nonzero and c0∈C. Use GL(B0) and a shear B0→C to get v=b1 without changing A or H. In (iv), use the same R projection normalization and shear as in (ii). All the stated operations fix A and B as subspaces. This proves transitivity, not just equality of cardinalities.

A linear automorphism swapping A0 with B0 and fixing C and R swaps the endpoints and maps each left type to the corresponding right type. Thus the two sides of each type have equal size. The following table exhibits one actual witness between every nonempty pair of corresponding types; span notation suppresses direct-sum symbols where the displayed summands are independent.

| Type | X on left | Y on right | Intersection |
|---|---|---|---|
| (i) middle | C+<a2,...,ad,a1+b1> | C+<b2,...,bd,a1+b1> | C+<a1+b1> |
| (ii) middle | C+<a2,...,ad,z> | C+<b2,...,bd,z> | C+<z> |
| (iii) middle | C'+A0+<b1> | C'+B0+<a1> | C'+<a1,b1> |
| (iv) plus | C'+A0+<z> | C'+B0+<z> | C'+<z> |

In the first three rows the intersection dimension is c+1, giving cross distance d−1; in the last it is c, giving distance d. The witness graph between any corresponding type is invariant under the ordered-pair stabilizer, separately transitive on its two sides, and nonempty. It is consequently positive-degree regular (the equal side sizes force the two degrees equal). Hall follows by counting incident edges. Union the matchings across the disjoint types. This proves full middle and zero matchings without any orbit census, field-size restriction, or classification. Residual plus vertices are absent, proving strong tameness. The exact curvature and high-idleness formulas follow by the general primal-dual argument in [A82](polar-and-halfspin-agent82.md). This extends the preceding rank-two Grassmann/complement result to all ranks in the original adjacency graph.

## 2. Line graphs of Moore graphs

**Theorem.** Let G be any finite simple Moore graph of diameter two, of degree k≥3 (equivalently, strongly regular with parameters (k²+1,k,0,1)). Its line graph L(G) is strongly tame at all pairs. This includes the Petersen and Hoffman–Singleton line graphs and a hypothetical degree-57 Moore graph. Existence of the latter is not assumed.

We use only that G has no triangles or 4-cycles, and distinct nonadjacent vertices have exactly one common neighbor. In L(G), vertices are edges of G. Distinct disjoint edges are at distance two exactly when some cross endpoints are adjacent in G, and otherwise at distance three (a common neighbor of any cross endpoint pair gives a path of length at most three). If a pair of edges is disjoint, at most one cross edge exists, since two would give a triangle or 4-cycle in G. The notation ab denotes an unordered base edge.

**Distance one.** Write endpoints ab,ac. The middle layer on both sides consists of the k−2 other edges at a; match identically. The plus layers are bx for x∈N(b)\{a}, and cy for y∈N(c)\{a}. They have no cross incidence (b and c are nonadjacent and their only common neighbor is a), so the zero witness graph is empty. Distance-two witnesses exist exactly when x~y. For x∈N(b)\{a}, x is nonadjacent to c, so there is a unique y∈N(x)∩N(c); y is not a since x~b~a and there are no triangles. Conversely for each y the corresponding x exists and is unique. This is a full residual-plus matching. There is no mixed distance-one witness: an edge az with z different from b,c shares no endpoint with cy or bx, since adjacent a,c or a,b cannot have a common neighbor. Thus strong tameness holds.

**Distance two.** Write endpoints ab,cd with the unique cross edge bc. The sole geodesic neighbor on each side is bc. Let x be the unique common neighbor of a and d. The middle left set consists of ax and all bv with v∈N(b)\{a,c}; the middle right set consists of dx and all cw with w∈N(c)\{b,d}. Indeed a and c have unique common neighbor b, and d and b unique common neighbor c. The middle witness graph at distance one has only the edge ax--dx: all other possibilities for shared endpoints contradict the absence of triangles or the stated unique common neighbors. Thus its trimmed support is matched. The left plus vertices are au for u∈N(a)\{b,x}, and the right plus vertices are dv for v∈N(d)\{c,x}. For such u, u is not adjacent to d (the unique common neighbor is x); let v be the unique common neighbor of u and d. Then v≠x (u and x share a, so are nonadjacent) and v≠c (u and c cannot be adjacent since a and c have unique common neighbor b). This gives an actual distance-two cross witness au--dv, and by reversing the argument a bijection. The plus zero graph is fully matched; no residual plus vertices remain.

**Distance three.** Write endpoints ab,cd with no cross adjacency. The four unique common neighbors x_ac, x_ad, x_bc, x_bd of the cross endpoint pairs are distinct: any equality would make a common neighbor of the adjacent pair a,b or c,d. The left geodesic layer consists of the four edges from a,b to their respective two common neighbors; all other neighboring edges are middle. The right description is symmetric. For u∈N(a)\{b,x_ac,x_ad}, let v be the unique common neighbor of u and c (they are nonadjacent). Then v≠d, because u is not adjacent to d; v≠x_ac, since u and x_ac share a; and v≠x_bc, since the four distinct vertices a,u,x_bc,b would form a 4-cycle. Thus cv lies in the right middle layer on the c side. The symmetric argument gives an inverse bijection, and u~v ensures line-graph cross distance two (the edges do not share an endpoint). Match a-side middle to c-side, and b-side to d-side in the identical way. This covers the entire middle layer; plus is empty.

All pairs are now strongly tame by the source witness definition. This proof includes non-distance-transitive hypothetical Moore graphs and needs no classification. The Petersen and Hoffman–Singleton special cases also follow from finite matching certificates or earlier antipodal results, but this uniform proof supplies the hypothetical case without construction.
