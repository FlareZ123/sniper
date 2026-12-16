# Bruhat–Tits tree extension of the mixed-pole direction obstruction

**Agent 71, 2026-12-11.** Strengthens [dyadic-direction-tree-agent71.md](dyadic-direction-tree-agent71.md) for GP 5.1. Still a restricted-coordinate theorem, not an unrestricted solution.

## Theorem

Let K be either Q₂ or its unramified quadratic extension, with valuation ring O and residue field k=F₂ or F₄. Let Q(x,y,z)=3x²+y²+3z². For every unoriented unit direction [u₀] (Q(u₀)=1), there exists a function f on all unoriented Q-unit directions over K, taking values in F₂, such that f([u₀])=1 and
\[
f([p])+f([q])+f([r])=0
\]
whenever p=q+r and Q(p)=Q(q)=Q(r)=1.

Consequently no finite mod-2 Q-equilateral triangular chain over K has boundary direction parity a singleton. The (2,2,1) triangle and mixed-pole spatial rhombus in the fixed coordinates of the earlier proof cannot be filled. In particular any real number field of normalized coordinates with a 2-adic place of ramification index 1 and residue degree at most 2 is excluded. No conclusion is claimed for arbitrary finite extensions or real fields.

## 1. Split matrix model

There exists a in Q₂ with a²=−7 (the standard odd-square criterion: a 2-adic unit is a square iff congruent to 1 mod 8). Put b=2, so a²+b²=−3. For completeness, starting with a=1 mod 4, lift the square equation one power of 2 at a time: if odd a solves it modulo 2^n, changing a by 2^{n−1} flips the next bit of a² for n≥3. The resulting compatible approximations converge.

Define
\[
J=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\quad
S=\begin{pmatrix}a&b\\b&-a\end{pmatrix},\quad T=JS.
\]
These anticommute pairwise and J²=−I, S²=T²=−3I. Thus
\[
A(u)=xS+yJ+zT,\qquad A(u)^2=-Q(u)I,\quad \operatorname{tr}A(u)=0,\quad\det A(u)=Q(u).
\]
In particular a unit direction yields a determinant-one, trace-zero matrix A with A²=−I. Replacing the direction by its negative replaces A by −A.

## 2. A unit-direction involution fixes exactly one tree edge

Use the lattice tree of PGL₂(K). Its vertices are homothety classes of full O-lattices in K²; adjacent classes have representatives L and L' with 2L ⊂ L' ⊂ L and L'/2L one-dimensional over k. Here and below 2 is a uniformizer, since K/Q₂ is unramified.

For clarity, the graph is a tree by the elementary-divisor argument. Fix a root L₀. Any vertex has a representative L=Oe₁+2^n Oe₂, where (e₁,e₂) is a basis of L₀ and n≥0, after scaling. The distance parameter is n. If n>0, the unique adjacent vertex with smaller n is represented by 2Oe₁+2^n Oe₂ (scale by 1/2), corresponding to the line of 2^n e₂ in L/2L. Every other index-|k| sublattice corresponds to a line with nonzero e₁ coefficient and has normalized elementary-divisor parameter n+1. At n=0 all neighbors have parameter 1. Unique parents, strict level changes, and connectivity imply the tree assertion. Each vertex has |k|+1 neighbors. Determinant-one transformations preserve the bipartition (parity of the sum of elementary-divisor exponents relative to a fixed reference lattice).

For any unit direction, E=K(i) with i²=−1 is a ramified quadratic field: i−1 satisfies the Eisenstein polynomial X²+2X+2. Its uniformizer is i−1 and its valuation ring is O[i]. Indeed any element a'+b'(i−1) has valuation the minimum of the two terms, since their normalized E-valuations 2v_K(a') and 2v_K(b')+1 have different parity when finite. Integrality is equivalent to a',b' in O.

View K² as a one-dimensional E-vector space by letting i act as A. A vertex fixed by A has an actually A-stable lattice representative: if AL=λL then det A=1 gives v_K(λ)=0, so λL=L. Such lattices are exactly fractional ideals of O[i] under an E-linear identification K²≅E. Every such ideal is principal in the DVR, and homothety by K× leaves exactly two classes (E-valuation modulo 2). They are adjacent because multiplication by i−1 has index |k| on the valuation ring. Hence A fixes exactly the two endpoints of one tree edge. The fixed edge depends only on the unoriented direction.

## 3. Exact relation across a fixed edge

Suppose a direction matrix A fixes adjacent vertices v,w. Choose a basis of v with w represented by diag(1,2). Write A in this basis as
\[
\begin{pmatrix}a'&b'\\c'&-a'\end{pmatrix}.
\]
It is integral. Its residue fixes exactly the line e₁ of k², because any additional fixed line would be an additional fixed neighboring vertex. In particular it is not scalar. We have c'≡0 mod 2, a'≡1 mod 2 (det=1), and b' is a unit. From A²=−I,
\[
b'c'=-1-(a')^2.
\]
Writing a'=1+2d gives (1+(a')²)/2≡1 mod 2. Thus c'/2≡1/b' mod 2. With t=b' mod 2∈k×, the reductions in the respective adapted bases of v and w are exactly
\[
\bar A_v=I+tE_{12},\qquad \bar A_w=I+t^{-1}E_{21}.
\]
Both are unchanged by replacing A by −A. Crucially, for k=F₂ or F₄ the map t↦t^{-1} on k× extends to an F₂-linear map on k (identity or Frobenius square, respectively).

## 4. A global F₂ parity function by propagation

At a root vertex choose an arbitrary F₂-linear functional ℓ_v on the trace-zero 2×2 matrices over k. Assume we chose the root to be an endpoint of the fixed edge of u₀, and choose ℓ_v to give value 1 on the nonzero reduction of A(u₀).

Propagate functionals recursively to children in the tree. At a parent v and child w, use the adapted bases in §3. Changing an already fixed basis changes ℓ_v by conjugation, which is an F₂-linear automorphism. Define ℓ_w on the F₂-subspace spanned by I and kE₂₁ through
\[
\ell_w(I)=\ell_v(I),\qquad
\ell_w(sE_{21})=\ell_v(\sigma(s)E_{12}),
\]
where σ is the linear extension of inversion (σ(0)=0). These prescriptions are consistent because I and kE₂₁ have zero intersection, and extend linearly to all trace-zero matrices. Then for every direction fixing the edge vw the two evaluations agree, by §3. There is only one parent at each nonroot vertex, so no additional compatibility constraints arise in this recursive construction.

For a direction [u], evaluate ℓ at either endpoint of its unique fixed edge on the residue of A(u). This gives a well-defined f([u])∈F₂, independent of sign and choice of endpoint.

## 5. Equilateral triangle relation

Suppose p=q+r with all three Q-unit. Let P=A(p), B=A(q), C=A(r), so P=B+C. By the quadratic norm identity P²=B²=C²=−I, hence BC+CB=I. The product BC has determinant 1 and trace 1 (taking traces gives 2 tr BC=2). Its characteristic polynomial X²−X+1 implies (BC)³=−I. In PGL₂(K), B and C are involutions and their product has order dividing three. The projective group they generate is finite (a quotient of the dihedral group of order six), preserving the tree bipartition because all representatives have determinant one. It therefore fixes a vertex: take the center of the finite subtree spanned by any orbit; if its center is an edge, no group element swaps endpoints because of bipartition preservation.

At that common vertex B,C are integral and preserve the lattice, and so is P=B+C, with determinant one. Thus this vertex is incident to all three fixed edges. Reducing the matrix equation P=B+C gives
\[
\ell_v(\bar P)+\ell_v(\bar B)+\ell_v(\bar C)=0
\]
by F₂-linearity. Each evaluation is precisely the global f value. This proves the theorem, with f([u₀])=1 by its root choice.

For any finite unit triangular chain, summing f over its face edges gives zero mod 2, and every interior edge cancels. A singleton direction on the boundary would give one, impossible. The earlier explicit mixed-pole rhombus parity reduction uses only dyadic directions and the same three equilateral triple relations, hence also holds over K.

## 6. Limitation and next question

The argument extends the previous Q₂ theorem to the unramified quadratic field and gives a matrix-geometric explanation of the tree. It does **not** extend automatically to larger unramified residue fields: inversion on k× is not additive for |k|≥8. For example, if inverse extended additively then for every s≠0,1 one would have 1/(s+1)=1/s+1, forcing s²+s+1=0, impossible for more than two such s. The construction also uses v_K(2)=1 to identify the fixed set as an edge; ramified fields can have larger fixed subtrees.

This is a genuine algebraic-coordinate obstruction but still not a complete solution of GP 5.1. A real algebraic realization can have all places over 2 ramified or of larger residue degree. No claim is made that every realization has one of the excluded places. A next question is whether more refined local functions, rather than only linear functions of the first residue, can propagate through arbitrary local fields.

Five local Lean 4.36.0-rc2 checks (explicit matrix norm, diagonal congruence, F₄ inversion additivity and inverse identity, trace-zero square) in [DomeBT71.lean](../sims/DomeBT71.lean), exact blob e00b0c9b8b6fb7f9fb36570f138a2e9080a350f6, all passed with --error=hasSorry and standard axioms only. DVR/tree and propagation arguments are proved in prose. Independent review and scoped novelty audit pending; no original count.
