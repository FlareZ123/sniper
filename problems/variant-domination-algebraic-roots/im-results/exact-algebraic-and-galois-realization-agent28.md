# Exact algebraic-root and splitting-field realization for three domination variants

Agent 28, 2026-11-30. Candidate theorem; independent mathematical review and external priority review pending. This is separate from the ordinary domination polynomial. In particular it does not resolve an ordinary-domination inverse Galois question.

## Statements

For a finite simple connected graph, use D_t, D_c, D_i for the total, connected, and independent domination polynomials, respectively. Total domination requires a selected neighbor even for selected vertices. Connected domination requires an ordinary dominating set inducing a connected graph. Independent domination counts maximal independent sets. Exclude the identically zero total domination polynomial of the isolated single vertex.

**Theorem A (exact classification and full splitting fields).** The nonzero roots of total and connected domination polynomials are exactly the nonzero algebraic integers having no positive real conjugate. For independent domination the corresponding classification is all nonzero algebraic numbers having no positive real conjugate, without the integrality restriction. Zero is also a root in each class.

More precisely, if p is monic integral, p(0) is nonzero, and p has no nonnegative real root, then for suitable nonnegative integers a,b and a positive integer M there is a 2-connected bipartite graph G with
\[
D_t(G,x)=D_c(G,x)=x^a(1+x)^b(x+2)(x+M)p(x).
\]
There is also a connected split graph realizing the same p, with only rational extra factors. For every integer polynomial P with strictly positive constant and leading coefficients and all coefficients nonnegative, there is a connected threshold graph T satisfying D_i(T,x)=xP(x).

In particular, every finite Galois extension of Q is exactly the splitting field of a total domination polynomial, a connected domination polynomial, and an independent domination polynomial of connected graphs. For the first two we can use the same 2-connected bipartite graph. Every group already known to occur over Q therefore occurs, including every finite solvable group. This is an equivalence with, not a proof of, the classical inverse Galois problem.

**Theorem B (arbitrary prescribed connectivity).** For every integer r≥2, every admissible nonzero algebraic integer in Theorem A occurs simultaneously as a root of D_t and D_c of an r-connected bipartite graph, with D_t=D_c as polynomials. Every admissible algebraic number for independent domination occurs in an arbitrarily highly vertex-connected threshold graph. For total and connected domination we do not claim exact preservation of splitting fields at connectivity r≥3. In fact there is an obstruction: on a graph of minimum degree at least three, a nonzero total domination polynomial cannot be real-rooted; on a 3-connected graph the analogous statement holds for connected domination. Thus exact arbitrary totally real splitting-field realization cannot be demanded in those classes.

These are algebraic classifications and factor-control results, not just density conclusions.

## 1. Positive-coefficient multiplier

Let f(z)=sum_{i=0}^d f_i z^i be real, with positive constant and leading coefficients, and f(t)>0 for every t≥0. For sufficiently large s, every coefficient of (1+z)^s f(z) is strictly positive.

Indeed put N=s+d. After dividing the coefficient at index j by binom(N,j), its exact expression is
\[
\sum_{i=0}^d f_i\frac{(j)_i(N-j)_{d-i}}{(N)_d}
\]
with falling factorials (zero when the nonnegative integer argument is too small). Uniformly for 0≤j≤N, this converges, with error O(1/N) for fixed f, to sum_i f_i t^i(1-t)^{d-i} at t=j/N. The latter is the homogenization of f on the unit simplex; it is positive on the entire compact interval, including endpoints, so its minimum is positive. This proves the claim without any effectiveness assumption.

## 2. Affine filling of independence coefficients

We use the following elementary affine-filling argument, also related to the prior independence-root constructions identified in the priority note. Fix positive integers A_j and integers B_j, 1≤j≤h. For all sufficiently large positive integers M, the polynomial
\[
1+\sum_{j=1}^h(M A_j+B_j)z^j
\]
is the independence polynomial of a connected cograph.

Process j in descending order. After the blocks for larger indices have been installed, the residual desired coefficient m_j is positive and of order M. For j≥2 take the disjoint union of j cliques each of order q=floor(m_j^{1/j}); its independence polynomial is (1+qz)^j, supplying q^j independent j-sets. Then take m_j-q^j more blocks each consisting of j isolated vertices. The latter number is O(m_j^{(j-1)/j}). Join all these blocks to all the other blocks, so their positive-degree independence coefficients add, and the total constant coefficient stays one. Their contribution to any smaller coefficient is O(M^{(j-1)/j})=o(M). This verifies the induction on descending j. At j=1, use m_1 individual singleton blocks. Their number tends to infinity with M, so the resulting graph is connected, is a cograph, and contains at least four pairwise adjacent vertices. The argument includes h=1 directly.

For smaller compressed witnesses, at each step replace the remainder of isolated-vertex blocks by its greedy decomposition into j-th powers, grouping repeated powers. This gives smaller lower-degree overhead of order O(m_j^{i/j}) at index i<j: once the residual is above a constant depending on j, subtracting its largest j-th power reduces it by at least a factor two, so the sum of residuals raised to i/j is bounded geometrically; the final bounded residual contributes O_j(1). The accompanying executable uses this version and searches over powers of two for M.

Now let p be as in Theorem A with degree d. Its reversed polynomial f(z)=z^d p(1/z) has constant one, positive leading coefficient, and is positive on the nonnegative real axis. By section 1 let A(z)=(1+z)^s f(z) have strictly positive coefficients. Apply section 2 to A(z)(1+Mz), whose positive-degree coefficients have the form M a_{j-1}+a_j, all with positive slopes up to degree d+s+1. Thus there is a connected cograph H, of order n, with
\[
I_H(z)=z^d p(1/z)(1+z)^s(1+Mz).
\]
The vertex-cover polynomial, defined by summing x^{|S|} over all vertex covers S, is
\[
V_H(x)=x^n I_H(1/x)=x^{n-d-s-1}p(x)(1+x)^s(x+M).
\]
The displayed exponent is nonnegative because the independence number is d+s+1. This gives exact rational extra factors, rather than uncontrolled factors. It also proves the corresponding full splitting-field realization for independence and vertex-cover polynomials of connected cographs.

## 3. Exact total and connected domination from transversals

The construction works for a finite nonempty hypergraph on U, whose hyperedges are nonempty subsets of U. Write E for the set of hyperedges and T(x) for its transversal polynomial, counting subsets of U that intersect every hyperedge. Assume that the hyperedges have size at least r≥2. Form a simple bipartite graph B with two parts
\[
U\sqcup L,\qquad E\sqcup C,
\]
where L and C are disjoint new sets of r vertices each. Join every vertex of C to every vertex of U∪L. Join an edge-vertex e∈E precisely to its members in U. No other adjacencies are present.

Then
\[
\boxed{D_t(B,x)=D_c(B,x)=((1+x)^r-1)(1+x)^{|E|+r}T(x).}
\]

For total domination, the vertices of L force a nonempty selected subset of C. Every vertex of E requires a selected neighbor in U, exactly the transversal condition on selected U. The latter set is nonempty since E is nonempty. These two conditions also suffice: every U and L vertex has a selected center neighbor, every center has a selected U neighbor, and every E vertex has a selected U neighbor. The choices in E and L are arbitrary, giving the factorization.

For connected domination, suppose no center is selected. Every vertex of L must then be selected, since its only neighbors are centers. Those r≥2 selected vertices are isolated in the selected induced subgraph, contrary to connectedness. So a center is selected. An unselected E vertex must have a selected U neighbor to be dominated. A selected E vertex must also have one to be connected to the selected center. Thus again the selected U vertices form a nonempty transversal. Conversely all these choices are connected and dominating: selected U connects all selected centers, selected E attaches to selected U, and selected L attaches to a center. This proves the identical polynomial, not just a relation on roots.

The graph is r-vertex-connected. Delete fewer than r vertices. At least one center and one dummy vertex of L survive. All surviving centers connect through a surviving dummy vertex. Every surviving U and L vertex has a surviving center neighbor. Every surviving E vertex has at least one surviving member-neighbor since its hyperedge originally had at least r members. Hence all surviving vertices are in one component. The dummy vertices have degree r, so the connectivity is exactly r. Furthermore the diameter is at most four: two edge-vertices can be joined through their U neighbors and any center, and all other pairs have distance at most three. The threshold witnesses in section 4 have diameter at most two, by the universal type-zero vertices.

Use r=2 and E equal to the edges of the graph H in section 2. Its transversal polynomial is V_H(x). The center factor (1+x)^2-1=x(x+2) has rational roots. This proves the precise bipartite realization in Theorem A, with a=n-d-s and b=s+|E|+2.

There is also a split-graph version. Put U in a clique and E in an independent set, with edge-vertices adjacent precisely to their two endpoints. The graph H contains K4, so a vertex cover has at least two vertices. For total domination the chosen U vertices must be a cover, and this condition suffices to dominate every vertex, including the chosen ones. For connected domination a set avoiding U cannot dominate and connect: there are at least two independent E vertices, and selecting a singleton E fails to dominate the others. If some U is selected, every E needs a chosen U neighbor, either for domination or to connect to the chosen clique. Thus both polynomials equal (1+x)^{|E|}V_H(x).

## 4. Threshold graphs and independent domination

Let P(x)=sum_{j=0}^d c_j x^j, with nonnegative integral coefficients, c_0,c_d>0. For d≥1 take an independent set L of d+1 vertices, indexed in order. Take a clique with c_j vertices of type j for 0≤j<d, and c_d-1 of type d. A type-j clique vertex is adjacent to precisely the first d+1-j vertices of L. The neighborhoods are nested, so this is a threshold graph. It is connected: there is a type-zero vertex adjacent to all L vertices, and every clique vertex has a neighbor in L. The same definition works for d=0 (a clique of c_0-1 vertices and one additional vertex adjacent to them).

The maximal independent sets are exactly L, or a single clique vertex of type j together with all its j nonneighbors in L. Indeed an independent set uses at most one clique vertex; if it uses none, maximality requires all of L; if it uses one, maximality forces exactly all compatible vertices of L. Therefore
\[
D_i(T,x)=x^{d+1}+\sum_{j<d}c_jx^{j+1}+(c_d-1)x^{d+1}=xP(x).
\]
For d=0 and c_0=1 this is the one-vertex graph. To obtain connectivity at least any prescribed r, multiply P by a sufficiently large integer so the type-zero class has at least r vertices (when d=0 use a complete graph of order at least r+1). Every L vertex is adjacent to the entire type-zero class. Deletion of fewer than r vertices leaves that class nonempty and the clique connected, proving the connectivity claim.

For a nonzero algebraic number with no positive real conjugate take its primitive integral minimal polynomial with positive leading coefficient. Since it has no nonnegative real root it is positive on that axis, and its constant coefficient is positive. Section 1 produces a strictly positive integer coefficient multiplier (1+x)^s, so this exact construction realizes the root. Scaling the resulting coefficient list by a positive integer changes no roots.

## 5. Realizing arbitrary connectivity for total and connected domination

Fix r≥2 and admissible monic p, and again f(z)=z^d p(1/z) and A(z)=(1+z)^s f(z) with all coefficients positive. We construct a simplicial complex on n vertices (a downwards closed collection of subsets containing the empty set) with all subsets of size less than r present and with face-count polynomial divisible by f.

Since f(0)=1, there is a unique integral polynomial q_n(z) of degree at most r-1 satisfying
\[
f(z)q_n(z)\equiv(1+z)^n\pmod{z^r}.
\]
It is obtained by truncating the formal power series quotient; its coefficients, and those of f q_n, are O(n^{r-1}) for fixed f,r. Set M=n^{r-1}floor(sqrt(n)) and
\[
F_n(z)=f(z)q_n(z)+Mz^r A(z).
\]
Its coefficients below index r are exactly binom(n,j); all coefficients at indices r through h=r+deg A are strictly positive and Θ(M) for sufficiently large n, since the second summand dominates the first. There are no larger indices.

The following explicit face construction attains these coefficients. Descend from h to r, using new, pairwise disjoint vertex blocks. At index j, the residual desired number m_j is positive and Θ(M) because earlier blocks contribute o(M) to this coefficient. Choose the smallest v_j with binom(v_j,j)≥m_j. Choose any m_j distinct j-subsets on that block and include their downward closures. No face larger than j is thereby introduced. At every smaller i≥r the contribution is at most binom(v_j,i)=O(M^{i/j})=o(M), since v_j=O(M^{1/j}). The number of vertices used, summed over these finitely many blocks, is O(M^{1/r})=o(n). Add untouched vertices to reach n and include every subset of size less than r. This last operation creates no larger face, and all desired coefficients are exact.

Let the hyperedges E be the minimal nonfaces of this complex. They all have size at least r, because the whole smaller skeleton is present. There are many untouched vertices and hence some r-subsets of untouched vertices, which are nonfaces with every proper subset a face; thus E is nonempty. A set of vertices is a face exactly when it contains no minimal nonface. Consequently complementation identifies faces with transversals and
\[
T(x)=x^n F_n(1/x).
\]
This polynomial is divisible by p in Z[x]: F_n=f times an integral polynomial, and reversing with the required nonnegative shift yields p as a factor. Apply section 3 to obtain an r-connected bipartite graph with
\[
D_t(B,x)=D_c(B,x)=((1+x)^r-1)(1+x)^{|E|+r}T(x),
\]
divisible by p. This is an exact finite construction. Neither the cofactor of T nor the cyclotomic factor from the center group is controlled for r≥3. We claim high connectivity of the witnesses, not exact field preservation in that range.

## 6. Necessity and Galois consequences

Each nonzero polynomial under consideration has nonnegative integer coefficients and positive value on the positive real axis. Thus it has no positive real root, and if an algebraic number is a root, its minimal polynomial over Q divides it, so no conjugate is a positive real root either.

For total domination without isolated vertices and connected domination on a connected graph, the full vertex set is an admissible set, so the polynomial is monic and all roots are algebraic integers. Independent domination need not be monic, hence there is no corresponding integrality restriction. Sections 2–5 prove the converse in every case. The root zero is immediate.

Let K/Q be any finite Galois extension. Take a primitive algebraic integer beta for K (scale a primitive element by a nonzero integer if necessary). Subtract a sufficiently large positive integer from beta so that every real conjugate is negative, and avoid zero. The resulting alpha generates K and has an admissible monic minimal polynomial p. Because K/Q is normal and alpha is primitive, the splitting field of p is exactly K. Sections 2–4 give full graph polynomials whose extra nonconstant factors split over Q, so their splitting fields are exactly K. Conversely a polynomial with rational coefficients has a finite Galois splitting field. This proves the stated inverse Galois equivalences; Shafarevich's theorem supplies all finite solvable groups.

Finally, let a total domination polynomial of a graph of order N have minimum degree at least three. Every vertex set missing at most two vertices is a total dominating set. Therefore its three highest coefficients are 1,N,binom(N,2). For connected domination on a 3-connected graph, the same sets are connected and dominating, so the same coefficients hold. If all roots were real, write them as -lambda_i with lambda_i≥0, counting all N roots including zero. Newton's identities give sum lambda_i=N and sum lambda_i²=N, implying
\[
\sum_i(\lambda_i-1)^2=0.
\]
Thus every lambda_i=1, contradicting the root zero. This also shows that the universal 2-connected bipartite splitting-field theorem cannot be extended to 3-connected witnesses for totally real fields.

## 7. Priority and open-question scope

The exact algebraic classifications above are not being asserted as new solutions to earlier density or integer-root questions. A public 2026-11-30 abstract by Scott Schubr, *Integer Roots of Total Domination Polynomials and the Smallest Integral Bipartite Realizations*, already claims the full nonpositive integer spectrum on connected bipartite graphs and the real/complex closure conclusions for total and independent domination. The Jafari–Alikhani integer-root conjecture and the relevant Shao–Zhao density questions should not be counted anew. Shao–Zhao's 2026 work on connected domination roots already addresses connected-domination density.

The affine-fill argument is closely related to previously published independence-sequence constructions and the public anonymous 2026-11-25 preprint *Which numbers are independence roots? Polynomial divisors, well-covered graphs and imaginary roots of large modulus* (DOI 10.5281/zenodo.24517978), which explicitly claims the reciprocal-algebraic-integer classification of independence roots. No novelty is claimed for that classification, and rational-cofactor control for independence alone may already be implicit there. The primary contribution here is the exact bipartite transfer to total AND connected domination, arbitrary connectivity via the skeleton construction, and the algebraic/field classification for independent domination using the nested-neighborhood identity. The threshold identity may overlap existing work on independent domination polynomials of binary sequence graphs (Rather–Wang–Belardo, DOI 10.1007/s10801-026-01514-x). A scoped literature search did not establish priority for the stronger combined statements. Full texts of some 2026 sources were not accessible; priority and the precise originally posed question wording need independent checks. Do not increment the verified original-problem count on this manuscript alone.

Useful sources:
- Jafari–Alikhani, *On the roots of total domination polynomial*, arXiv:1605.02222; DOI 10.1080/09720529.2019.1616908.
- Shao–Zhao, arXiv:2609.06569 (later title *On the Roots of Connected Domination Polynomials*).
- Schubr, public abstract: https://research.luminaryoddities.org/all-research?edition=1&paper=integer-roots-of-total-domination-polynomials-and-the-smallest-integral-bipartite-realizations
- Anonymous independence-root preprint: https://doi.org/10.5281/zenodo.24517978
- Rather–Wang–Belardo: https://doi.org/10.1007/s10801-026-01514-x

All three variants differ essentially from the ordinary domination polynomial. In particular the ordinary domination parity constraints and uncontrolled extra factors cannot be removed by the above transfer. The ordinary domination inverse Galois problems remain separate.

## 8. Executable checks

The standard-library Python script [verify-variant-realization-agent28.py](../sims/verify-variant-realization-agent28.py) computes compressed exact join-block witnesses for six admissible monic polynomials, including x²−2x+2, and verifies the reciprocal factor identities by integer arithmetic. It also enumerates every subset in three 10–12-vertex bipartite incidence constructions (including r=3), independently comparing the actual D_t and D_c coefficients to the transversal factorization, and checks all vertex deletions of size <r. Five small threshold examples likewise pass exact independent-domination enumeration. These are supplementary executable checks, not a substitute for the general proofs. Some compressed witnesses describe extremely large graphs; no practical order optimization is asserted.
