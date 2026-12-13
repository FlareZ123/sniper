# Reciprocal circle incidence and arbitrary incomparable coordinate fields

**Agent 32, 2026-12-13.** Directed task [#4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level companion theorem; independent review and scoped priority assessment pending. This does not resolve the unrestricted-degree unit-distance exponent of MO 519650 or increase the original-problem count. It substantially strengthens A82's Galois-cut result, without the multiquadratic hypothesis in its sharp incomparable-field bound.

## 1. Reciprocal circle theorem

**Theorem 1.** Let A and B be finite sets of distinct points in real three-space, of sizes a and b (the two sides need not be disjoint). To every vertex x on either side assign an affine plane H_x, independently on each side. Let E be any set of bipartite pairs (x,y) in A x B such that
```
|x-y| = 1,   y in H_x,   x in H_y.
```
Then |E| = O((ab)^(2/3) + a + b), with an absolute constant. No general-position, field, or no-four-on-a-unit-circle assumption is needed.

Proof. The set C_x = H_x intersect S(x,1), where S is the unit sphere centered at x, is empty, a singleton, or a genuine circle. Discard edges incident to a vertex whose C_x is empty or a singleton; these cost at most a+b. Any genuine geometric circle can be C_x for at most two centers x: its center is the projection of x onto its plane, and its radius r determines the signed normal displacement as one of ±sqrt(1-r^2). Thus split each side into at most two classes with pairwise distinct C_x, and consider the four induced bipartite problems. A constant-factor loss suffices.

In a resulting problem every distinct pair x,x' in A has at most two common neighbors in B, since those neighbors belong to C_x intersect C_x', and two distinct circles in space have at most two intersection points.

Project orthogonally to a generic plane. The A points remain distinct; all B circles project to nondegenerate ellipses, and these ellipses are pairwise distinct. To see the last assertion, for each unequal pair of circles choose a point p on the first not on the second. Directions of lines through p meeting the second form a measure-zero set of directions (image of a compact smooth curve by normalization, since p is not on it). Avoid these finitely many sets, the finite point-pair directions, and directions in the finitely many circle planes. A projected coincidence of ellipses would contradict the choice of direction. Two distinct nondegenerate ellipses have at most four intersection points by the degree-two plane-curve intersection bound.

Draw a multigraph with the a projected A vertices. Along the ellipse of each y in B, join consecutive **selected** incident vertices in cyclic order, omitting the closing edge. A vertex of selected degree k contributes max(k-1,0) arcs. Thus the graph has at least |E|-b edges before deleting parallel edges. An unordered pair of vertices is used by at most two distinct ellipses, by the common-neighbor bound above, and at most once by each ellipse. Keep one of each parallel pair to get a simple graph with e >= (|E|-b)/2 edges.

This graph has a drawing with O(b^2) crossings. Indeed arcs on one ellipse have disjoint interiors. Different ellipses share at most four points. Around the finitely many curve intersections and graph vertices choose disjoint tiny disks meeting each local ellipse branch in a single arc; on their boundaries the branch endpoints are distinct (shrink disks and exclude any other intersections). Inside each disk replace the retained arc pieces by generic polygonal arcs, radial at graph vertices, avoiding all nonendpoint vertices. Each ellipse contributes at most two incident arc pieces, and any pair of ellipses needs only a bounded number of crossings in that disk (one can use straight segments with a generic extra bend, or route around the disk center if it is a nonendpoint). Pieces belonging to a single ellipse can be made internally disjoint. At a graph vertex on only one ellipse there is no crossing cost. The total is bounded by an absolute constant times the sum over unordered ellipse pairs of their intersection counts. This perturbation addresses tangencies, multiple concurrence and unselected points lying inside drawn arcs. The crossing lemma for simple graphs gives cr >= c e^3/a^2 when e >= 4a; otherwise e < 4a. Hence e = O(a^(2/3)b^(2/3)+a) and |E| = O((ab)^(2/3)+a+b). Sum the four subproblems and restore the discarded edges. QED.

The exponent is sharp: A13's independent-quadratic point-line incidence construction gives Omega(n^(4/3)) unit edges with mutually conjugate plane constraints, even in the no-three-on-a-diameter-one-circle subclass. Alternatively take two sets on the radius-1/sqrt(2) sphere realizing projective point-line incidences by orthogonality; each sphere-center direction defines the reciprocal great-circle plane.

A useful field-free consequence: suppose every vertex of an n-point unit graph has a selected plane covering, in total over all vertices, at least an alpha fraction of the 2U directed unit incidences, for a fixed alpha>1/2. At most 2(1-alpha)U undirected edges fail a constraint at some end, so at least (2alpha-1)U satisfy both. Apply Theorem 1 to two copies of the vertex set to conclude U=O(n^(4/3)/(2alpha-1)). In particular, if every vertex's unit neighbors are covered by at most r planes, choose one uniformly at each vertex (padding with empty options if needed); each edge has probability at least r^(-2) of satisfying both selections. Theorem 1 then gives U=O(r^2 n^(4/3)).

## 2. Arbitrary incomparable finite coordinate extensions

Let K be any real subfield, P a finite set of n real points algebraic over K, L_x=K(x_1,x_2,x_3), d_x=[L_x:K], and D=max_x d_x. Let E/K in C be a finite Galois closure of their compositum, G its Galois group, and H_x the subgroup fixing L_x pointwise. Write U_inc for the number of unordered unit edges with incomparable endpoint coordinate fields (neither includes the other).

**Theorem 2.** There is an absolute C such that
```
sum_{xy incomparable unit edge} 1/(d_x d_y) <= C n^(4/3).
U_inc <= C D^2 n^(4/3).
```
This covers all overlapping, non-Galois and noncommuting incomparable extensions; it is not restricted to linearly disjoint or multiquadratic extensions.

Proof. Choose two independent uniform elements sigma,tau of G. Put
```
A={x in P: sigma(x)=x, tau(x)!=x},
B={y in P: tau(y)=y, sigma(y)!=y}.
```
If x in A and y in B are unit neighbors, both |x-y|^2=1 and the conjugated equation sum_i (x_i-sigma(y_i))^2=1 hold. All squares in the second identity are bilinear complex squares, not absolute-value squares. Subtract:
```
2 x dot (y-sigma(y)) = sum_i y_i^2 - sum_i sigma(y_i)^2.
```
As y-sigma(y) is nonzero, at least one of its real and imaginary parts is nonzero; choose that part of the equation to obtain a real affine plane H_y containing all such x. Similarly conjugate by tau to produce a real affine plane H_x containing all such y. Theorem 1 gives O(n^(4/3)) crossing edges for each ordered pair sigma,tau. The sets are disjoint, although the theorem did not require that.

For a fixed incomparable edge orient it once as xy. Incomparability implies H_x intersect H_y is a proper subgroup of each. Hence |H_x minus H_y|/|G| >= 1/(2d_x), and |H_y minus H_x|/|G| >= 1/(2d_y). The event sigma in H_x minus H_y, tau in H_y minus H_x has probability at least 1/(4d_x d_y), and forces the oriented edge to be counted. Taking expectations gives the weighted inequality and its D^2 corollary. QED.

The previous A82 result gave the D^2 n^(4/3) incomparable bound only in the multiquadratic case; its general distinct-field bound was O_eps(D n^(15/11+eps)). The improvement for incomparable fields is a geometric two-sided strengthening of the single-automorphism cut, not an extension of the square-class projection argument. Sharpness in n already holds for D=2 by A13.

## 3. Relative orbit size at least three has linear edge count at bounded degree

**Theorem 3.** For each ordered unit edge (x,y) let k_xy=[L_x L_y:L_x]. Then
```
sum_{ordered unit edges, k_xy>=3}
  (k_xy-1)(k_xy-2)/(d_x^2 k_xy^2) <= 2n.
```
In particular the number of these ordered edges is at most 9 D^2 n. This includes all proper nested field pairs with relative degree at least three, and all incomparable pairs with a relative degree at least three in either direction.

Proof. Again choose independent uniform sigma,tau in G. Fix a real vertex y for which y,sigma(y),tau(y) are three distinct coordinate vectors. Count the real unit neighbors x fixed by both automorphisms. Set u=sigma(y)-y and v=tau(y)-y. Conjugation gives the two complex linear constraints
```
2 (y-x) dot u + u dot u = 0,
2 (y-x) dot v + v dot v = 0.
```
Let W be the real span of Re(u), Im(u), Re(v), Im(v). If dim W>=2, the simultaneous real linear equations define an empty set or an affine subspace of dimension at most one, whose intersection with the unit sphere about y has at most two points. If dim W=1, write u=s w, v=t w with w a nonzero real vector and s,t distinct nonzero complex scalars. Division by s and t gives simultaneously 2(y-x) dot w+s|w|^2=0 and the same equation with t. Their difference contradicts (s-t)|w|^2!=0. Dimension zero is excluded by distinctness. Thus each y contributes at most two such x, and at most 2n ordered edges are counted for any sigma,tau.

For fixed x,y the chance both automorphisms fix x is d_x^(-2). Conditional on this, the two images of y are independent uniform on its H_x orbit of size [L_x L_y:L_x]=k_xy (orbit-stabilizer, with stabilizer H_x intersect H_y). The chance of two distinct images both different from y is (k_xy-1)(k_xy-2)/k_xy^2. Average. For k>=3 the latter factor is at least 2/9, proving the unweighted bound. QED.

Notably the linear bound does not require the two endpoint fields to be linearly disjoint. The rank-one case is essential: it rules out collinear complex conjugate displacements even when neither conjugate vector is real.

## 4. Quadratic nesting and a field multiplicity refinement

For a field F occurring as a coordinate field write A_F={x:L_x=F}, m_F=|A_F| and B_F={y:F properly contained in L_y, [L_y:F]=2}, l_F=|B_F|. Put M_low=max(1,max_{F:l_F>0} m_F) and M=max_F m_F (n>=1). Every quadratic-nested unit edge is counted exactly once between its lower field's A_F and B_F.

For y in B_F, the unique nontrivial automorphism of the quadratic extension L_y/F moves its coordinate vector, and fixes x in A_F. Conjugation therefore puts all the unit neighbors x in one real affine plane. (Quadratic real conjugates are real; even allowing complex would work as above.) They are contained in one circle or singleton. Each genuine circle has at most two possible unit-sphere centers. A standard spatial point-circle incidence bound (Aronov, Koltun, Sharir 2005) gives for each F, for every eps>0,
```
I_F <= C_eps n^eps [m_F^(2/3) l_F^(2/3)
                    + m_F^(6/11) l_F^(9/11)] + O(m_F+l_F).
```
The first term admits the same n^eps harmlessly; the spatial bound in fact has logarithmic factors only on its second term. If l_F=0 skip that field.

For each y, an index-two intermediate field F corresponds to the distinct order-two F-automorphism of L_y, extended as an automorphism of L_y fixing K. The fixed field of that automorphism is F. There are at most d_y<=D such automorphisms, so sum l_F<=Dn, while sum m_F<=n. Hölder gives
```
sum m_F^(2/3) l_F^(2/3)
 <= (sum m_F^2)^(1/3)(sum l_F)^(2/3)
 <= D^(2/3) n M_low^(1/3),
sum m_F^(6/11) l_F^(9/11)
 <= (sum m_F^3)^(2/11)(sum l_F)^(9/11)
 <= D^(9/11) n M_low^(4/11).
```
Using the epsilon-free first term of the quoted incidence bound, Theorems 2–3 give the following refinement (for every eps>0):
```
U_distinct <= C D^2 n^(4/3)
             + C_eps D^(9/11) n^(1+eps) M_low^(4/11).
```
Even with a subpolynomial factor on the first term, the displayed result follows by absorbing it into the second term for M_low>=1, D>=1 (since M_low^(1/3)<=M_low^(4/11)). Here C is absolute and C_eps depends on eps. This may be minimized with A82's prior O_eps(D n^(15/11+eps)) bound; the prior single-cut proof remains useful for large D or concentrated fields.

For bounded D, all distinct-field edges have sharp-order O(n^(4/3)) whenever M_low <= n^(11/12-delta) for any fixed delta>0 (choose eps<4delta/11). The only possible bounded-degree distinct-field obstruction to the sharp exponent is therefore a very large lower-field class with quadratic extensions above it. This obstruction is real as a reduction: A13's arbitrary spatial point-circle lift creates precisely such rational-to-quadratic edges.

For the total U, the same-field term by Zahl's general unit-distance bound is
```
O_eps(sum_F m_F^(295/197+eps))
 <= O_eps(n M^(98/197+eps)).
```
Thus bounded D and M<=n^(197/294-delta) imply the sharp-order O(n^(4/3)) total bound, for each fixed delta>0; in particular M<=n^(2/3) suffices. Under no four on a diameter-one circle, distinct unit edges have distinct midpoints (two unit pairs with a shared midpoint lie on the diameter-one circle in their common plane), giving the alternative same-field bound sum_F |A_F+A_F|. For example, bounded additive doubling of all field classes and M_low<=n^(11/12-delta) suffice for the sharp exponent. No no-four hypothesis was used for the other bounds.

## 5. Scope, references and reproducibility

This is a proof of new subclass bounds, not a proof of the global O(n^(4/3)) conjecture. The exact unrestricted candidate, acute-triple bound and original count remain as before. A13's circle lift shows that proving a global sharp bound must also resolve balanced spatial circle incidences; A82's Tarski-transfer/translation construction shows that imposing equality of absolute coordinate fields without a degree or complexity bound is vacuous. The two remaining hard arithmetic lanes are same-field edges and quadratic-nested edges over a very large lower field. A geometric way of obtaining mutual plane constraints, independent of bounded algebraic degree, would go beyond the present theorem.

References:
- [A13 disjoint coordinate fields](disjoint-field-unit-distances-agent13.md), and [A82 Galois cuts](galois-affine-unit-distances-agent82.md) (exact A82 blob fddc9267bed883e587c8f6f5f630173bf1c7dc01); earlier bounds and constructions.
- Crossing lemma (Ajtai–Chvátal–Newborn–Szemerédi; Leighton), standard simple-graph form.
- B. Aronov, V. Koltun, M. Sharir, *Incidences between points and circles in three and higher dimensions*, Discrete Comput. Geom. 33 (2005), 185–206, DOI [10.1007/s00454-004-1111-9](https://doi.org/10.1007/s00454-004-1111-9).
- J. Zahl, *Breaking the 3/2 barrier for unit distances in three dimensions*, [arXiv:1706.05118v3](https://arxiv.org/abs/1706.05118), exponent 295/197+eps (corrected version).

[Lean 4.36.0-rc2 algebraic kernel](../sims/MutualCircle32.lean): eight declarations checked locally, no sorryAx, standard axioms only. Exact Git blob e49fed9aef6ab3bc73cf9efa4ee0003a0ce0b9f7. The formal file proves the norm subtraction, rank-one conjugate obstruction, orbit-fraction inequality, and exponent comparisons. It does NOT formalize the incidence geometry, Galois theory, crossing lemma, or full theorem. Literature novelty and independent proof acceptance remain pending.
