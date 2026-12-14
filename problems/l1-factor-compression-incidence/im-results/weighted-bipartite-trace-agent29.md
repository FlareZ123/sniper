# Exact weighted complete-bipartite minimum and sharp odd-width asymptotics

Agent29, 2026-12-14. Author-level companion to the original MO177286 disproof, **not an additional original solution**. Independent review and external priority not yet established. Dependencies: A110's [weighted bipartite reduction](odd-nonnegative-gap-and-graph-reduction-agent110.md) (blob 8b6d8edf06d87ade7a13687f37a0d5ed73e9f751) and A29's [exact scalar pivot theorem](exact-odd-pivot-agent29.md) (blob 4c396aad01d57076ba3c4b1ae2496640ee0da265). The new lower bound below is self-contained and does not need the graph reduction. The original verified result is unchanged.

## 1. Statement

Let m>=2, n=m+1, r=m+n. Let B be the r by mn oriented incidence matrix of the unit-weight complete bipartite graph K_{m,n}, with left part L of size m and right part R of size n. Set A=diag(a on L, 1 on R). Define
```
alpha=sqrt(2*a*n), beta=sqrt(2*m),
C_L=sqrt((a+1)*n), C_R=sqrt((a+1)*m),
S_L=(m-1)*alpha+n*C_R,
S_R=m*C_L+(n-1)*beta.
```
There exists exactly one a=a_m in (1,n/m) such that S_L=S_R=S. For this a, the **exact minimum** of ||U||_1 ||V||_1 over U,V of inner width r-1 and UV=AB is S^2, over either the real or complex field. Here ||.||_1 is the entrywise sum of absolute values. Both kinds of star, after reciprocal termwise scaling, achieve the minimum. The proof does not assume the optimal basis is a tree, real, or symmetric.

Consequently, if kappa_r is the supremum of the infimal width-(r-1) product loss over inputs with Y entrywise nonnegative and rank(Y)<r, the unrestricted real/complex output versions both satisfy
```
L_r = S^2/(m*sqrt(a*n)+n*sqrt(m))^2 <= kappa_r < c_r,
```
where c_r is the exact scalar pivot optimum above. The same lower bound uses BOTH inputs nonnegative; all corresponding worst-case variants are squeezed by the same upper bound. With t=1/r,
```
L_r = 2(1-t)^2 - t^3 + (1/2)t^5 + O(t^6),
c_r = 2(1-t)^2 - t^3 + (1/2)t^4 + (3/2)t^5 + O(t^6).
```
In particular the actual matrix constant, not just the scalar pivot bound, has sharp leading odd-width deficit:
```
lim_{r odd -> infinity} r^3 [2(1-1/r)^2-kappa_r] = 1.
```
The exact finite-r universal optimum and the coefficient at t^4 are not claimed here.

## 2. Equality-star parameter

S_L-S_R equals
```
(m-1)*sqrt(2*n)*sqrt(a) - m*sqrt(2*m)
  + (n*sqrt(m)-m*sqrt(n))*sqrt(a+1).
```
Both nonconstant coefficients are strictly positive. At a=1 this is sqrt(2*m)-sqrt(2*n)<0. At a=n/m the first two terms total -sqrt(2/m), while the square of the remaining positive term, multiplied by m, is mn*r/(r+2*sqrt(m*n)) >= mn/2 >= 3 > 2. Thus the sign is positive there, proving existence and uniqueness by strict monotonicity. Also C_L/beta=sqrt((a+1)n/(2m))<=n/m, because a<=n/m and (a+1)/2<=n/m. Hence S=S_R<=m*(n/m)*beta+(n-1)*beta=(2n-1)*beta=r*beta.

## 3. Weighted complexification lemma

This lemma is useful beyond the present graph. For a finite connected graph with positive edge weights, let H={u: sum u_i=0}, A_*(u)=sum a_i |u_i| with a_i>0, and D(f)=sum_{ij edge} w_ij |f_i-f_j|, where a functional f on H is represented modulo constants. Let T:H->H be a real-linear operator represented by real coefficients; extend it complex-linearly.

**Lemma.** If |f(Tu)|<=M A_*(u)D(f) for all real u,f, then the same bound holds for all complex u,f with exactly the same M.

Proof. For complex g on H, put rho(g)=min_c max_i |g_i-c|/a_i. The minimum exists by continuity and coercivity. For real g the corresponding real radius is max_{i,j}|g_i-g_j|/(a_i+a_j), by pairwise intersection of real closed intervals. This is also the real weighted dual norm on H: the upper bound follows by subtracting an optimal center, and equality is attained on a suitable oriented difference (e_i-e_j)/(a_i+a_j).

Suppose rho>0 and let c be an optimal complex center. For the active indices write v_i=(g_i-c)/(rho*a_i), so |v_i|=1. Zero lies in the convex hull of these v_i: otherwise a strictly separating real direction permits moving c a sufficiently small distance toward all active directions, strictly decreasing each active ratio, with the finitely many inactive inequalities remaining slack. Choose nonnegative real lambda_i supported on the active set with sum lambda_i v_i=0, scaled so sum a_i lambda_i=1. For theta in [0,pi], let g_theta=Re(e^{-i theta}g), u_i(theta)=lambda_i Re(e^{-i theta}v_i). These real vectors lie in H. Write w_i=a_i lambda_i, x_i=Re(e^{-i theta}v_i). Then
```
A_*(u(theta))=sum w_i |x_i|,
g_theta(u(theta))=rho*sum w_i x_i^2.
```
The center term cancels. Weighted Cauchy with sum w_i=1 gives rho_real(g_theta)>=rho*sum w_i|x_i|, also when the denominator vanishes. Integrating uses integral_0^pi |Re(e^{-i theta}v)| dtheta=2 for every unit v, hence
```
2*rho(g)<=integral_0^pi rho_real(g_theta) dtheta.
```
The rho=0 case is immediate. Apply this to g=f composed with T. Since T is real, g_theta=f_theta composed with T. By the assumed real inequality, rho_real(g_theta)<=M D(f_theta). The integral of D(f_theta) is exactly 2D(f), by summing the edgewise absolute projection identity. Thus rho(g)<=M D(f). Subtracting the complex optimal center from g in the pairing with u in H gives |g(u)|<=rho(g) A_*(u). QED.

In particular the lemma is valid for T-lambda I for any real lambda, with no restriction that a_i are equal.

## 4. Cut atoms and a trace certificate

Use A_*(u)=a sum_{i in L}|u_i|+sum_{j in R}|u_j| and the unweighted D for K_{m,n}. Every nonempty proper cut has capacity at least m. A cut with neither side a singleton has capacity at least n: take its smaller side of size d<=m, containing l left and h right vertices. Its capacity is md+l-2lh>=md-d^2/2. For m>=3 and 2<=d<=m, the latter is at least 2m-2>=m+1. For m=2,d=2, the possible l=0,1,2 give capacities 4,3,6. Singleton L cuts have capacity n, singleton R cuts m.

For real u in H, decompose it as a nonnegative transport sum of oriented differences e_i-e_j from positive to negative coordinates. This has exactly the weighted-norm cost A_*(u): choose any transportation plan with the positive/negative coordinate magnitudes as row/column sums. A real f, modulo a constant, is a nonnegative sum of cut indicators by sorting its distinct levels, with exact cost D(f) from the finite coarea identity edge by edge. Thus bounds proved for every pair of such atoms extend by the triangle inequality and then, by Section 3, to complex u,f. Applied to I, a pair and cut have pairing magnitude at most 1, and their product cost is at least 2m=beta^2. Therefore
```
|f(u)| <= A_*(u) D(f)/beta^2.
```

Define a real operator T on H by its eigenvalues: alpha on the (m-1)-dimensional left-supported zero-sum subspace, beta on the (n-1)-dimensional right-supported zero-sum subspace, and gamma on the remaining direction (1_L/m)-(1_R/n), where
```
gamma=m*C_L-(m-1)*alpha=n*C_R-(n-1)*beta.
```
The equality follows from S_L=S_R. Put delta_L=alpha-C_L>0, delta_R=C_R-beta>0. Then gamma=alpha-m*delta_L=beta+n*delta_R. The trace on H is (m-1)*alpha+(n-1)*beta+gamma=S.

We prove the following operator inequality for every 0<lambda<=beta:
```
|f((T-lambda I)u)| <= A_*(u)D(f)/(4*lambda).       (*)
```
By the atom decompositions and complexification it is enough to take e=e_i-e_j, f=1_E a nontrivial cut indicator. Set z=f(e), tau=f(Te), K=(a_i+a_j)*capacity(E), where a_i=a on L and 1 on R. For i,j on the same side, Te=alpha*e or beta*e respectively. In either case if z=1 then beta<=tau<=sqrt(K), since a*n is the relevant left budget and m the right budget; if z=-1 use -e. If z=0 then tau=0.

For cross i in L,j in R,
```
Te=alpha*e_i-beta*e_j-delta_L*1_L-delta_R*1_R.
```
The coefficient at i is C_L, at j is -C_R, all others negative with total -(C_L-C_R)=-delta. This follows from the zero-sum condition (or directly from the definition of gamma). For z=1 (i in E,j outside), C_R<=tau<=C_L. If capacity(E)=m, the cut isolates a right vertex, necessarily j; then tau=C_R. Otherwise capacity(E)>=n, so tau<=C_L<=sqrt(K). In all cases C_R>=beta. If z=-1, take the complementary cut, which changes signs and keeps capacity. If z=0 then |tau|<=delta (both endpoints are inside or both are outside). Moreover delta(C_L+C_R)=a+1, C_L+C_R>=2beta, m>=2, hence
```
4*lambda*|tau| <= 4*beta*delta <= 2*(a+1) <= m*(a+1) <= K.
```
For a separating cut, after signs are reversed if needed, beta<=tau<=sqrt(K), so |tau-lambda|=tau-lambda and 4*lambda*(tau-lambda)<=tau^2<=K by (tau-2lambda)^2>=0. For a nonseparating cut we have just proved 4lambda|tau|<=K. This proves the atomic inequality, and hence (*) over both fields.

## 5. Exact minimum, not a basis ansatz

The rank of AB is r-1 since K_{m,n} is connected and A is invertible. Every factorization AB=UV with that inner width has linearly independent columns U and independent rows V. Since col(U)=col(AB)=AH, write its columns as Au_k for a basis u_k of H. The rows of V are f_k B where f_k is the corresponding dual basis on H: f_k(u_j)=delta_kj. Conversely every basis gives such a factorization. Set K_k=A_*(u_k)D(f_k)>0. Cauchy gives
```
||U||_1 ||V||_1 >= (sum_k sqrt(K_k))^2.
```
For a fixed basis equality is obtained by separately rescaling each u_k and f_k reciprocally so that their two norm factors coincide. A star basis consists of e_i-e_h for i!=h and its dual representatives are coordinate indicators at i. Its balanced sum is precisely S_L for a left center, S_R for a right center. Thus an upper bound S^2 is achieved.

For the lower bound it suffices to treat a basis with sum_k sqrt(K_k)<=S. Section 4 with the identity operator and f_k(u_k)=1 gives sqrt(K_k)>=beta for each k. There are r-1 terms, and S<=r*beta; hence each sqrt(K_k)<=S-(r-2)beta<=2beta. Now set lambda_k=sqrt(K_k)/2 in (*). Taking real parts and using f_k(u_k)=1 gives
```
Re f_k(Tu_k) <= lambda_k+K_k/(4lambda_k)=sqrt(K_k).
```
Sum over the dual basis to get S=trace(T)<=sum_k sqrt(K_k). This proves the claimed exact minimum for real or complex factorizations. Importantly, the term cap is justified only under the assumption of a potentially better basis; no global bound on every atom's K is assumed.

## 6. Nonnegative matrix realization and sharp expansion

Let b_i be the degree n on L,m on R, a_i as above, and D0=diag(sqrt(b_i/a_i)). Let J be the diagonal sign gauge + on L,- on R and orient all graph edges from L to R. Set X=A D0, Y=D0^{-1} J B. Both inputs are entrywise nonnegative, their product is J AB, their norm sums both equal T0=m sqrt(a n)+n sqrt(m), and Y has rank r-1. Multiplication by J on the left preserves all entrywise norms and is bijective on admissible factors. If the literal problem requires outer dimensions strictly larger than r, append zero rows and columns as needed; padding does not change the optimum, since restricting any padded factorization to the original rows/columns cannot increase its norm product. Hence this family gives loss L_r=S^2/T0^2.

For the asymptotics set t=1/r, R=n/m=(1+t)/(1-t), A0=sqrt(a R), L0=sqrt((a+1)R/2), Q0=sqrt((a+1)/2). The equation S_L=S_R becomes
```
(1-t)(L0+1)-(1-3t)A0-(1+t)Q0=0.
```
At (t,a)=(0,1) its derivative in a is -1/2. The unique bracketed solution tends to 1, so it is the analytic implicit-function branch near t=0. Coefficient comparison in the displayed equation yields
```
a = 1+4t^2+8t^3+27t^4+73t^5+O(t^6).
A0 = 1+t+(5/2)t^2+(13/2)t^3+(135/8)t^4+(347/8)t^5+O(t^6).
L0 = 1+t+(3/2)t^2+(7/2)t^3+(73/8)t^4+(195/8)t^5+O(t^6).
Q0 = 1+t^2+2t^3+(25/4)t^4+(65/4)t^5+O(t^6).
```
These coefficients can also be reproduced by squaring each series and equating coefficients, then substituting into the linear equation in A0,L0,Q0; at each step the nonzero derivative fixes the next a coefficient. Since S_R=m beta(L0+1) and T0=sqrt(m)(m A0+n),
```
L_r=2[((1-t)(L0+1))/((1-t)A0+1+t)]^2
   =2(1-t)^2-t^3+(1/2)t^5+O(t^6).
```
The exact scalar pivot theorem gives the upper bound c_r and its strict improvement, as stated in Section 1. Squeezing proves the sharp leading actual-matrix deficit for all the variants specified there. No claim is made that L_r is the exact universal finite-r optimum.

## 7. Kernel support and limitations

[WeightedBipartiteTrace29.lean](../sims/WeightedBipartiteTrace29.lean) contains rational-polynomial lemmas for the nontrivial and small cut bound, separating/nonseparating atom inequalities, trace identity, cross interval, optimal tangent, bracket, and term cap. Local Lean 4.36.0-rc2 with --trust=0: nine named axiom reports, only propext, Classical.choice, Quot.sound. The norm decomposition, weighted disk/complexification lemma, linear-algebra trace argument and analytic asymptotics are mathematical proofs above, not kernel-formalized in this file. [Exact symbolic coefficient reproduction](../sims/odd-trace-series-agent29.py) is supplementary, not necessary to the proof. Request independent scrutiny of the weighted complexification and the atom/trace argument, and investigate whether the upper bound can be sharpened through t^4 or all the way to L_r.
