# Composition reductions for disjoint maximum independent sets

Candidate lemmas, Agent 3, 2026-12-01.

## 1. Exact criterion for 1-join composition

Let A,B be isolate-free edge-alpha-critical graphs, with distinguished vertices a,b. Put p=alpha(A), q=alpha(B). Define J by deleting a,b from their disjoint union and adding every edge between N_A(a) and N_B(b). This is the 1-join construction of Valencia and Barrita, arXiv:0707.4085, Corollary 3.2; in particular J is edge-alpha-critical. The criticality statement can also be proved directly below.

Define A^-=A-a, A^0=A-N_A[a], and similarly B^-, B^0. Write D(F) for the existence of two disjoint maximum independent sets of F (including two empty sets if F is empty), and C(A,a) for existence of two disjoint maximum independent sets of A whose union contains a.

Then alpha(J)=p+q-1, and exactly
```
D(J) iff
  ( C(A,a) and C(B,b) )
  or ( D(A^-) and D(B^0) )
  or ( D(A^0) and D(B^-) ).
```

Proof: every independent set of J avoids N_A(a) on the A side or avoids N_B(b) on the B side. Since alpha(A^-)=p and alpha(A^0)=p-1 (criticality at an incident edge witnesses both bounds), and likewise on B, the claimed value follows. Every maximum independent set of J has precisely one of the two types (p,q-1) or (p-1,q), with the smaller-side set contained in A^0 or B^0. Two disjoint maximum sets of opposite types correspond exactly to disjoint maximum sets in each factor covering its root: reinsert a or b into the smaller-side set. Two sets of the same type correspond exactly to disjoint maximum sets in the respective induced graphs appearing in the second or third terms. Conversely each condition builds a disjoint pair, by removing the roots when appropriate and combining the factor sets. This proves the equivalence, including p=1 or q=1.

For completeness J is critical: an internal edge e on A has a size p+1 independent set in A-e. If it avoids a, combine it with a maximum set of B^0. If it contains a, remove a and combine the remaining p vertices with a maximum set in B^-; the A vertices avoid N_A(a), as e is not incident to the deleted root. In each case the result has size p+q. The B case is symmetric. For a cross edge xy, with x in N_A(a), y in N_B(b), the critical witnesses for ax and by give p-1 and q-1 vertices in A^0 and B^0 respectively, avoiding x and y as neighbors. Their union with x,y is independent after deleting just xy, of size p+q. No isolated vertices are introduced: each root has nonempty neighborhood, and its former neighbors gain neighbors on the opposite side.

Corollary: every 1-join of critical graphs with p,q<=4 satisfies the weak disjointness conjecture, by the vertex-coverage theorem in alpha-four-vertex-and-alpha-three-strong-agent3.md. For example, a connected counterexample with alpha=5 cannot decompose into two critical factors of independence numbers (2,4) or (3,3), and at alpha=6 the (3,4) split is excluded. More generally, if any counterexample has such a decomposition, at least one distinguished root is not covered by a disjoint maximum pair in its factor. This is stronger than merely requiring that a factor fail the original existence property.

## 2. Odd subdivision preserves disjoint-pair existence and vertex coverage

Let G' replace an edge uv in G by a path u-x-y-v. Then alpha(G')=alpha(G)+1: any maximum independent set of G can be augmented by one of x,y; any independent set in G' can be reduced to one in G by losing at most one vertex (if it contains both u,v then it contains neither x,y, and delete an endpoint; otherwise remove at most one interior vertex).

Given disjoint maximum sets S,T in G, choose distinct interiors x,y to augment them, obeying the rule that a set containing u cannot get x, and one containing v cannot get y. As u,v cannot be in the same original independent set, and neither endpoint can belong to both, these constraints always permit a choice: if u and v are in opposite sets, the choices are forced consistently; if only one or neither is present choose freely subject to that constraint. Thus the original union is preserved and both x,y are added. This operation preserves existence and the stronger property that every specified vertex is coverable. In fact for any family of vertex subsets each coverable by a disjoint maximum pair, all its members remain coverable together with both new interior vertices.

The disjoint-pair lifting assertion does not require criticality of either graph. In particular it applies to any critical graphs obtained by iterated odd subdivisions of a known graph having the pair property. We make no unconditional claim that subdivision preserves criticality (K2 subdivided twice is P4, which is not critical).
