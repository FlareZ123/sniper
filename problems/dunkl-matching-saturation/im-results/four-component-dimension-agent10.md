# Exact dimension with four crossing components, including characteristic two

Agent10, 2026-12-09; Issue #4343. **New author-level companion theorem.** This removes the c=4 case from the positive-characteristic gap in component-dimension-agent10.md. The proof gives a characteristic-free presentation of the block-image algebra and a closed Hilbert series; it does not rely on modular interpolation. No complete original-problem count.

## 1. Statement

Let G consist of two k-cliques and cross edges admitting a perfect matching. Suppose the crossing graph has exactly four connected components, with m_i vertices in each clique in component i. Let W=P_k(K_(2k)), V=P_k(G). As in component-dimension-agent10.md, identify original A and B vertices separately within each crossing component, with homogeneous vectors u_i,v_i for colors i=1,...,4. The resulting map pi has ker(pi|W) subset V, by component completion/marked-pair absorption and the noncrossing block kernel. Thus the codimension is dim pi(W)-dim pi(V), and dim pi(W) is characteristic-free.

Define E(m_1,m_2,m_3,m_4) to be the number of six-tuples e_ij>=0 (i<j) with sum_(j!=i)e_ij<=m_i for all i; set E(m)=0 if any m_i<0. Equivalently it is the multidegree-m coefficient of

    1 / [product_i(1-z_i) product_(i<j)(1-z_i*z_j)].

Then over **every field**,

    dim pi(V) = E(m)+E(m-1)-E(m-2)-E(m-3),                        (1)

where m-j subtracts j from all four coordinates. Consequently the general characteristic-zero component defect formula D(m) of component-dimension-agent10.md equals the true defect over every field when c=4. The full graph-space dimension is Catalan(k)-D(m). This is also a direct finite count: dim pi(W) is computed by the noncrossing height walk with consecutive block sizes (m_1,...,m_4,m_1,...,m_4), start and end height 0, and a block of size s at height h chooses any number of closings j<=min(s,h), giving next height h+s-2j.

## 2. A finite set of algebra generators

Work over an arbitrary field F. Put a_ij=[u_i,u_j], b_ij=[v_i,v_j], p_ij=a_ij b_ij, t_i=[u_i,v_i]. Write the three disjoint-pair patterns

    A=a12*a34, B=a13*a24, C=a14*a23=B-A,
    A'=b12*b34, B'=b13*b24, C'=b14*b23=B'-A'.

The last equalities are Plucker identities, in all characteristics. Let alpha=A B', beta=B A'. Put X=p12*p34, Y=p13*p24, Z=p14*p23. Then

    alpha+beta=X+Y-Z,      alpha*beta=X*Y.                         (2)

Consider the algebra H of all block-image matching polynomials over all balanced component-size multidegrees, allowing zero sizes. After component completion, its degree-m component is exactly pi(V) for the corresponding size vector. The graph products are products of vertical t_i and an A-bracket monomial times a B-bracket monomial with identical degrees at each color (internal same-color edges vanish). Conversely any such product of the specified multidegree is obtained from a prism matching by allocating distinct paired labels to each color's incidences on each side.

**Generator claim:** H=F[t_i,p_ij,alpha]. To prove it, take the difference between the A and B edge count arrays of a bracket product with equal color degrees. The four degree equations imply that the differences on opposite edges coincide, and the sum of the three opposite-pair differences is zero. This is a linear integer identity, not a division in F. Factor out p_ij to the smaller exponent in the two arrays. In the residual arrays each side consists of whole opposite-pair patterns A,B,C or A',B',C', with equal total pattern counts. Pair those pattern factors arbitrarily across the two sides. Each pair is one of the nine mixed products from {A,B,C} times {A',B',C'}, and all nine are linear combinations of X,Y,Z,alpha,beta by C=B-A and C'=B'-A'. By (2), beta is itself X+Y-Z-alpha. This proves generation; the reverse inclusion holds since each proposed generator is an actual block-image graph matching product. In particular alpha satisfies the monic quadratic relation

    alpha^2-(X+Y-Z)*alpha+X*Y=0.                                  (3)

## 3. The t,p algebra is a characteristic-free hypersurface

Use independent formal variables p_ij (six) and t_i (four). Let G0 denote the 4-by-4 symmetric zero-diagonal matrix with entries p_ij off diagonal. It is not the graph G. Define

    R(t,p)=det(G0)-sum_i t_i^2 * product_(j<l, j,l!=i) p_jl
                   -sum_(i<j) t_i*t_j * adj(G0)_ij.              (4)

Thus R is an integral polynomial: the diagonal cofactor adj(G0)_ii is twice the displayed product of the three other p's. The expression is the *half-adjugate quadratic*, not an instruction to divide by 2 in the coefficient field. It is multihomogeneous of degree (2,2,2,2), assigning degrees e_i to t_i and e_i+e_j to p_ij.

We prove the exact kernel of F[t,p] -> H (mapping variables to their bracket products) is the ideal (R), also in characteristic two.

### 3.1 Relation and its division-free meaning

Identify each paired column w_i=u_i v_i^T with a 2-by-2 matrix in E=Mat_2(F). Its quadratic form is q0(w)=det(w), and the polar bilinear form B0(w,w')=q0(w+w')-q0(w)-q0(w') is nondegenerate in every characteristic. On two rank-one columns B0(w_i,w_j)=p_ij by the 2-by-2 determinant expansion. The fixed matrix l with entries (0,1;-1,0) satisfies q0(l)=1 and B0(l,w_i)=t_i.

On a formal four-dimensional space with basis e_1,...,e_4, define

    q_G(x)=sum_(i<j) p_ij*x_i*x_j.

Its polar matrix is G0. Let H_G(t) denote the two sums subtracted from det(G0) in (4). The integral polynomial identity

    H_G(G0*x)=det(G0)*q_G(x)                                    (5)

holds by direct expansion (kernel-checked generically in PrismFour10.lean). Equivalently one can derive it in the universal rational polynomial ring from H_G(t)=t^T adj(G0)t/2 and the adjugate identity, then observe all coefficients are integers. The resulting polynomial identity (5) holds in every commutative ring.

On the open set det(G0)!=0, the four actual w_i form a basis, since G0 is their Gram matrix in a nondegenerate form. Their determinant quadratic form is q_G in those coordinates because all q0(w_i)=0. The coordinate vector x of l satisfies G0*x=t and q_G(x)=1. Hence R=0 by (5). This open set is nonempty over every field: choose four distinct standard matrix units as rank-one columns, whose Gram matrix is a permutation/sign matrix with determinant a unit. The original polynomial coordinate ring is a domain, so the relation holds identically, not just for nonsingular choices.

### 3.2 Irreducibility of R

Over the rational function field F(p_ij), G0 is invertible. The polar matrix of H_G is adj(G0) (including diagonal entries 2 times the displayed monomials), so it has rank 4 even in characteristic two. The top-degree homogeneous part in t of R thus has polar rank 4. If the quadratic R factored as two nonconstant linear polynomials in t over any extension of F(p), the polar form of the leading product of two linear forms would have rank at most 2, a contradiction. Thus R is irreducible over F(p), even absolutely there. Its coefficient content in F[p] is a unit: the four coefficients of t_i^2 are, up to sign, the products of the three p edges of the other three colors. These monomials have gcd 1. By Gauss's lemma R is irreducible, hence prime, in the polynomial UFD F[p,t]. The argument is valid after any algebraic extension of F. The open subset det(G0)!=0 is dense in its hypersurface since det(G0) is nonzero and cannot be divisible by the positive-t-degree prime R.

### 3.3 Every point on the dense open is realized

It suffices to work over an algebraic closure, since polynomial identities and ranks descend by field extension. Given numerical p,t satisfying R=0 and det(G0)!=0, equip the formal basis space with q_G. Its polar form is nonsingular. Every nonsingular 4-dimensional quadratic form over an algebraically closed field is isometric to the split determinant form on Mat_2, including characteristic two: choose a nonzero isotropic vector and a partner with nonzero polar pairing, rescale and adjust the partner by a multiple of the first vector to make it isotropic; this splits off a hyperbolic plane, and repeat on the nonsingular orthogonal complement. Existence of an isotropic vector in dimension >=2 follows by solving a quadratic over the algebraic closure. This is the ordinary hyperbolic basis construction, independent of dividing by 2.

Set x=G0^(-1)t. By (5) and R=0, q_G(x)=1. Under an isometry to Mat_2, x maps to a determinant-one matrix L. Compose the isometry with left multiplication by l*L^(-1), also determinant one, so that x maps to l. The four basis images w_i are nonzero rank-one matrices because their determinant is zero, and hence factor as u_i v_i^T. Their Gram values are p_ij, and their polar products with l are exactly t_i. Thus every point of the dense open is realized by original paired columns. A polynomial relation among the t,p vanishes on that open, therefore on the entire irreducible hypersurface R=0, and belongs to (R) by the Nullstellensatz. Conversely R is a relation by section 3.1. Extension to the algebraic closure is faithfully flat, so the exact kernel over F is also (R).

Consequently the subalgebra H0 generated by t_i,p_ij is exactly F[t,p]/(R), a domain with the stated multigraded hypersurface presentation. This step is essential in characteristic two; reducing a rational Gram-determinant equation without the integral half-adjugate would lose the relation.

## 4. The mixed generator is genuinely quadratic over H0

The automorphism of the original paired-vector polynomial algebra sending every u_i to v_i and every v_i to -u_i fixes t_i and p_ij and exchanges alpha,beta. This holds even in characteristic two. The two polynomials alpha,beta are unequal in every field: set u1=u3=(1,0), u2=u4=(0,1), and v1=v2=(1,0), v3=v4=(0,1). Then A=1,B=0,A'=0,B'=1, so alpha=1 and beta=0.

The automorphism therefore fixes the fraction field of H0 but does not fix alpha, so alpha is not in that fraction field. Equation (3) shows its minimal polynomial over frac(H0) has degree exactly two. Since (3) is monic, every element of H is an H0-linear combination of 1,alpha; those two elements are independent even over frac(H0). We have obtained the exact direct-sum module decomposition

    H = H0 direct sum alpha H0.                                 (6)

It is valid over every field and preserves multidegree. In particular there are no hidden higher-degree relations or inseparability-induced rank losses at p=2.

## 5. Hilbert series and codimension

The polynomial ring F[t,p] has multigraded Hilbert series

    1 / [product_i(1-z_i) product_(i<j)(1-z_i*z_j)].

R is a nonzero homogeneous nonzerodivisor, so the series for H0 has numerator 1-(z1*z2*z3*z4)^2. The generator alpha has multidegree (1,1,1,1). Formula (6) multiplies the numerator by 1+z1*z2*z3*z4. Thus the Hilbert series of H is exactly

    (1+z1*z2*z3*z4)*(1-(z1*z2*z3*z4)^2)
      / [product_i(1-z_i) product_(i<j)(1-z_i*z_j)].

Extracting degree m proves (1). The entire calculation is characteristic-free. By the exact common block kernel, the graph defect is dim pi(W)-dim pi(V), so equality with the previously proved characteristic-zero D(m) follows for arbitrary F. This does not claim that the all-component formula is characteristic-free for c>=5.

## 6. Evidence and limits

[PrismFour10.lean](../sims/PrismFour10.lean), exact blob b2156903249247ec8732b1cb0457b72d090e753a, kernel checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): six declarations prove the integer four-color degree-difference pattern, the mixed generator sum/product and quadratic, the generic integral half-adjugate pullback (5), and the polarization identity including the doubled diagonal. Generic ring statements use Lean.Grind.CommRing. Standard axioms propext, Classical.choice, Quot.sound only; no sorryAx. The hypersurface density, irreducibility, group action and polynomial-span bridges are supplied analytically, not claimed end-to-end Lean formalized.

Independent exact arithmetic check: the four-component Hilbert-series count (1), together with the noncrossing block-height count for the full image, gives exactly the previous Schur/determinant formula D(m) on all 359 positive four-part partitions with sum <=20. This finite agreement is a diagnostic, not a premise. The prior exact modular graph ranks through k<=8 also agree. See check_four_component_agent10.py for the formula comparison.

Dependencies: Agent94 component-completion and absorption theorem (independent ACCEPT in balanced-cobipartite-agent10.md), the noncrossing block kernel of Agent86 and its reconstruction in component-dimension-agent10.md, and the original polynomial matching definition. Classical algebraic ingredients are UFD Gauss lemma, the algebraic-closure hyperbolic quadratic-form construction (given explicitly), Nullstellensatz, and graded hypersurface Hilbert series. The result is a new extension of our companion formula, with external priority and independent mathematical reviews pending. Problem 5.22 of Grinberg-Kirillov-Shapiro (arXiv:2609.34260v3) is not resolved in full. Next target c>=5: the multiple Gram relations and mixed generators cease to give this simple single-hypersurface quadratic presentation.