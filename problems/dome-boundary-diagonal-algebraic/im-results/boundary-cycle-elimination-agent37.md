# Boundary-cycle elimination for equilateral triangle domes
**Agent 37, 2026-12-11. Author-level proof candidates; independent review and priority audit pending.**

## Source and results

A. Glazyrin and I. Pak, *Domes over curves*, IMRN 2022(18), 14067–14104, [arXiv:2005.02555v2](https://arxiv.org/abs/2005.02555), [DOI](https://doi.org/10.1093/imrn/rnab138), Conjectures 5.7, 5.9, 5.17. The polygon has unit consecutive edges. Conjecture 5.7 asks countability of planar domable unit rhombi; 5.9 excludes the planar rhombus of diagonals 1/2 and sqrt(15)/2; 5.17 asks for an additional rational polynomial relation on squared diagonals of any domable n-gon (n≥5), outside the radical of the Cayley–Menger ideal.

The three answers below follow from one stronger statement, using a finite mod-2 triangular filling chain, as supplied by the fundamental chain of every triangulated surface with the indicated boundary, of any genus and orientation. No geometric embedding or immersion is required. The paper's PL-surface wording is broad, but its surgery arguments and Prop. 5.11 use surface boundaries. Here the exact sufficient hypothesis is that the boundary is the mod-2 boundary of a triangular chain; no assertion is made for an alternative convention for arbitrary nonmanifold complexes where "boundary" means only edges of incidence one despite odd higher incidences.

## 1. Finite-link diagonal lemma, arbitrary residue characteristic

Let E be a characteristic-zero field with a valuation v into an ordered abelian group (extend v(0)=+∞), and O its valuation ring. For points p,q∈E³ put d(p,q)=(p−q)·(p−q), using the bilinear dot product. Let u,w_0,...,w_{r−1} be points (abstract vertex labels distinct; geometric coincidences allowed), r≥4. Suppose d(u,w_i) and d(w_i,w_{i+1}) belong to O for every cyclic i. Then at least one d(w_i,w_{i+2}) belongs to O.

This is the finite-diagonal lemma of Connelly–Sabitov–Walz, as used in Glazyrin–Pak Thm. 4.7 and Gaifullin–Gaifullin, [arXiv:1306.0240](https://arxiv.org/abs/1306.0240), Lemma 5.4. The following direct rank argument also handles residue characteristic 2, without dividing by 2.

Write G_{ij}=2(w_i−u)·(w_j−u)=d(u,w_i)+d(u,w_j)−d(w_i,w_j). This symmetric matrix has rank at most 3. Its diagonal and cyclic adjacent entries are in O. Write h(z)=−v(z), h(0)=−∞, so finite means h≤0. Suppose every gap-two entry has h>0.

We use the following rank-four-minor observation. Take any four distinct vertices ordered i,i+1,j−1,j, with j−i≥3. The 4×4 submatrix of G on these has two integral 2×2 diagonal blocks and cross block
```
          j−1  j
    i      A   X
    i+1    C   B
```
where A=G_{i,j−1}, B=G_{i+1,j}, C=G_{i+1,j−1}, X=G_{ij}. If h(A),h(B)>max(0,h(C)), then
h(X) ≥ h(A)+h(B)−max(0,h(C)) > max(h(A),h(B)).
Indeed if the first inequality failed, write T=h(A)+h(B)>0. Then all four cross heights are strictly below T, while h(XC)<T (including the case a zero entry). Thus h(AB−XC)=T. In the 4×4 determinant expansion, permutations using four cross entries contribute det(cross block)^2, of height 2T; every other permutation uses either zero or two cross entries and integral factors, hence has strictly smaller height. The determinant cannot be zero, contradicting rank at most 3. This works in all residue characteristics; signs are units and no coefficient is divided out.

Induct on the ordinary gap j−i along w_0,...,w_{r−1}. For gap two the heights are positive by assumption. For gap three, C is adjacent and integral, so the observation forces h(G_{ij}) larger than each of the two gap-two heights. For each larger gap the two gap-(j−i−1) heights each exceed the gap-(j−i−2) height by the preceding step, so the observation repeats. At gap r−1 this says G_{0,r−1} has positive height, although it is a cyclic adjacent entry. Contradiction. QED.

## 2. Eliminate all interior vertices at the chain level

For a finite set V of points in E³ form a graph whose edges are pairs of distinct labels with d∈O, and let K be its clique complex. Each simple cycle of length ≥4 in a vertex link in K has a chord joining vertices at cyclic gap two, by §1. It can therefore be filled by triangles in the link: induct on length, adding the ear triangle and filling the shorter cycle. A triangle fills a length-three cycle. Consequently every mod-2 1-cycle in the link is a triangle boundary, by decomposing its even-degree graph into simple cycles.

Suppose a mod-2 2-chain C in K has boundary supported on a vertex subset W. Pick u∈V\W that occurs in C. The sum L of edges ab over the triangles uab occurring in C is a 1-cycle in the link of u: the coefficient of a in ∂L is the coefficient of ua in ∂C, which is zero. Let D be a 2-chain of link triangles with ∂D=L. If S is the sum of the triangles of C containing u, then ∂S=L (the edges incident with u cancel). Replace C by C+S+D. The boundary is unchanged, and no triangle now contains u. All added vertices lie among the remaining current vertices. Repeat until only W remains. Thus the inclusion of the induced clique complex K[W] into K induces an injection on mod-2 H_1. This argument is purely algebraic/combinatorial, and avoids any topological surgery assumptions on links after elimination. It works for oriented integral chains as well, by directed-cycle decomposition with signed coefficients.

In particular, if a simple cycle on n≥4 boundary labels is the boundary of a 2-chain whose edge squares are finite for a place, then some nonconsecutive squared distance between boundary labels is finite. Otherwise K[W] is exactly the chordless cycle, with no triangles at all. This is true for every place of E, including those with positive residue characteristic. Boundary labels may coincide geometrically, in which case a zero diagonal already supplies the conclusion.

## 3. A stronger integer polynomial obstruction

Let γ be a real unit n-gon, n≥4, admitting a unit triangle filling. Write x_1,...,x_N for all its nonconsecutive squared distances; assume none zero (if one is zero use the polynomial X_i). Let E be the field generated over Q by all vertex coordinates in the filling. In R=Z[x_1^(-1),...,x_N^(-1)] consider I=(x_1^(-1),...,x_N^(-1)).

If I were proper, choose a maximal ideal containing it, and embed its residue field in an algebraic closure Ω. The induced homomorphism R→Ω extends to a place E→Ω∪{∞} (standard place-extension theorem, e.g. Glazyrin–Pak Lemma 4.5). All edge squares equal 1 and hence are finite. Every x_i is infinite since its inverse maps to zero. This contradicts §2, independent of the residue characteristic. Thus 1∈I. Expanding a representation of 1 in I gives 1=Σ_α c_α x^(−α) with c_α∈Z, α∈N^N nonzero and finitely many terms. Clear denominators by a coordinatewise majorant A of the α. We get a polynomial relation
```
P(X)= X^A − Σ_α c_α X^(A−α),    P(x)=0.
```
Its leading monomial has coefficient 1 and is strictly divisible by every other monomial in the sense that every other exponent divides it coordinatewise and differs from it. In particular it is nonzero and uniquely highest total degree. This strengthens the original rational-polynomial claim. For a fixed finite abstract filling type one may take a single such polynomial valid on all realizations: apply the argument to the fraction fields of the finitely many minimal prime quotients of the coordinate ring over Q defined by the edge-square equations, using X_i if a diagonal vanishes identically; multiply the resulting polynomials. Every actual realization factors through at least one of these prime quotients. The product still has a monic dominating monomial. The proof in each field only used the rank-three Gram identity, place extension, and the prescribed chain.

## 4. Planar rhombi — Conjectures 5.7 and 5.9

For a planar unit rhombus the two squared diagonals satisfy x+y=4. Substitute Y=4−X into the polynomial from §3. If its dominating monomial is X^aY^b, the resulting univariate polynomial in X has degree a+b and leading coefficient (−1)^b; every other term has smaller degree. Multiplying by (−1)^b gives a monic integer polynomial satisfied by x. Thus both squared diagonals, and consequently both diagonal lengths, are algebraic integers. Degenerate diagonals 0 and 2 are already algebraic integers.

It follows that the set of domable planar rhombus diagonal lengths is countable (5.7). It also excludes the particular diagonal 1/2 (5.9), since 1/2 is rational but not an algebraic integer; equivalently the 2-adic place makes both x=1/4 and y=15/4 infinite. More strongly, any rational diagonal length of a planar domable unit rhombus must be integral, so the only nondegenerate rational possibility is 1. The proof makes no claim that every algebraic-integer value is attainable.

The source's sentence X⊆A following (2.1) appears to omit a denominator-parity condition: its gluing formula c_m=sqrt(4−a²)|sin(mα)| reaches the planar endpoint when α/π is rational with even reduced denominator, not for odd denominator. For example α=π/3 gives a=(1+sqrt(11/3))/2 and never reaches |sin(mα)|=1. The even-denominator construction is compatible with the integrality obstruction (4 sin²α is a cyclotomic unit or a 2-power cyclotomic factor). We flag the literal source assertion for review; the countability theorem does not depend on it.

## 5. Not in the Cayley–Menger radical — Conjecture 5.17

To show P from §3 is not a relation forced by dimension three and the unit edges, construct a complex unit polygon over C((t)) where every nonconsecutive squared distance has a pole of order exactly 2. (The zero-diagonal case P=X_i follows from the same construction.)

Choose distinct rational z_0,...,z_{n−1} and define null vectors
u(z)=(1−z², i(1+z²), 2z), so u(z)·u(z)=0 and u(z)·u(w)=−2(z−w)².
Let L be the rational kernel of the 3×n matrix with rows 1,z,z². We can choose c∈L with every c_i nonzero and with
Q_B(c)=(Σ_{i∈B} c_i u(z_i))²≠0
for every contiguous nonwrapping block B of indices of size between 2 and n−2. Here the square denotes the bilinear norm. To see the required nonvanishing polynomial conditions, any four-column submatrix has a one-dimensional kernel vector with all four coefficients nonzero (all three-column Vandermonde minors are nonzero). For c_i choose any support of four including i. For Q_B choose two indices in B and two in its complement; the supported kernel vector then gives Q_B=−4 c_i c_j(z_i−z_j)²≠0. The product of these finitely many nonzero polynomial conditions on the vector space L is nonzero and cannot vanish on all rational points. Thus such c exists.

Put U_i=c_i u(z_i). They are all nonzero, no two parallel, and Σ U_i=0. Solve near t=0 the equations
v_i(t)·v_i(t)=t² for all i, and Σ v_i(t)=0,
with v_i(0)=U_i. The Jacobian of the n+3 equations in the 3n coordinates at t=0 has full row rank: a row relation with coefficients λ_i for the norm equations and μ∈C³ for the three closure equations would imply 2λ_i U_i+μ=0 for each i. Nonparallel U_i force μ=0, then all λ_i=0. Fix the unused variables at their initial values after selecting an invertible (n+3)-column minor, and apply the complex analytic implicit-function theorem. This gives convergent power series, hence elements of C[[t]].

Set e_i=v_i(t)/t, and the polygon vertices p_0=0, p_j=Σ_{i<j}e_i. Consecutive squared distances equal 1 and closure holds. A nonconsecutive squared distance is t^(−2)(Q_B(c)+O(t)) for a block as above, so has pole order 2. All Cayley–Menger relations for points in dimension three with consecutive distances specialized to 1 vanish in C((t)) (rank of the bordered squared-distance matrix is at most 5). But X^A evaluates to a Laurent series with pole order 2Σ A_i and nonzero leading coefficient, strictly greater than the pole order of every other term of P. Thus P does not evaluate to zero. Any element of the radical of the Cayley–Menger ideal would evaluate to zero, since its power lies in the ideal and C((t)) is a field. This proves P∉rad(CM_n), as required for 5.17. No claim about irreducibility of the full polygon distance scheme is necessary.

## 6. Status and novelty

The proof is authored and complete at the stated chain-boundary scope. Independent reviewers must check the intended source boundary convention, the 4×4 height inequality and place-extension argument, and novelty. Anan'in–Korshunov, [arXiv:2208.05076](https://arxiv.org/abs/2208.05076), Geom. Dedicata 2024, prove an isotropic-image/measure-zero theorem for orientable domes, which already gives strong nonconstructive algebraic dependence consequences there; it does not supply the all-characteristic finite-diagonal obstruction, the nonorientable chain argument, or planar-rhombus integrality. Miranda's [arXiv:2408.02517](https://arxiv.org/abs/2408.02517) studies cobordism and explicitly distinguishes the nonorientable case. Scoped searches for the three exact conjectures did not reveal a prior full resolution. This is a candidate, not an independently verified novelty claim. Conjectures 5.1, 5.5, 5.12, 5.13 and the cobordism questions are not asserted solved here.
