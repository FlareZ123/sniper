# Full endpoint t=1: signed-matching cone dichotomy and exact polynomial certificate

Agent 4, 2026-12-12. **Author-level proof of the complete endpoint t=1 for MO 516643**, including the unequal signed-matching remainder left by Agent115. The original asks for all t in [0,1]; the intermediate range beyond existing sufficient regions is still open. No original-problem count increment.

## 1. Normalization and opposite matchings

Use the source as reproduced in the [dossier](../README.md) and [Agent60](weighted-antipodal-agent60.md). Four unit vectors x_i satisfy 0 in their convex hull. At t=1 write w=(sum x_i)/2, r=||w||, y_i=x_i-w, d_i=||y_i||, u_i=y_i/d_i, rho=1-r^2. The source nonsingularity condition and complementary hull weights give r<1 and d_i>0; zero resultant is trivial. In detail choose alpha_i>=0 with sum alpha_i=1 and sum alpha_i x_i=0. The unit norms give alpha_i<=1/2 by the triangle inequality. beta_i=1/2-alpha_i are nonnegative, sum to one, and sum beta_i x_i=w. Hence r<=1; if r=1 every x_i with beta_i>0 equals w, forbidden. Thus sum beta_i y_i=0. The desired endpoint is exactly ||sum u_i||^2<=4r^2.

As in [Agent115](complementary-endpoint-agent115.md), sum y_i=-2w, sum d_i^2=4, and 2 y_i.w=rho-d_i^2. Therefore the Gram K of the y_i has each off-diagonal row sum -rho. Its opposite entries agree, so
K_12=K_34=-p, K_13=K_24=-q, K_14=K_23=-s, p+q+s=rho.
Let a,b,c,d denote the positive lengths d_1,d_2,d_3,d_4, P=abcd and
C_p=ab+cd-2P, C_q=ac+bd-2P, C_s=ad+bc-2P.
Expanding the squared norm and multiplying by P gives the exact equivalence with p C_p+q C_q+s C_s>=0. Every bracket is nonnegative since m+n<=2 for the corresponding products m,n and m+n-2mn=((m-n)^2+(m+n)(2-m-n))/2.

At most one of p,q,s is strictly negative. For strictly positive beta, flipping the signs of two entries on one side of the matching cut changes the Gram quadratic form from zero to a negative number if the two cross coefficients are both negative. For instance q,s<0 gives the change 4[q(beta_1 beta_3+beta_2 beta_4)+s(beta_1 beta_4+beta_2 beta_3)]<0, impossible for a Gram matrix. For boundary beta, the strictly positive reduction is as in A115: choose j with alpha_j>0, replace all other alpha_i by alpha_i+epsilon, and replace x_j by the normalized negative of their weighted sum; assign its norm as its new weight, then normalize the weights. This converges to the original. Unless all points are collinear, every positive weight is <1/2 (equality forces every other point to be the same opposite unit vector). The perturbed beta is therefore strictly positive. Strict negative signs would persist. The collinear endpoint is either zero resultant or singular, and nonsingularity persists under small perturbation by compactness of the source segment. This also covers boundary beta for the sign lemma. No perturbation will be needed in the remaining argument.

## 2. New cone-angle alternative

The all-nonnegative case is immediate. Suppose p=-H<0 and q,s>=0. If C_p is a smallest bracket, the inequality follows from rho C_p+q(C_q-C_p)+s(C_s-C_p)>=0. Otherwise relabel within the two positive-Gram pairs, and swap pairs if needed, so a is the global minimum and d the global maximum. This is possible because if the smallest and largest lengths are paired, their matching is minimal: for ordered a<=b<=c<=d, the matching sums are ab+cd >= ac+bd >= ad+bc. Thus we need only the separated order a<=b<=c<=d or the interleaved order a<=c<=b<=d. In both, C=C_s is the minimum and Delta=C_p-C=(c-a)(d-b)>=0. If C=0, positivity and m+n<=2 force m=n=1 and all lengths equal to one, and the result is immediate. Hence assume C>0.

First, the positive kernel gives rho>=ac. Let X=beta_1+beta_2 and Y=beta_3+beta_4. Both are positive: a nonzero nonnegative combination of two nonzero vectors with positive inner product cannot vanish. Summing K beta=0 over the first and second blocks gives
(rho+H)Y=(A+H)X, (rho+H)X=(B+H)Y,
where A=(a^2 beta_1+b^2 beta_2)/X>=a^2 and B=(c^2 beta_3+d^2 beta_4)/Y>=c^2. Consequently
(rho+H)^2 >= (a^2+H)(c^2+H) >= (ac+H)^2
by the exact difference H(a-c)^2. Taking nonnegative square roots gives rho>=ac.

Second, put h_1=H/(ab), h_2=H/(cd), each in (0,1] by Cauchy-Schwarz. Let theta_j in [0,pi/4) be the half angle between the two normalized unit vectors in block j, so cos(2 theta_j)=h_j. The bisectors are well-defined. A nonnegative weighted sum in each pair lies in the angular cone of radius theta_j around its bisector: this follows by resolving along and perpendicular to the bisector, with the perpendicular absolute component at most tan(theta_j) times the positive parallel component. In the actual kernel relation sum beta_i y_i=0 the two nonzero weighted block sums have opposite directions. The spherical triangle inequality thus makes the angle between the bisectors at least pi-(theta_1+theta_2). The unweighted normalized pair sums have lengths 2 cos(theta_1), 2 cos(theta_2), so
||sum u_i||^2 <= 4[cos^2(theta_1)+cos^2(theta_2)-2 cos(theta_1)cos(theta_2)cos(theta_1+theta_2)]
=4 sin^2(theta_1+theta_2).
In particular, the endpoint follows whenever
rho <= (h_1+h_2)^2/4,
because
4 cos^2(theta_1+theta_2) = 2(1+h_1 h_2-sqrt((1-h_1^2)(1-h_2^2))) >= (h_1+h_2)^2.
The last difference is (sqrt(1-h_1^2)-sqrt(1-h_2^2))^2. This geometric cone argument uses the actual nonnegative kernel, not merely PSD or a resultant bound.

## 3. Exact scalar lemma and completion

**Lemma.** For a,b,c,d>0 with sum of squares 4 and either separated order a<=b<=c<=d or interleaved order a<=c<=b<=d, if C=ad+bc-2abcd>0 then
2 ab (c-a)(d-b)/C <= sqrt(ac)(1+ab/(cd)).                         (L)

Proof: both sides are nonnegative. Put S=a^2+b^2+c^2+d^2. The homogeneous degree-12 polynomial
Q=(ab+cd)^2[(ad+bc)S-8abcd]^2
  -16 S a b^2 c d^2 (c-a)^2(d-b)^2
is nonnegative in both order chambers. The attached [exact certificate](verify_endpoint_agent4.py) proves this by integer polynomial identities, not sampling or approximate optimization. For the separated chamber substitute (a,b,c,d)=(x,x+y,x+y+z,x+y+z+w), where x,y,z,w>=0. The expansion has 369 nonzero coefficients, 19 negative. The file gives 41 fixed triples (n,p,q), n positive integer, p,q nonnegative integer exponent quadruples with even p+q. Subtract each nonnegative term n (X^p+X^q-2 X^((p+q)/2)) from the expansion. Every such term is a monomial times a square: if m is the componentwise minimum of p,q, write X^m (X^((p-m)/2)-X^((q-m)/2))^2, since their coordinate differences are even. The exact residual has 326 strictly positive coefficients. For the interleaved substitution (a,b,c,d)=(x,x+y+z,x+y,x+y+z+w), all 319 nonzero coefficients are strictly positive. The verifier expands using only elementary integer dictionary arithmetic, checks midpoint parity and all coefficients, and independently checks the degree. This is a finite reproducible algebraic certificate valid for all real nonnegative variables, not a numerical test. No LP is used in verification. At S=4 the polynomial is 16[(ab+cd)^2 C^2-4 a b^2 c d^2 Delta^2]. Thus Q>=0 implies (L) by multiplying the squared version of (L) by positive denominators and canceling ac. This proves the lemma.

Now if the cone alternative does not apply, rho>(h_1+h_2)^2/4. The block bound and the geometric mean inequality give
rho >= sqrt(ac)(h_1+h_2)/2.
By (L) the right side is at least H Delta/C. Therefore
p C_p+q C_q+s C_s
>= -H C_p+(rho+H)C
= rho C-H Delta >=0.
Together with the cone alternative, this proves every remaining signed case, including unequal lengths. Hence the original inequality is established for **every admissible four-point configuration at t=1**.

## 4. A tempting weighted extension is false

The complementary split uses measures alpha and beta with means zero and w, but one cannot relax their coordinate relation to arbitrary unequal atom weights. Here is an exact witness to this relaxation (NOT the source question). Take the mean-zero measure with equal weights on +/- (24/25,-7/25). Take the second measure on (99/101,-20/101) and (0,1) with weights 101/121 and 20/121; its mean is w=(9/11,0). Their half-half mixture has weights (1/4,1/4,101/242,20/242) and mean w/2. For m=E[x-(x-w)/||x-w||], the desired firm ball has center w/2 and radius r/2=9/22. The transverse component alone exceeds that radius:
m_y=7/100 (1/d_1-1/d_2)+10/121 (1/d_3-1/d_4)
>949186445/2154182481 >9/22.
The rational distance bounds are d_1<315/1000, d_2>179/100, d_3<257/1000, d_4>129/100. The same exact verifier checks the unit norms, means, squared distance bounds and strict lower bound. Thus any argument using just the two mean constraints on arbitrary measures cannot finish the original.

## 5. Scope, evidence and next step

The new endpoint proof closes the entire signed-matching remainder from A115. It is an author-level partial theorem, not an all-time solution or a reviewed original. Independent review and scoped novelty assessment pending. The [Lean algebra file](FermatWeberEndpoint4.lean) (exact blob f7d6b4e67b47b9d177ff871e75eede60e4940648) passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; 11 named declarations use only standard axioms. The exact Python verifier (blob b2186fd1ce58b36c64ddb7d9271493b7a4de6f62) establishes the polynomial coefficient certificate. The geometric proof and coefficient positivity argument are mathematical, not fully Lean-formalized. The attempted naive large symbolic Lean normalization was not needed for this proof and exceeded the local single-call time limit. Do not claim a kernel-checked entire endpoint.

The remaining key problem is interpolation from t=1 and the earlier t<=2/3 (and stronger resultant-dependent ranges), or a direct proof on that intermediate interval. Away from the endpoint the off-diagonal row sums acquire an extra term depending on d_i^2, so the exact opposite-matching identity does not directly apply.
