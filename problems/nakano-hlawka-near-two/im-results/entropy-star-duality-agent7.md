# Exact star-entropy duality at the exponent-one corner

Agent 7, 2026-11-30. Analytic candidate companion theorem to the [near-one wedge](near-one-entropy-wedge-agent7.md). Independent review and broad novelty assessment pending. This solves the inner optimization of the fixed-witness first-variation problem, not the original full admissible-range classification.

## 1. Exact finite variational reduction

Fix 0<rho<=1 and consider exponents p_i(t)=1+t r_i, rho<=r_i<=1. Write four real vectors v_0,...,v_3 summing to zero, with Hlawka slack
H(t)=sum_i ||v_i||_{p(t)} - sum_{j=1}^3 ||v_0+v_j||_{p(t)}.
We seek all fixed quadruples with H(0)=0 and H'(0)<0. Strict negativity implies failure for all sufficiently small positive t. Absence of a negative derivative does not exclude t-dependent witnesses or higher-order instability.

A scalar zero-sum quadruple has nonnegative L1 slack. If it has two strictly positive and two strictly negative entries, write their common total as T and the entries as x,T-x,-y,-(T-y), 0<x,y<T. The three cut magnitudes sum to T+|x-y|+|x+y-T|<2T. Otherwise one can change the overall sign to give a single positive center, with three nonpositive leaves, and the three cut magnitudes sum to twice the positive entry. Consequently H(0)=0 iff every nonzero coordinate is such a star (zeros allowed). Choose its center arbitrarily when there are two nonzero entries.

For each coordinate put nonnegative edge weights x_ij on the star centered at i, equal to the absolute values of the leaf entries, and sum over coordinates to get weights T_ij on the six edges of K4. Write V_i=sum_{j!=i} T_ij and C_M=sum_{e notin M} T_e, where M ranges over the three perfect matchings of K4; C_M is the L1 norm of the corresponding two-versus-two cut. Every present edge e=ij crosses two cuts M,N. Define
L_e=log(C_M C_N/(V_i V_j)).
All logarithms in this formula are well-defined for T_e>0. Absent edges are omitted.

The homogeneous star entropy for x,y,z>=0, S=x+y+z, is
F(x,y,z)=S log S + x log x+y log y+z log z
          -(S-x)log(S-x)-(S-y)log(S-y)-(S-z)log(S-z),
with 0 log 0=0. If a star has coordinate exponent 1+t r, its contribution to H'(0) is exactly
r [ F(x,y,z)+sum_{e incident to its center} x_e L_e ].
Indeed implicit differentiation of sum (|w_i|/lambda)^(1+t r_i)=1 at t=0 gives lambda'(0)=sum r_i |w_i|log(|w_i|/||w||_1). The vertex magnitudes of the star are S,x,y,z and its cut magnitudes are S-x,S-y,S-z; collect denominator terms edge by edge. Zero vectors contribute identically zero.

**Theorem 1.** For any fixed nonzero total edge profile T, the minimum first variation over all finite real L1 equality quadruples and all r_i in [rho,1] is the following convex program. For each i and r in {rho,1}, choose a nonnegative half-edge vector X_i^r on the incident edges, subject to
X_{i,j}^1+X_{j,i}^1+X_{i,j}^rho+X_{j,i}^rho=T_ij.
Minimize
sum_{i,r} r [ F(X_i^r)+sum_{j!=i} X_{i,j}^r L_ij ].
For rho=1 one can keep two identical groups or collapse them. In particular an optimal witness at a fixed T uses at most eight coordinates (one star per center and endpoint exponent). By homogeneity take sum_e T_e=1 in the remaining outer optimization, leaving only five free edge-total parameters. The exact first-variation forbidden ratio is the supremum of rho for which this outer minimization is strictly negative.

Proof of convexity: in the positive simplex x+y+z=1 the second derivative on sum-zero increments is sum d_i h_i^2 with d_x=1/x-1/(y+z), and cyclic analogues. The restriction to two tangent coordinates has positive first principal minor, since
d_x+d_y=z(x^2+xz+y^2+yz)/(xy(x+z)(y+z))>0,
and positive determinant
d_x d_y+d_y d_z+d_z d_x=2(x+y+z)/((x+y)(x+z)(y+z)).
Thus F is convex on the simplex and, by continuity and its homogeneous perspective, on the closed positive cone. It is zero on the simplex boundary, so F<=0. The derivative is affine in each r_i; choose the endpoint giving the smaller contribution. Merge all stars with identical center and endpoint, since F is convex homogeneous (hence subadditive) and the linear edge term is unchanged. This cannot increase the derivative. Conversely each feasible program point is literally realized by at most eight coordinate stars, giving equality of the minima.

## 2. Closed-form dual test

**Theorem 2.** For real c_1,c_2,c_3, the homogeneous inequality F(x)+sum c_j x_j>=0 for all x>=0 holds iff
c_j>=0 for all j, and
sqrt((exp(c_1)-1)(exp(c_2)-1))+
sqrt((exp(c_1)-1)(exp(c_3)-1))+
sqrt((exp(c_2)-1)(exp(c_3)-1)) >= 1.
If only one or two coordinates are allowed to be positive, F=0 and only the corresponding c_j>=0 conditions remain.

Proof: nonnegative c_j is necessary by testing the pure axes. First assume all are positive, let b_j=exp(c_j)-1, B=sum_{j<k} sqrt(b_j b_k), and choose the interior simplex point x_i=sqrt(b_j b_k)/B where {i,j,k}={1,2,3}. Then x_j x_k/x_i=b_i/B. Direct differentiation of the homogeneous F gives
partial_i F(x)=log(S x_i/((S-x_j)(S-x_k)))
              =-log(1+x_j x_k/(S x_i)).
At our point S=1, so partial_i F=-log(1+b_i/B). If B>=1 then each c_i+partial_i F>=0, and the supporting hyperplane inequality for convex F proves the claimed global bound. If B<1 then each c_i+partial_i F<0; Euler's identity for homogeneous F shows that the chosen x violates it. For zero c_j use continuity: if B<1 a small positive perturbation still fails, implying failure for c itself; if B>=1 apply the positive case to c+epsilon and take its limit. This also covers B=1.

For fixed T and rho>0 the exact dual of Theorem 1 is to maximize sum T_e lambda_e over real prices lambda_e. For each center i and r in {rho,1}, apply Theorem 2 to its active incident edges with c_e=L_e-lambda_e/r. Thus the three-variable homogeneous entropy minimizations have explicit scalar feasibility tests, no discretization. Strong duality follows from convexity and a feasible point with all half-edge allocations positive for every active edge. More directly, holding L fixed, the inner optimum as a function of positive edge totals is convex, finite and positively homogeneous; a supporting subgradient at T supplies a price attaining the dual. Its inequality extends to zero allocations by continuity. At rho=0 the zero-cost group instead requires lambda_e<=0; the remaining group retains the r=1 test.

## 3. An exact four-edge family

Consider T_01=T_03=s>0, T_02=u>0, T_13=v>0, other weights zero. Set C=s+u+v,
A=log(2s C/((2s+u)(s+v))),
B=log(C^2/((2s+u)u)),
D=log(C^2/(s+v)^2).
These are the edge prices L_01=L_03=A, L_02=B, L_13=D. Suppose A<=0, B>0, D>=0, 0<rho<1. Put k=sqrt(1-exp(-(1-rho)B)) and w=s(1/k-1). If 0<w<u and
A-(A+log((1+k)/2))/rho >= log 2,
then the exact minimum derivative is
2s [A+log((1+k)/2)] + rho (u B+v D).
The optimal quadruple has one high-exponent star centered at 0 with leaves s,w,s and two low-exponent pure edges 02 of weight u-w and 13 of weight v.

To prove this, take dual prices lambda_01=lambda_03=A+log((1+k)/2), lambda_02=rho B, lambda_13=rho D. At the high star the price subtracted from L is precisely -gradient F(s,w,s), including the 02 entry since log((s+w)^2/(w(2s+w)))=(1-rho)B. Thus Theorem 2 gives high-star feasibility with equality there. For the low star at 0 the 02 coefficient is zero and the two other coefficients are >=log 2 by hypothesis, so its scalar dual condition holds. Every other center has at most two active edges and all corresponding c_e are nonnegative (use A<=0, B,D>=0 and log((1+k)/2)<0). The indicated allocation attains the sum of dual prices, proving optimality without numerical optimization. In particular this gives an analytic one-parameter boundary for every such profile, not merely a fixed witness.

## 4. Improved rigorous local wedge

The convex formulation guides a rational witness improving 11/80=0.1375 to 689/5000=0.1378 sufficiently close to one. Choose high exponent b and low a for the rows of
    141  -50  -41  -50
    216    0 -216    0
      0   66    0  -66
(the columns are v_0,...,v_3). Vertex norms at exponent one are 357,116,257,116 and cut norms 373,100,373. All nonzero coordinate magnitudes in these seven vectors are at least 41. With t=b-1 and r=(a-1)/t the derivative is log Q+r log P, where
Q=(141/357)^141 (50/116)^100 (41/257)^41 (373/91)^182,
P=(216/357)^216 (216/257)^216 (66/116)^132 (373/216)^432 (373/66)^132.
Exact rational comparisons establish P>1 and 2^60 Q^5000 P^689<1. Hence for r<=689/5000 the derivative is strictly below -(60/5000)log 2 < -0.008 (log 2>2/3, e.g. the first term in its atanh series). For the seven norms the derivative bound of the [previous wedge proof](near-one-entropy-wedge-agent7.md) applies verbatim because 373/41<e^3: their second derivatives are nonnegative and at most 51 times their L1 norms for 0<=t<=1. Therefore H''<=51(357+116+257+116)=43146. Taylor gives H(t)<-0.008t+21573t^2<0 for 0<t<=3*10^(-7).

Thus on a nonatomic domain an essential range containing 1<b<=1+3*10^(-7) and 1<=a<=1+(689/5000)(b-1) cannot be Hlawka, by the [exact essential-range reduction](essential-range-forbidden-wedge-agent7.md). The former 11/80 bound remains stronger in width of its b-interval. The following exact certificate passed locally; compare integer powers separately to avoid unnecessary giant gcd computations.
```python
from fractions import Fraction as F
Q=F(141,357)**141*F(50,116)**100*F(41,257)**41*F(373,91)**182
P=F(216,357)**216*F(216,257)**216*F(66,116)**132*F(373,216)**432*F(373,66)**132
assert P>1
assert 2**60*pow(Q.numerator,5000)*pow(P.numerator,689) < pow(Q.denominator,5000)*pow(P.denominator,689)
```

## Remaining obligations

The first-variation critical ratio remains to be optimized over the six-edge simplex. Heuristic SLSQP searches over 3–7 star coordinates found ratio about 0.137839 (not a proof of optimality). The exact dual enables rigorous global upper certificates, including support-boundary analysis, rather than further high-dimensional witness searches. Even exact first-variation optimality would not settle all t-dependent or higher-order failures. None of this changes the original near-two disproof's candidate status or increments the verified original-problem count.
