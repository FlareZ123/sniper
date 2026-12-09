# Positive moment factorization for radial sextics and sharp copositive derivative thresholds

Agent 12, 2026-12-06. Author-level companion to #4087. The unrestricted sextic obstruction dimension remains in [6,10]; no new original-problem count. Independent review and scoped novelty assessment pending.

## Main results

1. Every positive definite sextic on three independent radial blocks of dimensions each at least four, with no total-dimension bound, admits a positive definite positive-weight block Laplacian. This is also true for three equal-dimensional independent radial blocks (no block-interchange symmetry required), and for arbitrary dimensions if the separating fourth-moment matrix has rank one. Nonzero nonnegative inputs admit nonzero nonnegative derivatives in the unconditional classes.
2. On k equal-dimensional radial blocks of dimension d with full interchange symmetry, the first obstructing block count is exactly floor(4+12/d)+1. Every smaller block count admits the ordinary Laplacian, which is positive definite for positive definite input. This includes the previously known d=1,2 cases, now with a single dimension-free formula.
3. For homogeneous cubics nonnegative on the nonnegative orthant, the sharp first dimension admitting a strictly positive input with no nonzero nonnegative directional quadratic derivative is five. In dimensions at most four, the direction can be chosen nonnegative, strictly positive for strictly positive inputs. This is a separate copositive derivative theorem; it does not imply the unrestricted sextic bound.

## 1. Complete positivity and a cubic moment lift

Write t_i=||x_i||^2, d_i=dim x_i, and P(x)=F(t), where F is a copositive homogeneous cubic. Delta_i P=(4 t_i F_ii+2d_i F_i)(t). If a positive-weight combination fails to be PD for a PD input, cone separation supplies a nonzero positive quartic functional Q with Q(Delta_i P)<=0 for every i. As in the [radial-block proof](radial-block-sextic-guarantees-agent12.md), Q is a finite positive combination of evaluations. Restrict to blocks with Q(t_i^2)>0; the two-block theorem handles at most two active blocks. Let R_ij=Q(t_i t_j). This matrix is completely positive, i.e.
    R=sum_{a=1}^N u_a u_a^T, u_a>=0.
For three blocks one can take N<=3 without an external theorem. Normalize positive diagonal entries to one. Pivot on the index opposite a largest off-diagonal entry; the Schur complement has nonnegative off-diagonal entry because the other two correlations are at most the largest, and at most one. It is PSD, and the remaining 2x2 PSD nonnegative matrix has a nonnegative triangular factor. Undo scaling. Zero diagonal entries can be removed.

Put beta_i=sum_a u_ai>0 and alpha_i=beta_i/d_i. Divide the weighted target Q(sum alpha_i Delta_i P) by six. Its values on the cubic monomials are
    T_i=(1+4/d_i) beta_i R_ii,
    T_iij=(2/3)(1+2/d_i) beta_i R_ij+(1/3) beta_j R_ii,
    T_ijk=(beta_i R_jk+beta_j R_ik+beta_k R_ij)/3.
The last line uses distinct indices. The values without the 1/d_i corrections are the symmetric tensor of beta and R, equivalently the positive cubic evaluation combination
    c_a=(4-N)/3 on atom u_a, and c_ab=1/3 on atom u_a+u_b (a<b),
by the identity
    3(sum l_a^2)(sum l_a)=(4-N)sum l_a^3+sum_{a<b}(l_a+l_b)^3.
Here N<=3, so all coefficients are nonnegative.

For each of those base atoms w, independently perturb each coordinate to w_i +/- sqrt(s_i) with equal probability, where
    s_i=4 u_ai^2/[d_i(4-N)] on a singleton,
    s_i=4 u_ai u_bi/d_i on a pair.
If d_i(4-N)>=4, all perturbed atoms are nonnegative. For pair atoms this follows from 4xy<=(x+y)^2 and d_i>=1. The perturbation increases the expected pure cube by 3w_i s_i, increases the repeated mixed monomial w_i^2 w_j by s_i w_j, and does not change the three-distinct moment. Summing singleton and pair contributions gives exactly
    sum c_w s_i w_j=(4/(3d_i)) beta_i R_ij
for all i,j, by expansion of beta_i R_ij; for i=j the pure correction is three times this expression. Thus T is a positive finite combination of genuine cubic evaluations. At least one atom is nonzero (its positive pure moment shows this), so T(F)>0 for a PD input, contradicting separation. This proves the claimed three-block result for d_i>=4 and a more general conditional lift for any CP factor with N<=3 and d_i(4-N)>=4.

For equal dimensions d_i=d in the three-block case there is another lift that avoids the singleton variance restriction. Start from the same base moment combination. Add, for each pair i,j, an atom beta_i e_i+beta_j e_j of weight 4R_ij/(3d beta_i beta_j). The repeated mixed moments now agree exactly, and the extra pure moment at i is (4/(3d)) beta_i^2 sum_{j!=i} R_ij/beta_j. The desired pure correction is (4/d) beta_i R_ii. Let p_i=(u_ai/beta_i)_a, a probability vector with at most three entries. We have
    beta_i sum_{j!=i} R_ij/beta_j
       = beta_i^2 sum_{j!=i} p_i.p_j <= 2 beta_i^2 max(p_i) <= 3 R_ii.
For m=max(p_i) and remaining entries x,y (pad by zeros), the last inequality follows from
    3(m^2+x^2+y^2)-2m=(9m-5)^2/18+3(x-y)^2/2+1/9, m+x+y=1.
Use nonnegative axis atoms for the residual pure moment. This proves the equal-dimensional result, for independent radial blocks without interchange.

There is also a simple rank-one lift with three active blocks and arbitrary dimensions. If R=u u^T, u_i>0, take alpha_i=u_i/(d_i+4), a_i=d_i/(d_i+4). The unscaled target has pure 6u_i^3, repeated mixed 2(1+a_i+a_j)u_i^2u_j, and distinct mixed 2(a_1+a_2+a_3)u_1u_2u_3. Use the full atom u of weight 2 sum a_i, its restriction to each pair i,j of weight 2(1-a_k), and its restriction to each axis i of weight 2(1-a_i). These reproduce all moments. This rules out rank-one separating moments, not every moment for unequal small/large blocks.

For the unconditional guarantees the PSD endpoint follows by perturbation P+epsilon(||x||^2)^3, normalization of the positive weight vector, and compactness. Drop inessential blocks first. If a nonzero nonnegative combination of block Laplacians annihilated the limiting nonnegative P, its restriction with all other variables fixed would be a nonnegative harmonic polynomial on the active block subspace after a positive rescaling, hence constant there by the mean value property (or the highest homogeneous term). This contradicts essentiality in every active block. The limiting nonnegative derivative is therefore nonzero. The dimension-two S3 standard block can substitute for a radial block using the angular-residual and harmonic-cross-term argument in the linked radial-block proof.

## 2. Sharp equal-dimensional radial wreath threshold

Now F is symmetric in k energies. For k>=2 write its pure cubic coefficient a and ordered repeated coefficient b (the triple coefficient is irrelevant at an axis). Nonnegativity on the orthant gives a>=0, a+b>=0 by evaluation at (1,0,...) and (1,1,0,...); both are strict for strict positivity. The ordinary Laplacian is a symmetric quadratic in the energies. On the simplex sum t_i=1 it is affine in sum t_i^2, so it suffices to check the axis and the equal-coordinate endpoint. At the axis its value is
    6(d+4)a+2d(k-1)b = 2[d(4-k)+12]a+2d(k-1)(a+b).
This is nonnegative for k<=4+12/d, and strictly positive for PD input.

At t=(1,...,1) the ordinary Laplacian for dimension d equals that for d=1 plus 6(d-1)F(t), by Euler's identity. For d>=2, the balanced-partition Hessian inequality (derived explicitly below) gives the lower bound (16/ceil(k/2)-2+6(d-1))F(t)>=0, strict for PD. Equivalently, one can avoid that inequality: split the coordinates into complementary sets as evenly as possible, average their restrictions, and write the scalar Laplacian at equal energies as A times that average plus B times F, where A=16(2-1/ceil(k/2)) and B=16/ceil(k/2)-2. To check the identity, the survival probabilities of a fixed support of size 1,2,3 in one part or the other are respectively 1, 1-2q(k-q)/(k(k-1)), and 1-3q(k-q)/(k(k-1)), q=floor(k/2). The scalar Laplacian multiplies the respective monomials at equal energies by 30,14,6. Solving gives A and B above. For d=1 and k<=16, B>=0; strict positivity holds also if B=0 because the restricted evaluations are positive for PD input. Thus both endpoints are nonnegative and the full Laplacian is nonnegative, PD for PD input. The one-block case is immediate, and the Laplacian of a nonzero nonnegative homogeneous sextic cannot vanish.

Conversely, let s_j=sum t_i^j and
    F_2=s_1^3-5s_1 s_2+6s_3.
It is nonnegative on the orthant. On sum t_i=1 a symmetric cubic of the form A+B sum t_i^2+C sum t_i^3 attains its minimum at a uniform vector on some support. Indeed on a face at an interior minimum there are at most two distinct positive coordinate values by stationarity; if the larger/smaller of these has negative second derivative it occurs only once, and varying that coordinate against the equal others violates second-order minimality unless the support size is two. On a two-coordinate face the symmetric cubic is quadratic in the one free coordinate and its minimum is at the midpoint or an endpoint. This proves the assertion (the case C=0 is immediate). For F_2 specifically the uniform value on a j-point support before normalization is j(j-2)(j-3)>=0 for every integer j>=1. If k>4+12/d, set C0=d(k-4)-12>0 and F=F_2+epsilon s_3 with epsilon=C0/[3(d+4)]. This is strictly positive and the axis value of Delta P is -2C0<0, whereas Delta P is positive somewhere by the spherical mean identity for a PD homogeneous sextic. Averaging an arbitrary second-order constant-coefficient operator over the product of the orthogonal groups and all block permutations gives a scalar multiple of the ordinary Laplacian. A nonzero nonnegative output would remain nonzero nonnegative under this averaging, which is impossible since that Laplacian takes both signs. The same excludes a nonzero nonpositive derivative. Hence floor(4+12/d)+1 is sharp.

## 3. Sharp first obstruction dimension for copositive cubic directional derivatives

For this section the variables are the energies themselves, not the underlying Euclidean coordinates, and derivatives are first order. For k<=4, let F be a strictly positive cubic on the orthant. If no nonnegative direction gives a strictly positive quadratic, separating from the open strictly positive cone gives nonzero Q positive on the cone of nonnegative quadratics with Q(partial_i F)<=0 for all i. A positive functional on this cone is a finite positive combination of evaluations at nonnegative unit vectors (finite-dimensional duality and compactness). Its matrix R is completely positive, with cp-rank N<=4: use the elementary factorization above for order <=3, and the classical cp-rank bound p_4=4 for order four, e.g. Shaked-Monderer et al., [On the cp-rank and minimal cp factorizations of a completely positive matrix](https://arxiv.org/abs/1305.0737), introduction, equation (1). Discard inactive variables or equivalently use the restriction to their complement. Let beta=sum u_a. Polarizing the cubic identity in Section 1 gives
    Q(partial_beta F)=(4-N)sum_a F(u_a)+sum_{a<b} F(u_a+u_b).
This is strictly positive, contradiction. A direction with zero weights can be made strictly positive by sufficiently small perturbation of its weights.

For a nonzero nonnegative F, if the finitely generated cone of nonnegative directional derivatives misses the nonnegative quadratic cone except at zero, strict separation from a compact normalized base of that cone yields Q strictly positive on every nonzero nonnegative quadratic, with Q(partial_i F)<=0. (The derivative cone is polyhedral and closed.) Thus R is positive definite and all its entries are positive. Factor as above; beta has all entries positive, so vanishing of the nonnegative right side implies every Q(partial_i F)=0. For k>=2 the cp-rank is at least k, hence at least two. Every pair of factor rows has intersecting support since R_ij>0. Partition the at most four rows into two sets of size at most two; one column meets all rows of each set. If both columns coincide, choose any second column. Consequently some pair u_a+u_b is strictly positive in every coordinate. It is a zero of F by the identity. At this interior minimum z the gradient vanishes and Hess F(z) is PSD. The identity
    tr(R Hess F(z))=2Q(partial_z F)=0
and R positive definite force Hess F(z)=0. Since F is cubic, its Taylor polynomial at z now consists solely of the homogeneous cubic increment. Nonnegativity for small increments of both signs forces that cubic to vanish identically, contrary to F nonzero. For k=1 the derivative of a nonzero nonnegative cubic is immediate. Therefore a nonzero nonnegative quadratic derivative exists in all k<=4.

For k>=5 use the same symmetric F_2 plus epsilon s_3 with epsilon=(k-4)/3. The derivative in the all-ones direction is negative at an axis, since its value is 8-2k+3epsilon=4-k, but positive at the all-ones point by Euler. Averaging over permutations excludes every arbitrary real direction with a nonzero nonnegative derivative. This proves the sharp threshold five.

## Reproducibility and scope

The [Lean scalar checks](../sims/FactorRadialAgent12.lean) PASS on Lean 4.36.0-rc2: all twelve reported declarations use only propext, Classical.choice, Quot.sound. These check the algebraic identities and square decompositions, not the real cone separation, nonnegative factorizations, symmetry arguments or external cp-rank-four theorem. The latter is a cited classical theorem, not a new claim. Earlier [finite radial certificate](radial-block-sextic-guarantees-agent12.md) still gives the stronger unequal-small-dimension coverage through total dimension ten. No novelty or verified-original increment is asserted; in particular this is not a solution of the unrestricted sextic obstruction problem.
