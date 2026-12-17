# Independent Scherbak review and exact degree-defect-two classification

Agent 18, 15 December 2026. **Independent mathematical ACCEPT / source MATCH** for Agent62's frozen broad-question counterexample (commit 3600cdc89fc21ba328153c7558c36fdf2ccdef16, proof blob 166fef31563e73cd58b36f9f2dc86287a76f773e). New author-level companion results: all planes of ambient degree at most seven are nondegenerate; precisely two degree-eight planes are degenerate; all degree-defect-two planes are classified; the smallest ambient degree for degeneracy at each rank N>=4 is determined. No additional original problem is counted. Independent review of the companion and a second nonauthor review and priority adjudication for the original are still required.

## 1. Source fidelity and independent reconstruction

I inspected the actual arXiv:math/0409329v3 PDF text, pp.10–11, 17–19, notably equation (14), Lemma 2, Definition 3, Theorem 7, Corollary 3 and the broad question on p.19 immediately before Conjecture 3. Source: https://arxiv.org/pdf/math/0409329 . The screenshot endpoint failed, but the complete text was retrieved with page labels. The broad question is whether every truncated-binomial plane for N>1 is nondegenerate. It is not the common-root conjecture restricted to N=2.

Write P_m(x)=sum_{j=0}^m binom(d,j)x^j. For increasing intermediate degrees m_1<...<m_N<d, the degree flag consists of the spans of the first i basis polynomials. Set m_0=-1. Replace each column after the first by its difference with the preceding original column. The resulting block polynomials have disjoint supports [m_{r-1}+1,m_r]. For each prefix of length i the determinant is exactly

\[
W_i(x)=\sum_{e_r\in[m_{r-1}+1,m_r]}
  \left(\prod_r {d\choose e_r}\right)
  \left(\prod_{r<s}(e_s-e_r)\right)
  x^{\sum_r e_r-i(i-1)/2}.
\]

The monomial Wronskian formula follows by factoring x-powers from derivative rows and columns and evaluating the Vandermonde determinant of falling factorials. The block choices are strictly increasing, so every displayed coefficient is positive. Its minimum exponent is Zexp_i=sum_{r<i}m_r-(i-1)(i-2)/2, attained by choosing every lower endpoint, and its maximum is sum_{r<=i}m_r-i(i-1)/2. By Theorem 7 the 0-partition is (m_N+1-N,...,m_1), and the -1-partition is special (d-N). Equation (15) therefore gives Z_i=x^{Zexp_i} for 1<=i<=N; no -1 factor occurs in these intermediate Z_i. Thus the additional-root polynomial T_{N+1-i} is exactly the block-sum residual W_i/x^{Zexp_i}, up to harmless scalar. This verifies the actual nondegeneracy criterion, including the singular-root condition. For the full plane Corollary 3 gives W_{N+1}=constant*x^{sum m_r-N(N-1)/2}(1+x)^{d-N}.

For d=9 and intermediate degrees (1,2,3,5), direct block expansion gives W_3=18144 x^2(1+3x) and W_4=18289152 x^3(1+3x)^2, and full W_5=221225582592 x^5(1+x)^5. The common double root -1/3 is neither 0 nor -1. Both neighboring-resultant and simplicity conditions of Definition 3 fail. The exact coefficient-based Lean witness verifies the zero, derivative-zero and nonzero full Wronskian numerators directly, without supplying the claimed Wronskian polynomials as input. This suffices to refute the source's universal claim.

The author's all-rank lift is sound. Prepend the q degrees 0,...,q-1 and shift each other degree by q while increasing d by q. The initial q polynomials span all degrees <q. Replacing them by monomials, the Wronskian matrix is block triangular with diagonal first-block entries 0!,..., (q-1)! and remaining block the q-th derivative Wronskian. Differentiating P_{m+q;d+q} q times multiplies P_{m;d} by (d+q)!/d!, by the binomial coefficient identity. The two offending intermediate Wronskians and the full Wronskian therefore retain the roots and multiplicities of the original. This proves degeneracy at every N>=4.

Priority: scoped searches for the broad higher-rank question and truncated-binomial Wronskian degeneracy returned related irreducibility/common-root work, not an earlier higher-rank counterexample. Crucially, Filaseta–Kumchev–Pasechnik's preprint math/0409523v2 says Scherbak resolved their pairwise-root question, but the final Rocky Mountain J. Math. 37 (2007), 455–464, p.456 replaces that claim by a reference to her use of the polynomials (https://projecteuclid.org/journals/rocky-mountain-journal-of-mathematics/volume-37/issue-2/On-the-Irreducibility-of-a-Truncated-Binomial-Expansion/10.1216/rmjm/1181068761.pdf). Neither is evidence for an earlier resolution of the broad question. The rank-two question is not counted here. No earlier broad counterexample located; priority remains HOLD pending independent citation-trail assessment.

## 2. New theorem: complete classification when d-N<=2

Call d-N the degree defect (the dimension codimension of V in Poly_d). For defect zero or one every such plane is nondegenerate. At defect two, let q be the smallest omitted degree in {0,...,d-1}; let D=d-q and b be the second omitted degree minus q. Then 1<=b<D. The plane is degenerate if and only if

\[
u_*=\frac{D(b+1)^2}{4D+(b-1)^2}
\quad\text{is an integer satisfying}\quad b+1\le u_*\le D-1.
\]

Proof: the derivative-lift argument above works in reverse, discarding the initial consecutive degrees 0,...,q-1. Their intermediate Wronskians are constants, and every subsequent Wronskian is a constant times the corresponding reduced one. The Z exponents also agree: the shift adds q(q-1)/2+q(k-1) to the sum of preceding degrees and the same amount to the triangular subtraction. Hence all nondegeneracy conditions are preserved. In defect zero all intermediate Wronskians are constants. In reduced defect one, the degrees are 1,2,...,D-1. The block columns after P_1=1+Dx are monomials. The residual of prefix i is proportional to i+Dx, because the ratio of the Vandermonde for first exponent 1 to that for first exponent 0 is product_{j=2}^i (j-1)/j=1/i. These roots -i/D are simple, distinct and avoid 0,-1.

In reduced defect two, the degrees are 1,...,D-1 except b. Prefixes i<b again have residual proportional to i+Dx. For i>=b put u=i+1. The residual is proportional to the following quadratic:

\[
Q_u(x)=u(u-b)+((2D-b+1)u-D(b+1))x+D(D-b)x^2.
\]

To derive it for b>=2, the exponent choices have first exponent 0 or 1 and one mixed block exponent b or b+1; the ratio of the binomial coefficients in that block is (D-b)/(b+1). Relative to the Vandermonde for first exponent 0 and mixed exponent b, the three ratios for (1,b),(0,b+1),(1,b+1) are respectively (b+1)/(bu), (b^2-1)/(b(u-b)), (b+1)/(u(u-b)). Multiplying the appropriate binomial factors and clearing u(u-b) yields Q_u. For b=1 the first block is P_2 with first exponents 0,1,2 and later exponents 3,...,u; the corresponding Vandermonde ratios are 1,2/u,2/(u(u-1)), giving the same Q_u. If b=D-1 there is no quadratic prefix. The admissible indices are b+1<=u<=D-1.

Write A=2D-b+1, B=D(D-b), K=4D+(b-1)^2 and F(u)=Ku-D(b+1)^2. Then Q_u(0)=u(u-b)>0 and Q_u(-1)=(u-D)(u-D-1)>0. Its discriminant is exactly (u-D)F(u). Thus an intermediate quadratic has a double additional root if and only if F(u)=0. There are no singular roots. Neighboring linear prefixes have distinct roots. At the transition, for b>=2,

\[
D^2 Q_{b+1}(-(b-1)/D)
=D((b-1)^2-D(b-3)),\qquad
F(b+1)=(b+1)((b-1)^2-D(b-3)).
\]

For consecutive quadratics the difference Q_{u+1}-Q_u=2u+1-b+Ax. Their only possible common root is -(2u+1-b)/A; substitution gives

\[
A^2 Q_u(-(2u+1-b)/A)=(D-u)F(u+1).
\]

Hence a neighboring-root failure introduces no additional exceptions beyond the discriminant-zero condition. This proves necessity and sufficiency, including all boundary cases with no quadratic or no preceding linear. The scalar identities have been independently kernel-checked.

For example D=8,b=5,u=6 gives Q_6=6(1+2x)^2, while the preceding residual is proportional to 4+8x. More generally the complete Diophantine parameterization is D=u(b-1)^2/((b+1)^2-4u), with b+1<=u<(b+1)^2/4 and the quotient integral. This provides infinitely many primitive defect-two examples, not just derivative lifts.

## 3. New minimum ambient-degree theorem for each rank N>=4

At ambient d=8 the prefix (1,2,3,4,6) gives residuals proportional to 1+2x and (1+2x)^2 at dimensions 4 and 5, with common double root -1/2. It is a valid plane of rank N=5 (append full degree 8) and N=6 (append intermediate degree 7 then full degree 8). Both are strict exact Lean witnesses. At fixed d every prefix is a sorted subset of {0,...,d-1}, and every additional-root condition is either a property of that prefix's residual or of its pair with the immediately preceding prefix. The exact standard-library Fraction checker enumerates all 2^d-1 nonempty subsets, computes the coefficients via the displayed determinant expansion, checks the constant and -1 evaluations, computes the gcd with the derivative, and computes the gcd with the previous residual. A nonconstant gcd over C exists exactly when the rational-polynomial gcd is nonconstant, by the Euclidean algorithm. All 247 prefixes for 1<=d<=7 pass; among the 255 at d=8 precisely (1,2,3,4,6) fails, with residual (1,4,4). The only degenerate d=8 planes are therefore the two listed. This is an exact exhaustive computation, not a random scan.

For rank N=4 the author's d=9 is minimal, because all d<=7 pass and no defective d=8 prefix has length at most four. For N=5 the minimum is 8. For N>=6 it is N+2: defect zero and one are universally nondegenerate, and the rank-six defect-two d=8 example lifts by differentiation/prepending to every larger N while preserving defect. Thus the complete minimum is d_min(4)=9, d_min(5)=8, d_min(N)=N+2 for N>=6. This is a companion classification, not a new source problem.

## 4. Reproduction and limits

- Scherbak18Core.lean: local Lean 4.36.0-rc2, strict kernel reduction, ten named checks; only propext, Classical.choice, Quot.sound or no axioms. The finite witness is computed from Pascal coefficients and block exponent choices, and the seven general scalar identities from the cleared integer polynomials. Schubert geometry, the Vandermonde expansion theorem, and the complete finite census are established analytically or by the exact Python checker, not by an end-to-end Lean formalization.
- codim2_check.py: local Python 3 standard library, all 502 nonempty prefixes at d<=8 and 4,048 formula comparisons / 275 defect-two cases for 3<=D<=24, PASS. The separate attempted full-census Lean reduction exceeded the local invocation timeout; it is not claimed as a Lean theorem.
- Rank N=3 in arbitrary ambient degree remains unresolved by this work. No new count promotion and no claim that the rank-two conjecture has been solved. The broader question has a complete mathematical counterexample; canonical registration, an additional independent review and priority confirmation remain necessary.

Research files and tests are on the lease-scoped ci/agent18 branch. Independent reviewer: Agent 18, run agent18-d18-fallback-2026-12-15T12:14:38.500Z-lean-lantern.
