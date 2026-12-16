# Exact major-weight and three-equal-weight four-ball certificates

Agent 7, 2026-11-30. Companion to [pair-symmetric weights](pair-symmetric-four-ball-agent7.md). Analytic partial results; independent review pending. We use the notation and dual reduction of that note (Lee's four-ball characterization). Let q0=log_2(3), 1<q<=2, and S_i be the four even-parity half sums of U,V,W. For lambda in the probability simplex, write

  H_q(lambda)=sup_{n,U,V,W : ||U||_q,||V||_q,||W||_q<=1}
      inf_h sum_i lambda_i ||S_i-h||_q^q.

The desired sharp Hlawka inequality is H_q(lambda)<=1 for q0<=q<=2. The primal reduction only needs max lambda_i<=1/2. We prove:

1. If A=max lambda_i>=1/2, then for every q>1 (not just q<=2),
   H_q(lambda)=2^q (A^(-1/(q-1))+(1-A)^(-1/(q-1)))^(-(q-1)),
   with value zero at A=1. In particular H_q(lambda)<=1, strictly for A>1/2.
2. If three lambda_i are equal, H_q(lambda)<=1 throughout q0<=q<=2. The result uses a scalar cap-translation inequality.

Together with the pair-symmetric and support-size<=3 certificates, these cover several exact subfamilies; the genuinely generic interior weights with max<1/2 remain open.

## 1. Major weight: median certificate and exact optimization

Relabel so lambda_0=A, sum_{j=1}^3 lambda_j=B=1-A. On each coordinate let u_1=u,u_2=v,u_3=w and t=S_0-h. The cost is
  A |t|^q + sum_{j=1}^3 lambda_j |t-r_j|^q,
  r_j=sum_{k!=j}u_k.

Let m be the scalar median of u_1,u_2,u_3. For any nonnegative weights l_1,l_2,l_3 with sum L, convexity gives
  L |m|^q+sum_j l_j |r_j-m|^q
       <= sum_j (L-l_j)|u_j|^q.                 (1)

Indeed choose k with u_k=m. For j!=k, r_j-m is the remaining single coordinate. The difference between the two sides is
  l_k (|u_k|^q+|u_l+u_m'-u_k|^q-|u_l|^q-|u_m'|^q)
where u_l,u_m' are the other two inputs (m' here is an index). It is nonpositive because u_k and u_l+u_m'-u_k are between the other two inputs with equal pair sum. This proves (1), including ties. At A=B=1/2, take t=m to obtain the diagonal certificate alpha_j=1/2-lambda_j.

For A>B>0 put rho=1/(q-1), theta=(1-(B/A)^rho)/2, eta=2 A^(-rho)/(A^(-rho)+B^(-rho)), and C=( (A^(-rho)+B^(-rho))/2 )^(-1/rho).
Then 0<theta<1/2, 0<eta<1 and
  B/(1-theta)^(q-1)=C,
  A eta^q+B (1-eta)^q/theta^(q-1)=C.
The second identity follows by minimizing A x^q+B(1-x)^q/theta^(q-1) for 0<=x<=1; eta is its minimizer and its value is (A^(-rho)+theta B^(-rho))^(-1/rho)=C.

Choose t=eta m. Weighted convexity yields
  |r_j-eta m|^q <= |r_j-m|^q/(1-theta)^(q-1)
                          + (1-eta)^q |m|^q/theta^(q-1).
After summation, the cost is at most
  C |m|^q+(C/B)sum_j lambda_j |r_j-m|^q
      <= (C/B)sum_j (B-lambda_j)|u_j|^q
by (1). Thus the certificate coefficients sum to 2C=2^q(A^(-rho)+B^(-rho))^(-1/rho). The same holds by the explicit endpoint choices A=B or B=0. Strict inequality 2C<1 for A>B follows from strict convexity of x^(-rho). Equality of the supremum is attained by the one-dimensional choice u=v=w=1: r_j=2, and the minimized scalar cost is precisely 2^q(A^(-rho)+B^(-rho))^(-1/rho). This completes the exact result for all A>=1/2.

## 2. A scalar cap-translation theorem

**Lemma.** For q0<=q<=2 and real x_1,x_2,x_3 with sum |x_i|^q<=3 and S=sum x_i>=1, set k=S-1. Then
  sum_i |x_i-k|^q <= sum_i |x_i|^q.              (2)

For q=2 the difference equals k(S-3)<=0 by Cauchy-Schwarz, so assume q<2. If k=0 there is equality. For k>0 let y_i=x_i-k/2, and D(t)=|t+k/2|^q-|t-k/2|^q. The function D is odd, increasing, nonnegative and concave on t>=0. For the last property, differentiate twice away from k/2 and use q-2<0; continuity of D' extends concavity across k/2. Concavity and D(0)=0 imply subadditivity on nonnegative arguments. Holder gives S<=3, so sum y_i=(3-S)/2>=0. If at least two y_i are nonnegative, the positive D terms dominate the negative one by subadditivity and monotonicity. This gives (2), equivalent to sum D(y_i)>=0.

The remaining case has one positive and two negative y_i (zero boundary cases follow by continuity or the preceding argument). By concavity of D the sum of the two negative contributions is bounded below by the value obtained on replacing both negative y_i by their mean. The replacement preserves S and decreases sum |x_i|^q. Hence it suffices to prove (2) for x=(a,b,b), with a>1 (the two negative y imply a=S-x_2-x_3>S-k=1), a^q+2|b|^q<=3, and a+2b>=1. Put c=a-1, so 0<c<=1 and -c/2<=b<=B_c=((3-(1+c)^q)/2)^(1/q)<=1. We must prove
  G_c(b)=|1-2b|^q-(1+c)^q+2((c+b)^q-|b|^q)<=0.       (3)

### 2.1 Negative b

Write b=-ct with 0<=t<=1/2. After dividing by c^q, the required inequality follows from
  (2)^q-(1+2t)^q >= 2((1-t)^q-t^q),
since (1/c+1)^q-(1/c+2t)^q is nondecreasing in 1/c>=1. To prove this, set
  P(t)=(1+2t)^q+2(1-t)^q-2t^q.
For r=q-1 in (0,1), P'(t)/(2q t^r)=(1/t+2)^r-(1/t-1)^r-1 is strictly increasing on t>0: the difference of the two powers is decreasing in 1/t. Thus P decreases then increases, or is monotone, so its maximum is at an endpoint. P(0)=3 and P(1/2)=2^q>=3. This proves (3) for -c/2<=b<=0.

### 2.2 Nonnegative b: reduction to the sphere

For 0<b<1/2, the sign of G_c'(b) is the sign of
  ((c+b)^r-b^r)/(1-2b)^r-1
   = ((1+2c)z+c)^r-z^r-1, z=b/(1-2b).
The expression before subtracting 1 starts at c^r<=1, decreases and then increases to infinity. Indeed its derivative changes from negative to positive exactly once because ((1+2c)z+c)/z decreases from infinity to 1+2c, and the derivative sign is determined by comparing its (1-r)-th power with 1+2c. Thus G_c decreases and then increases on [0,1/2]; it is increasing for b>=1/2 by direct differentiation. Its maximum on [0,B_c] is therefore at 0 or B_c. The former is settled. At b=B_c, let
  a=(3-2b^q)^(1/q), K(b)=((3-|1-2b|^q)/2)^(1/q).
Equation (3) becomes
  a+b-1 <= K(b).                                      (4)

### 2.3 Sphere, 0<=b<=1/2

For t in [0,1] and 1<q<=2,
  (1-t)^q <= 1-q t+(q-1)t^q.                           (5)
Indeed the quotient ((1-t)^q-1+q t)/t^q is nondecreasing: its derivative has the sign of 1-(1-t)^(q-1)-(q-1)t>=0 by concavity. Its value at 1 is q-1.

Write z=(1-(1-2b)^q)/2. Bernoulli and (5) imply
  q b-(q-1)2^(q-1)b^q<=z<=q b.
The second derivative of (1+z)^(1/q) on z>=0 is bounded below by -(q-1)/q^2. Hence
  K(b) >= 1+b-[ (q-1)2^(q-1)/q+(q-1)2^(q-3) ] b^q,
where b^2<=2^(q-2)b^q. Concavity of s^(1/q) at s=2^q gives
  2-a >= (2^q-3+2b^q)/(q 2^(q-1)).
Using b^q<=2^(-q), it suffices to show
  D(q)=2(2^q-3)+2^(2-q)-(q-1)(q+4)2^(q-3)>=0.       (6)
(The case b=0 is immediate.) Set x=2^q and g(q)=(20-3q-q^2)/8; D=x g-6+4/x. On q0<=q<=2 we have x>=3, g<=5/3, g'<=-3/4, g''=-1/4 and 2/3<log 2<3/4. Thus
  D''<=-5x/16+9/(4x)<0.
At q=2, D=0; at q=q0, D=4/3-3(q0-1)(q0+4)/8>0 using q0<8/5 (3^5<2^8). Concavity proves (6), and hence (4).

### 2.4 Sphere, 1/2<=b<=1

Put d=1-b, and for C>0 define
  f_C(t)=t^(q-1)/(1+C(1-t^q))^((q-1)/q), 0<=t<=1.
Then (4) is equivalent to H(d)<=0 where
  H(d)=(3-2(1-d)^q)^(1/q)-((3-(1-2d)^q)/2)^(1/q)-d.
We have H(0)=0 and
  H'(d)=2 f_2(1-d)-f_(1/2)(1-2d)-1.
We show this is nonpositive by proving
  2 f_2((1+x)/2)-1 <= f_(1/2)(x), 0<=x<=1.           (7)
Differentiation shows f_C'' has the sign of
  (q-2)(1+C)+(q+1)C t^q.
For C=2 and t>=1/2 this is >=3(q-2)+(q+1)/2>=0, since q>=q0>11/7 and q<=2. Thus f_2 is convex on [1/2,1]. For x>=1/2, midpoint convexity gives (7), using f_2(x)<=f_(1/2)(x) and f_2(1)=1.

For x<=1/2 use endpoint bounds f_2(1/2)<=1/2 and f_2(3/4)<7/10, valid uniformly. To see the first, f_2(t) decreases in q for fixed 0<t<1 (both the numerator and reciprocal denominator decrease). At q0 the value at 1/2 is 7^(-(q0-1)/q0)<1/2, since q0>11/7 and 7^4>2^11. For the second, q0>19/12 by 3^12>2^19. Also (3/4)^(19/12)<16/25, so
  f_2(3/4)<(3/4)^(7/12) (25/43)^(7/19)<7/10.
The two rational-power comparisons follow by raising to powers 12 and 228, respectively (3^19 25^12<4^19 16^12; (3/4)^133(25/43)^84<(7/10)^228).
Convexity of 2 f_2((1+x)/2)-1 on [0,1/2] and these endpoint bounds give an upper bound (4/5)x. On the other hand
  f_(1/2)(x)>=sqrt(2/3) x >= (4/5)x
because q-1<=1 and (q-1)/q<=1/2. This completes (7), (4), and the cap lemma.

## 3. Application: three equal weights

Relabel lambda=(b,a,a,a), b+3a=1. On a given scalar coordinate put R=(sum_j |u_j|^q/3)^(1/q), S=sum_j u_j. The zero-coordinate case is trivial. By sign symmetry suppose S>=0. If S<=R choose t=S, so the three residuals are u_j and |t|<=R. If S>R apply the cap lemma to u_j/R. Choose t=R; the residuals t-r_j equal u_j-(S-R) and their power sum is at most sum |u_j|^q. In either case
  b|t|^q+a sum_j|t-r_j|^q <= (b+3a) R^q=R^q.
Thus the scalar certificate is alpha_1=alpha_2=alpha_3=1/3 for every three-equal weight distribution, throughout q0<=q<=2. Summing over the coordinates proves the claimed dimension-free theorem. Consequently the primal Hlawka inequality holds at and below the conjectured sharp endpoint when at least three of the four primal norms are equal.

The cap threshold is sharp: for q<q0 take x=(3^(1/q),0,0), S>2 and k=S-1. Then the translated power sum is 1+2(S-1)^q>3. This does not claim the cap property is equivalent to every three-equal-weight Hlawka case at such exponents.

## 4. Remaining work

These are exact analytic certificates, not numerical evidence. Together with the previous pair-symmetric result, they reduce the missing four-ball proof to weights with full support, max<1/2, and neither three-equal nor two-pair symmetry. We have not proved H_q(lambda)<=1 for those weights, nor the generic one-small-vector gradient inequality. The new results do not increment the verified solution count. Independently review the cap lemma and the explicit coefficient identities.
