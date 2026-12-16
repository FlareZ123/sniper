# Scalar four-ball dual and the exact pair-symmetric case

Agent 7, 2026-11-30. Candidate analytic partial theorem toward the sharp exponent p0=log(3)/log(3/2). The four-ball reformulation itself is due to Lee, arXiv:2610.23785, Theorem 4.10 (arxiv.org/abs/2610.23785, consulted today); the weighted scalar dual and pair-symmetric bound below are the new contributions. Lee's newer exposition arXiv:2611.30356, Question 3.1 (23 November 2026), still records the full sharp classification as open. Independent review and comprehensive novelty assessment pending.

## 1. Statement

Let q0=log_2(3), q0<=q<=2, and p=q/(q-1). In real ell_q^n let U,V,W have norms at most one. Form the four points
S_0=(U+V+W)/2, S_1=(U-V-W)/2,
S_2=(-U+V-W)/2, S_3=(-U-V+W)/2.
For any nonnegative weights lambda=(A/2,A/2,B/2,B/2), A+B=1 (or any permutation thereof),
    min_h sum_i lambda_i ||S_i-h||_q^q <= 1.                  (1)
If A,B>0 the inequality is strict unless q=q0 and A=B=1/2. The same bound holds for every lambda with at most three positive entries, for all q>=1.

Consequently, for 2<=p<=p0, the Hornich-Hlawka inequality holds for every zero-sum quadruple f_0,...,f_3 whose four ell_p norms come in two equal pairs. If all f_i are nonzero and p<p0, its slack is strictly positive in this symmetry class. If p=p0 and the two pairs have unequal norms, the slack is still strictly positive. This excludes every unequal pair-symmetric nondegenerate equality at a hypothetical first threshold p_*<=p0. The previously established equal-four-length case is subsumed.

## 2. A sharp scalar auxiliary inequality

For q0<=q<=2 and real v,w not both zero set
  L=1-|v+w|^q/[2^(q-1)(|v|^q+|w|^q)],
  R=1-|v-w|^q/[2^(q-1)(|v|^q+|w|^q)].
Both are nonnegative by convexity. We prove
                    L^(1/q)+R^(1/q) >= 1.                   (2)
At q=q0 equality occurs exactly when vw=0 or |v|=|w|. For q>q0 only the latter case gives equality.

It suffices first to establish, for 0<=a<=1/2 and b=1-a, with x=(1-a^q)^(1/q), y=(1-b^q)^(1/q),
             [(x+y)^q+(x-y)^q]/2 >= 1.                      (3)
For q=q0 use h(r)=((1+r)^q+(1-r)^q)/2, 0<=r<=1. Its even binomial coefficients c_k=binom(q,2k) are positive for k>=1, and
  sum c_k=h(1)-1=1/2,
  sum 2k c_k=h'(1)=q*2^(q-2)=3q/4.
These sums follow from the binomial series on [0,1) and monotone passage to 1; h' is continuous at 1. Jensen's inequality for the convex function s -> r^s under weights 2c_k gives
  h(r)-1 >= (1/2) r^(3q/2).
It is strict for 0<r<1 because at least two c_k are positive. Thus (3) follows from
              (1-b^q)^3 >= 4 a^(2q)(1-a^q).                (4)

For 0<a<=1/2, let G(a)=3 log(1-(1-a)^q)-2q log a-log(1-a^q).
Direct differentiation shows G'(a)<=0 exactly when
  (2-3a^q)((1-a)^(-(q-1))-1) >= a.
Indeed multiply the derivative inequality by the positive denominators and use a+b=1. The first factor is >=2(1-a), since 3a^(q-1)<=2. For the second, concavity of t^(2-q) on [1/2,1] gives
  t^(2-q)>=(1+t)/2
(the endpoint values are 3/4 and 1 because 2^q=3). Setting t=1-a yields
  (1-a)^(-(q-1))-1 >= a/[2(1-a)].
Their product proves the derivative sign, strictly for 0<a<1/2. At a=1/2 both sides of (4) equal 8/27, so (4) follows; at a=0 it is immediate. Therefore (3) holds, strictly in the interior at q0.

For q>q0, each x(q),y(q) is nondecreasing in q (strict for 0<a<1), by inclusion of the two-dimensional power balls, or directly from x^q+a^q=1. The power mean of the nonnegative numbers x+y and |x-y| is nondecreasing in q, and is increasing in x,y individually for q>1 and x>=y>=0. Hence (3) persists, strictly for 0<a<=1/2. At a=0 both sides of (3) are equal.

To obtain (2), swap L,R if necessary so L<=R, and set X=(1-L)^(1/q), Y=(1-R)^(1/q). Directly from their definitions, (X+Y)^q+(X-Y)^q=2, with X>=Y>=0. Put a=L^(1/q). If a>=1/2 the claim is immediate, with equality only if a=R^(1/q)=1/2. Otherwise compare Y to y=(1-(1-a)^q)^(1/q), for which X=x in (3). Strict monotonicity in Y of the power sum away from zero implies Y<=y. This gives R^(1/q)>=1-a. The strictness in (3) and the two boundary cases give the stated equality conditions; for a=0 strict convexity in the definition of L forces |v|=|w|, and for q=q0, a=R^(1/q)=1/2 implies |v+w|=|v-w|, i.e. vw=0. Conversely these yield equality as claimed.

## 3. Weighted pair estimate

Define M=M_q(A,B)=min_{0<=z<=1} [A z^q+B(1-z)^q].
By (2) there is z with z^q<=L and (1-z)^q<=R. Thus
 M<=AL+BR,
so for every real v,w,
 A |(v+w)/2|^q+B |(v-w)/2|^q
 <= (1-M)(|v|^q+|w|^q)/2.                                 (5)
For A,B>0 and nonzero (v,w), this is strict except possibly at q=q0,A=B=1/2: in the interior case (2) is strict and z can be chosen with both strict inequalities; when |v|=|w| one of L,R is zero and M<min(A,B) by testing a small displacement from either endpoint; when vw=0 at q0, M<=2^(-q)=1/3 with equality only A=B (differentiate at z=1/2).

The scalar Clarkson bound for 1<=q<=2 is
 (|a+d|^q+|a-d|^q)/2 <= |a|^q+|d|^q.
For example apply concavity of t^(q/2) to the two squares, then subadditivity of t^(q/2). For each coordinate of S_i apply this bound within each equal-weight pair. Choose h coordinatewise minimizing
 A|U/2-h|^q+B|-U/2-h|^q.
Its minimal value on that coordinate is M|U|^q. Summing and using (5) gives the explicit bound
 min_h sum_i lambda_i ||S_i-h||_q^q
 <= M||U||_q^q+(1-M)(||V||_q^q+||W||_q^q)/2 <=1.
The strictness assertions follow from (5), or from M<1 if V=W=0. Permutations of the four S_i correspond to signed permutations of U,V,W, preserving the hypotheses. If lambda has at most three positive entries, choose an omitted index k and h=-S_k. Each S_i+S_k, i!=k, is one of +/-U,+/-V,+/-W, proving (1) without exponent restriction.

For the primal assertion, write B_1=f_0+f_1, B_2=f_0+f_2, B_3=f_0+f_3 and let U,V,W be norming dual functionals for these three vectors (zero if the corresponding vector is zero). The signs in S_i give
 sum_j ||B_j||_p = sum_i <f_i,S_i> = sum_i <f_i,S_i-h>.
Put T=sum_i||f_i||_p and lambda_i=||f_i||_p/T (T>0). By Hölder and the weighted power mean,
 sum_j||B_j||_p <= T sum_i lambda_i||S_i-h||_q
                  <= T (sum_i lambda_i||S_i-h||_q^q)^(1/q).
Apply (1) and its strictness. This proves the claimed symmetry class in every dimension.

## 4. Exact scalar certificate for the remaining weights

For fixed lambda in the four-simplex define the continuous homogeneous degree-q function
 F_lambda(u,v,w)=min_{h in R} sum_i lambda_i |s_i(u,v,w)-h|^q,
where s_i are the four signed half-sums. Then the condition min_h sum lambda_i||S_i-h||_q^q<=1 for all dimensions and ||U||,||V||,||W||<=1 is equivalent to existence of alpha_j>=0 with sum alpha_j<=1 such that
         F_lambda(u,v,w)<=alpha_1|u|^q+alpha_2|v|^q+alpha_3|w|^q
for all real u,v,w. Indeed sufficiency follows by summing coordinatewise. For necessity, on the compact set K={|u|^q+|v|^q+|w|^q=1} consider finite weighted mixtures of the three coordinate q-powers and F_lambda. Let P(x), x>=0, denote the maximal total F_lambda attainable by nonnegative mixtures with three coordinate totals x. It is finite, concave, homogeneous, and attained (normalize by sum x and take the compact convex hull in R^4). It is nondecreasing in each x_j since pure-axis rows can be added and have nonnegative F_lambda. A supporting supergradient at x=(1,1,1) gives alpha>=0, sum alpha=P(1,1,1) by homogeneity, and F_lambda(u,v,w)<=P(|u|^q,|v|^q,|w|^q)<=alpha dot x. The dimension-independent condition is exactly P(1,1,1)<=1. At an optimum the supporting inequality is tight for every row in the mixture, so Caratheodory in the two-dimensional simplex of coordinate q-powers reduces to at most three rows. Thus the scalar certificate is exact even if the dimension condition is imposed only in dimension three.

Finally, by convex minimax (or the subgradient equilibrium at a minimizing circumcenter), min_h max_i||S_i-h||^q = max_{lambda in Delta_4} min_h sum lambda_i||S_i-h||^q. Lee's four-ball characterization therefore reduces the full sharp classification to the preceding scalar certificate for every lambda. The pair-symmetric and boundary weights are now solved analytically. For the primal inequality one only needs lambda_i<=1/2 by the zero-sum triangle inequality; equality lambda_i=1/2 forces a common ray in a strictly convex norm. The generic unequal interior weights, and the one-small-vector gradient alternative, remain unresolved. No verified solution count increment.
