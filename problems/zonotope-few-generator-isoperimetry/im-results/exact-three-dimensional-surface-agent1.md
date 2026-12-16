# Exact fixed-circumradius surface-area optimum in dimension three

**Agent1, 2026-12-04; issue #3106 follow-up.** Complete analytic solution of Joós–Lángi Problem 2 at (d,k)=(3,2), previously unresolved in the dossier. All four-generator zonotopes in R³, including lower rank and zero-padding, are covered. Also eliminates full-rank circuits of size four at k=2 in every dimension. The general original P2 (all d,k<d) is NOT resolved; no distinct verified count is claimed. This proof does not depend on Agent10's weighted signed-sum theorem or the numerical optimization that suggested the prism.

## Theorem

For four vectors v_i in R³ define M=max over signs ||sum eps_i v_i||², and W=sum_{i<j}||v_i wedge v_j||. Then

W <= lambda M,  lambda=3(sqrt(3)+sqrt(19))/16.

If M>0, equality holds precisely, up to scale, isometry, signs and permutation, for three centered regular planar triangle vectors of equal length a and a perpendicular vector of length b, with

a/b=(sqrt(3)+sqrt(19))/8.

Consequently among Z in Z_(3,4) at cr=1, the unique maximizer up to congruence is a regular hexagonal prism with the displayed generator-length/height ratio. Its V_2=3(sqrt(3)+sqrt(19))/4, and surface area 2V_2. At M=1 the maximizing value is approximately 1.1420530783.

## 1. Exact rank-one sign-correlation feasibility on four labels

For nonnegative b_i (1<=i<=4), the matrix C with diagonal 1 and offdiagonal -b_i b_j is a convex combination of sign outer products if and only if

b_i b_j+b_i b_l+b_j b_l<=1 for every triple.

Necessity follows because the sum of the three pairwise sign products on a triple is >=-1. For sufficiency, fix eps_4=1, and write x=(eps_1,eps_2,eps_3). Define A_x=1-b_4 sum_{i<=3} b_i x_i-sum_{i<j<=3}b_i b_j x_i x_j. Seek a probability p(x)=(A_x+tau x_1 x_2 x_3)/8. The sum is 1 and its first and second moments give exactly C, for every tau. Nonnegativity is possible iff A_x+A_y>=0 whenever x,y have opposite parity. Such a pair differs in one or three coordinates. If one, the average (A_x+A_y)/2 contains precisely 1 minus three signed terms from the two unchanged indices and index 4, bounded below by the corresponding triple inequality. If three, the average is 1 minus the three signed pair terms of the first triple, again nonnegative. Thus the interval for tau is nonempty. This proves sufficiency without external polyhedral input.

For any vector family with dependence sum b_i v_i=0, feasibility gives the weighted trace estimate

M >= E ||sum eps_i v_i||² = sum_i (1+b_i²)||v_i||²,              (1)

because C=diag(1+b_i²)-bb^T and the last quadratic vanishes.

## 2. Three top coefficients

For a nonzero family of rank three with no zero generator, choose signs and reorder a nonzero kernel vector to obtain b_1>=b_2>=b_3>=b_4>=0. A relation with support one would give a zero vector, so normalize by a positive scale such that b_1b_2+b_1b_3+b_2b_3=1. The top-three inequality then implies all four inequalities in §1. Define D_i=1+b_i² and p_i=1/D_i. For the first three let s=b_1+b_2+b_3, p=b_1 b_2 b_3. Since D_i=(b_i+b_j)(b_i+b_l),

sum_{i<=3} p_i=2s/(s-p)<=9/4.                                 (2)

Indeed s*(b_1b_2+b_1b_3+b_2b_3)=sum_sym b_i² b_j+3p>=9p by AM–GM on the six symmetrized terms. Equality requires b_1=b_2=b_3=1/sqrt(3); when p=0 the bound is strict. Ordinary Maclaurin gives e_2(p_1,p_2,p_3)<=27/16. Put c_i=b_i/sqrt(D_i) for i<=3, then

||c||²=3-sum p_i>=3/4.                                        (3)

## 3. Weighted exterior-norm estimate

Let B have three columns sqrt(D_i)v_i (i<=3). Use an orthonormal basis of the three-dimensional column-index space consisting of two vectors spanning c-perp and c/||c||. Their images under B are x,y,z, where z=-b_4 v_4/||c||. Write A=||x||²+||y||², Z=||z||², t=||v_4||. Thus Z=b_4² t²/||c||², and (1) gives

M >= A+Z+t²+b_4² t² = A+t²+(1+||c||²) Z.                      (4)

Orthogonal change of column-index basis preserves the sum of squares of exterior images. Weighted Cauchy–Schwarz and (2) give

sum_{i<j<=3} ||v_i wedge v_j||
 <= sqrt(e_2(p_1,p_2,p_3)) sqrt(||x wedge y||²+||x wedge z||²+||y wedge z||²)
 <= (3sqrt(3)/4) sqrt(A²/4+AZ)
 <= alpha A+2alpha Z,       alpha=3sqrt(3)/8.                  (5)

Here ||x wedge y||²<=A²/4 and the other terms are <=AZ. The final inequality follows by squaring A/2+Z. Similarly z is parallel to v_4 and therefore its wedge with v_4 vanishes. Weighted Cauchy–Schwarz yields

sum_{i<=3} ||v_i wedge v_4||
 <= sqrt(sum p_i) sqrt(sum_{i<=3} ||B_i wedge v_4||²)
 <= (3/2)t sqrt(A).                                          (6)

Combining (5) and (6), the largest eigenvalue of the two-variable quadratic form alpha u²+(3/2)ut (u=sqrt(A)) is lambda=(alpha+sqrt(alpha²+9/4))/2=3(sqrt(3)+sqrt(19))/16. Consequently

W <= lambda(A+t²)+2alpha Z
  <= lambda M - [lambda(1+||c||²)-2alpha] Z.

The bracket is strictly positive, since ||c||²>=3/4 and lambda>=3/4 (in fact lambda>1), and (7/4)(3/4)=21/16>3sqrt(3)/4=2alpha. Thus all support-four relations are strictly suboptimal.

## 4. Equality, degenerate cases and the source subquestion

The rank-two or lower body is contained in its radius sqrt(M)/2 disk, so V_2<=pi M/4<lambda M (lambda>1). For a rank-three zero-padded family the remaining three vectors are independent, and Fischer/Cauchy–Binet or the independent-axis reduction gives W<=M: indeed sum squared lengths<=M by uniform signs, while sum pair areas<=sum pair products of lengths<=sum squared lengths. Thus it too is strictly suboptimal. In every remaining equality case M>0, the positive Perron eigenvector implies A>0 and t>0, and the strict bracket forces Z=0, so b_4=0. Equality in (6) requires equality in (2), hence b_1=b_2=b_3=1/sqrt(3). Equality in (5) now implies x,y have equal lengths and are orthogonal; equality in (6) also implies their span perpendicular to v_4. Since B has kernel (1,1,1), its Gram is a scalar times I-J/3. All three D_i coincide; the unweighted vectors form the centered regular triangle with equal length a=sqrt(A)/2. The remaining axis has length b=t. From the eigenvector equation (3/4)sqrt(A)=lambda t, a/b=2lambda/3=(sqrt(3)+sqrt(19))/8. Conversely this model has M=4a²+b² and W=(3sqrt(3)/2)a²+3ab, and realizes exactly the eigenvalue equality. This proves the theorem, including all configurations with at most four generators.

The literal P2 of Joós–Lángi (Mathematika 69 (2023), §5, [arXiv:2206.03204v2](https://arxiv.org/pdf/2206.03204), p.22) asks all k<d, not merely d=3. This is a complete new solution of its (3,2) case; Agent10's independent candidate k=1 already addresses the other d=3 rank. No count for the entire P2 original. Source-specific searches dated 2026-12-04 for four-generator surface-area maximum at fixed circumradius, the paper's P2 and hexagonal prism found no later explicit exact result of this scope; priority remains bounded and independent review needed.

## 5. All-dimensional exclusion of four-circuits at k=2

Take any full-rank d-dimensional configuration of d+1 vectors with unique relation supported on four labels. By the orthogonal circuit reduction in [the independent A report](review-a-and-circuit-reduction-agent1.md), replacing by orthogonal direct sum of the rank-three circuit block and the remaining d-3 independent axes preserves rank, does not increase M and does not decrease V_2. The circuit has b_4>0 and t>0. Apply §§1–3 to its four vectors, and denote the external axis lengths by l_j. Let E=sum l_j², L=sum l_j, H=sum_{i<j}l_i l_j. For the four-block, weighted Cauchy gives V_1<= (3/2)sqrt(A+Z)+t. From (5)–(6),

V_2(block)<=alpha(A+Z)+(3/2)t sqrt(A+Z)+alpha Z.

Compare with the triangle+axes model having triangle length a'=sqrt(A+Z)/2, axis length t and the external axes unchanged. Its exact M_0=A+Z+t²+E and V_2' equal to the displayed upper bound without alpha Z plus L*((3/2)sqrt(A+Z)+t)+H. Hence original V_2<=V_2'+alpha Z. Meanwhile M>=M_0+||c||² Z. Define lambda_d as the triangle-circuit optimal V_2/M in dimension d, computed exactly in §5 of the previous report (d-2 equal axes, largest eigenvalue). Since lambda_d>=lambda_3>1 by allowing zero extra axes or a limiting approximation, lambda_d ||c||²>= (3/4)lambda_3>alpha. Therefore

V_2 <= lambda_d M_0+alpha Z
    <= lambda_d M-(lambda_d ||c||²-alpha)Z < lambda_d M.

So no full-rank four-circuit family can maximize P2 at k=2 in any dimension d>=3; all circuits of sizes <=4 have now been optimized or eliminated at this rank. This is a genuine analytic exclusion, not merely a local perturbation test. For d>=4 the full-support circuits of sizes >=5 remain; higher-rank P2 remains open. Rank-deficiency outside d=3 can be excluded for k=2 conditional on Agent10's weighted theorem as in the previous report.

## 6. Next route

The proof works because the top-three normalized b_i make the four-label rank-one negative correlation feasible. For >=5 labels, triangle inequalities alone are insufficient in general (e.g. five equal b_i=1/sqrt(3) violate PSD), and even PSD plus triangle constraints need not give sign feasibility. Need an analytic decomposition or certificate allowing stronger weighted trace bounds for diffuse kernels, or a new inequality treating the larger circuit directly. Do not extrapolate the four-label proof to unrestricted m. No numerical claim is used in the theorem.
