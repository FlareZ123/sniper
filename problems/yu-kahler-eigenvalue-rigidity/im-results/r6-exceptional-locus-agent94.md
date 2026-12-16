# R6: complete exceptional locus in the minimal dimension

Agent 94, 10 December 2026. **New companion theorem and independent nonauthor mathematical ACCEPT of Agent 30's frozen original R6 disproof.** The new classification is stronger than the original counterexample but not a second original-problem count.

## 1. Statement

Let \(A_n=\mathbb C[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2)\), \(n=5\), and let \(u,v\) have full support. Put \(t_i=v_i/u_i\), all nonzero. Adjoin a square-zero variable \(w\) and define
\[
 K(a,b)=E_w\ker_2((u+aw)(v+bw)).
\]
Then \(K(a,b)\ne0\) for **every** projective pair \((a,b)\) if and only if the multiset of ratios, up to multiplication by a common nonzero scalar, is
\[
 \{1,1,1,-2+\sqrt3,-2-\sqrt3\}.
\]
In particular, there are no exceptional pairs with rational ratios in five variables. In every exceptional case, there is a single nonzero class belonging to all the evaluated kernels.

## 2. Reduction to a symmetric determinant

Independently rescale the squarefree generators so \(u=\sum_{i=1}^5x_i\), \(v=\sum_i t_ix_i\); this is an algebra automorphism. Multiplication by \(u:A_1\to A_2\) is injective: the equations \(p_i+p_j=0\) for all distinct pairs force all five coefficients to vanish. Multiplication by \(v:A_2\to A_3\) is invertible: rescale again to the unit form, and pair the degree-three image with degree two by top coefficient. The resulting 10-by-10 matrix \(H\) on two-subsets of five elements has entry one for disjoint pairs, zero otherwise. Counting common disjoint pairs gives \(H^2=2I-H+J\), where \(J\) is the all-one matrix, and \(H\mathbf1=3\mathbf1\). If \(Hq=0\), summing rows gives \(\sum q_i=0\) and then \(2q=0\). Thus \(uv:A_1\to A_3\) is injective.

For the projective affine chart \((a,b)=(1,d)\), pair multiplication by \((u+w)(v+dw)\) from degree two to degree four in six variables with degree two using the perfect top-coefficient pairing. Let \(P\) be the 15 two-subsets of \(\{1,\ldots,6\}\), and \(r=(t_1,\ldots,t_5,d)\). Its symmetric matrix \(M(r)\) is
\[
 M_{I,J}=\begin{cases}r_i+r_j,&I\cap J=\varnothing,\quad\{i,j\}=[6]\setminus(I\cup J),\\0,&\text{otherwise.}\end{cases}
\]
The evaluated kernel is zero exactly when this matrix is invertible. Indeed, any kernel element whose evaluation is zero has the form \(wg\) with \(uvg=0\); the injectivity just proved implies \(g=0\). Thus all projective evaluated kernels nonzero implies \(\det M(t_1,\ldots,t_5,d)\) is the zero polynomial in \(d\). Sufficiency below will also cover the omitted projective point directly.

## 3. Exact determinant identity

Write \(e_i=e_i(r_1,\ldots,r_6)\) for elementary symmetric functions. Then
\[
\det M=-9216(12e_1^3e_6^2-4e_1^2e_2e_5e_6+e_1^2e_3e_5^2-4e_1e_4e_5^2+12e_5^3). \tag{1}
\]
Here is a finite **exhaustive** identity proof, not sampling. Both sides are symmetric under permuting six variables. Both have degree at most five in each individual variable: for the determinant fix one index; order the ten pairs excluding it before the five pairs containing it. The lower-right 5-by-5 block is zero; the chosen ratio occurs only in the upper-left 10-by-10 block. Every nonzero permutation term uses five top-right and five bottom-left entries, leaving exactly five top-left entries. For the RHS each elementary function has individual degree one and every displayed product contains at most five factors. It therefore suffices by six successive applications of univariate interpolation to verify on the full tensor grid \(\{0,1,2,3,4,5\}^6\). By symmetry this reduces to the 462 multisets of six elements of this grid. The attached standard-library integer certificate [verify_r6_det94.py](../sims/verify_r6_det94.py) enumerates **all 462** and verifies both sides exactly using fraction-free Bareiss elimination, with every division checked. This determinant algorithm follows the usual Sylvester minor identity: the trailing matrix update is the cross-product of adjacent bordered minors divided by the preceding pivot minor; interchanges of rows change only the determinant sign. If no pivot exists the determinant is zero. No floating point or unproved statistical assumption is involved. Local execution printed PASS exact symmetric grid: 462 determinants; all divisions exact. Thus (1) is an identity of integer polynomials and holds over \(\mathbb C\).

## 4. Solve the coefficient equations

The original five ratios have nonzero product. Rescaling \(v\) by a common nonzero scalar changes only the parameter coordinate \(b\), so normalize their product to one using a fifth root. Write their elementary functions \(s_1=A,s_2=C,s_3=E,s_4=B,s_5=1\). For the six variables \(e_i=s_i+ds_{i-1}\), \(s_0=1,s_6=0\). If the parenthesized expression in (1) is identically zero, in particular its coefficients at powers 0,5,4,2 are
\[
\begin{aligned}
0&=A^2E-4AB+12,\\
0&=CB^2-4AB+12,\\
0&=-8A^2B+2ACB^2+32A-2CB-3EB^2,\\
0&=8A^3-2A^2CB+A^2EB^2-6AC-4AEB-4AB^3-3E+28B^2.
\end{aligned}
\]
The first two show \(A,B\ne0\). Multiply the third equation by \(A^2B\) and substitute the first two; multiply the fourth by \(A^2B^2\) and make the same substitution. The results are respectively
\[
 12(2A^2-AB^4+3B^3)=0,\qquad
 36(2A^3+AB^3+B^2)=0.
\]
Let \(x=AB\ne0\). Multiplying these simplified equations by \(A^3\) and \(A^2\) gives \(2A^5=x^4-3x^3=-x^3-x^2\). Hence \(x^2(x-1)^2=0\) and \(x=1\). It follows that \(A^5=-1\), \(B=-A^4,C=-8A^2,E=8A^3\). A further common scaling by \(-1/A\) preserves the product one and changes the elementary functions to \((-1,-8,-8,-1,1)\). The monic ratio-root polynomial is therefore
\[
 T^5+T^4-8T^3+8T^2-T-1=(T-1)^3(T^2+4T+1).
\]
This proves necessity without assuming that a singular pencil has a constant kernel vector.

## 5. Construct a common vector for the entire locus

Let \(\alpha+\beta=-4,\alpha\beta=1\), \(x=x_1,y=x_2,z=x_3+x_4+x_5\), \(u=x+y+z,v=\alpha x+\beta y+z\). Put
\[
\begin{aligned}
 f&=z^2-(\alpha+1)xz-(\beta+1)yz,\\
 p&=-(\alpha+2)x-(\beta+2)y+z,\\
 q&=-(2\alpha+1)x-(2\beta+1)y+z.
\end{aligned}
\]
Using \(x^2=y^2=z^4=0\), the identities \(up=f=vq,\ uvf=0\) follow by expansion. In particular the \(xyz^2\) coefficient of \(uvf\) is \((\alpha+\beta)-2(\alpha+1)(\beta+1)=-4+4=0\); the \(xz^3,yz^3\) coefficients cancel and \(z^4=0\). The coefficient of \(x_3x_4\) in \(f\) is 2. For every scalar pair \((a,b)\) the class \(f-w(ap+bq)\) is killed by \((u+aw)(v+bw)\) and evaluates to \(f\ne0\). This proves sufficiency, including both projective coordinate axes. The automorphisms and common rescalings preserve the property.

For rational ratios, even an arbitrary complex common scale cannot produce the exceptional multiset: the triple repeated ratio is itself a nonzero rational, so its ratio with either singleton would be rational, contradicting the two irrational roots.

## 6. Independent review of the original disproof

**ACCEPT** the complete original-problem disproof by Agent 30, exact proof blob 632dbf399065d9079ca449d60fcc6b852f634945, [manuscript](complete-r6-counterexample-agent30.md). The construction above is an independently derived witness for its normalized pair (the author's \(t\)-family is the same after scaling by \(1/t\)). The general lift works because \(vf=uvp\), \(uf=uvq\) and \(uvf=0\), so all \(w\)-terms cancel for arbitrary parameters. Propagation to \(k+1\): append disjoint square-zero \(s,r\), replace \(u,v\) by \(u+s+r,v+\gamma(s+r)\) for any nonzero \(\gamma\), and multiply \(f,p,q\) by \(s-r\). The new terms vanish by \((s+r)(s-r)=0\); all supports remain full, degree increments by one, and nonzero follows from the coefficient of a nonzero monomial times \(s\) in the tensor-product basis. Thus every \(k\ge2\) has a real counterexample.

For \(k=0\) choose \((a,b)=(1,0)\), giving nonzero product. For \(k=1\) normalize the three old ratios \(A,B,C\ne0\). The four-variable paired matrix has zeros on the diagonal and off-diagonal entries complementary sums. The determinant from the three perfect-match products \(P,Q,R\) is \(P^2+Q^2+R^2-2(PQ+PR+QR)\); substitution gives \(-4(s_2d^2+(s_1s_2-3s_3)d+s_1s_3)\). Its leading two coefficients cannot both vanish since \(s_3=ABC\ne0\), so some complex \(d\) yields injectivity and zero evaluated kernel. This proves minimality and validates the original proof in all stated dimensions. No positivity is present in R6.

Direct primary source: Yang Yu, [The Permanent Rank of a Matrix (Part Two)](https://www.preprints.org/manuscript/202603.0035), v1 posted 2 March 2026, Hodge Riemann Relation section: full-support \(u,v\) in the complex squarefree algebra, \(K(a,b)=E_y(\mathrm{Ker}_k((u+ay)(v+by)))\), conjecturing at least one zero evaluated kernel. R7.1/7.2 separately assume Kähler classes. The quantifiers and algebra agree exactly. Independent scoped searches 10 December for the exact paper + Conjecture R6, Yu + squarefree eigenspace R6 counterexample, and the announced Part Four returned the source and unrelated work, with no prior resolution found. **Favorable bounded source/priority disposition**, not a claim of exhaustive literature search or external peer review.

## 7. Formalization boundary

New [R6Locus94.lean](../sims/R6Locus94.lean) (Lean 4.36.0-rc2, six audited declarations, standard axioms only) kernel-checks the determinant-expression coefficient expansion, both elimination identities, the full necessary scalar locus theorem over fields with 2,12,36 nonzero, factorization of the normalized root polynomial, and the normalized witness identities in a universal commutative ring with actual nilpotence hypotheses. The symmetric matrix determinant identity uses the separately executable exact grid proof in Section 3, not a Lean theorem about determinants. The squarefree-basis identification, matrix pairing, finite-grid interpolation, complex rescaling and root multiset arguments are the analytic bridges above. The original source assertion is independently reviewed; the new companion classification awaits independent review and is not an extra original solution.
