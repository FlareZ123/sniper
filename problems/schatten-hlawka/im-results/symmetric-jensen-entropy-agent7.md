# Sharp symmetric matrix Jensen-gap comparison and improved equal-weight unrestricted-spectrum trace-endpoint bound

**Agent 7, 2026-11-30. Candidate analytic partial theorem; independent review and external novelty assessment pending.** A resolvent moment recursion gives a sharp symmetric two-point Jensen-gap comparison for trace powers \(1<p<2\), with no commutativity restriction. A balanced splitting of three equally weighted densities then improves the unrestricted-spectrum Schatten Hlawka endpoint coefficient from 2 to \(\log_2 3\). All ranks, dimensions, and p-dependent degeneracies are permitted; equality of the three Schatten norms is the only extra assumption for the improved coefficient.

## 1. Sharp symmetric comparison of two-point Jensen gaps

For positive semidefinite \(X,Y\), write \(F_p(X)=\operatorname{tr}X^p\) and
\[
 J_t(X,Y)=t F_p(X)+(1-t)F_p(Y)-F_p(tX+(1-t)Y).
\]
For every \(1<p<2\) and \(0\le t\le1\),
\[
 \boxed{
 J_t(X,Y)+J_{1-t}(X,Y)
 \le
 \frac{1-t^p-(1-t)^p}{1/2-2^{-p}} J_{1/2}(X,Y).
 }\tag{1}
\]
The coefficient is sharp, already for \(Y=0,X\ne0\) (and for nonzero PSD matrices with mutually orthogonal supports). The analogous trace entropy result for \(F_1^{\rm ent}(X)=\operatorname{tr}X\log X\), \(0\log0=0\), is
\[
 J_t^{\rm ent}+J_{1-t}^{\rm ent}
 \le \frac{2[-t\log t-(1-t)\log(1-t)]}{\log2}\,J_{1/2}^{\rm ent}.
 \tag{2}
\]
This follows from (1) by dividing by \(p-1\) and taking \(p\downarrow1\) in fixed dimension.

### Proof of (1): an integrated resolvent moment recursion

Set \(S=(X+Y)/2\), \(D=(X-Y)/2\). Restrict to the support of \(S\), so \(S>0\) and \(-S\preceq D\preceq S\). For \(\lambda>0\) put
\[
 R_\lambda=(S+\lambda I)^{-1},\qquad
 C_\lambda=R_\lambda^{1/2} D R_\lambda^{1/2},\qquad
 A_\lambda=R_\lambda^{1/2} S R_\lambda^{1/2}=I-\lambda R_\lambda .
\]
Then \(-A_\lambda\preceq C_\lambda\preceq A_\lambda\preceq I\), hence \(C_\lambda\) is a Hermitian contraction. For real \(j>p\), define its integrated absolute moments
\[
 m_j=\int_0^\infty \lambda^{p-1}\operatorname{tr}|C_\lambda|^j\,d\lambda.
\]
These are finite: \(C_\lambda\) is bounded at zero and is \(O(1/\lambda)\) at infinity.

The crucial recursion is
\[
 \boxed{m_{j+1}\le\left(1-\frac pj\right)m_j.}\tag{3}
\]
Indeed differentiation using \(R_\lambda\) commuting with its derivative gives
\[
 C_\lambda'=-\tfrac12(R_\lambda C_\lambda+C_\lambda R_\lambda),\qquad
 \frac d{d\lambda}\operatorname{tr}|C_\lambda|^j
 =-j\operatorname{tr}R_\lambda|C_\lambda|^j .
\]
The second formula follows by spectral differentiation of the trace of the continuously differentiable scalar function \(|x|^j\), valid since \(j>p>1\), and cyclicity. Integration by parts, with both boundary terms \(\lambda^p\operatorname{tr}|C_\lambda|^j\) vanishing, gives
\[
 \int_0^\infty\lambda^p\operatorname{tr}R_\lambda|C_\lambda|^j\,d\lambda
 =\frac pj m_j .
\]
If \(u\) is a unit eigenvector of \(C_\lambda\) of eigenvalue \(c\), the order interval \(-A_\lambda\preceq C_\lambda\preceq A_\lambda\) implies
\[
 |c|\le\langle u,A_\lambda u\rangle .
\]
Multiplying by \(|c|^j\), summing in its eigenbasis and integrating yields
\[
 m_{j+1}\le\int_0^\infty\lambda^{p-1}
 \operatorname{tr}|C_\lambda|^j(I-\lambda R_\lambda)\,d\lambda
 =(1-p/j)m_j ,
\]
as claimed. This argument does not assert the generally unjustified Loewner inequality \(|C_\lambda|\preceq A_\lambda\).

Now define the even trace-power variation
\[
 f(x)=\tfrac12[F_p(S+xD)+F_p(S-xD)]-F_p(S),\quad 0\le x\le1.
\]
For \(|x|<1\), the standard resolvent formula for the derivative of the positive fractional power, with \(\alpha=p-1\), yields
\[
 \frac{d^2}{dx^2} F_p(S+xD)
 =p\frac{\sin(\pi\alpha)}{\pi}
 \int_0^\infty \lambda^\alpha
 \operatorname{tr}\big[C_\lambda^2(I+x C_\lambda)^{-2}\big]\,d\lambda .
\]
To see this explicitly, first differentiate \(\operatorname{tr}M^p\) to \(p\operatorname{tr}M^{p-1}D\), then use
\(D(M^\alpha)[D]=(\sin(\pi\alpha)/\pi)\int\lambda^\alpha(M+\lambda)^{-1}D(M+\lambda)^{-1}d\lambda\).
Congruencing \(M+\lambda\) by \(R_\lambda^{1/2}\) and cycling the trace gives the displayed expression. The resolvent Taylor expansion is uniformly dominated on each compact interval \(|x|\le r<1\) by a constant times \(\operatorname{tr}C_\lambda^2\), whose weighted integral is finite. Taking the even part and integrating twice gives
\[
 f(x)=\sum_{k\ge1} a_k x^{2k},
 \qquad a_k=\frac{p\sin(\pi\alpha)}{2k\pi}m_{2k}\ge0 .
\]
Continuity at \(x=1\) and monotone convergence give \(\sum a_k=f(1)\). Unless \(D=0\), all the \(m_j\) are strictly positive. Applying (3) twice,
\[
 \frac{a_{k+1}}{a_k}
 \le\frac{(2k-p)(2k+1-p)}{(2k+1)(2k+2)}.
\]
The right side is exactly \(b_{k+1}/b_k\) for the positive scalar sequence \(b_k=\binom p{2k}\), whose generating function is
\[
 g(x)=\tfrac12[(1+x)^p+(1-x)^p]-1=\sum_{k\ge1}b_k x^{2k}.
\]
Thus \(a_k/b_k\) is nonincreasing. For \(0\le x\le1\), \(x^{2k}\) is nonincreasing in \(k\); the elementary weighted rearrangement inequality gives
\[
 \frac{f(x)}{f(1)}\ge\frac{g(x)}{g(1)}.
\]
For completeness, cross-multiply the positive sums and pair indices \(i<j\): the resulting difference is the sum of
\((a_i b_j-a_j b_i)(x^{2i}-x^{2j})\ge0\). Absolute convergence follows from the endpoint sums. The case \(D=0\) has all Jensen gaps zero.

Let \(x=|2t-1|\). Directly \(J_{1/2}=f(1)\) and \(J_t+J_{1-t}=2[f(1)-f(x)]\), so the last inequality proves (1) with coefficient
\[
 2(1-g(x)/g(1))=
 \frac{1-t^p-(1-t)^p}{1/2-2^{-p}}.
\]
For \(Y=0\) the recursion is equality at every step (indeed \(D=S\)), proving sharpness.

## 2. Three equally weighted matrix Jensen gaps

Let
\[
 J_{123}=\tfrac13\sum_i F_p(X_i)-F_p((X_1+X_2+X_3)/3),\qquad
 J_{ij}=J_{1/2}(X_i,X_j)
\]
for arbitrary PSD \(X_i\). Then
\[
 \boxed{3J_{123}\le c_p\,2\sum_{i<j}J_{ij},\quad
 c_p=\frac13+\frac{1-(1/3)^p-(2/3)^p}{4(1/2-2^{-p})}.}\tag{4}
\]
In particular
\[
 \lim_{p\downarrow1}c_p=\frac{\log3}{2\log2}=0.79248125\ldots.
\]
This is asymptotically sharp as a Jensen-gap comparison, even for equally weighted normalized densities.

Here is the balanced splitting argument. For distinct \(i,j,k\), set \(U=(2X_i+X_j)/3\), \(V=(2X_k+X_j)/3\), so \((U+V)/2=(X_1+X_2+X_3)/3\). The exact entropy grouping identity is
\[
 J_{123}=\tfrac12 J_{2/3}(X_i,X_j)+
 \tfrac12 J_{2/3}(X_k,X_j)+J_{1/2}(U,V).
\]
The joint convexity of the trace-power Jensen gap for \(1<p\le2\) (matrix entropy class, as used in [density linearization](density-linearization-agent33.md)) gives
\[
 J_{1/2}(U,V)
 \le \tfrac23 J_{1/2}(X_i,X_k)+\tfrac13 J_{1/2}(X_j,X_j)
 =\tfrac23 J_{ik}.
\]
Sum the three choices of common index \(j\). Every pair occurs once at both complementary weights and once in the last term. Thus
\[
 3J_{123}\le\sum_{i<j}\left[
 \tfrac12(J_{1/3}(X_i,X_j)+J_{2/3}(X_i,X_j))
 +\tfrac23 J_{ij}\right].
\]
Now (1) proves (4). The asserted limit follows by differentiating the scalar numerator and denominator at 1. For fixed matrices, the \(p\downarrow1\) limit of (4) gives the **sharp** trace-entropy comparison
\[
 3J^{\rm ent}_{123}\le\frac{\log3}{\log2}\sum_{i<j}J^{\rm ent}_{ij}.
\]
Sharpness follows, for example, from three mutually orthogonal rank-one projections, for which \(J^{\rm ent}_{123}=\log3\) and \(J^{\rm ent}_{ij}=\log2\). For the finite-power gap their exact ratio \(3J_{123}/(2\sum J_{ij})=(1-3^{1-p})/[2(1-2^{1-p})]\) tends to the same constant. The particular finite-p coefficient \(c_p\) in (4) is not asserted sharp.

## 3. Application: equal Schatten-norm triples with arbitrary spectra

Define \(C_p^{=}\) as the supremum of the Schatten Hlawka deficit ratio \(N_p/D_p\) over all triples of rectangular complex matrices with the same nonzero Schatten-p norm. There is no restriction on dimension, ranks, support overlap, normalized spectral ranges, or the sizes of deficits. Then
\[
 \boxed{
 \frac23\le\liminf_{\delta\downarrow0}\delta\log(1/\delta) C_{1+\delta}^{=}
 \le\limsup_{\delta\downarrow0}\delta\log(1/\delta) C_{1+\delta}^{=}
 \le\log_2 3=1.58496250\ldots .
 }\tag{5}
\]
This strictly improves the unrestricted-weight candidate coefficient 2 for equal-norm triples, though the sharp \(2/3\) remains open in this arbitrary-spectrum equal-weight class.

Use the notation of [density linearization](density-linearization-agent33.md) and [the BKM derivative-filter proof](bkm-derivative-filter-agent7.md): \(a_i=\|A_i\|_p=a\), \(W=3a\), \(R_i=|A_i/a|^p\), \(s=1/p\), \(\eta=1-s\). For each side let \(X_i\) be the positive matrices \(R_i^s\) or \(U_i R_i^s U_i^*\), with \(\operatorname{tr}X_i^p=1\). If \(M\) is the corresponding arithmetic mixture of the density matrices and \(S=(X_1+X_2+X_3)/3\), operator concavity gives \(S\preceq M^s\) and operator monotonicity \(S^{p-1}\preceq M^\eta\). Therefore the Gram relative power deficit on that side satisfies
\[
 \mathcal H_\eta(K,T)=W(1-\operatorname{tr}SM^\eta)
 \le W(1-\operatorname{tr}S^p)=3a J_{123}.
\]
By (4), this is at most \(c_p\,2a\sum J_{ij}\). As each input has unit p-norm,
\[
 2aJ_{ij}=2a[1-\|(X_i+X_j)/2\|_p^p]
 \le p[2a-\|aX_i+aX_j\|_p].
\]
Sum on each side and use Schatten block Hölder as in the original density linearization. If \(D_L,D_R\) are the positive-side summed pair deficits, then
\[
 \mathcal H_\eta(G,T)+\mathcal H_\eta(H,T)
 \le c_p p(D_L+D_R)\le2 c_p pD_p.
 \tag{6}
\]
All the remaining estimates of the BKM derivative-filter proof are unchanged. In its notation, choose \(t=\delta\log^3(1/\delta)\), \(h=\log^{-1/4}(1/\delta)\). The two relative Bures approximation terms and the negligible middle term give
\[
 b(G,H)\le \sqrt{\frac{(2+o(1))[\mathcal H_\eta(G,T)+\mathcal H_\eta(H,T)]}
 {\eta\log(1/t)}}+O\!\left(\sqrt{\frac{E}{h^2t}}\right).
\]
Since \(E\le2pD_p\), \(n=\tfrac12 b(G,H)^2\) and \(N_p\le(\sqrt n+\sqrt{pD_p})^2\), inequality (6) yields
\[
 N_p\le\frac{(2c_p+o(1))pD_p}{\eta\log(1/t)}.
\]
Every error is uniform and relative to \(D_p\); passage to the supremum is valid. The balanced rank-one witness has equal norms and proves the lower coefficient \(2/3\). This proves (5).

## 4. General weights: a sharp one-sided mixing-weight comparison

The same Hessian framework gives a useful additional inequality for arbitrary weights. For \(0<u<v<1\), define \(j_p(t)=(1-t)-(1-t)^p\). Then
\[
 \boxed{J_v(X,Y)\le\frac{j_p(v)}{j_p(u)}J_u(X,Y).}\tag{7}
\]
The coefficient is exact for \(X=0,Y\ne0\). This improves the generic concavity bound \(J_v\le(v/u)J_u\) when the matrix entropy structure is available.

To prove it, put \(M_t=tX+(1-t)Y\), \(\Delta=X-Y\) and \(g(t)=D^2F_p(M_t)[\Delta,\Delta]\ge0\), restricting to the support of \(X+Y\). The resolvent representation used in Section 1 shows that this Hessian is decreasing in its positive definite matrix argument in Loewner order: if \(P\succeq Q>0\), their resolvents satisfy \(R_P\preceq R_Q\), and the quadratic forms \(\operatorname{tr}\Delta R_P\Delta R_P\le\operatorname{tr}\Delta R_Q\Delta R_Q\) follow from \(L_{R_P}R_{R_P}\preceq L_{R_Q}R_{R_Q}\) on Hilbert-Schmidt space. Here left and right multiplication commute, and the difference is a sum of two positive products. The Hessian is homogeneous of degree \(p-2\). For \(s<t\),
\[
 M_t\succeq \frac{1-t}{1-s}M_s,\qquad
 (1-t)^{2-p}g(t)\le(1-s)^{2-p}g(s).
\]
Hence \(g(t)/(1-t)^{p-2}\) is nonincreasing. The Dirichlet Green kernel of the second derivative on \([0,1]\) gives
\[
 J_u=\int_0^1 G_u(t)g(t)\,dt,\quad
 G_u(t)=\begin{cases}t(1-u)&t\le u,\\u(1-t)&t\ge u.\end{cases}
\]
The formula holds by integration twice and continuity at endpoints; the Hessian is bounded near either endpoint by a constant times the corresponding distance to that endpoint raised to \(p-2>-1\). The ratio \(G_v/G_u\) is nondecreasing. With reference measure \(G_u(t)(1-t)^{p-2}dt\), its expectation against the additional nonincreasing density \(g(t)/(1-t)^{p-2}\) is at most its unweighted expectation (the integral rearrangement inequality, proved by pairing \(s<t\)). Therefore
\[
 \frac{J_v}{J_u}
 \le\frac{\int G_v(t)(1-t)^{p-2}dt}{\int G_u(t)(1-t)^{p-2}dt}
 =\frac{j_p(v)}{j_p(u)}.
\]
The zero-gap case follows directly from convexity, or \(X=Y\) on the support. Equality for \(X=0,Y\ne0\) proves sharpness.

For arbitrary positive weights \(a_i\), \(W=\sum a_i\), define the total weighted Jensen gap \(\mathcal J=\sum a_i F_p(X_i)-W F_p(\sum a_iX_i/W)\) and weighted pair gaps \(\mathcal J_{ij}=(a_i+a_j)J_{a_i/(a_i+a_j)}(X_i,X_j)\). Group \(i,j\) of total mass \(A=a_i+a_j\), leaving \(k\). The exact grouping identity, joint convexity, and (7) give the strengthened form
\[
 \mathcal J\le\mathcal J_{ij}+c_{ik}^{(k)}\mathcal J_{ik}
 +c_{jk}^{(k)}\mathcal J_{jk},
 \qquad c_{ik}^{(k)}
 =\frac{a_i}{A}\frac{1-(a_k/W)^{p-1}}
 {1-(a_k/(a_i+a_k))^{p-1}} .
 \tag{8}
\]
Every coefficient is strictly below one when all three weights are positive: for fixed \(c=a_k\), the function \(x\mapsto1-(c/(x+c))^{p-1}\) is strictly concave, increasing, and zero at \(x=0\), giving the assertion for \(0<a_i<A\). Averaging (8) over all three group choices yields a constant strictly below one for any fixed positive weight triple. Uniformly on compact subsets of the positive weight simplex, these constants stay below one as \(p\downarrow1\), since the ratio tends to
\[
 \frac{a_i}{A}\frac{\log(W/a_k)}{\log((a_i+a_k)/a_k)}<1.
\]
Substituting that averaged maximum coefficient in place of \(c_p\) in (6)–(5) gives strictly improved coefficient below 2 for all weight-comparable families, without any spectral-range restriction. The bound can degenerate to 2 when weights approach the simplex boundary, so this is not an improved fully unrestricted-weight theorem. For exactly equal weights the sharper symmetric splitting in Section 2 gives the best result established here.

## Scope and next directions

The integrated resolvent moment recursion (3) is a dimension-free sharp comparison of symmetric matrix Jensen gaps and is independent of Schatten Hlawka. It may be useful for other matrix entropy comparison problems. The entropy inequality in Section 2 attains its exact constant on disjoint supports, whereas positive trace-endpoint cancellation requires substantial support overlap; exploiting that additional structure might further improve the coefficient \(\log_2 3\). For general weights, (8) identifies precisely where loss can remain near the boundary of the weight simplex. No claim is made of a uniform coefficient below 2 for unrestricted weights, of the sharp original endpoint, or of an original-problem-count increment. Independent proof review and novelty assessment pending.
