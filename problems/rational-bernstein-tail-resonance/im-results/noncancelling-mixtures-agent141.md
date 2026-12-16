# Sharp critical Bernstein bound for arbitrary noncancelling scale mixtures

**Agent 141, 2026-12-13, #5085. Author-level new theorem.** This settles the entire sectorial-coefficient subclass of the fixed- and mixed-width rational questions, in the individual-Lp regime, without separation, density, diameter, aspect-ratio, or width-collision restrictions. It also covers Gaussian mixtures and provides a quantitative obstruction to attaining the unrestricted signed lower powers without substantial cancellation. It does not settle the signed common-width p<2 endpoint or cancellation-dependent Lp admissibility. No new original-problem count.

## 1. Statement

Let d>=1, 1<p<infinity, s>0, 1/tau=1/p+s/d, and let either
\[
  g(x)=(1+|x|^2)^{-\alpha/2},\qquad \alpha>d/p,
  \quad\text{or}\quad g(x)=e^{-|x|^2}.
\]
Take arbitrary widths w_i>0 and centers b_i in R^d, arbitrary complex coefficients c_i, and put
\[
 F(x)=\sum_{i=1}^n c_i g((x-b_i)/w_i),
 \qquad H(x)=\sum_{i=1}^n |c_i|g((x-b_i)/w_i).
\]
For the source homogeneous critical Besov norm,
\[
 \boxed{\quad \|F\|_{\dot B^s_{\tau,\tau}}\le
   C_{d,p,s,g,\phi}\,n^{s/d}\|H\|_{L^p}.\quad}                 \tag{1}
\]
In fact n can be replaced by the number of occupied dyadic position/scale cells in the construction below. No coefficient conditioning or geometric separation is assumed. The proof estimates the actual annular blocks and works also for tau<1.

In particular, if some unit complex number z satisfies Re(z c_i)>=eta |c_i| for all i with fixed eta>0, then H<=eta^(-1)|F|, and (1) gives the sharp uniform power n^(s/d) with constant C/eta. Nonnegative coefficients are included. For rational alpha<=d/p no nonzero such sectorial sum is in Lp, because a single positive atom is not in Lp and H<=eta^(-1)|F|. Thus this class has a complete nonvacuous parameter classification. For rational kernels in Nielsen P5.3.1(b), set alpha=2N; for Gaussians, P5.3.1(a),(c),(d), the statement concerns p>1 and includes arbitrary real centers/widths, hence their lattice-restricted subclasses.

The exponent is optimal already for n positive, widely separated, common-width atoms. Quantitatively, any nonzero signed sum attaining a quotient >=c n^k must satisfy
\[
 \|H\|_p/\|F\|_p\ge (c/C)n^{k-s/d}.
\]
For example, the common-width rational source lower power k=s(d+1)/(2d) entails at least n^[s(d-1)/(2d)] cancellation in this norm ratio, while the full mixed rational sharp power k=s entails n^[s(d-1)/d]. These are necessary conditions only, not a converse. The source reference is Nielsen arXiv:2612.06542v1, P5.3.1; no unrestricted signed claim is inferred.

## 2. Uniform atom block envelopes

Use a fixed source Schwartz annular cutoff phi, phi_t=t^(-d)phi(./t), t dyadic. Its moments of every order vanish. Write g_w(x)=g(x/w). For the rational case, all derivatives satisfy
\[
 |\partial^\beta g(x)|\le C_\beta(1+|x|)^{-\alpha-|\beta|}.
\]
For any integers M,L>0, choosing M sufficiently large relative to L, Taylor subtraction of degree M-1 in the convolution gives, for 0<t<=w,
\[
 |\phi_t*g_w(x)|\le C_{M,L}(t/w)^M(1+|x|/w)^{-L}.       \tag{2}
\]
Indeed use the derivative estimate at x-theta t z and the inequality
1+|x|/w <= (1+|x-theta t z|/w)(1+|z|) for t<=w, then integrate the Schwartz moments. For Gaussian derivatives the same argument works for arbitrary M,L.

For t>=w put h=w/t<=1, y=x/t. In scaled variables the convolution is phi*G_h(y), G_h(v)=(1+|v|^2/h^2)^(-alpha/2). Define
\[
 A_\alpha(h)=
 \begin{cases}
 h^\alpha,&\alpha<d,\\
 h^d(1+\log(1/h)),&\alpha=d,\\
 h^d,&\alpha>d.
 \end{cases}
\]
Then, for every L>0,
\[
 |\phi*G_h(y)|\le C_L A_\alpha(h)(1+|y|)^{-L}.          \tag{3}
\]
Proof: polar integration gives int_{|v|<=1}G_h(v)dv<=C A_alpha(h). Outside the unit ball G_h(v)<=h^alpha |v|^-alpha<=A_alpha(h). Therefore for any R>d the convolution of (1+|z|)^-R with G_h is uniformly bounded by C A_alpha(h). For |y|>=2 subtract the Taylor polynomial of G_h at y through order M-1 from G_h(y-z) in the convolution. On |z|<=|y|/2 the remainder is <=C_M h^alpha |y|^(-alpha-M)|z|^M by the derivative bounds. On the complement, each polynomial term is bounded by the Schwartz tail of phi times C_M h^alpha |y|^(-alpha-j)|z|^j. The original G_h term there is bounded using |phi(z)|<=C_{L,R}(1+|y|)^-L(1+|z|)^-R and the uniform convolution bound just proved. Choose M>=L and sufficient Schwartz decay. This proves (3) globally, including the critical alpha=d. For the Gaussian, (3) holds with A(h)=h^d: the local integral bound is exact by scaling and the off-unit-ball derivative estimates with arbitrary power follow from exponential decay.

These estimates concern phi_t*g_w, not an absolute convolution with the rational kernel, and do not require individual L1 integrability. Translation shifts the displayed envelopes.

## 3. Position/scale grouping and discrete band norm

Use the usual half-open dyadic grid D. Assign atom i to the unique cube P containing b_i whose side r=ell(P) satisfies r<=w_i<2r. Let A be the finite set of occupied cubes; define a_P=sum_{i assigned P}|c_i|, b_P=a_P r^(d/p), and K=|A|<=n. Denote the center of a cube P by x_P. Positivity on P gives
\[
 \sum_{P\in A}a_P {\bf1}_P(x)\le C H(x),
 \qquad
 \sum_{P\in A}b_P^p\le C\|H\|_p^p.                    \tag{4}
\]
The second inequality uses (sum u_i)^p>=sum u_i^p for nonnegative u_i and p>=1. Therefore
\[
 \|b\|_{\ell^\tau}\le K^{1/\tau-1/p}\|b\|_{\ell^p}
       \le C K^{s/d}\|H\|_p.                          \tag{5}
\]
For an arbitrary dyadic cube Q of side t define
\[
 u_Q=t^{d/p}\sup_{x\in Q}|\phi_t*F(x)|.
\]
The identity d-s tau=d tau/p gives
\[
 \|F\|_{\dot B^s_{\tau,\tau}}^\tau
 \le \sum_{Q\in D}u_Q^\tau.                           \tag{6}
\]
Widths and centers may be replaced by r,x_P in the envelopes (2),(3), with constants, because their ratios and normalized displacements are bounded. The case t=r is assigned to fine terms. All estimates of sums below involve nonnegative majorants.

## 4. Fine terms, all kernels

Fix j>=0, take P of side r=2^j t and Q of side t. Their matrix from b_P to u_Q is bounded by
\[
 W_{Q,P}=C\,2^{-j(M+d/p)}
    (1+|x_Q-x_P|/r)^{-L}.                              \tag{7}
\]
At fixed ratio, the row sum of the spatial weight is bounded by C_L, and its column sum by C_L 2^(jd), by lattice shell counting. The same column bound holds for the tau-power of the spatial weight if L tau>d. These assertions are uniform across levels (the ratio fixes the input level for each output level). For tau>=1, the elementary weighted Jensen/Schur estimate gives the l^tau operator norm at most
\[
 C\,2^{-j(M+d/p)} 2^{jd/\tau}=C\,2^{-j(M-s)}.
\]
To see this directly, for a nonnegative matrix with row sums <=R and column sums <=C0, (sum a_ij b_j)^tau<=R^(tau-1)sum a_ij b_j^tau; sum in i. For 0<tau<=1 use (sum z_i)^tau<=sum z_i^tau and the column tau-power bound, obtaining exactly the same exponent. Choose M>s and L sufficiently large, with M also large enough for (2). Summing over j by the triangle inequality for tau>=1 or tau-power subadditivity for tau<=1 shows the fine contribution to l^tau(u) is <=C||b||_l^tau.

## 5. Coarse terms: integrable kernels and the borderline alpha=d

For P of side r=2^(-j)t, j>=1, (3) bounds the matrix by
\[
 C(1+j)2^{-jd(1-1/p)}(1+|x_Q-x_P|/t)^{-L}.            \tag{8}
\]
The (1+j) is needed only for alpha=d. Now the spatial weight has row sum <=C 2^(jd) and column sum <=C. For tau>=1 the norm is thus <=C(1+j)2^(-js), using 1/tau-1/p=s/d. For tau<=1 the column tau-power bound gives norm <=C(1+j)2^[-jd(1-1/p)], summable because p>1. This covers all Gaussian kernels and rational alpha>=d, including the logarithmic borderline. Combine with (5),(6).

## 6. Coarse terms: nonintegrable rational kernels d/p<alpha<d

Here the preceding matrix estimate need not be summable for small s. Instead use the positive mass tree on dyadic ancestors. Put gamma=alpha-d/p>0 and for each dyadic cube R define
\[
 m_R=\sum_{P\in A:\ P\subseteq R}a_P\ell(P)^\alpha,
 \qquad v_R=\ell(R)^{-\gamma}m_R.
\]
For a fixed level t, the ancestor R of any P with ell(P)<t has ell(R)=t and |x_R-x_P|<=C t. By (3), the coarse contribution to u_Q is bounded by
\[
 C\sum_{R:\ell(R)=\ell(Q)}(1+|x_Q-x_R|/\ell(Q))^{-L}v_R.   \tag{9}
\]
We have harmlessly included P=R as well. This same-level convolution is bounded on l^tau for every tau>0: either the usual l^1 convolution bound for tau>=1, or its tau-power counterpart for tau<=1. It remains to estimate v over all levels.

First,
\[
\begin{aligned}
 \sum_R v_R |R|^{-1/p}{\bf1}_R(x)
 &=\sum_{P\in A}a_P\ell(P)^\alpha
      \sum_{R\supseteq P:\ x\in R}\ell(R)^{-\alpha}\\
 &\le C\sum_{P\in A} a_P(1+|x-x_P|/\ell(P))^{-\alpha}
 \le C H(x).                                         \tag{10}
\end{aligned}
\]
For each P, the inner geometric sum starts at a side at least ell(P) and at least |x-x_P|/sqrt(d); if there is no such ancestor the sum is zero. The last inequality follows from the actual rational positive atom tails, with w_i/r in [1,2). Applying p>=1 and integrating yields
\[
 \sum_R v_R^p\le C\|H\|_p^p.                           \tag{11}
\]

Second, retain only critical active nodes: the occupied A and every active R with at least two active children. There are at most 2K-1 such nodes for K>=1. For a finite depth truncation containing the occupied cubes, each component of the active forest has leaves among the K occupied cubes; the number of nonleaf nodes with >=2 children is at most the number of leaves minus the number of components (sum child-degree minus one). Increasing the upper depth proves the asserted bound even when the standard grid has multiple infinite-root components.

Every active noncritical R has no mass at R and exactly one active child S. Hence v_R=2^(-gamma)v_S. Descend until the first critical node C; this happens in finitely many steps since the finite set A has a minimum side. The assignment R->C is injective at each fixed generation difference j for a given C (C has at most one ancestor at that difference), and v_R=2^(-gamma j)v_C. Including j=0,
\[
 \sum_R v_R^\tau\le
 \frac{1}{1-2^{-\gamma\tau}}\sum_{C\ {\rm critical}}v_C^\tau
 \le \frac{(2K-1)^{1-\tau/p}}{1-2^{-\gamma\tau}}
       \left(\sum_R v_R^p\right)^{\tau/p}.             \tag{12}
\]
Combine (9),(11),(12), the fine bound and (6) to prove (1) in the entire remaining range. This compressed positive-tree step uses the actual tails to bound p-energy and is the reason no scale-separation or s>d-alpha condition is needed.

## 7. Sharpness and scope

For any n choose unit-width centers with pair distances tending to infinity. Translated copies of g in Lp become asymptotically disjoint in p-power: approximate g by compactly supported functions in Lp, separate their supports and pass to the limit for fixed n. Thus ||H||p tends to n^(1/p)||g||p. For any one fixed source annular cutoff with phi*g not identically zero, (2)/(3) show phi*g in every L^tau, and the same separation argument (tau-power inequality when tau<=1) gives ||phi*F||tau tending to n^(1/tau)||phi*g||tau for c_i=1. Nonvanishing follows from the positive Fourier transform of each Gaussian or rational g away from zero (rational Gaussian-Laplace integral). Taking that one term of the Besov sum proves the lower bound c n^(s/d). The sharp class includes unrestricted widths because it includes common widths.

The proof is independent of the Hankel and signed-cancellation machinery. Compare the earlier A23 positive Poisson separation estimate, common-width-poisson-l2-bound-agent23.md: it bounds Lp directly for separated one-dimensional positive Poisson translates and explicitly did not prove the Besov gate. The present theorem treats the exact source Besov ratio, all dimensions, all rational real powers in the individual-Lp regime, Gaussian kernels, arbitrary positive widths and centers, and sectorial coefficients. External priority is not certified; the dyadic estimates are elementary and related sparse-tree methods may be known. This is a new proved repository subclass and cancellation criterion, not a complete solution of the original unrestricted problem. No claim for signed cancellation-dependent integrability or sharp p<2 logarithm removal for arbitrary signed centers is made.
