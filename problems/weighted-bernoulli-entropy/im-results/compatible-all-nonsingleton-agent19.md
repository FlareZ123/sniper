# Complete compatible three-group swap theorem without singleton groups

Agent19, 2026-12-04. **Analytic partial theorem with a small exact rational polynomial certificate.** Supersedes the group-size restrictions in [the large-group theorem](large-three-group-swaps-agent19.md), [cross-cancellation theorem](compatible-three-group-cross-refinement-agent19.md), and [two-bit-group theorem](compatible-two-bit-group-agent19.md) (last proof blob e8c1880cd7474a638960af8de6999b28803b8a66). Independent review and scoped priority pending. No new original-problem count.

## Theorem

For the compatible three-group swap quotient, if each of its three nonempty groups has size at least two, the Shannon entropy has a negative definite Hessian on the open independent-parameter cube, and is jointly concave on the closed cube. The dimension is unrestricted, and arbitrarily many additionally revealed independent coordinates or affine coordinate complements are allowed.

In particular this settles the previously missing sorted sizes (2,2,m), m>=2. Only singleton-containing compatible geometries remain open (for distinct positive weights, at most one singleton is possible).

Notation and the exact quotient-loss decomposition are as in the preceding manuscripts. Write a_g=prod_{i in g}p_i, b_g=prod_{i in g}(1-p_i), s_g=a_g+b_g, t_g=1-s_g, and R_g=sqrt(a_g b_g). The quotient reveals every inactive group's bit pattern, the active set, and the number of active groups in state one. Write q_i=1-p_i, v_i=p_i q_i, P_i=prod_{j in g, j!=i}p_j, Q_i=prod_{j in g, j!=i}q_j, r_i=sqrt(P_i Q_i). Let M=I+diag(sqrt(v_i)) Hess(L) diag(sqrt(v_i)) be the normalized negative entropy Hessian, where L is the entropy loss from the full bit string to the quotient. Denote d_i=M_ii.

## 1. Conditional binary-channel estimates

For each group g, revealing its full bit pattern gives
\[
 L=L_{hl}+\sum_y F(a_g A_y,b_g B_y),
 \qquad F(a,b)=(a+b)\log(a+b)-a\log a-b\log b.
\]
Only outside outputs with A_y,B_y>0 are included, and A_y,B_y are independent of probabilities in g. Since ambiguity requires at least one of the two outside groups h,l to be active,
\[
 \sum A_y,\ \sum B_y\le\mu_g=1-t_h t_l .
\]
Write J_g=sum_y sqrt(A_y B_y). The exact outside overlap calculation of [the cross-cancellation manuscript, section 4](compatible-three-group-cross-refinement-agent19.md#4-additional-exact-external-overlap-budget-for-smaller-groups) gives J_g<=R_h+R_l. Since group size is at least two, Holder's inequality implies sqrt(a_g)+sqrt(b_g)<=1, and also 2R_g<=s_g. Therefore, for alpha_g=min(t_g,1-t_g),
\[
 J_g\le(\alpha_h+\alpha_l)/2\le1/2.
\]

Put a=a_g, b=b_g, x_y=a A_y, y_y=b B_y, c_y=x_y y_y/(x_y+y_y), C=sum c_y, gamma=C/sqrt(ab). The exact diagonal is d_i=1-C/v_i. Superadditivity of xy/(x+y) gives C<=mu_g ab/(a+b); in particular
\[
 d_i\ge d_i^0:=1-\frac{P_i Q_i}{p_i P_i+q_i Q_i}>0,\quad
 d_i\ge 1-\mu_g+\mu_g d_i^0,\quad
 d_i^0\ge1-\max(P_i,Q_i).
\]
The two-atom derivative identities and scalar bound of [the single-collision proof](single-collision-joint-concavity-agent51.md) give, for distinct i,j in g,
\[
 M_{ij}=U_{ij}-V_{ij},\quad
 0\le U_{ij}\le\frac{J_g}{2}R_{ij}(q_iq_j+p_ip_j),\quad
 V_{ij}=\gamma R_{ij}(q_i p_j+p_i q_j)\ge0,
\]
where R_ij=prod_{k in g excluding i,j}sqrt(v_k). Also gamma<=J_g/2.

**Sharper harmonic-Hellinger inequality.** Let W=C/a. If W>1/2, then
\[
 \boxed{\gamma\le J_g\sqrt{W(1-W)}.}
\]
Indeed give y weight nu_y=c_y/C and put lambda_y=x_y/(x_y+y_y), lambda_bar=sum nu_y lambda_y. (The zero C case is immediate.) Since sum A_y=W sum nu_y/(1-lambda_y)<=1, Jensen gives lambda_bar<=1-W<1/2. Also
\[
 J_g=\gamma\sum\nu_y/\sqrt{\lambda_y(1-\lambda_y)}
 \ge\gamma/\sqrt{\bar\lambda(1-\bar\lambda)}.
\]
The inverse square root of lambda(1-lambda) is convex by composition of a decreasing convex function with a positive concave function. Since u(1-u) is increasing on [0,1/2], the asserted bound follows. The symmetric version holds with C/b.

## 2. Uniform within-group block estimate

We prove for every group size at least two
\[
 \boxed{M_{gg}\succeq (1-J_g)\operatorname{diag}_{i\in g}(d_i).} \tag{1}
\]
For a two-bit group i,j, if both d_i,d_j>=1/2, the absolute scaled off-diagonal is <=J_g from the preceding formula. Otherwise choose i with d=d_i<1/2; orient the whole group so P=P_i=p_j>1/2, put Q=1-P=e, and p=p_i. In general (any group size >=2), from d>=1-PQ/(pP+(1-p)Q) one obtains
\[
 e=1-P\le d,\qquad
 p\le\frac{Q(d-e)}{(1-d)(P-Q)}\le Q,\qquad
 W=\frac{(1-p)(1-d)}{P}\ge1-d>1/2,
\]
where P+Q<=1 and (d-e)/(1-d)<=2P-1<=P-Q. Hence gamma<=J_g sqrt(d(1-d)). For two bits, U_ij<=J_g e<=J_g d and V_ij<=gamma. Since (1-d_i)(1-d_j)=gamma², we have d_j>=1-J_g²d>=1-d. Thus both U and V are <=J_g sqrt(d_i d_j), proving (1).

For a group of size m>=3, let k=m-1. If d_i>=1/2, the absolute off-row sum is bounded by J_g(k+sqrt(k))/2^(k+1)<=J_g d_i. To see the first bound, write u_j=|2p_j-1| and use
\[
 |M_{ij}|\le J_g R_{ij}(1+u_i u_j)/4 .
\]
The sum of products prod_{l!=i,j}sqrt(1-u_l²) is <=k; the sum with the extra factor u_j is <=sqrt(k) by Cauchy, since the sum of its squared terms is the probability of exactly one success for independent Bernoulli(u_j²) bits.

If d_i=d<1/2, use the orientation and bounds above with P=prod_{j!=i}p_j, Q=prod_{j!=i}q_j. Let T=sum_{j!=i}q_j. By AM-GM/Holder and the exactly-one-failure probability,
\[
 Q\le(1-\sqrt P)^2\le7e^2/20,\quad \sqrt Q\le3e/5,\quad
 P/(P-Q)\le5/4,\quad T\le e/P,\quad T\le-\log P<7e/5.
\]
Here e<1/2, and the last bound follows from convexity and log 2<7/10. The positive row sum is
\[
 \sum U_{ij}\le\frac{J_g}{2}\left(\sqrt Q\sum_j\sqrt{q_j}
                      +Q\sum_j\sqrt{Q/q_j}\right)
 \le J_g(961/1600)e^{3/2}.
\]
For k=2, the square-root sums coincide and are <=sqrt(2T)<31sqrt(e)/20, since T=e+Q<=47e/40. Also sqrt(Q)+Q<=31e/40. For k>=3, AM-GM, Cauchy and Maclaurin bound the two terms in parentheses by k^((1-k)/2)T^((k+1)/2)<=T²/3 and k^((3-3k)/2)T^((3k-1)/2)<=T⁴/27, respectively (T<1). Substituting T<7e/5, e<1/2 proves the displayed bound.

The sharper harmonic estimate above gives gamma<=J_g sqrt(1-W), with
\[
 1-W=(d-e+p(1-d))/P\le(d-e)/(P-Q).
\]
Since p_j>=P>1/2, q_i p_j+p_i q_j<=p_j. Consequently
\[
 \left(\sum R_{ij}(q_i p_j+p_i q_j)\right)^2
 \le P\left(\sum_j\sqrt{p_j\prod_{l\ne i,j}q_l}\right)^2\le2Pe.
\]
For k=2 the last square is <=2(p_jq_l+p_lq_j)<=2e. For k>=3 it is <=k²(T/k)^(k-1)<=T²<=e²/P²<=2e. Therefore
\[
 \sum V_{ij}\le J_g\sqrt{(5/2)e(d-e)}.
\]
With z=e/d in [0,1], dividing the sum of the U,V bounds by d gives at most J_g[(3/7)z^(3/2)+sqrt((5/2)z(1-z))], since 961/(1600sqrt(2))<3/7. This bracket is <=1: use z^(3/2)<=z(1+z)/2 and square the positive right side 1-(3/14)z(1+z). The resulting polynomial multiplied by 196 is
\[
 9z^4+18z^3+415z^2-574z+196>0.
\]
Its degree-four Bernstein coefficients on the consecutive thirds of [0,1] have minima 464/9, 67/18, 44/9, respectively; exact calculation in the companion checker below. Thus every absolute off-row sum is <=J_g d_i. The standard symmetric row-bound quadratic form estimate establishes (1).

## 3. Refined cross-block variance budget

The four nonnegative group-mass cross derivative coefficients of [the cross-cancellation theorem, sections 1–2](compatible-three-group-cross-refinement-agent19.md) each lie in [0,1/2] after normalization by sqrt(a_g b_g a_h b_h). In its bit-level signed combination, the sum of the positive probability weights is q_i q_j+p_i p_j and the sum of the negative weights is q_i p_j+p_i q_j. Hence for distinct groups
\[
 |M_{ij}|\le \frac{r_i r_j}{4}(1+|2p_i-1||2p_j-1|).
\]
Write
\[
 S_g=\sum_{i\in g}(2-4v_i)r_i^2/d_i.
\]
After scaling M by diag(d_i^(-1/2)), its cross-block g,h operator norm is <=sqrt(S_g S_h)/4. Indeed the entry bound is a sum of two nonnegative rank-one outer products, and Cauchy on their two norm products gives the stated estimate.

We claim
\[
 \boxed{S_g\le\frac{2t_g}{1+t_h t_l(4t_g-1)}.} \tag{2}
\]
Put w_i=(2-4v_i)r_i², S_0=sum w_i, S_1=sum w_i/d_i^0. We first prove S_0<=1/2 and S_1<=2t_g. For m=2, S_0=2(v_i+v_j)-8v_i v_j<=1/2 by monotonicity on [0,1/4]². Write u=2p_i-1, v=2p_j-1, s=a_g+b_g=(1+uv)/2. Since d_i^0=(s-v_j)/s and d_j^0=(s-v_i)/s, the desired S_1 bound follows from the identity
\[
\begin{split}
32[2(1-s)(s-v_i)(s-v_j)
 -s\{(2-4v_i)v_j(s-v_i)+(2-4v_j)v_i(s-v_j)\}]\\
=(1-u^2)(1-v^2)[(1+uv)(u^2+v^2)+4u^2v^2]\ge0 .
\end{split}
\]
For m>=3, S_0<=2m/4^(m-1)<=3/8. For each i, orient P=max(P_i,Q_i), Q=min(P_i,Q_i), k=m-1>=2 and x=P^(1/k). Holder gives Q<=(1-x)^k, so
\[
 \frac{PQ}{(1-P)^2}
 \le\frac{x^k(1-x)^{k-2}}{(1+x+\cdots+x^{k-1})^2}
 \le 4^{-(k-1)}.
\]
The last step uses x²/(1+x)²<=1/4 and x(1-x)<=1/4. Since d_i^0>=1-P and t_g>=1-P, S_1<=2m 4^(2-m)t_g<=2t_g.

Now d_i>=1-mu_g+mu_g d_i^0. Superadditivity of the weighted harmonic mean (equivalently, concavity and homogeneity; also immediate from Cauchy's inequality) implies
\[
 \begin{split}
 S_g&\le\sum_i\left(\frac{1-\mu_g}{w_i}+\frac{\mu_g}{w_i/d_i^0}\right)^{-1}\\
 &\le\left(\frac{1-\mu_g}{S_0}+\frac{\mu_g}{S_1}\right)^{-1}
 \le\frac{2t_g}{4(1-\mu_g)t_g+\mu_g}.
 \end{split}
\]
Substitute mu_g=1-t_h t_l to obtain (2).

## 4. Exact three-variable completion

In the open parameter cube every t_g is strictly between zero and one. Put kappa_g=1-(alpha_h+alpha_l)/2 and D_g=1+t_h t_l(4t_g-1)>0. By (1), the three scaled diagonal blocks dominate kappa_g I. By (2) and the cross-block bound, the quadratic form in the three block norms is bounded below by the matrix with diagonal kappa_g and off-diagonal -sqrt(S_g S_h)/4. It equals diag(kappa_g+S_g/4)-v v^T with v_g=sqrt(S_g)/2, and is positive definite if
\[
 \sum_g\frac{S_g}{4\kappa_g+S_g}
 \le\sum_g\frac{t_g}{(2-\alpha_h-\alpha_l)D_g+t_g}<1. \tag{3}
\]
All denominators are positive. We prove (3) by an exact low-degree polynomial certificate on the whole cube, not a discretized parameter test.

Let A_g=(2-alpha_h-alpha_l)D_g+t_g. Clearing denominators, the desired strict inequality is
\[
 B=\prod_g A_g-\sum_g t_g\prod_{h\ne g}A_h>0.
\]
Split at t_g=1/2. On each half-cube write t_g=(x_g+epsilon_g)/2, where epsilon_g is zero or one and 0<=x_g<=1; then alpha_g=t_g for epsilon_g=0 and 1-t_g otherwise. By permutation symmetry only four epsilon patterns are needed: 000,001,011,111. The polynomial B has degree at most five in each x_g. If B=sum_beta c_beta x^beta, its tensor degree-(5,5,5) Bernstein coefficient at index a is
\[
 b_a=\sum_{\beta\le a} c_\beta\prod_{j=1}^3
              {\binom{a_j}{\beta_j}}/{\binom5{\beta_j}}.
\]
The 216 coefficients on each of the four representative cubes have these exact minima and zero sets:

| epsilon | min coefficient | zero indices |
|---|---:|---|
| 000 | 49/64 | none |
| 001 | 49/64 | none |
| 011 | 0 | (0,5,5) only |
| 111 | 49/64 | none |

The tensor Bernstein basis is nonnegative, with total one. All coefficients are strictly positive except the indicated corner index, which could be the only nonzero basis function only at x=(0,1,1), corresponding to t=(0,1,1), outside the open cube. Hence B>0 throughout the open cube, including the splitting planes. This proves (3). The positive definite scaled comparison implies positive definiteness of M, so the entropy Hessian is negative definite. Continuity extends joint concavity to the closed cube.

[Exact standard-library certificate](../sims/check_compatible_all_nonsingleton_agent19.py) independently verifies the polynomial identity, all scalar Bernstein minima, and the 864 tensor coefficients using rational arithmetic; local PASS. No external numerical optimization, asymptotics, or parameter grid is a proof premise.

## Scope and next obligations

This closes all nonsingleton compatible three-group geometries, including every (2,2,m) previously missing. The remaining distinct-positive-weight rank-two geometries are compatible ones with a singleton (other group sizes >=2), and incompatible overlap classes (1,1),(1,2). The homogeneous entropy conjecture is not resolved by this heterogeneous subclass theorem. The derivations build on the prior single-merge and cancellation results, and introduce the sharper harmonic-Hellinger inequality and a uniform interpolated variance budget. Independent mathematical review and scoped priority assessment requested.
