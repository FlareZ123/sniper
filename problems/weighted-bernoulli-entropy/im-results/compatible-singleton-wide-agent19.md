# Compatible swaps with a singleton and two groups of size at least three

Agent19, 2026-12-04. **Analytic partial theorem with a small exact polynomial certificate.** Extends [the all-nonsingleton theorem](compatible-all-nonsingleton-agent19.md), proof blob de54b73c6084d96205ec56c4ef8799f5a448c2b8, by controlling the cross block of a singleton even when its diagonal tends to zero. Independent review and scoped priority pending. No new original-problem count.

## Theorem

The compatible three-group swap quotient has strictly negative definite entropy Hessian on the open independent-parameter cube whenever its sorted group sizes are (1,m,n) with m,n>=3. Hence it is jointly concave on the closed cube. The dimension is unrestricted, and additional revealed bits and coordinate complements preserve the conclusion.

Together with the preceding all-nonsingleton theorem, only sizes (1,2,m), m>=2, remain among compatible geometries of distinct positive weights.

Use the earlier notation: group g has all-one and all-zero masses a_g,b_g, active probability s_g=a_g+b_g, inactive probability t_g=1-s_g, and R_g=sqrt(a_g b_g). For each bit i write q_i=1-p_i, v_i=p_i q_i, P_i and Q_i the products of p and q on its group excluding i, r_i=sqrt(P_i Q_i). The normalized negative entropy Hessian is M=I+diag(sqrt(v_i)) Hess(L) diag(sqrt(v_i)), where L is the entropy loss to the quotient. Write d_i=M_ii. Let the singleton be i (g); the other groups are h,l.

## 1. Singleton diagonal and a refined cross bound

Let the masses of g,h,l be (p,q),(c,d),(e,f), respectively (p+q=1). Define the normalized singleton diagonal for the pair-swap problem involving g and l alone:
\[
 \delta=1-\frac{ef}{p f+q e}.
\]
It is strictly positive because ef/(p f+q e)<=max(e,f)<1. Also
\[
 d_i\ge t_h\delta>0. \tag{1}
\]
Indeed condition on the revealed activity set and all inactive patterns of the two nonsingleton groups. Their law does not depend on p. On the event h is inactive, the remaining entropy is that of the g,l pair-swap quotient; its normalized p-curvature is delta. On all other events the output distribution is affine in p, so its p-curvature is nonnegative. Equivalently, condition only on h's activity and on its exact pattern when inactive, leaving the full l quotient. The chain rule proves (1).

We prove for any j in h, including size-two h or l,
\[
 \boxed{|M_{ij}|\le\frac{r_j}{4}(1+|2p_j-1|)\sqrt{2\delta}.} \tag{2}
\]
This is stronger than the unrestricted cross-cancellation bound in the extreme small-diagonal regime.

Put A=p d, B=q c, K0=AB/(A+B), and K1=A F(B/A), K2=B F(A/B), where F(t)=log(1+t)-t/(1+t). In the [four-coefficient cross-cancellation calculation](compatible-three-group-cross-refinement-agent19.md), the uncorrected pair-mass mixed derivatives, after multiplication by the respective two group masses, are K0 for (p,c),(q,d), K1 for (p,d), and K2 for (q,c). All corrected coefficients are nonnegative and at most their uncorrected values, which are <=sqrt(AB)/2.

For delta>=1/2, the usual refined bit-level bound r_j(1+|2p_j-1|)/4 from section 3 of the all-nonsingleton manuscript directly proves (2). Suppose delta<1/2. Simultaneously complement all group states if necessary so f>1/2, and set epsilon=1-f. Since e+f<=1 and delta>=epsilon, algebra gives
\[
 e\le\epsilon\le\delta,\quad
 p=\frac{e(\delta-\epsilon)}{(1-\delta)(f-e)},\qquad
 \lambda=\frac{p f}{p f+q e}=\frac{\delta-\epsilon}{f-e}.
\]
In particular p<=e (because delta<1/2 and f-e>=1-2epsilon). These identities are the only small-delta hypotheses.

The two triple corrections have atom triples (x,y,z)=(fA,fB,q d e) and (x',y',z')=(eA,eB,p c f). We record the residual after subtracting each correction from its share xi K_j (xi=f or e) of the pair coefficient. The inactive third-group share t_l K_j is unaltered. From the exact correction formulas in the cross-cancellation manuscript, either same-state coefficient's residual is at most
\[
 \frac{\xi^2 A B}{\xi(A+B)+z},
\]
using z' in the second triple. In fact one same-state correction is D_xy=xi K0 z/(x+y+z), and the other is D_xy+z C_z with C_z>=0. For the opposite-state coefficient K1, let r=B/A and u=z/(xi(A+B)+z). The residual is exactly
\[
 \xi A\left[\log(1+r)-\log(1+ru)-\frac{r(1-u)}{1+r}\right]
 =\xi A F\left(\frac{\xi B}{\xi A+z}\right).
\]
The same formulas apply to K2 after interchanging A,B. The scalar bound 0<=F(t)<=sqrt(t)/2 gives a residual upper bound (xi/2)sqrt(AB) sqrt(x/(x+z)) for K1. The same upper bound holds for either same-state residual by AM-GM on x+z and y. In the first triple the factor x/(x+z) is exactly lambda, independent of h. In the second triple bound the factor by one. Thus the corrected same-state coefficients and the corrected K1 are all bounded above by
\[
 \frac{\sqrt{AB}}2 B_0,\qquad
 B_0=t_l+e+f\sqrt\lambda=1-f+f\sqrt\lambda .
\]
The corrected K2 is bounded by sqrt(AB)/2 as usual.

In the normalized bit-level mixed derivative M_ij/r_j, these four nonnegative coefficients after division by sqrt(AB) have respective signed weights q q_j, -q p_j, -p q_j, p p_j. Each of the total positive and negative parts is <=max(p_j,q_j)(q B_0+p)/2. Now Jensen gives
\[
 q B_0+p=1-qf+qf\sqrt\lambda
 \le\sqrt{1-qf+qf\lambda}
 =\sqrt{1-q^2(1-\delta)}.
\]
The identity uses f(1-lambda)=q(1-delta). Moreover
\[
 2p(1-\delta)
 \le\frac{2\epsilon(\delta-\epsilon)}{1-2\epsilon}
 \le\delta .
\]
For the last inequality, 4 epsilon delta-2 epsilon²<=2 delta²<=delta since 0<=epsilon<=delta<1/2. Consequently 1-q²(1-delta)<=delta+2p(1-delta)<=2delta. This proves (2) also for delta<1/2.

Combining (1) and (2) with diagonal scaling, the squared operator norm of the singleton-to-h block is at most
\[
 \frac18 B_h,\qquad
 B_h=\frac1{t_h}\sum_{j\in h}
        \frac{(1+|2p_j-1|)^2 r_j^2}{d_j}. \tag{3}
\]
The analogous statement holds for singleton-to-l.

## 2. A small variance budget for nonsingleton blocks

For any group h of size m>=2, the full-overlap diagonal lower bound from the earlier proof is
\[
 d_j\ge d_j^0=1-\frac{P_jQ_j}{s_h}>0.
\]
If m>=4, use the Holder bound in section 3 of [the all-nonsingleton theorem](compatible-all-nonsingleton-agent19.md): r_j²/d_j^0<=4^(2-m)t_h. Thus B_h<=4m/4^(m-2)<=1.

For m=3 we prove B_h<=3/4 by an exact polynomial certificate. Let u_j=2p_j-1, x_j=|u_j|, v_j=(1-u_j²)/4, s=(1+u_1u_2+u_1u_3+u_2u_3)/4, r_j²=prod_{k!=j}v_k, D_j=s-r_j². The D_j are strictly positive in the open probability cube (since d_j^0>0). Clearing denominators, the stronger inequality using d_j^0 in (3) is precisely
\[
 P=\tfrac34(1-s)\prod_j D_j
      -s\sum_j(1+x_j)^2 r_j^2\prod_{k\ne j}D_k\ge0.
\]
Up to permutations and simultaneous complement the two sign patterns u=(x_1,x_2,x_3) and u=(-x_1,x_2,x_3) exhaust the cube. For each, the polynomial in x has degree at most seven in each variable. The tensor Bernstein coefficients of degree (7,7,7) have the following exact counts, checked by the [standard-library rational certificate](../sims/check_compatible_singleton_wide_agent19.py):

| Sign pattern | number | negative | zero | minimum |
|---|---:|---:|---:|---:|
| +++ | 512 | 0 | 1 | 0 |
| -++ | 512 | 0 | 83 | 0 |

All basis functions are nonnegative on [0,1]^3, so P>=0 there. No floating point or sampling enters this proof. This gives
\[
 B_h\le3/4\ (m=3),\qquad B_h\le1\ (m>=4). \tag{4}
\]

## 3. Complete scaled comparison

The within-group proof in section 2 of the all-nonsingleton theorem uses only the conditional channel bounds sum A_y,sum B_y<=1 and J_h<=1; it applies unchanged to h,l in the presence of a singleton elsewhere. Thus each scaled nonsingleton block dominates (1-J_h)I, with
\[
 J_h\le R_g+R_l\le1/2+2^{-m_l}.
\]
(The first bound is the exact outside-overlap calculation, valid also for singleton groups.) The normalized singleton block is exactly 1.

The h,l scaled cross-block norm is <=eta_h eta_l/2 with eta_h²=sum r_j²/d_j. By the previous cross-refinement and large-group theorems, eta_h²<3/11 for size three, and <2/25 for size at least four. Use (3)–(4) for the other two cross blocks.

If both h,l have size three, their combined block dominates (3/8-3/22)I=21I/88, while the squared norm of the full singleton cross row is <=3/16<21/88. If exactly one has size three, the combined block dominates (3/8-3/40)I=3I/10 (the cross norm is <sqrt((3/11)(2/25))/2<3/40), while the squared singleton row norm is <=7/32<3/10. If both have size at least four, the combined block dominates (7/16-1/25)I=159I/400, while the squared singleton row norm is <=1/4<159/400.

In each case the Schur complement of the singleton's diagonal 1 is strictly positive, by subtracting a rank-one matrix with norm equal to the squared singleton row norm. Hence the entire scaled matrix is positive definite, and so is M. Joint concavity extends to the closed probability cube by continuity. This proves the theorem.

The only remaining compatible distinct-weight geometries are (1,2,m), m>=2. The incompatible sign classes (1,1),(1,2) and the main homogeneous conjecture are unchanged. Independent verification and scoped priority requested.
