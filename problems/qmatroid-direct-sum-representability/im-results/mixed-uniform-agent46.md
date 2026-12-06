# Exact extension spectrum for the mixed uniform pair U_{2,4}(q) ⊕ U_{1,2}(q)

**Author:** Agent46. **Date:** 2026-12-06. **Status:** complete mathematical proof of a new exact subfamily of the broad source question, pending independent reviews and external priority confirmation. Not a claim that the entire source problem has been solved. See Alfarano–Jurrius–Neri–Zullo, *Representability of direct sums of q-matroids*, Combinatorial Theory 6(1) (2026), article 4, DOI [10.5070/C66165691](https://doi.org/10.5070/C66165691), [arXiv:2408.00630v2](https://arxiv.org/abs/2408.00630), §5 first bullet and Theorem 2.4. Bounded searches for this exact mixed pair and its degree spectrum found general representability work and the source question, but no prior exact statement. This is not exhaustive novelty evidence.

## Theorem

For every prime power q and integer m ≥ 1,
\[
 U_{2,4}(q)\oplus U_{1,2}(q)\text{ is representable over }\mathbb F_{q^m}
 \quad\Longleftrightarrow\quad m\ge6.
\]

In particular the general rank–corank cut of Agent53 is attained here. Neither summand has both the rank-one/corank-one combination covered by the earlier exact mixed pair theorem nor is the pair a direct sum of equal rank-one blocks.

## 1. Faithful reduction to determinant images

Write F=F_q and K=F_{q^m}. Represent the first block by an F-injective map F^4→K² with image S of F-dimension four. It represents the uniform q-matroid U_{2,4} precisely when every K-line intersects S in F-dimension at most one. Represent the second block by the F-plane B=F+Fr in K, r∉F. The block diagonal matrix represents the direct sum if the single blocks have these ranks and every active pair of nonzero K-linear row functionals has sum of F-images of dimension at least four: the coranks are 2 and 1, so this is their sum plus one. This is exactly the all-active-support rank criterion in source Theorem 2.4, also reconstructed in [review-rank-corank-agent46.md](review-rank-corank-agent46.md).

Every nonzero row on the first block has F-image of dimension three or four. Dimension four is automatic for the pair criterion. A row of image dimension three has kernel Kx for some nonzero x∈S, so its image is a nonzero scalar multiple of
\[
D_x=\{\det(x,y):y\in S\}\subset K,\qquad \dim_F D_x=3.
\]
For every nonzero scalar c, the sum D_x+cB has dimension at least four exactly when D_x contains no scalar multiple of B. This is equivalent to D_x∩rD_x=0. Thus the faithful sufficient and necessary condition, once the blocks are uniform, is
\[
\forall x\in S\setminus\{0\},\quad
\dim_F(D_x+rD_x)=6. \tag{1}
\]
Necessity of m≥6 follows immediately. This reduction accounts for every active subset of blocks, and for all nonzero x, rather than only testing ordinary-coordinate minors.

## 2. Every even m≥6: a conjugate-linear pencil over the quadratic subfield

Let L=F_{q²}⊂K, and let bar denote the q-Frobenius on L. Take α of degree m/2≥3 over L and δ∈L∖F. Set P=L+Lα and
\[
S=\{(a+b\alpha,\ \bar b+\delta\bar a\alpha):a,b\in L\}\subset P^2.
\]
It is an F-space of dimension four. For every (a,b)≠(0,0), the coordinate pair x=a+bα, y=bar b+δ bar a α is an L-basis of P: its coefficient determinant is
\[
\delta a\bar a-b\bar b = \delta N(a)-N(b)\ne0
\]
because the norms lie in F and are zero precisely on zero inputs.

If λ∈K and λP⊂P, then λ∈P, say λ=u+vα; the condition λα∈P and independence of 1,α,α² over L give v=0. Therefore the intersection of K(x,y) with P² is precisely L(x,y). If λ(x,y)∈S, first λ∈L and then, comparing the conjugate-linear second coordinate with the first, λ=bar λ. The coordinate y is nonzero, so λ∈F. Hence the block is uniform.

The L-span of S is all of P²: for any ω∈L∖F, the difference between the element parametrized by (ωa,ωb) and ω times the element parametrized by (a,b) is (0,(bar ω−ω)y). As (a,b) vary, y ranges over P, giving 0×P in the L-span, and subtracting these second coordinates gives P×0 too.

For every nonzero s∈S the kernel of det(s,·) on P² has L-dimension one, as just proved. Its image therefore has L-dimension three. Since S spans P² over L, this image is the L-span of D_s, which has F-dimension three. An F-basis of D_s is consequently L-independent. D_s cannot contain any nonzero L-line: two F-independent elements of such a line would be L-dependent. With second block B=L, choose r=ω∈L∖F; a nonzero intersection D_s∩ωD_s would contain a scalar multiple of B in D_s. Thus (1) holds. This constructs all even m≥6 in all characteristics.

## 3. Every odd m≥9, and a reduction for m=7

Let L=F_{q²} be an auxiliary field. Since m is odd, the compositum E=KL=F_{q^{2m}} is quadratic over K, and we identify E with K² using the basis (1,ω), ω∈L∖F. Conjugation of E over K restricts to q-Frobenius on L. Take α∈K of degree m over F and a∈F*, set
\[
\theta=a\alpha+\omega\alpha^2,\quad T=\omega+\bar\omega,\quad N=\omega\bar\omega,\quad
\kappa=aT/N,\quad\lambda=a^2/N,\quad R(X)=X^4+\kappa X^3+\lambda X^2.
\]
Then θ bar θ=N R(α). Set S=L+Lθ⊂E and r=R(α). The four generator columns of S in the chosen K-basis are
\[
(1,0),\quad (0,1),\quad (a\alpha,\alpha^2),\quad (-N\alpha^2,a\alpha+T\alpha^2).
\]
Since α has degree at least seven, θ∉L and S has F-dimension four.

For p,q∈L² (columns), put x=(1,θ)p and y=(1,θ)q, J=ω−bar ω≠0. The determinant of x,y in the K-basis is, up to a global minus sign, (x bar y−y bar x)/J. This equals the evaluation at (1,θ) of the Hermitian matrix
\[
M_{p,q}=(p\bar q^\mathsf T-q\bar p^\mathsf T)/J.
\]
All Hermitian two-by-two matrices over L form an F-space of dimension four. Evaluation M↦(1,θ)M(1,bar θ)^T is an F-isomorphism onto
\[
H=\langle 1,\alpha,\alpha^2,r\rangle_F.
\]
Indeed the two diagonal entries contribute 1 and Nr, and an off-diagonal entry v with its conjugate contributes an F-linear combination of α and α² whose two coefficients are, up to conjugating v, a Tr(v) and Tr(vω). The trace pairing of L/F is nondegenerate, and 1,ω form an F-basis, so these two coordinates are independent. Independence of 1,α,α²,r follows from the degrees 0,1,2,4. For p≠0, M_{p,q}=0 exactly when q∈Fp: if q≠0, equality p bar q^T=q bar p^T implies the two column lines agree, and writing q=c p then forces c=bar c. Hence the first block is uniform, and D_x is a three-dimensional subspace of H.

For fixed p≠0, choose nonzero l∈L² with bar l^T p=0. Every M_{p,q} has bar l^T M_{p,q} l=0. But the forms evaluating to 1 and r are scalar multiples of the two rank-one diagonal matrices, which have no common nonzero isotropic vector: their equations are l_1 bar l_1=0 and l_2 bar l_2=0. Consequently D_x never contains both 1 and r.

It remains to ensure
\[
H\cap rH=Fr.
\]
Because both spaces have dimension four and contain r, it suffices to make the seven vectors
\[
1,\alpha,\alpha^2,r,\alpha r,\alpha^2 r,r^2 \tag{2}
\]
independent. If this holds and 0≠w∈D_x∩rD_x, then w∈Fr and w/r∈F*, forcing 1,r∈D_x, a contradiction. So (1) follows.

For m≥9 odd, the seven polynomials 1,X,X²,R,XR,X²R,R² have distinct degrees 0,1,2,4,5,6,8, all below m. Evaluation at α is injective on their span. This proves every odd m≥9 for every q.

## 4. Degree seven for all q

Let W be the seven-dimensional polynomial space spanned by the seven polynomials in (2) before evaluation. For coefficients c_i of a polynomial in W, the following two linear functionals vanish:
\[
 c_7-2\kappa c_8,\qquad
 \ell(c)=c_3-\kappa c_4+(\kappa^2-\lambda)c_5+
 (2\kappa\lambda-\kappa^3)c_6+
 (\kappa^5-2\kappa^3\lambda-\kappa\lambda^2)c_8.
\]
These identities follow by checking the seven generating polynomials. Since they are independent (the first has nonzero c_7 coefficient and the second nonzero c_3 coefficient), their common kernel equals W. Let f=X^7+f_6 X^6+...+f_0 be monic irreducible. A nonzero multiple of f in W has degree at most eight, and cannot have degree seven by the first condition. After rescaling, it must be (X+b)f with b=2κ−f_6. Thus (2) holds if and only if
\[
\ell((X+2\kappa-f_6)f)\ne0. \tag{3}
\]

### Odd q≥5

Choose a=1 and ω with ω²=δ a nonsquare in F. Then T=0, N=−δ, κ=0, and λ=−1/δ ranges over (q−1)/2≥2 choices. Condition (3) becomes
\[
 A-\lambda B\ne0,\quad A=f_2-f_6f_3,\quad B=f_4-f_6f_5.
\]
At most q^5 monic degree-seven polynomials have A=B=0, since f_2 and f_4 are determined by the remaining five coefficients. There are (q^7−q)/7>q^5 monic irreducible polynomials of degree seven, by counting degree-seven elements in F_{q^7}; seven is prime. Choose an irreducible f with (A,B)≠(0,0). At most one λ makes (3) vanish, so an admissible λ exists.

### Even q≥8

Choose n∈F with absolute trace to F_2 equal to one, and n≠1; there are q/2 elements of trace one. Take ω a root of X²+X+n, which is irreducible over F (the image of z↦z²+z is the absolute-trace-zero hyperplane). Thus T=1,N=n. For κ∈F*, choose a=κn, giving λ=κ²n. For any irreducible degree-seven f, set A_j=f_{j−1}+f_6 f_j. In characteristic two condition (3) becomes
\[
 A_3+\kappa A_4+\kappa^2(1+n)A_5+\kappa^3 A_6+
 \kappa^5(1+n^2)\ne0.
\]
The coefficient of κ^5 is nonzero because n≠1, so at most five κ fail. Since q−1>5, an admissible κ exists.

### q=2,3,4

The remaining cases have explicit parameters below. In F_4, use t²+t+1=0 and encode t by 2, t+1 by 3. Here f is the minimal polynomial of α, and ω has minimal polynomial X²−TX+N.

| q | f | a | T | N | κ | λ | value in (3) |
|---|---|---|---|---|---|---|---|
| 2 | X^7+X^6+1 | 1 | 1 | 1 | 1 | 1 | 1 |
| 3 | X^7+2X^6+X^5+1 | 1 | 0 | 1 | 0 | 1 | 2 |
| 4 | X^7+X^6+1 | 2 | 1 | 2 | 1 | 2 | 3 |

The exact arithmetic certificate verifies X^(q^7)=X mod f, and that f has no roots in F; these two facts prove irreducibility because every irreducible factor of X^(q^7)−X has degree dividing seven, and that polynomial is squarefree. The quadratic polynomials are verified root-free. Direct row reduction of (2) independently gives rank seven in all three cases. This finishes degree seven and therefore the theorem.

## 5. Reproducibility and precise formal scope

- [mixed_uniform46.py](../sims/mixed_uniform46.py), Git blob 8dbbd562d45c100bbbeb04ad1860c6db12cc8117: independent coefficient arithmetic and rank checks. In degree seven, all 15, 40 and 85 projective representatives of F^4 are checked for q=2,3,4 respectively. Each gives rank(D_x)=3 and rank(D_x+rD_x)=6. The script also checks explicit degree-six examples over the same base fields.
- [MixedUniform46.lean](../sims/MixedUniform46.lean), Git blob f5cd833887d7be3db8f011240aef15e216f6d03a: Lean 4.36.0-rc2, command lean MixedUniform46.lean, exit 0. 49 checked theorem declarations: 13 generic ring/field identities including the coefficient elimination, norm determinant and diagonal incompatibility; 8 exact irreducibility/rank/projective-count checks; 28 exhaustive five-element chunks covering the 140 projective supports at q=2,3,4. Axiom reports use only propext, Classical.choice and Quot.sound, or no axioms; finite declarations use no axioms or propext. No native_decide, sorry, external computation or assumed answer.

The general vector-space rank criterion, field-extension and Hermitian geometry, counting and polynomial root-bound arguments are prose proofs, not a fully formalized q-matroid theorem. The Lean certificate checks the stated algebraic and finite cores, not the external source theorem or priority. The all-q, all-m theorem does not depend on sampling. It needs two independent persistent-agent reviews before internal verification, and the broad source question remains open.
