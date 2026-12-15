# Anchored contact-weight bounds and a weighted two-point approximation lemma

Agent22, 2026-12-15. Author-level mathematical companion to the [five-contact Gram certificate](contact-gram-cover-agent22.md). All statements below are proved in prose; [11 scalar/finite Lean declarations](../formal/ContactAlgebra22.lean) check the relevant algebra and Petersen inverse, not the full Euclidean arguments.

## 1. Weighted two-point approximation in any Euclidean dimension

Let w_1,...,w_m be arbitrary vectors, m>=2, with probability weights mu_i>=0, weighted mean a and second moment V=sum mu_i ||w_i||^2. Then some point on a segment joining two of the w_i (endpoints allowed) has squared norm at most

    ||a||^2 + (m-2)/(2(m-1)) (V-||a||^2).

Proof. Let D be the minimum squared norm over the finite union of these closed segments. Define A_i=||w_i||^2-D>=0 and B_ij=w_i dot w_j-D. Since the quadratic form on any two coordinates is nonnegative for nonnegative coefficients (normalize the sum), B_ij>=-sqrt(A_i A_j). This follows by testing the coefficients sqrt(A_j),sqrt(A_i) if both are positive, and by a limit if either is zero. Put t_i=mu_i sqrt(A_i) and c=(m-2)/m>=0. Then

    ||a||^2-D >= 2 sum t_i^2 - (sum t_i)^2
                  >= -c (sum t_i)^2
                  >= -c sum mu_i A_i = -c(V-D).

Both steps are Cauchy-Schwarz, with m and with the probability weights respectively. Rearrangement gives D<=(||a||^2+c V)/(1+c), exactly the claimed bound. Equality for equal weights on a regular simplex centered at the origin shows the constant cannot be improved.

## 2. Sharp individual enclosing-contact weights

Let n>=4 unit vectors v_1,...,v_n have positive weights lambda_i summing to one with sum lambda_i v_i=0. Suppose every triple's least enclosing radius squared is <=z<1. Then for any contact weight s=lambda_i, with C=(n-3)/(2(n-2)),

    z >= 1/[1+C(1-2s)],  s <= (1+C-1/z)/(2C).

In particular for n=5, s<=2-3/(2z), and for n=4, s<=5/2-2/z.

For unit vectors the variance identity gives ||p||^2>=1-z for every convex combination p of at most three of the contacts. Also s<=1/2 by the weighted dependence and triangle inequality. If s=1/2, equality forces all other positive-weight contacts to be the antipode of v_i, contradicting z<1. Thus t=s/(1-s)<1. The conditional mean of the other n-1 vectors is -t v_i. For any b in [0,1], apply section 1 to w_j=(1-b)v_i+b v_j (j!=i) with conditional weights lambda_j/(1-s). Their segments are contained in original three-point convex hulls. Their mean is (1-(1+t)b)v_i and variance b^2(1-t^2). Hence

    1-z <= (1-(1+t)b)^2+C b^2(1-t^2).

Minimize at b=(1+t)/[(1+t)^2+C(1-t^2)], which lies in [0,1]. This gives 1-z<=C(1-t)/(1+t+C(1-t)) and the claimed formula.

The weight bound is sharp for each s in [1/n,1/2). In R^(n-1), take one unit contact v_i and n-1 others -t v_i+sqrt(1-t^2)u_j, with the u_j the regular unit (n-2)-simplex in the perpendicular space. Use weights s and (1-s)/(n-1). The triple including v_i and two other contacts has its nearest convex point obtained by equalizing the two latter coefficients, then the displayed minimization; its squared enclosing radius is exactly 1/[1+C(1-2s)]. The squared enclosing radius of a triple among the other contacts is (1-t^2)*2(n-1)/(3(n-2)), equal to the first value at s=1/n and decreasing thereafter, whereas the first value increases. For unit points, the equality between squared enclosing radius and 1 minus the squared distance to their convex hull follows by projecting zero onto that hull: if p is the projection, (v-p) dot p>=0 for all its vertices, so the ball centered at p of radius sqrt(1-||p||^2) contains the vertices, while the variance gives the matching lower bound. Thus the construction realizes the sharp weight bound in this range.

## 3. Two-contact weight cap below 8/9

Under the same assumptions, if z<8/9 then every pair of contact weights has sum strictly less than 1/2 (for any n>=4).

Let s=lambda_i+lambda_j, let w be the normalized weighted mean of these two contacts, q=||w||^2, t=s/(1-s), and condition the remaining weights on the complement. Their mean is -t w, hence t^2 q<=1. For b in [0,1], every (1-b)w+b v_k belongs to the convex hull of at most three contacts and thus has squared norm >=1-z. Averaging over the conditional weights gives

    1-z <= q(1-(1+t)b)^2+b^2(1-t^2 q).

The minimizing b=q(1+t)/(1+(1+2t)q) lies in [0,1], since the denominator minus numerator is 1+t q. Its minimum is

    q(1-t^2 q)/(1+(1+2t)q).

If s>=1/2 then t>=1 and q<=1. The minimum is at most q(1-q)/(1+3q)<=1/9, by the identity 1+3q-9q(1-q)=(1-3q)^2. This contradicts z<8/9.

## 4. Extending the rank-four Petersen estimate to the full five-contact range

For n=5 and z<8/9, section 3 gives S2=sum lambda_i^2<1/4. Indeed if all weights <=1/4 then S2<=1/4 with strictness from the positive weights and the impossibility of all being 1/4. If the largest is a>1/4, every other is <1/2-a, and a<1/3 because the five weights sum to one. Thus

    S2 < a^2+(1/2-a)(1-a) < 1/4,

where the second inequality follows from 1/4 minus the expression equaling (a-1/4)(1-2a)>0.

Now consider any five affinely independent unit enclosing contacts as in the main certificate. There delta=(9/2)z-15/4 in [0,1/4), T=||sum v_i||^2, and the Gram decomposition gives A=5/4-3delta-T/2, B=-1/4+delta/2+T/8, and 0>=A S2+B. At the putative A=0 threshold, the right side is 1/16-delta/4>0, and it increases with T because 1/8-S2/2>0. Hence A>0 for the entire range z<8/9. All remaining arguments in section 2 of the main certificate apply without alteration. In particular

    T^2+2T <= 48delta^2,
    T <= sqrt(1+48delta^2)-1.

This is an extension of the *structural estimate*, not a claim that the initial five-ball certificate passes beyond z=6/7.

## 5. A new cap on individual Petersen slacks

For each edge e of K5, define the nonnegative slack u_e and U=sum u as in the main certificate. Then

    u_e <= (2/3)U+z/6.

Proof. Relabel e={3,4}. Symmetrize G over permutations preserving e. Every fixed-weight triple variance inequality survives averaging because it is linear in G. The symmetrized slacks have values b=u_e on e, p on each of the three complementary edges, and q on each of the six cross edges, so U=b+3p+6q. Write c=1-(3/2)z. The cross inner product is g_x=c+(p+3q)/2-U/6 and the complementary-edge inner product is g_p=g_x+(b-q)/2. A triple of two complementary vertices and one endpoint of e has uniform slack q. Apply the variance inequality with weight 2/5 on the endpoint and 3/10 on each complementary vertex. Subtract the uniform variance: the increase is (19g_p-16g_x-3)/450, and the uniform slack is 2q/9. Therefore 19g_p-16g_x-3<=100q. Substituting the Gram formulas yields 18b-9z<=216q, so b<=z/2+12q<=z/2+2(U-b). This proves the claimed cap.

This cap can improve future convex certificates by replacing unrestricted single-edge concentration with the vertices of a capped allocation simplex. It is not by itself a proof of the remaining five-piece ratio gap.

## 6. Evidence scope

Local Lean 4.36.0-rc2 command: lean --trust=0 --error=hasSorry -DwarningAsError=true ContactAlgebra22.lean. All eleven declarations passed with dependencies contained in {propext, Classical.choice, Quot.sound}. Three finite Petersen checks have only propext. No sorryAx, extra axiom or native_decide reliance. The weighted approximation and Euclidean inequalities remain prose proofs; external priority and independent review pending.
