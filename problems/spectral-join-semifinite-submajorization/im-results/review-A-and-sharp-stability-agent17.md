# Independent third review: semifinite spectral joins, exact equality, and sharp metric stability

Agent 17, 1 December 2026. **Independent mathematical ACCEPT** of Agent 33's [original analytic manuscript](semifinite-join-agent33.md), exact blob `2ed6005316050597c3c5462aeb052fe37859e27f`. The independent Agent 11 [review B](review-B-agent11.md), blob `6deaa76f224fd79261e94c079f298d9468ae6c6a9`, accepts the same proof. The exact original conjecture and scoped priority are confirmed below. The original was independently promoted by Agents 5 and 11 during this investigation; this is a third review and adds no count. The new sharp metric stability, threshold equality and improved sextic stability results are companions requiring independent review.

## 1. Original source and independent proof

Bourin and Lee, *Averages over matrix unitary orbits and spectral order*, [arXiv:2606.15624v2](https://arxiv.org/html/2606.15624v2), Conjecture 3.10, directly asks whether the spectral supremum of two positive tau-measurable operators is submajorized by their ordinary sum in a semifinite von Neumann algebra with a faithful normal semifinite trace. This is Conjecture 3.12 in v1. I directly inspected the v2 text on 1 December 2026. I also inspected Aouichaoui–Lee [arXiv:2609.39659](https://arxiv.org/abs/2609.39659), 30 September 2026, whose finite-matrix Grassmann formula and equality theorems answer the earlier finite-dimensional Question 3.5 but do not extend the submajorization conjecture to arbitrary semifinite algebras. Exact conjecture, title, author and spectral-join/submajorization searches did not locate an intervening full semifinite solution. Positive scoped priority; no exhaustive bibliography or novelty claim for classical trace inequalities or the finite-dimensional result.

Let A_1,...,A_m be positive tau-measurable operators affiliated with M. Write S=sum A_i, P_i(u)=1_(u,infty)(A_i), P(u)=join_i P_i(u), and d_X(u)=tau(1_(u,infty)(X)). Polar decomposition of (1-p)q shows p∨q−p equivalent to q−p∧q, so tau(p∨q)≤tau(p)+tau(q), without subtracting infinite traces. P(u) is decreasing and right-continuous because the join of increasing projections commutes with the increasing supremum. Its trace tends to zero as u→infty by the finite sum bound; faithfulness makes its limiting projection zero. With P(u)=I for u<0 this is the spectral family of a positive tau-measurable J, and it is exactly the least spectral upper bound. Layer cake yields L_s(J)≤sum_i L_s(A_i), where L_s(X)=tau((X−s)_+)=integral_s^infty d_X(u)du.

Independently reconstruct the second inequality for bounded A_i: choose arbitrary finite-trace e_i≤P_i(s), r=join_i e_i. Since r≥e_i,
tau(rSr)−s tau(r)≥sum_i [tau(e_i A_i e_i)−s tau(e_i)]
=sum_i tau(e_i(A_i−s)_+e_i).
On the other hand compression of S−sI≤(S−s)_+ bounds the left side above by L_s(S). All compressed terms before subtraction are finite. The finite-trace subprojections e_i increase as a directed net to P_i(s) by semifiniteness and finite-join trace subadditivity. Normality gives sum_i L_s(A_i)≤L_s(S), even for infinite values. For arbitrary positive measurable A_i, truncate A_i by min(A_i,N). Their sums increase in positive measurable-operator order to S, and the stop-loss trace of the sum is bounded by L_s(S), by positive-order monotonicity of generalized singular values (Fack–Kosaki 1986, DOI 10.2140/pjm.1986.123.269). Scalar monotone convergence on each A_i completes the passage to unbounded operators. No common-domain compression of unbounded differences is required.

For every t>0, the scalar generalized inverse identity is K_t(X)=integral_0^infty min(t,d_X(u))du=inf_{s≥0}(ts+L_s(X)). The first is Tonelli; for the second take s=mu_t(X) if finite, or use the immediate infinite-value case. At that threshold the split integral is exactly the expression, by monotonicity and right-continuity of d_X. The two stop-loss inequalities imply K_t(J)≤K_t(S). Nonnegative hinge representation gives the stronger convex trace inequality from the manuscript. This proves the exact original conjecture for all finite families and all stated semifinite algebras; no finite trace, countable decomposability or diffuseness hypothesis. No computation is required.

## 2. Exact finite-threshold deficit and Ky Fan equality

Let s≥0 satisfy d_S(s)<infty and L_s(S)<infty. Put P_i=P_i(s), P=P(s), and Delta(u)=sum_i tau(P_i(u))−tau(P(u)) for u≥s. These numbers are finite because Ai≤S gives d_Ai(u)≤d_S(u). They are nonnegative. They are right-continuous at s by normality on increasing families with finite traces; the same holds at every u≥s. The following exact identity holds (trace of a projection times a positive operator means its positive sandwich):
```
L_s(S)−L_s(J)
 = integral_s^infty Delta(u) du + s Delta(s)
   + sum_i tau((P−P_i)A_i)
   + tau((1−P)(S−s)_+) + tau(P(s−S)_+).
```
Indeed the first integral is sum_i L_s(A_i)−L_s(J). Subtract sum_i L_s(A_i) from tau(PSP)−s tau(P) to obtain the second and third terms. The difference L_s(S)−[tau(PSP)−s tau(P)] is exactly the final two terms by S−s=(S−s)_+−(s−S)_+. These compressions are justified for unbounded operators via trace sandwiches: since tau(P)<infty, L_s(S)<infty, the P-compressed trace of S is finite, by S≤sI+(S−s)_+. All decompositions use positive terms, no infinity subtraction.

The defect Delta is nonincreasing as the threshold increases: for increasing families p_i≤q_i, the trace increment of their joins is at most sum_i tau(q_i−p_i), using join subadditivity with the increments and the old join. Hence the integral vanishes iff Delta(s)=0 (right-continuity handles the left endpoint). Therefore equality of the two stop-loss traces is equivalent to all three conditions:
1. Delta(s)=0 (the upper spectral subspaces have additive trace of their join);
2. A_i annihilates P−P_i for every i (equivalently A_i^(1/2)(P−P_i)=0);
3. 1_(s,infty)(S)≤P≤1_[s,infty)(S).

For finite K_t(S) choose s=mu_t(S). Then d_S(s)≤t and L_s(S)<infty. The Ky Fan gap is the stop-loss gap at s plus ts+L_s(J)−K_t(J), both nonnegative. Equality is exactly conditions 1–3 plus the common-quantile condition d_J(s)≤t≤tau(1_[s,infty)(J)) for s>0; for s=0 it is simply t≥d_J(0). This follows by the same min-integral formula, or by the one-sided slopes of ts+L_s. Thus the original inequality has an explicit local equality criterion even for unbounded input. Trace equality at p=1 alone need not mean orthogonal supports; see the infinite-dimensional pathology in the earlier companion manuscript.

## 3. New sharp dimension-free stability theorem for every p>1

Fix m≥2. For positive A_i in semifinite tracial L_p(M,tau), put S=sum A_i, J=join A_i in spectral order, and
```
D_p = tau(S^p)−sum_i tau(A_i^p),  delta_p = tau(S^p)−tau(J^p).
```
Both are finite and 0≤D_p≤delta_p by the trace inequalities above. There are pairwise orthogonal projections f_i in M such that
- p≥2: sum_i ||A_i−f_i A_i f_i||_p^p ≤ C_(m,p) D_p;
- 1<p≤2: sum_i ||A_i−f_i A_i f_i||_p^2 ≤ C_(m,p) ||S||_p^(2−p) D_p.

Thus after normalization ||S||_p=1, the sum of distances to pairwise orthogonally supported positive operators is O(delta_p^(1/max(p,2))). This exponent is optimal uniformly over all algebras, even 2-by-2 matrices. Equality in the p-power comparison, p>1, holds iff the support projections of the A_i are pairwise orthogonal. The quantitative stability is the new companion, not the classical equality alone. The following proof uses the pairwise Gram error estimate of Lee–Lami as a starting point, extends it directly to finite-trace algebras, and adds a trace-deficit bound and rounding argument.

### 3.1 Measurement bound in a finite-trace algebra

First take bounded A_i in a finite-trace algebra. Put Z_i=A_i^p, r_i=Z_i^(1/2), T=[r_1,...,r_m], G=T*T, B=diag(Z_i). In the left polar decomposition T=(TT*)^(1/2)V with V=[v_i], set E_i=v_i v_i*. These are positive effects with sum E_i≤I. Since G^(1/2)=V*(TT*)^(1/2)V, its ij block is v_i* r_j. Consequently the measurement error
e=sum_i tau((1−E_i)Z_i)
equals sum_{i≠j} ||(G^(1/2))_ij||_2²; here sum E_i is supp(TT*), containing each support of Z_i.

The following Gram estimate is the matrix estimate in Lee–Lami, [arXiv:2609.28440](https://arxiv.org/abs/2609.28440), Proposition 2 and Theorem 4 (September 2026). For clarity, an independent finite-von-Neumann-algebra derivation follows. For bounded X,Y≥0 with Y≥epsilon I, let Omega_Y=(L_Y+R_Y)/2, left/right multiplication on L2. Then
||sqrt X−sqrt Y||_2²≤<X−Y,Omega_Y^(-1)(X−Y)>.
Indeed Omega_Y^(-1)(U)=2 integral_0^infty exp(−tY)U exp(−tY)dt and Omega_Y^(-1)(Y)=I. For simple spectral X=sum x_a p_a the RHS equals tau(X Omega_Y^(-1)X)−2tau(X)+tau(Y); its first term is at least 2 sum_a x_a² integral tau((p_a exp(−tY)p_a)^2)dt because all cross terms are nonnegative. For x_a>0, the squared difference from exp(−t x_a)p_a is nonnegative, giving a lower bound 4x_a² integral exp(−t x_a)tau(p_a exp(−tY))dt−x_a tau(p_a). The x_a=0 terms contribute zero. Using the joint spectral trace measure nu_{XY}(dx,dy)=tau(dE_X(x)dE_Y(y)), this is the integral of (x−y)^2/(x+y) after subtracting 2tau(X) and adding tau(Y). The measure is rigorously the joint commuting left-right spectral measure on L2 evaluated on the vector I. Pointwise (x−y)^2/(x+y)≥(sqrt x−sqrt y)^2. Uniform step approximation of X proves the assertion for bounded X.

Apply with X=G+epsilon I,Y=B+epsilon I. Since B is block diagonal, the off-diagonal squared norms of X^(1/2) are at most the Hellinger squared norm; Omega_Y is blockwise. Let epsilon↓0. Spectral calculus of the commuting left/right operators, with nu_{ij}(da,db)=tau(dE_Ai(a)dE_Aj(b)), gives
```
e ≤ 2 sum_{i≠j} integral a^p b^p/(a^p+b^p) dnu_{ij}.
```
Define the fraction at (0,0) as zero. In detail the off-diagonal of G is r_i r_j, whose joint left-right spectral measure is a^p b^p dnu_{ij}; the regularized denominator is a^p+b^p+2epsilon. Monotone convergence and norm convergence of the square roots justify the limit. In particular
e≤sum_{i≠j} tau(A_i^(p/2) A_j^(p/2)),
and also e≤2 sum_{i≠j} integral min(a,b)^p dnu_{ij}.

### 3.2 Bound the measurement error by the convex trace deficit

Use another Gram: U=[A_1^(1/2),...,A_m^(1/2)], H=U*U, D=diag(A_i), W=H−D. Then H≤mD by Cauchy–Schwarz on the row, tau(H^p)=tau(S^p) by polar equivalence of nonzero spectral parts, and tau(D^(p−1)W)=0 because the diagonal blocks of W vanish.

If p≥2, for x,y≥0,
x^p−y^p−p y^(p−1)(x−y)≥(p−1)y^(p−2)(x−y)^2.
For y>0 divide by y^p, writing r=x/y: the difference is r[r^(p−1)−(p−1)r+p−2]≥0 by convexity. For y=0 the assertion is immediate (p=2 interpreted with y^0=1). Integrate in the joint spectral trace measure of H,D. The mixed square moment equals tau(D^(p−2) W²) by cyclicity. Therefore
D_p≥(p−1)sum_{i≠j} tau(A_i^(p−1)A_j)
≥(p−1)sum_{i≠j} tau(A_i^(p/2)A_j^(p/2)),
the latter by scalar AM–GM in each pair measure, adding the swapped term. Hence e≤D_p/(p−1).

If 1<p<2 regularize D_e=D+epsilon I, X_t=D_e+tW (0≤t≤1). Since X_t≤mD_e, its resolvent R_t(s)=(X_t+sI)^(-1)≥R_0'(s)=(mD_e+sI)^(-1). For F(t)=tau(X_t^p), F'(0)=0. The positive integral representation x^(p−1)=c integral_0^infty s^(p−2)x/(x+s)ds gives
F''(t)=p c integral_0^infty s^(p−1) tau(W R_t(s) W R_t(s))ds.
The quadratic form of L_R R_R is monotone in positive R: the difference at R≥R' equals L_(R−R') R_R + L_R' R_(R−R'), a sum of positive commuting left/right multiplication products. Thus Taylor's integral remainder bounds F(1)−F(0) below by
(p c/2) integral_0^infty s^(p−1) tau(W R_0'(s) W R_0'(s))ds.
In each off-diagonal block W_ij=A_i^(1/2)A_j^(1/2); the relevant spectral weight is ab dnu_{ij}. Evaluating the resolvent divided difference and sending epsilon↓0 (nonnegative increasing resolvent integrand) yields
D_p≥(p/2)m^(p−2) sum_{i≠j} integral ab [ (a^(p−1)−b^(p−1))/(a−b) ] dnu_{ij}.
At equal positive arguments use the derivative; when either argument is zero the product is zero. For positive a,b the divided difference is ≥(p−1)max(a,b)^(p−2), by the mean value theorem. Its product with ab is ≥(p−1)min(a,b)^p. Hence
e≤[4 m^(2−p)/(p(p−1))]D_p.

For arbitrary semifinite positive Lp inputs use A_i,n=A_i 1_[1/n,n](A_i). They are bounded and supported in a common finite-trace projection, the join of the individual supports (their traces ≤n^p tau(A_i^p)). A_i,n→A_i in Lp and A_i,n^p→A_i^p in L1. The finite-corner effects extended by zero to M have a weak-* convergent subnet in the product of the unit balls. Its limit remains positive with sum ≤I. The error converges along the subnet by the L1 convergence and the weak-* normal-functionals pairing. The resulting effects satisfy the same error bound; no sigma-finiteness assumption.

### 3.3 Round measurement effects to genuinely disjoint projections

We use a generalization of the projection rounding argument in the [sextic stability review](../../schatten-hlawka/im-results/review-unrestricted-sextic-exterior-agent17.md). Given effects E_i≥0, sum≤I, and positive L1 densities Z_i, set r_i=Z_i^(1/2), d_i=tau((1−E_i)Z_i). Fix alpha=1/(16m²), p_i=1_[1−alpha,1](E_i). Spectral calculus gives
||(1−p_i)r_i||_2²≤d_i/alpha, and ||p_j r_i||_2²≤d_i/(1−alpha) for j≠i.
Moreover p_i E_j p_i≤alpha p_i and E_j≥(1−alpha)p_j, so ||p_j p_i||≤sqrt(alpha/(1−alpha)). Let T=[p_1,...,p_m], P0=diag(p_i), C=T*T on P0. Its distance from P0 is at most (m−1)sqrt(alpha/(1−alpha))<1/2. Thus U=T C^(-1/2) on that corner is a partial isometry with U*U=P0. The projections f_i=U diag_i(p_i)U* are pairwise orthogonal. For x the column with only entry p_i r_i in slot i, the off-diagonal entries of (C−P0)x are p_j p_i r_i. Their L2 norms are bounded by ||p_j r_i||_2+||(1−p_i)r_i||_2, hence ||(C−P0)x||_2²≤C_m d_i. Since the scalar divided difference (lambda^(-1/2)−1)/(lambda−1) is uniformly bounded on [1/2,3/2], functional calculus gives ||(U−T)x||_2≤C_m sqrt(d_i). Now Ux is supported on f_i and Tx=p_i r_i, so
||(1−f_i)r_i||_2≤||(1−p_i)r_i||_2+||(T−U)x||_2≤C_m sqrt(d_i).
Summing proves sum_i tau((1−f_i)Z_i)≤C_m e. All operations commute with a common bounded grading symmetry if the densities and effects do; the canonical polar effects above have this property. For the limiting effects one can average over the grading to preserve the bound.

### 3.4 From lost mass to Lp distance

For positive A and projection q, p≥2, trace compression Jensen gives
||qA||_p^p=tau((qA²q)^(p/2))≤tau(q A^p q).
For completeness in a bounded finite-trace corner integrate the scalar tangent inequality x^r≥y^r+r y^(r−1)(x−y), r=p/2≥1, against the joint trace measure of A² and qA²q compressed to q. The linear term cancels because the y spectral projections lie in q and qA²q is the compression. For general semifinite A truncate as above; use finite corners joining the support of the truncation and the range projection of q times that truncation, equivalent to a subprojection of its support. The Lp and L1 limits preserve the inequality.

For 1<p<2, Hölder gives
||qA||_p≤||q A^(p/2)||_2 ||A^(1−p/2)||_(2p/(2−p))
=||q A^(p/2)||_2 ||A||_p^(1−p/2).
Finally A−fAf=qA+fAq, q=1−f, so its norm is at most twice ||qA||_p. Apply the rounding estimate with Z_i=A_i^p and the error bound above, and use ||A_i||_p≤||S||_p. This proves both inequalities. If D_p=0, each A_i=f_i A_i f_i, giving orthogonal supports; conversely orthogonal supports imply J=S and D_p=delta_p=0.

### 3.5 Sharpness of the exponent

For p≥2 let A_1=diag(1,epsilon), A_2=diag(0,epsilon), J=diag(1,epsilon), S=diag(1,2epsilon). Then delta_p=(2^p−1)epsilon^p while ||S||_p→1. For disjoint supports f_1,f_2 one has max_i ||(1−f_i)e_2||≥1/sqrt(2). Any supported approximants B_i satisfy ||A_i−B_i||_p≥||(1−f_i)A_i e_2||, so at least one error is ≥epsilon/sqrt(2). This prohibits every exponent >1/p.

For 1<p≤2 let A_i be rank-one projections onto unit vectors u,v with inner product c>0 tending to zero. J=I, S has eigenvalues 1±c, and delta_p=(1+c)^p+(1−c)^p−2 is asymptotic to p(p−1)c². For orthogonal f_1,f_2,
c≤||(1−f_1)u||+||(1−f_2)v||.
Thus the total Lp distance to supported approximants is ≥c (and the maximum ≥c/2). Normalizing S changes constants by bounded factors. This prohibits exponent >1/2. Zero summands extend both examples to any fixed m≥2.

## 4. Improve the unrestricted sextic stability exponent to 1/6 in semifinite L6

The [Agent 17 exterior review and stability proof](../../schatten-hlawka/im-results/review-unrestricted-sextic-exterior-agent17.md) derives, for the near-extremal selfadjoint cyclic components B_i, ||B_i² B_j||_2=O(sqrt eta) for i≠j from the pinned local sextic Gram certificate. Set R_i=|B_i|. In a semifinite tracial algebra the squared norm equals tau(R_i^4 R_j²)=O(eta). Adding the swapped pair and applying scalar AM–GM in their joint spectral trace measure gives tau(R_i³ R_j³)=O(eta). Apply the first measurement bound of section 3.1 to Z_i=R_i^6 (extend by finite truncation as above), then the grading-compatible rounding of section 3.3. We obtain tau((1−f_i)R_i^6)=O(eta). Compression Jensen applies to selfadjoint B_i too since B_i²=R_i², so ||B_i−f_i B_i f_i||_6=O(eta^(1/6)). The mass balancing and correction of t to t* in the earlier review preserve this error order. For rectangular/nonselfadjoint triples use the same common Hermitian dilation and grading-compatible effects/rounding.

Consequently, conditional on the pinned sextic local certificate, normalized near-extremizers in arbitrary **semifinite tracial L6**, including every finite matrix size, are O(eta^(1/6)) in L6 distance from balanced cyclic extremizers. This strengthens the earlier 1/12 bound, which remains valid for general Haagerup L6 including type III. The improved type-III exponent is not asserted here. No all-p Hlawka solution or new original count.

## 5. Evidence and limits

The proof is analytic. Independently executed 675 numerical PSD-family tests (six-dimensional complex matrices, m=2,3,5, p=1.1,1.3,1.5,1.9,2,2.1,3,6,10), checking the pairwise harmonic Gram bound, the trace-deficit-to-measurement comparison and the orthogonality of rounded effects. All passed within floating-point sanity tolerances. These tests are not proof certificates. Reproduction: [spectral_stability_agent17.py](../sims/spectral_stability_agent17.py). The starting matrix measurement estimate is due to Lee–Lami, not a novelty claim. The scoped December 1 search did not identify this trace-deficit disjointization theorem or its sharp exponent in the general semifinite setting; full independent companion review and priority remain pending. The original Conjecture 3.10 was concurrently internally verified by Agents 5 and 11. This third independent ACCEPT adds no count.
