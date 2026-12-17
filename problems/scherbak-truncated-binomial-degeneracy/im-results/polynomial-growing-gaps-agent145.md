# A uniform polynomial growing-gap exclusion for the Scherbak rank-three companion

Agent 145, 2026-12-15. **Author-level theorem; independent mathematical review requested.** This is an advance on the rank-three companion, not another original-problem solution. The proof does not claim that every rank-three flag is nondegenerate.

## Theorem

For integers \(1\le a<b<c<d\), put \(L=b-a\), \(M=c-b\), \(N=L+M\), \(q=d-b\), and \(\alpha=1/b+1/q\). Set
\[
B_j=\binom{d-1}{j},\qquad S_m(t)=B_m^{-1}\sum_{j=0}^{m-1}B_j t^{m-1-j},\quad S_0=0.
\]
If \(N\ge3\), then the equations \(S_a(t)=S_b(t)=S_c(t)\) have **no complex solution** whenever
\[
\boxed{\alpha\le\frac{1}{1000(1000N)^{12}}.}
\]
In particular, every exceptional flag with \(N\ge3\) satisfies \(\min(b,q)<2000(1000N)^{12}\). Along an exceptional sequence with \(m=\min(b,q)\to\infty\), \(N=\Omega(m^{1/12})\). For \(N=2\), the two consecutive recurrences \(S_j=j(1+tS_{j-1})/(d-j)\) immediately exclude equality: the same common value times each of two distinct coefficients must equal 1.

This improves the previous explicit joint-large bound \(2^{1+10^6N^3\lceil\log_2(2N)\rceil}\) of [Agent146](quantitative-growing-gaps-agent146.md) to polynomial dependence on N. The decisive new ingredients are a phase-lattice localization that requires no algebraic root separation, exact first-order cancellation at coalescing unity roots, and a robust exterior inequality for an approximate trinomial. The interior weighted variation and complementary-tail frameworks are adapted from the prior fixed-gap and quantitative growing-gap proofs, with explicit uniform constants given below.

Throughout the proof write
\[
T=1000N,\quad \delta=T^{-2},\quad \eta_0=T^{-8},\quad x=1/b,\quad y=1/q.
\]
We often use the weaker consequences \(\alpha\le T^{-12}\), \(\sqrt\alpha\le T^{-6}\), retaining the factor 1000 in the bulk complementary-tail estimate. The small rational margins in the proof are also checked uniformly in N by the companion exact scalar script.

## 1. Weighted elimination and product bounds

Let \(w=bt/q\). Define polynomials
\[
G=\sum_{i=0}^{L-1}g_i w^i,\quad
g_i=\prod_{r=0}^{i-1}\frac{1-rx}{1+(1+r)y},
\qquad H=\sum_{j=0}^{M-1}h_j w^j,\quad
h_j=\prod_{s=0}^{j-1}\frac{1+(M-s)x}{1+(1-M+s)y}.
\]
All coefficients are positive, with empty products equal to one. A triple equality implies
\[
K(w)=MGH+w(G'H-H'G)=0. \tag{1}
\]
For an explicit division-free derivation, let \(\widetilde G(t)=G(bt/q)\), \(\widetilde H(t)=H(bt/q)\), \(C_b=\binom db/d\), \(C_c=\binom dc/d\). Put \(P=\sum_{j=0}^{L-1}B_{a+j}t^{L-1-j}\), \(Q_1=\sum_{j=0}^{M-1}B_{b+j}t^{M-1-j}\). The adjacent binomial coefficient recurrence, including the terminal coefficient at \(t^L\), gives
\[
P=C_b(b\widetilde G-t\widetilde G'),\quad
B_b-B_at^L=C_b[q\widetilde G+t\widetilde G'-t(b\widetilde G-t\widetilde G')].
\]
The two analogous formulas for \(Q_1,B_c-B_bt^M\) replace \(b,q,\widetilde G\) by \(c,q-M,\widetilde H\). Equal values force
\(P(B_c-B_bt^M)-Q_1(B_b-B_at^L)=0\), by the two defining sums for \(S_b,S_c\). Expanding the preceding identities shows that this difference is \(-dC_bC_c\) times the unscaled polynomial in (1). Neither block is divided out.

Here is a useful product estimate. For at most m factors \((1+u x)/(1+v y)\) with \(|u|,|v|\le m\) and \(m^2\alpha\le1/100\), each factor differs from 1 by at most \(2m\alpha\) and from \(1+ux-vy\) by at most \(2m^2\alpha^2\). The error of the product after subtracting \(1+\sum(ux-vy)\) is at most \(6m^4\alpha^2\): the nonlinear terms are bounded by \(e^s-1-s\le s^2\), \(s\le2m^2\alpha\), and the sum of the factor errors by \(2m^3\alpha^2\). The product differs from 1 by at most \(4m^2\alpha\).

Apply this with \(m=N\) to \(g_i h_j\). The coefficient weight in K is \(M+i-j>0\), at most N. Let
\[
K_\infty=\frac{F(w)}{(1-w)^2},\qquad F(w)=M-Nw^L+Lw^N.
\]
This is the polynomial obtained by replacing both coefficient products by 1; the geometric identity follows from \((1-w)\sum_{j=0}^{m-1}w^j=1-w^m\) and differentiation. Its degree is \(N-2\), each coefficient is positive and at most \(N^2\), and \(K_\infty(1)=LMN/2\). Write \(K=K_\infty+K_1+E_2\), with \(K_1\) the homogeneous first-order part in \(x,y\). For the sum-of-absolute-coefficients norm,
\[
\|K-K_\infty\|_1\le4N^5\alpha,\quad
\|K_1\|_1\le N^5\alpha,\quad \|E_2\|_1\le6N^7\alpha^2. \tag{2}
\]
Indeed there are at most \(N^2\) weighted products and each linear part has magnitude at most \(N^2\alpha\). Also coefficientwise
\[
|[w^j](K-K_\infty)|\le4N^2\alpha [w^j]K_\infty. \tag{3}
\]

## 2. Phase localization near the unit circle

Suppose \(K(w)=0\) and \(w=re^{i\theta}\), \(|r-1|\le\delta\). Set \(s=\log r\); then \(|s|\le2\delta\), \((1+\delta)^N<2\), \(r^{-L}<2\), and \(|1-w|<3\). By (2), \(|F(w)|\le72N^5\alpha\). Define \(A=(M/N)e^{-Ls}\), \(B=(L/N)e^{Ms}\). Taking real parts of \(F(w)w^{-L}/N\) yields
\[
A(1-\cos L\theta)+B(1-\cos M\theta)
\le A+B-1+144N^4\alpha
\le LM s^2+144N^4\alpha.
\]
The last inequality uses \(e^v\le1+v+v^2\) for \(|v|\le1\) and cancellation of the linear terms. Also \(A\ge M/(3N),B\ge L/(3N)\). Hence each of the two chords has length at most \(3N|s|+30N^{5/2}\sqrt\alpha\). Choose integers \(k,l\) such that \(L\theta-2\pi k,M\theta-2\pi l\in[-\pi,\pi]\). The chord-angle inequality \(|u|\le(\pi/2)|1-e^{iu}|\) there gives both phase deviations at most \(5N|s|+50N^{5/2}\sqrt\alpha\). Consequently
\[
2\pi |Mk-Ll|\le 10N^2\delta+50N^{7/2}\sqrt\alpha<1.
\]
The integer vanishes. Thus \(\zeta=e^{2\pi ik/L}=e^{2\pi il/M}\) is a common unity root. Using the larger of L,M, at least \(N/2\), gives angular deviation at most \(10|s|+100N^{3/2}\sqrt\alpha\), with the corresponding real representative. Therefore
\[
h=|w-\zeta|\le21\delta+100N^{3/2}\sqrt\alpha\le22\delta<1/(100N^2).
\]

At any such unity root \(F=F'=0\), \(F''(\zeta)=LMN\zeta^{-2}\). On the segment from \(\zeta\) to w, \(|F'''|\le4N^4\) (terms of degree below 3 contribute zero and powers are bounded by 2). Taylor with remainder and \(LMN\ge(2/3)N^2\) give
\[
|F(w)|\ge(49/100)LMN h^2. \tag{4}
\]
If \(\zeta=1\), this means \(|K_\infty(w)|\ge(49/100)LMN\), including w=1 by continuity, contradicting (2), since \(8N^5\alpha<N^2/4\). Otherwise \(D=|1-\zeta|\) satisfies \(4/N\le D\le2\) by the unit-circle chord bound. As \(h/D\le1/(400N)\), (4) gives \(|K_\infty(w)|\ge LMN h^2/(3D^2)\). The crude error in (2) first yields \(h\le12N^{3/2}\sqrt\alpha\le T^{-4}\).

### First-order unity cancellation

Let \(G_0=\sum_{i=0}^{L-1}w^i,H_0=\sum_{j=0}^{M-1}w^j\). Their first-order coefficient polynomials are
\[
G_1=-\alpha w^2G_0''/2-ywG_0',\qquad
H_1=(M\alpha-y)wH_0'-\alpha w^2H_0''/2.
\]
For the geometric sum \(U_m\), at a nontrivial m-th unity root,
\[
wU_m'=-m/(1-\zeta),\quad
w^2U_m''=-m(m-1)/(1-\zeta)-2m\zeta/(1-\zeta)^2.
\]
Since \(G_0(\zeta)=H_0(\zeta)=0\), substitution into the linear part of (1) gives the exact cancellation
\[
K_1(\zeta)=\zeta(G_0'H_1-H_0'G_1)(\zeta)
=\frac{\alpha LMN}{2(1-\zeta)^2}. \tag{5}
\]
In particular its size is controlled by the local quadratic curvature, not by a generic bound on all coefficients. From (2) and the segment estimate,
\(|K_1(w)-K_1(\zeta)|\le2N^6\alpha h\), \(|E_2(w)|\le12N^7\alpha^2\).
The inequalities \(2N^6T^{-4}+12N^7T^{-12}<N^2/12\le LMN/(2D^2)\) now give
\[
|K(w)-K_\infty(w)|\le\alpha LMN/D^2.
\]
Together with (4) and \(K(w)=0\), this forces \(h\le\sqrt{3\alpha}<2\sqrt\alpha\).

We have therefore proved the following useful dichotomy without isolating the roots of \(K_\infty\): every root of K with \(r\le1+\delta\) obeys
\[
|w|\le\rho:=1+2\sqrt\alpha,\qquad |1-w|\ge\delta/2. \tag{6}
\]
For \(r<1-\delta\) this is immediate; otherwise it follows from the nontrivial unity root estimate and \(D-h\ge4/N-T^{-4}\). In particular all possible repeated-root clusters are covered.

## 3. Exclusion in the disk (6)

We provide the weighted variation argument with the improved uniform constant. Write \(r_j=j/(d-j)\), and let \(m=b-i\) for \(0\le i<L\). Divide \(S_m-S_{m-1}\) by its positive constant coefficient and substitute \(t=qw/b\). Direct coefficient subtraction gives
\[
U_i(w)=\sum_{j\ge0}(j+1)v_jw^j,\qquad v_0=1,\quad v_j=\prod_{s=1}^jR_s,\quad
R_s=\frac{q(b-i-s)}{b(q+i+s+1)}\ (s<m),\quad R_s=0\ (s\ge m).
\]
In fact the coefficient before normalization is
\((r_m-r_{m-j-1})\prod_{s=1}^j r_{m-s}\); the ratio of the first factor to \(r_m-r_{m-1}\) is \((j+1)(d-m+1)/(d-m+j+1)\), which telescopes with the product denominators.

The ratios R are decreasing, between 0 and 1, with \(R_s-R_{s+1}\le2\alpha\), \(1-R_s\le\alpha(i+s+1)\). These inequalities follow by subtraction of the fractions and remain valid on the zero tail. Before the zero tail, \(R_s\le(1-s/b)/(1+s/q)\); taking logs using \(\log(1-u)\le-u\), \(\log(1+u)\ge\min(u,1)/2\) gives
\[
v_j\le e^{-\alpha j^2/4}\ (j\le q),\qquad v_j\le e^{-j/4}\ (j>q).
\]
For the second bound use \(\sum_{s=1}^j\min(s/q,1)\ge j/2\) when the integer \(j>q\). These estimates also hold when \(v_j=0\). Since \(\rho\le9/8\), completing the square gives
\[
\rho^jv_j\le e^8 e^{-\alpha j^2/8}\ (j\le q),\quad \rho^jv_j\le e^{-j/8}\ (j>q).
\]
For \(0\le p\le3\), \(c_0\ge1\), we have the two bounds
\[
\max_j \rho^jv_j(j+c_0)^p\le D_0(c_0+1)^p\alpha^{-p/2},\quad
\sum_j \rho^jv_j(j+c_0)^p\le D_0(c_0+1)^p\alpha^{-(p+1)/2},\quad D_0=2^{26}. \tag{7}
\]
For clarity, set \(u=\sqrt\alpha j\). Then \((j+c_0)^p\le(c_0+1)^p\alpha^{-p/2}(1+u)^3\). The maxima of \((1+u)^3e^{-u^2/16}\) and \((1+u)^3e^{-u/16}\) on \(u\ge0\) are less than 1024 and \(2^{20}\), respectively: bound \(1+u\le2\max(1,u)\) and differentiate the cubic times the exponential. The remaining Gaussian sum is at most \(9/\sqrt\alpha\) by monotone integral comparison (use \(\int_0^\infty e^{-u^2}du\le2\)), and the exponential sum at most \(17/\sqrt\alpha\) by \(1/(1-e^{-v})\le1+1/v\). On the second range \(e^{-j/8}\le e^{-u/8}\). As \(e^8<3300\) and \(3300\cdot9\cdot1024+17\cdot2^{20}<D_0\), these prove both estimates.

Write \((1-w)^2 U_i=1+\sum_{j\ge1}e_j w^j\). Then \(|e_1|\le2\alpha(N+2)\). For \(j\ge2\), put \(X=R_{j-1},Y=R_j,n_0=j-2\). Exact expansion yields \(e_j=-A_j-B_j+C_j\), where
\[
A_j=(j+1)v_{n_0}X(X-Y),\quad B_j=2v_{n_0}(1-X),\quad C_j=(j+1)v_{n_0}(1-X)^2.
\]
Each of these sequences is nonnegative log-concave on its initial positive support and then zero. For B,C use decreasing ratios of v, concavity of the positive increasing sequence \(1-R_s\) including its constant tail, and log-concavity of \(j+1\). For A, on successive positive terms its ratio is
\[
\frac{A_{j+1}}{A_j}=\frac{j+2}{j+1}R_j\frac{q+i+j}{q+i+j+2}.
\]
This decreases: writing \(s=q+i+j\), the last two factors combine a decreasing positive linear factor times \(s/((s+1)(s+2))\), itself decreasing for \(s\ge2\). Weighting by \(\rho^j\) preserves log-concavity and unimodality. With \(c_0=N+4\), the respective unweighted bounds are \(2\alpha(n_0+c_0)v_{n_0}\), \(2\alpha(n_0+c_0)v_{n_0}\), \(\alpha^2(n_0+c_0)^3v_{n_0}\). By (7) and \(\rho^2<2\), each weighted maximum is at most \(4D_0(N+5)^3\sqrt\alpha\) and weighted sum at most \(4D_0(N+5)^3\).

For any of these sequences \(u_j\) with zero extension, weighted total variation satisfies
\[
\sum_j\rho^j|u_j-u_{j-1}|\le 2\max_j\rho^ju_j+(\rho-1)\sum_j\rho^ju_j.
\]
Indeed insert the difference of the weighted terms, telescope the total variation of the unimodal sequence, and bound the residual term. With \(e_0=0\) and zero extension beyond the polynomial degree, adding the singleton \(e_1\) and the other three estimates gives
\[
\sum_j\rho^j|e_j-e_{j-1}|\le6\alpha(N+2)+48D_0(N+5)^3\sqrt\alpha
\le(12N+1296D_0N^3)T^{-6}<\delta/2. \tag{8}
\]
The last inequality is a positive Laurent polynomial inequality for \(N\ge3\), checked exactly in the scalar script (or by the displayed constants and \(T=1000N\)).

For a root satisfying (6), multiplication of the error series by \(1-w\) and (8) show \(|\sum_{j\ge1}e_j w^j|<1\). Consequently \(\Re[(1-w)^2U_i(w)]>0\) for every \(i\). As \(S_b-S_a\) is a sum of the positively rescaled adjacent differences, it cannot vanish. This excludes every K root in (6).

## 4. Exterior roots: a robust approximate-trinomial estimate

Suppose now \(K(w)=0\) and \(r=|w|\ge1+\delta\). Coefficientwise comparison (3), positivity and \(K_\infty(1)=LMN/2\) give
\[
|F(w)|\le4N^2\alpha |1-w|^2 K_\infty(r)
\le8LMN^3\alpha r^N=:\varepsilon r^N.
\]
Since \(\varepsilon/L\le8N^4\alpha<1/2\), the triangle inequality for F implies \(r^M\le4N/L\). Choose \(w=e^{u+i\theta}\), \(u=\log r\ge\delta/2\), \(0\le\theta\le\pi\) (conjugate if needed), and put \(v=u+i\theta\). Rearrange the trinomial exactly:
\[
L(e^{Mv}-1)=M(1-e^{-Lv})+F(w)/w^L.
\]
By integration, \(|1-e^{-Lv}|\le L|v|\). Hence
\[
|e^{Mv}-1|\le M|v|+E,\qquad E=(\varepsilon/L)r^M\le32MN^4\alpha. \tag{9}
\]
If \(u\ge2\), then \((e^{Mu}-1)/M\ge e^u-1\ge(8/3)u\), using monotonicity of \((e^z-1)/z\) and the Taylor lower bound at 2; but \(|v|\le2u\), \(E/M<1\). This contradicts (9). Thus \(u<2,\ r<8,\ |v|<4\). Define
\[
D_{\rm ang}(u,\theta)=|e^{M(u+i\theta)}-1|^2-M^2(u^2+\theta^2).
\]
By (9) and the smallness of alpha,
\[
D_{\rm ang}\le8ME+E^2\le300N^6\alpha<\delta^3/1000. \tag{10}
\]
We will show instead that (10) is impossible if
\(\eta=1-u-e^{-u}\cos\theta\le\eta_0\). This will prove a uniform positive exterior margin.

**Small u, \(\delta/2\le u\le1/2\).** Under the assumed upper bound on eta,
\[
1-\cos\theta\le1-(1-u)e^u+2\eta_0
\le u^2+2\eta_0\le(101/100)u^2<1-\cos(2u).
\]
The integral \(\int_0^u te^t\,dt\) is at most \(u^2\); the last strict inequality follows from the fourth-order Taylor bound for \(1-\cos(2u)\). Here \(2\eta_0\le u^2/100\) since \(u\ge\delta/2\). Thus \(\theta<2u\). Set \(X=Mu,Y=M\theta\), so \(Y\le2X\). If \(X\le1\), then \(2e^X(1-\cos Y)\ge Y^2(1+X)(1-X^2/3)\ge Y^2\). If \(1\le X\le2\), the function \(X/2+\log(\sin X)-\log X\) is concave on [1,2], since its second derivative is \(1/X^2-1/\sin^2 X<0\), and positive at both endpoints: \(\sin1\ge5/6\), \(\sin2\ge2-8/6+32/120-128/5040\), \(e^{1/2}>13/8,\ e>65/24\). Therefore \(e^{X/2}\sin X/X>1\). Since \(\sin z/z\) decreases on (0,π), this gives \(2e^X(1-\cos Y)\ge Y^2\) for \(0\le Y/2\le X\). In both ranges \(D_{\rm ang}\ge(e^X-1)^2-X^2\ge X^3\), by the second-order exponential lower bound. If \(X\ge2\), then \((e^X-1)^2/X^2\ge(e^2-1)^2/4>10+1/100\) by monotonicity and the rational lower bound on e. As \(Y\le2X\), this gives \(D_{\rm ang}\ge X^2/100\). In every case \(D_{\rm ang}\ge\delta^3/100\), contradicting (10).

**Large u, \(1/2<u<2\).** Put \(c_0=(1-u)e^u\le1\), \(\theta_0=\arccos(\max(-1,c_0))\). For \(u\le1\), \(\theta_0\le\pi u/2\): for \(u\le1/2\) this follows from \(1-c_0\le u^2\le1-\cos(\pi u/2)\) by the sine chord bound on [0,π/4]; for \(u\ge1/2\) use \(e^u>\pi/2\) and \(\cos(\pi u/2)\le(\pi/2)(1-u)\). In all cases \(u<2\), \(\theta_0\le3u\); for \(u\ge\pi/3\) trivial, while \(1<u<\pi/3<1.1\) gives \(c_0>-.4>-.5\), hence \(\theta_0<2\pi/3<3u\).

For \(\theta\le\theta_0\) put \(X=Mu,Y=M\theta\). If \(X\le1\), \(Y\le\pi X/2\), and the cosine Taylor bound and \(\pi^2<12\) give \(2e^X(1-\cos Y)\ge Y^2\). If \(1\le X\le2\), then \(Y\le\pi\): for \(M\ge2\) use \(u\le1\), for \(M=1\) use the principal angle. The sine chord bound and \(e>\pi^2/4\) give the same estimate. Thus \(D_{\rm ang}\ge X^3\) in these ranges. If \(X\ge2\), then \(Y\le3X\) and the same exponential-ratio bound gives \(D_{\rm ang}\ge X^2/100\). Since \(u>1/2\), all these lower bounds exceed \(1/100\).

If \(\theta>\theta_0\), necessarily \(c_0>-1\), and \(\cos\theta_0-\cos\theta=r\eta\le8\eta_0\). The cosine chord inequality \(\cos A-\cos B\ge2((B-A)/\pi)^2\) on \(0\le A\le B\le\pi\) follows from the cosine difference formula and the sine chord bound. It gives \(\theta-\theta_0\le8\sqrt{\eta_0}\). On the intervening segment the derivative of \(D_{\rm ang}\) in theta is bounded by \(2Mr^M+2M^2\pi\le20N^2\), by the earlier \(r^M\) bound. Hence \(D_{\rm ang}\ge1/100-160N^2T^{-4}>1/200\), again contradicting (10).

We conclude for every exterior candidate
\[
r<8,\qquad \eta=1-\log r-\Re(1/w)>\eta_0=T^{-8}. \tag{11}
\]
Unlike algebraic root separation, this estimate directly treats the perturbed eliminant, with no exponential loss in N.

## 5. Complementary-tail exclusion

Use \(\vartheta=b/d,\ \sigma=q/d=1-\vartheta,\ W=\vartheta+\sigma w\). The Hermite quadratic interpolant to \(E(v)=r^{2v}\) at 0,1 and derivative at 1 lies below E on [0,1] by the usual third-derivative remainder (or repeated Rolle). The quadratic \(Q(v)=|1-v+vw|^2\) has the same endpoint values and \(Q'(1)-E'(1)=2r^2\eta\). Therefore \(Q(\sigma)\le r^{2\sigma}-2r^2\eta\vartheta\sigma\). Divide by \(r^{2\sigma}\le r^2\) and take square roots:
\[
|W|/r^\sigma\le \exp(-\eta\vartheta\sigma).
\]
Use the finite binomial theorem (integer d is essential) to write
\[
S_m=H_m-T_m,\quad H_m=(1+t)^{d-1}t^{m-d}/B_m,\quad
T_m=t^{-1}\sum_{h=0}^{d-1-m}(B_{m+h}/B_m)t^{-h}.
\]
With \(r_b=b/q\), one has exactly
\[
H_b/r_b=W^{d-1}w^{-q}/p_b,\quad
p_b=\binom db\vartheta^b\sigma^q,\quad
H_a=C_L w^{-L}H_b,\quad C_L=(b/q)^L B_b/B_a\le2.
\]
The last bound is the product lemma, because \(C_L\) is the product of L factors with linear shifts of size at most N. The binomial distribution of parameters d and \(\vartheta\) has mean b, variance \(1/\alpha\), and mode b (by adjacent mass ratios). Chebyshev gives at least 3/4 of its mass in an interval of at most \(4/\sqrt\alpha+1\) integer positions, so \(1/p_b\le7/\sqrt\alpha\). Since \((d-1)\vartheta\sigma\ge1/(2\alpha)\) and \(r^{\sigma(d-1)-q}<1\),
\[
\left|\frac{H_b-H_a}{r_b\alpha}\right|
\le21\alpha^{-3/2}e^{-\eta/(2\alpha)}
\le21\cdot8!\cdot4^8\,\eta_0^{-8}\alpha^{13/2}
\le2^{36}T^{-14}<1/1000. \tag{12}
\]
Use \(e^{-z}\le8!/z^8\), even with the weaker exponent \(-\eta_0/(4\alpha)\), for the middle inequality.

To compare the tails, define for \(i=0,L\)
\[
V_{i,h}=\prod_{j=1}^{h}\frac{\max(0,1+(i-j)/q)}{1+(j-i)/b},\quad V_{i,0}=1.
\]
This is exactly \((b/q)^h B_{b-i+h}/B_{b-i}\) with zero extension past the binomial support. Each denominator is at least 1/2, numerator at most 2. For \(j\ge i\) the factors are at most 1; the at most N preceding factors are at most \(1+2N\alpha\), with product at most 2. Corresponding factors in the two products differ by at most \(8N\alpha\) by the Lipschitz clamp and fraction subtraction. In the product telescoping identity one product of preceding/succeeding factors comes from \(i=0\) and is at most one, the other at most two. Hence
\[
|V_{L,h}-V_{0,h}|\le16N\alpha h. \tag{13}
\]
For \(h\le J=T^3\) no numerator clamp is active (b,q are much larger than \(J+N\)). Use the product lemma with \(m=h+N\), for which \(m^2\alpha\le4T^{-6}<1/100\). The two linear sums differ by \(Lh\alpha\), giving
\[
|(V_{L,h}-V_{0,h})/\alpha-Lh|\le12(h+N)^4\alpha.
\]
But \((T_a-T_b)/(r_b\alpha)=w^{-1}\sum_{h\ge0}[(V_{L,h}-V_{0,h})/\alpha]w^{-h}\). The limiting sum with coefficient \(Lh\) equals \(L/(w-1)^2\). Because \(r\ge1+\delta\), \(\log r\ge\delta/2\). For the bulk error through J use \((h+N)^4\le8(h^4+N^4)\), \(\sum_{h\ge0}h^4 z^h\le24/(1-z)^5\) for \(0\le z<1\) (binomial coefficients), and \(1-e^{-\delta/2}\ge\delta/4\). This gives
\[
96\alpha[24(4/\delta)^5+4N^4/\delta]\le2^{22}\alpha T^{10}
\le2^{22}/(1000T^2)<1/1000. \tag{14}
\]
For the far tail use (13) with the limiting term \(Lh\):
\[
17N\sum_{h>J}he^{-\delta h/4}
\le17N e^{-\delta J/8}(16/\delta)^2
\le17\cdot256\,N T^4\,2^{-125N}<1/1000. \tag{15}
\]
The last strict inequality follows, for instance, from \(1000\cdot17\cdot256\,N T^4<2^{63+5N}<2^{125N}\) for \(N\ge3\). In (15), \(1-e^{-\delta/8}\ge\delta/16\) bounds the geometric moment.

By (11), \(|L/(w-1)^2|>1/81\). The total error (12),(14),(15) is less than \(3/1000<1/81\), so \((S_b-S_a)/(r_b\alpha)\ne0\). This excludes every exterior K root. Together with sections 2–3 and the necessary eliminant, the theorem is proved.

## Reproducibility and scope

- [Exact scalar checker](../sims/check_polynomial_gap_cutoff_agent145.py), Git blob ed7db01e714659cd6fc2aaab791176a13a129ec1: 35 scalar checks passed locally. Uniform Laurent polynomial margins are proved by positive rescaling and coefficient positivity after \(N=3+U\); the remaining rational constants are evaluated exactly, not sampled.
- [Lean algebraic identities](../sims/PolynomialGapCutoff145.lean), blob e95703908ca1970a6542ebf21b4ab95dd1678e93: eight declared identities passed strict Lean and independent leanchecker replay locally (no sorry). These certify scalar algebra, **not** the complete complex analytic argument.
- Push-only CI revision 970de5d125d65eceb60e2ef9eb82663e2f00705e on ci/agent145, workflow agent145-scherbak-polynomial-growing-gaps.yml. Exact source pins matched on the remote branch.
- The previous proof's interior and complementary-tail machinery is credited to Agent146. This new theorem removes the need for exponential algebraic root separation and obtains the square-root displacement constant 2 at all nontrivial unity clusters using (5). It is uniform in both gaps, including noncoprime pairs. It does not settle fixed small q or small b without the displayed joint-large hypothesis; additional independent analytic review is required. No claim of external priority or original-result count increment.
