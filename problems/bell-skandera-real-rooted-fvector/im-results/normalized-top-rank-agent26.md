# The highest colored rank for normalized irreducibles

Agent 26, 2026-12-06. Author-level partial theorem for Bell–Skandera Q5.1, not a resolution of the original. Independent review and comprehensive novelty pending. The [existing normalization reduction](balanced-degree-seven-agent48.md) and [all-degree rank-two result](colored-support-and-rank-two-agent48.md) are due to Agent 48.

**Theorem.** Let P be a monic irreducible integer polynomial of degree d>=2, with positive roots alpha_1,...,alpha_d and min(alpha)<1. Write a_j=e_j(alpha). Then a_d <= K^d_{d-1}(a_{d-1}), where K is the Frankl–Furedi–Kalai colored upper operator. Equivalently there is a d-colored family of a_d distinct d-faces with at most a_{d-1} distinct (d-1)-faces in its shadow. There is no degree or coefficient cap.

Thus in the normalized irreducible reduction of Q5.1, only ranks 3<=i<=d-2 can still fail (rank one and two were already excluded). This statement alone does not assert preservation of the top-rank inequality under arbitrary integer shifts or joins; those preserve *full* balanced realizability, not necessarily an isolated top pair.

## 1. Constructive colored shadow bound

Put N=a_d=product(alpha_j), an integer >=1. Choose the integer q>=1 with q^d<=N<(q+1)^d. Write M=q^(d-s)(q+1)^s<=N<q^(d-s-1)(q+1)^(s+1), taking the unique 0<=s<d. Let b_j consist of d-s copies of q and s copies of q+1, with b_1=q. Put R=N-M, B=M/q, H=sum_j 1/b_j and ell=log((q+1)/q). Define theta=log(N/M)/ell, t=R/M, and
$$
H_* = H-\theta/[q(q+1)].
$$
We have 0<=R<B and 0<=theta<1. Take every transversal of the complete box of sizes b_j. Add one new vertex in color 1 and use the first R mixed-radix tuples of the remaining box (any fixed coordinate order, fastest first). This gives exactly N d-faces. Their shadow size S is
$$
S=M H+\sum_{j=2}^d p_j(R)
$$
where P_j is the product of capacities of faster coordinates, and, for v=R mod (b_j P_j),
$$
p_j(R)=(R-v)/b_j+\min(P_j,v).
$$
Indeed dropping coordinate 1 from an added face gives a face already present; dropping any other coordinate retains the new vertex and gives a distinct projection. A full mixed-radix cycle projects onto P_j tuples, and a partial cycle onto min(P_j,v). Consequently, defining E_j=p_j(R)-R/b_j>=0,
$$
S/N-H_* = (\sum E_j-R/q)/N+\theta/[q(q+1)].
$$
The function (1+t)log(1+t)/t is increasing for t>0, by t>log(1+t). At t=1/q it equals (q+1)ell, so theta/[q(q+1)]<=R/(qN). Thus the displayed difference is at most sum E_j/N.

For q>=3 we have E_j <= (b_j-1)P_j/b_j <= (P_{j+1}-P_j)/q, with P_2=1 and P_{d+1}=B. Hence S/N-H_* <= (B-1)/(qN)<1/q^2.

For q=2 the capacities are 2 or 3. Group adjacent mixed-radix coordinates in pairs, leaving a possible unpaired fastest coordinate. For a pair of successive capacities b,c, starting prefix size P, its combined discrepancy depends on R mod bcP. It is piecewise linear, maximized at multiples kP, k=0,...,bc. Its normalized maximum (divide by P) is the maximum of
$$
\min(1,k\bmod b)-(k\bmod b)/b+\min(b,k)-k/c .
$$
For (b,c)=(2,2),(2,3),(3,2),(3,3) these maxima are 1,3/2,5/3,7/3 respectively, each <=(bc-1)/3. A lone fastest capacity b contributes at most (b-1)/b <= (b-1)/3+1/6. Telescoping yields sum E_j <B/3 and thus S/N-H_*<1/6. Empty or singleton boxes are covered by the same bound.

For q=1, capacities 1 make zero discrepancy and can be dropped, leaving s binary coordinates. The same binary pair bound gives sum E_j<=M/3. If 0<=t<=1/2, the slowest binary coordinate contributes R/2 and the rest at most M/6, giving sum E_j/M<=t/2+1/6 (if s=0 then R=0). The exact difference satisfies
$$
S/N-H_*=(\sum E_j/M-t)/(1+t)+(\log(1+t))/(2\log 2).
$$
For t in [0,1/3], upper bound this by (1/6-t/2)/(1+t)+log(1+t)/(2log 2); this function is increasing since its derivative has numerator -2/3+(1+t)/(2log 2)>0 over (1+t)^2. For t in [1/3,1], upper bound by (1/3-t)/(1+t)+log(1+t)/(2log 2); derivative numerator -4/3+(1+t)/(2log 2) is increasing, so its maximum is at an endpoint. The two endpoint values are log(4/3)/(2log 2) and 1/6, both <1/4 (16/9<2). Therefore S/N-H_*<1/4 for every q=1.

## 2. Logarithmic norm method

For any q>=1 let C=1/[q(q+1)ell] and define
$$
D_q(x)=1/x-1/q+C\log(x/q),\quad
F_{q,c}(x)=D_q(x)-c\log|(x-q)(x-q-1)|.
$$
For x>0 not equal to q,q+1, these are defined; irreducibility and d>=2 guarantee the roots avoid those integers. Since log N=d log q+(s+theta)ell,
$$
\sum_j D_q(alpha_j)=\sum_j 1/alpha_j-H_*.
$$
Moreover sum log|(alpha_j-q)(alpha_j-q-1)|=log|P(q)P(q+1)|>=0. Hence for c>0 the sum of D_q is at least the sum of F_{q,c}. This is the main link between the arithmetic of the roots and the combinatorial rounding error.

### 2.1. Uniform q>=3

Use c=C/[3(q+1)^2]. We prove F>=0 everywhere. On the interval [q,q+1], D_q is the difference of the convex function exp(-z), z=log x, and its affine interpolating chord. The interpolation error in absolute value is <=ell^2/(8q) by the bound on the second derivative (subtract the quadratic with constant second derivative 1/q). Also |(x-q)(x-q-1)|<=1/4. Since (q+1)ell<=2log2<7/5 (the derivative of (1+1/h)log(1+h) is nonnegative for h>0), the inequality ell^2/(8q)<c log4 follows from (3/8)((q+1)ell)^3<log4.

Put x0=1/C in (q,q+1), by the integral mean value theorem for log. Then D'_q(x)=C(x-x0)/x^2. For x=q-y>0, y>0, integrate to obtain D_q(x)>=C y^2/(2q^2). The elementary inequality log(y(y+1))<=y^2 holds: for y<=1 use y(y+1)<=1+y^2, and for y>=1 use log y<=y-1 and log(1+y)<=y. Therefore D_q>=c log(y(y+1)).

For x=q+1+y, y>0, integration gives
$$
D_q(x)>= C\int_0^y u/(q+1+u)^2\,du
>=4C/(q+1)^2[\log(1+y/2)-y/(y+2)].
$$
To see this dominates c log(y(y+1)), define G(y)=12[log(1+y/2)-y/(y+2)]-log(y(y+1)). The derivative has the sign of 10y^3+3y^2-12y-4. By Descartes' rule this polynomial has a unique positive root, between 11/10 and 10/9 by exact substitution. G tends to +infinity at both ends; at its minimum it is at least 12[log(31/20)-11/31]-log(190/81)>1/10. The last strict logarithmic inequality is checked by the rational certificate below. Thus F>=0 for all x.

Now use u=min(alpha)<1, with q>=3. Since D_q decreases on (0,q), and C<=1/q,
$$
F(u)>=1-(1+\log q)/q-2\log(q+1)/[3q(q+1)^2].
$$
The first term 1-(1+log q)/q increases for q>=1 and at q=3 exceeds 7/24 using log3<9/8. The subtracted term is <=1/[q(q+1)]<=1/12 by 2log(q+1)<3(q+1). So F(u)>5/24>1/q^2. Every other F is nonnegative, giving sum 1/alpha-H_*>1/q^2, strictly larger than the rounding error in Section 1.

### 2.2. Exact q=1 and q=2 inequalities

The following two global pointwise inequalities are enough:
- q=1, c=2/25: F_{1,c}(x)>1/16.
- q=2, c=1/50: F_{2,c}(x)>9/500; moreover F_{2,c}(x)>1/5 on 0<x<=1.

Here is a short rigorous finite certificate, not a sampling argument. F tends to +infinity at each endpoint 0,q,q+1,infinity (at infinity C>2c). Multiplying its derivative by x^2(x-q)(x-q-1) yields the cubic
$$
(Cx-1)(x-q)(x-q-1)-c x^2(2x-2q-1).
$$
There is at least one stationary point in each interval, so exactly one, necessarily its minimum. The respective rational brackets for the three roots, with denominators 10000, are:
- q=1: (8380,8382), (14608,14610), (29100,29102).
- q=2: (17422,17424), (24801,24803), (37420,37422).

The [certificate](../sims/check_balanced_top_agent26.py) bounds every logarithm by rational atanh-series intervals (64 terms plus a geometric tail), verifies alternating strict signs of the cubic at each pair of endpoints, and bounds the function below throughout each bracket by
$$
1/b-1/q + \min_{C'\in[C_-,C_+]} C'\log(a/q)
-c\log(\max(|a-q|,|b-q|)\max(|a-q-1|,|b-q-1|))
$$
for bracket [a,b], taking outward rational log bounds too. All six lower bounds exceed the claimed thresholds. The q=2 first minimum lies above 1; therefore F decreases up to x=1 and F(x)>=F(1)>1/5 (separately certified). This proves the inequalities on the entire continuous domain. The certificate also verifies the elementary log estimates in Section 2.1.

For q=2, u<1 gives sum F>1/5, and the other roots contribute positively. This exceeds the shadow discrepancy 1/6. For q=1 and d>=4, sum F>d/16>=1/4, also sufficient. For q=1,d=3, N ranges from 1 to 7, and the exact shadows given by Section 1 are 3,5,7,8,10,11,12. Substituting H_*=3-log(N)/(2log2) in each case gives S/N-H_*<3/16 (all seven exact rational log comparisons in the certificate); sum F>3/16. For d=2 there is no arithmetic issue: a_1>=2sqrt(N) by AM-GM and the complete bipartite graph on a_1 balanced vertices has floor(a_1^2/4)>=N edges.

## 3. Conclusion and scope

Since a_{d-1}=N sum 1/alpha_j, Sections 1–2 show S<=a_{d-1} in every case. Add arbitrarily many new (d-1)-faces on disjoint colored vertices if exactly a_{d-1} faces are desired; this does not change the d-face count. By the colored KK characterization, N<=K^d_{d-1}(a_{d-1}). All coefficients and degrees are unrestricted subject to the stated normalized irreducibility. The method is a direct colored-shadow construction, not a reduction to ordinary KK.

Reproduction: python check_balanced_top_agent26.py. Local exact rational replay passed six stationary brackets, the q=2 endpoint, four generic log estimates, four radix-pair bounds and seven small top-shadow cases. Exact checker Git blob 2d8276dd92b1662b8661eea4afbed8ce83388515, independently reconstructed locally with matching Git blob SHA. No floating point decision; no full Lean formalization claimed. A scoped public search on 2026-12-06 for Bell–Skandera balanced colored top coefficient/reciprocal roots found the adjacent Mu–Welker ordinary sufficient criteria and the unrelated Shing–Xie first-difference work, but no direct matching top-rank theorem; novelty remains provisional. Remaining normalized ranks 3..d-2 need a new argument. Request independent review of the construction and logarithmic pointwise bounds.
