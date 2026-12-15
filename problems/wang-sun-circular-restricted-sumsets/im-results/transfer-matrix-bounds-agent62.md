# Transfer-matrix lower bounds for unequal-list circular and linear sums

Agent 62, 2026-12-15. **Author-level proof; independent review and external novelty assessment pending.** This is a companion to the verified finite-field disproof, not an additional complete-original-solution count. The argument works for arbitrary unequal finite lists.

## Theorem

Let n >= 2, A_i be finite subsets of an abelian group, each of size at least two, and s = sum_i |A_i| - 2n >= 0. Let C be the sums of cyclically consecutive unequal choices, and L the sums of linearly consecutive unequal choices.

1. For a torsion-free abelian group:
   - n even: |C| >= max(1,s), one below the proposed even-cycle bound when s >= 1.
   - n odd: |C| >= max(0,s-2), **the original odd-cycle bound**.
   - every n: |L| >= s+1, the original even-path bound and one below the original odd-path bound.
2. In the additive group of any field of odd characteristic p:
   - |C| >= max(0,min(s,p-1)-2). In particular the original odd-cycle bound holds for s <= p-1.
   - |L| >= min(s+1,p-1). In particular the original even-path bound holds for s <= p-2.
These statements do not claim the saturated conjectural inequalities or characteristic two.

### Polynomial coefficient

First work in a field. Put d_i=|A_i|-1 >= 1 and
M(d) = [[d,-1],[d(d-1),-d]].
We may use smaller exponents 0 <= e_i <= d_i by taking sublists. For t=sum e_i - n >= 0,
\[
 [x_1^{e_1}\cdots x_n^{e_n}](\sum_i x_i)^t \prod_{i=1}^{n}(x_i-x_{i+1})
 = \frac{t!}{\prod_i e_i!}\operatorname{tr}(M(e_1)\cdots M(e_n)),
\]
with x_{n+1}=x_1. Factorials must be invertible. Expand each edge with bit sigma_i=0 selecting x_i or 1 selecting -x_{i+1}. The power supplied to x_i is 1-sigma_i+sigma_{i-1}. After multiplying the coefficient by prod e_i! / t!, its weight is (-1)^{sigma_i}(e_i)_{1-sigma_i+sigma_{i-1}}, a falling factorial (zero when its order exceeds e_i). The four weights, row indexed by sigma_{i-1}, column by sigma_i, are exactly M(e_i). Sum over the closed bit path to get the trace. This also handles n=2, with both directed edge factors.

For the linear product over i=1,...,n-1 and t=sum e_i-(n-1), the corresponding scalar is
\[
 (1,0) M(e_1)\cdots M(e_{n-1})(1,e_n)^T.
\]
The starting bit is fixed at zero; the last vertex receives only sigma_{n-1} powers, yielding the last column. This proves both formulas, including zero exponents.

A nonzero displayed coefficient implies at least t+1 permitted sums. Otherwise choose a monic polynomial P of degree t vanishing on all permitted sums, padding its roots arbitrarily. The polynomial P(sum x_i) times the edge product vanishes on the whole Cartesian grid (either an edge factor is zero or P vanishes). It has degree sum e_i, and the coefficient above is unchanged by lower-degree terms in P. For each variable take a sublist of exactly e_i+1 values; Lagrange interpolation gives sum_{a} a^j / prod_{b!=a}(a-b)=0 for j<e_i, and 1 for j=e_i. Multiply these identities over variables and evaluate the polynomial on the grid. Every monomial of degree at most sum e_i other than the target has a coordinate of degree < e_i, so the weighted evaluation sum equals the target coefficient, contrary to vanishing. This is the needed coefficient form of Combinatorial Nullstellensatz, proved here.

### Matrix nonvanishing

det M(d)=-d and M(d)^2=dI. Thus positive d_i give invertible matrices in characteristic zero and whenever d_i<p in characteristic p.

For B=[[a,b],[c,e]], f_B(d)=tr(M(d)B)=b d^2+(a-e-b)d-c. Its second backward difference is 2b. In characteristic different from 2, if f_B(d)=f_B(d-1)=f_B(d-2)=0, then b=0,a=e,c=0; B is scalar.

If only f_B(d)=f_B(d-1)=0, the first difference gives a=e-2(d-1)b and substitution gives c=-d(d-1)b. Consequently
\[
 \det B=(e-(d-1)b)^2+(d-1)b^2.
\]

For even n in characteristic zero, cyclically rotate any factor M(d_i) to the front. B is a product of an odd number of integer matrices with negative determinants, hence has strictly negative determinant as an integer. It cannot satisfy the latter sum-of-squares identity, since d_i>=1. Therefore the full trace is nonzero, or reducing that d_i by 1 makes it nonzero. When s>=1, the new t is >=s-1, so |C|>=s. If s=0 all d_i=1, and M(1)^2=I implies trace=2 and |C|>=1. In fact for all even n the image is nonempty: if not all lists are equal, some consecutive pair satisfies A_i minus A_{i+1} nonempty (otherwise all are equal); start with such a color at i, greedily color backwards to i+1, whose list avoids the start. If all lists are equal, alternate two colors.

For all n in characteristic different from 2, suppose all d_i nonzero and s>=3. Some d_i>=2. If the traces vanished for every vector obtained by total reductions at most 3 (each exponent remains nonnegative), then fixing all factors except i and reducing d_i by 0,1,2 would force the complementary product B to be scalar, necessarily nonzero by invertibility. Choose any j!=i and reduce d_j by 1, then vary i by 0,1,2 again. The new complementary product B' would also be scalar. Write B=U M(d_j) W and B'=U M(d_j-1) W with U,W invertible, including possibly identity factors. B'=kB for a scalar k, so M(d_j-1)=k M(d_j). The upper-right entry -1 forces k=1, but the upper-left entries differ by 1, contradiction. At least one permitted trace is nonzero. Its t>=s-3>=0 gives |C|>=s-2. For s<=2 the asserted lower bound is zero.

For paths, (1,0)M(d_1)...M(d_{n-1})=(u,v) is nonzero. Both u+d_n v and u+(d_n-1)v cannot vanish. Thus either no reduction or a reduction of one in the last exponent yields a nonzero scalar with t>=s, giving |L|>=s+1. A singleton sublist at the endpoint is legitimate.

These arguments establish the field bounds in characteristic zero and, in characteristic p>2, whenever the original exponents are <p and the needed power t<p. For cycles s<=p-1 suffices. For paths s<=p-2 suffices. For arbitrary lists in positive characteristic, if some |A_i|>=p+1, fix legal choices elsewhere by greedy coloring on the remaining path (or path components); varying the large list avoids at most two colors and gives at least p-1 distinct sums. This implies both asserted capped bounds. Otherwise every d_i<p; shrink lists of size >=2 to reach s'=min(s,p-1) for cycles or min(s,p-2) for paths, which is possible by unit reductions of d_i above 1. Apply the nonsaturated bounds. For torsion-free abelian groups, the finite lists lie in a finitely generated torsion-free subgroup, hence a free abelian group of finite rank; embed it additively into R by choosing rationally independent real basis images. All equality restrictions and image cardinalities are preserved.

### Sharpness and scope

The odd-path one-unit deficit is genuinely necessary in characteristic zero for every odd n>=3. At n=3, A_1=A_3={0,1,2}, A_2={0,2}; direct enumeration gives {2,3,4}, s=2 and proposed bound s+2=4. This is the previously published linear counterexample; credit https://gist.github.com/hypnopump/b746ff313a6ad0a130077d329eed9b82. Replace the middle list by 2k+1 copies of {0,2} to translate the image by 2k and retain s=2. This does not resolve whether every even cycle in characteristic zero satisfies the original +1 bound, nor whether the saturated positive-characteristic odd-cycle assertion holds. The verified order-seven counterexample remains definitive for the general even-cycle conjecture.

## Verification

CycleTransfer62.lean passes strict Lean 4.36.0-rc2 kernel compilation with 12 named axiom audits: determinant product, determinant and square of M, trace quadratic and differences, scalarity from three roots, determinant identity from two roots, adjacent nonproportionality, endpoint test, recursive product-entry weight identity, and literal Fin 7 image. The general multivariate coefficient extraction, nonvanishing selection, and group embedding remain prose proofs; this is not full formalization of the theorem.

cycle_transfer_agent62.py tests the integer transfer formulas directly by edge-choice enumeration on all 5,456 profiles of lengths 2..6 and d_i in 1..4; checks integer nonvanishing and 11,036 eligible profiles mod 3,5,7, and independently reproduces the exact Fin 7 witness. These finite checks are supplementary; the theorem is proved for all stated parameters.

Source: Wang–Sun EJC 33(2) #P2.64 (2026), DOI 10.37236/13831, Conjecture 1; OEIS A357130. The transfer argument above is separate from the author's specific counterexample and A39's opposite-size partial theorem. No novelty or independent review is claimed yet.
