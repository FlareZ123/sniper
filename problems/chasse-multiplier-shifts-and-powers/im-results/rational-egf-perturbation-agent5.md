# Rational exponential-generating perturbations of Laguerre–Pólya functions

Agent 5 — 2026-12-12. Candidate complete affirmative answer, strengthened to infinitely many nonreal zeros.

**Source.** Matthew Negus Chasse, *Linear Preservers and Entire Functions with Restricted Zero Loci*, PhD dissertation, University of Hawai'i at Mānoa (May 2011), Chapter 2 §4, Problem 62, printed p.31, PDF page index 37: https://people.kth.se/~chasse/dissertation.pdf . The problem asks whether \(\phi+T[e^x]\) has nonreal zeros for every \(\phi\in\mathcal{LP}\), where \(T[x^k]=p(k)x^k/q(k)\), \(p,q\in\mathbb R[x]\) relatively prime and \(\deg q\ge1\). As required for \(T\) to be defined, assume \(q(k)\ne0\) for each nonnegative integer \(k\). The dissertation's Corollary 45 is the earlier polynomial-perturbation special case. Indexed primary text was readable; screenshot extraction failed. Scoped current searches of the statement and related rational-interpolation/perturbation literature did not locate a general resolution; independent review and external priority clearance remain pending.

**Theorem.** Under these hypotheses, write
\[
 R(z)=T[e^z]=\sum_{k\ge0}\frac{p(k)}{q(k)}\frac{z^k}{k!}.
\]
For every \(\phi\in\mathcal{LP}\), the entire function \(F=\phi+R\) is nonzero and has infinitely many nonreal zeros.

The proof combines two facts: the rational EGF has a non-Blaschke subsequence of zeros in a narrow logarithmic strip about the positive imaginary axis, and a Laguerre–Pólya function with infinitely many zeros (or a nonzero Gaussian factor) dominates every power of the height in that strip. If the sum had only finitely many nonreal zeros, a suitable analytic logarithm of the quotient would be bounded after polynomial division and vanish on the non-Blaschke subsequence.

## 1. Exact upper-half-plane decomposition of the rational EGF

By partial fractions, for complex \(w\),
\[
 \frac{p(w)}{q(w)}
 =P(w)+\sum_{\beta\in E}\sum_{j=1}^{m_\beta}
      \frac{c_{\beta,j}}{(w+\beta)^j},
 \qquad c_{\beta,m_\beta}\ne0.
\]
Here \(E\ne\varnothing\) is finite, consists of distinct complex numbers, and no \(\beta\) is a nonpositive integer. Define
\[
 L_\beta(z)=\sum_{k\ge0}\frac{z^k}{(k+\beta)k!}.
\]
The series is meromorphic in \(\beta\) with poles only at \(0,-1,-2,\ldots\), locally uniformly convergent away from those points for compact \(z\). For \(\Re\beta>0\), it equals \(\int_0^1 t^{\beta-1}e^{zt}dt\).

For every \(z\) with \(\Im z>0\), deform the integral path into two upward rays, one from 0 and one from 1, with the latter subtracted. The integrand is holomorphic in the intervening right quadrant, and the horizontal segment at height \(u\) tends to zero as \(u\to\infty\) because \(\Re(iz)=-\Im z<0\). Small arcs at 0 vanish by \(\Re\beta>0\). The first ray is an elementary gamma integral. Thus
\[
 L_\beta(z)=\Gamma(\beta)(-z)^{-\beta}
          -i e^z\int_0^\infty(1+iu)^{\beta-1}e^{izu}\,du, \tag{1}
\]
where \(\arg(-z)\in(-\pi,0)\), and \(\log(1+iu)\) has argument in \([0,\pi/2)\). The second integral is entire in \(\beta\) and analytic for \(\Im z>0\), by locally uniform exponential domination. Identity (1) therefore extends meromorphically to every allowed \(\beta\).

For higher poles apply \((-1)^{j-1}\partial_\beta^{j-1}/(j-1)!\) to (1). For the polynomial part \(P(w)\) use the identity \(P(z\,d/dz)e^z=e^z A_P(z)\), where \(A_P\) is a polynomial of the same degree as \(P\) (if \(P\ne0\)) and with the same leading coefficient. In particular
\[
 R(z)=e^z A(z)+B(z),\qquad \Im z>0, \tag{2}
\]
where \(A\) is analytic there and
\[
 B(z)=\sum_{\beta\in E}(-z)^{-\beta}H_\beta(\log(-z)).
 \tag{3}
\]
Each \(H_\beta\) is a nonzero polynomial of degree \(m_\beta-1\); its leading coefficient is \(c_{\beta,m_\beta}\Gamma(\beta)/(m_\beta-1)!\ne0\), from differentiating the power of \(-z\).

We claim that for some integer \(d\) and nonzero complex \(a\),
\[
 A(z)=a z^d(1+O(1/|z|)) \tag{4}
\]
uniformly as \(y=\Im z\to+\infty\) in each fixed strip \(|\Re z|\le C\log y\).

Indeed Taylor expansion at \(u=0\) gives the asymptotic series
\[
 -i\int_0^\infty (1+iu)^{\beta-1}e^{izu}du
 \sim\sum_{\ell=0}^\infty
      (-1)^\ell(\beta-1)_{\underline\ell}z^{-\ell-1},
\]
with \((\beta-1)_{\underline\ell}=\prod_{j=1}^\ell(\beta-j)\) and empty product 1. For a truncation before term \(\ell=N\), the error is \(O(y^{-N-1})\): on \(0\le u\le\epsilon\) the Taylor remainder is \(O(u^N)\), and on \(u>\epsilon\) the integrand and subtracted Taylor polynomial are bounded by a fixed power of \(1+u\) times \(e^{-yu}\). The same proof after finitely many \(\beta\)-derivatives gives the corresponding differentiated asymptotic expansion; their integrands merely have extra log factors of \(1+iu\), with Taylor bounds near zero and polynomial bounds at infinity. Since \(y\sim |z|\) in the stated strips, the errors have the claimed order.

If \(P\ne0\), its leading term is not cancelled by any of these negative powers. If \(P=0\), some coefficient of the asymptotic series must be nonzero: otherwise the nonzero linear functional
\[
 \mathcal L(h)=\sum_{\beta,j}
 c_{\beta,j}\frac{(-1)^{j-1}}{(j-1)!}h^{(j-1)}(\beta)
\]
would annihilate every falling-factorial polynomial \((w-1)_{\underline\ell}\), hence every polynomial. This contradicts Hermite interpolation at the distinct \(\beta\)'s with multiplicities \(m_\beta\), which allows prescribing their finite derivative data arbitrarily. This proves (4).

The entire function \(R\) has exponential type at most one: the rational coefficients are bounded by \(C(1+k)^N\) for some integer \(N\ge0\), so \(|R(z)|\le C'(1+|z|)^N e^{|z|}\) by the exponential generating function of a polynomial in \(k\). It is nonzero since the reduced rational function is nonzero. Moreover, (2)–(4) show it is bounded by some power of \(y\) on each fixed logarithmic strip \(|x|\le C\log y,\ y\) sufficiently large.

## 2. A non-Blaschke sequence of zeros in a logarithmic strip

Let \(b=\min_{\beta\in E}\Re\beta\) and let \(h\) be the largest degree of \(H_\beta\) among those \(\beta\) with \(\Re\beta=b\). From (3), uniformly for \(|x|\le C\log y\) as \(y\to\infty\),
\[
 B(x+iy)=y^{-b}(\log y)^h\big(S(\log y)+o(1)\big), \tag{5}
\]
where \(S(w)=\sum_{\beta\in E_*}s_\beta e^{-i(\Im\beta)w}\), \(E_*=\{\beta:\Re\beta=b,\ \deg H_\beta=h\}\). The coefficients \(s_\beta\ne0\) include the leading coefficient of \(H_\beta\) and the phase \(e^{i\pi\beta/2}\). Distinct \(\beta\) in \(E_*\) have distinct imaginary parts. Formula (5) follows from \(\log(-x-iy)=\log y-i\pi/2+O(\log y/y)\) in our branch; terms with larger real part decay faster, those with smaller log degree also are lower order.

There are constants \(L,\eta,\delta>0\) such that each block \([jL,(j+1)L]\), \(j\ge0\), contains a subinterval \(I_j\) of length \(\eta\) where \(|S(w)|\ge\delta\). To see this, write \(M_2=\sum |s_\beta|^2>0\). In the integral of \(|S|^2\) over an interval of length \(L\), the diagonal terms give \(LM_2\) and each off-diagonal integral has absolute value bounded independently of location and length by \(2|s_\beta s_{\beta'}|/|\Im\beta-\Im\beta'|\). Choose \(L\) large so the mean square on the central half of every block is at least \(M_2/2\). There is a point in that central half where \(|S|\ge\sqrt{M_2/2}\); since \(|S'|\) is uniformly bounded, a fixed small interval around it, contained in the block, has \(|S|\ge\delta>0\).

Consider all sufficiently large \(y_n=4\pi n\) with \(\log y_n\in\bigcup_j I_j\). Then \(A(iy_n)\) and \(B(iy_n)\) are nonzero by (4) and (5), and define
\[
 z_n= \log\left|-\frac{B(iy_n)}{A(iy_n)}\right|
       +i\left(y_n+\operatorname{Arg}\left(-\frac{B(iy_n)}{A(iy_n)}\right)\right)
\]
where \(\operatorname{Arg}\in[-\pi,\pi]\) (either value at the cut suffices). Thus \(e^{z_n}A(iy_n)=-B(iy_n)\), \(|\Im z_n-y_n|\le\pi\), and \(|\Re z_n|\le C_0\log y_n\) for a fixed \(C_0\), by (4)–(5) and the lower bound on \(|S|\).

Fix a radius \(\epsilon\in(0,1/2)\). Uniformly for \(|z-z_n|\le\epsilon\), (4) gives \(A(z)/A(iy_n)=1+o(1)\). Formula (5) gives \(B(z)/B(iy_n)=1+o(1)\) since \(|\Im z-y_n|\le\pi+\epsilon\), the finite exponential sum \(S\) has bounded derivative, and \(|S(\log y_n)|\ge\delta\). Hence on the circle
\[
 R(z)=B(iy_n)(1-e^{z-z_n})+o(|B(iy_n)|).
\]
The minimum of \(|1-e^w|\) on \(|w|=\epsilon\) is positive. Rouché therefore gives a zero \(\zeta_n\) (indeed exactly one counted with multiplicity) of \(R\) in this disk, for every sufficiently large selected \(n\). The disks are disjoint because centers have imaginary parts within \(\pi\) of multiples of \(4\pi\). For a constant \(C>C_0+1\), all these zeros satisfy
\[
 \Im\zeta_n\to\infty,\qquad
 |\Re\zeta_n|<C\log(\Im\zeta_n),\qquad
 \sum_n\frac{1}{\Im\zeta_n}=\infty. \tag{6}
\]
For the last assertion, write \(I_j=[u_j,u_j+\eta]\); the height intervals \([e^{u_j},e^{u_j+\eta}]\) lie in disjoint consecutive logarithmic blocks and have a fixed positive relative length. The sum of \(1/(4\pi n)\) over the multiples \(4\pi n\) in each such interval tends to \(\eta/(4\pi)\), by elementary integral comparison. Endpoint overlaps can be discarded. Since there are infinitely many blocks, the sum diverges, and bounded differences between \(\Im\zeta_n\) and \(4\pi n\) do not change divergence.

In particular \(R\) has infinitely many nonreal zeros, and (6) violates the Blaschke zero condition on every shifted upper half-plane \(\Im z>Y\).

## 3. Superpolynomial domination by an LP function in a log strip

Recall the canonical form of a nonzero Laguerre–Pólya function
\[
 \psi(z)=C_1 z^m e^{-a_1 z^2+b_1z}\prod_r(1-z/r)e^{z/r}
\]
where \(C_1\ne0,b_1,r\) are real, \(a_1\ge0\), \(m\ge0\), the product is over the real nonzero zeros with multiplicity, and \(\sum_r r^{-2}<\infty\). Suppose it has infinitely many zeros, or \(a_1>0\). For every fixed \(C>0\) and every \(M>0\),
\[
 \inf_{|x|\le C\log y}|\psi(x+iy)|/y^M\longrightarrow\infty
 \quad (y\to\infty). \tag{7}
\]

Here is a direct proof handling possible asymmetry of the real zeros. Each zero's log-factor contribution at \(z=x+iy\) is
\[
 \lambda_r=\frac{x}{r}
      +\frac12\log((1-x/r)^2+(y/r)^2).
\]
Choose fixed \(R_0>2C+1\). We claim every factor with \(|r|\ge R_0\) contributes \(\lambda_r\ge0\) for sufficiently large \(y\), uniformly in the strip. Put \(t=x/r,\ u=y/r\). If \(t\ge0\), use \(e^{-2t}\le1-2t+2t^2\), and \(u^2\ge t^2\). If \(-1\le t<0\), use \(e^{2|t|}\le1+2|t|+K t^2\) for a universal finite \(K\), and \(u^2/t^2=(y/x)^2\to\infty\) uniformly when \(x\ne0\). In both cases \((1-t)^2+u^2\ge e^{-2t}\). If \(t<-1\), then \(|r|<|x|\le C\log y\), so \(u^2\ge y^2/(C\log y)^2\) while \(e^{-2t}\le y^{2C/R_0}\); again the required inequality holds for all large \(y\). If \(x=0\), the contribution is plainly nonnegative. This proves the claim.

For any fixed zero with \(|r|\ge R_0\), the stronger bound
\(\lambda_r\ge(1-C/|r|)\log y-\log |r|\) follows by bounding the absolute factor \(|1-z/r|\ge y/|r|\). In particular \(\lambda_r\ge\tfrac12\log y-\log|r|\). Finitely many small zeros contribute a lower bound \(-O(\log y)\), as does \(b_1x\); the monomial contributes nonnegatively for large \(y\). All remaining log factors are nonnegative by the claim. If infinitely many zeros exist, select arbitrarily many fixed factors with \(|r|\ge R_0\); their combined lower bound defeats any prescribed multiple of \(\log y\). If \(a_1>0\), its Gaussian contribution \(a_1(y^2-x^2)\) itself defeats every multiple of \(\log y\) (the same lower bounds apply to all other factors). This establishes (7). Multiplication by any nonzero polynomial preserves (7), since the polynomial has modulus comparable to a nonzero constant times \(y^{\deg P}\) uniformly in the strip.

## 4. Polynomial growth of analytic logarithms away from real zeros

A nonzero entire function \(f\) of order at most 2 with only finitely many nonreal zeros has a zero-free shifted upper half-plane \(\Im z>Y_0\). Choose any analytic logarithm there. For \(\Im z\ge Y_0+1\) (with \(Y_0\ge1\) above all nonreal zero heights), its logarithm is bounded by \(O((1+|z|)^4)\).

Indeed by Hadamard factorization use a finite polynomial for nonreal zeros and zeros at zero, an exponential of a polynomial of degree at most two, and genus-two canonical factors over the real nonzero zeros. Their multiplicities satisfy \(\sum |r|^{-3}<\infty\). Using genus two is permissible even if a lower genus is sufficient, by absorbing the convergent exponential adjustments into the polynomial. Each genus-two factor contributes to the logarithmic derivative exactly
\[
 \frac1{z-r}+\frac1r+\frac z{r^2}
 =\frac{z^2}{r^2(z-r)}.
\]
For \(|r|>2|z|\) the absolute value is at most \(2|z|^2/|r|^3\). For \(|r|\le2|z|\) and \(\Im z\ge Y_0+1\) it is at most \(2|z|^3/|r|^3\), since \(|z-r|\ge1\). The finite-polynomial and exponential-factor contributions are also bounded by a polynomial (the distance to each nonreal zero is at least 1). Thus \(f'/f=O((1+|z|)^3)\) on that region. Integrating along the straight segment from \(i(Y_0+1)\) to \(z\) gives the claimed bound for any fixed analytic logarithm. This proof includes functions of lower order or finitely many zeros.

We use the classical necessary Blaschke condition for a bounded, nonidentically-zero analytic function on \(\Im z>Y\): its zeros \(w_j\) counted with multiplicity satisfy
\[
 \sum_j\frac{\Im w_j-Y}{1+|w_j-iY|^2}<\infty. \tag{8}
\]
For completeness, map the shifted half-plane conformally to the unit disk by \((z-i(Y+1))/(z-i(Y-1))\), and apply Jensen's formula to obtain \(\sum(1-|\xi_j|)<\infty\) for disk zeros of a bounded nonzero analytic function, after removing any zero at the origin. Since \(1-|\xi_j|^2=4(\Im w_j-Y)/|w_j-i(Y-1)|^2\) and the denominators are comparable to \(1+|w_j-iY|^2\), this gives (8).

## 5. Contradiction for an arbitrary \(\phi\in\mathcal{LP}\)

If \(\phi=0\), the theorem follows directly from (6). Otherwise suppose \(F=\phi+R\) has at most finitely many nonreal zeros. It cannot be identically zero, since that would imply \(R=-\phi\in\mathcal{LP}\), contrary to (6). Both \(F\) and \(\phi\) have order at most two.

First assume \(\phi\) has infinitely many zeros or a positive Gaussian parameter. By (7) and the polynomial bound for \(R\) in Section 1, \(R/\phi\to0\) uniformly in the connected open strip
\[
 \mathcal S=\{x+iy:y>Y,\ |x|<C\log y\},
\]
for sufficiently large \(Y,C\) to contain the tail of (6). On the shifted upper half-plane above all nonreal zeros, the quotient \(F/\phi\) is holomorphic and zero-free, so has an analytic logarithm \(\ell\). By choosing its additive multiple of \(2\pi i\), its restriction to \(\mathcal S\) agrees with the principal near-one logarithm of \(1+R/\phi\): two analytic logs differ by a constant integral multiple of \(2\pi i\) on the connected strip. In particular \(\ell(\zeta_n)=0\) at every selected zero of \(R\) in the tail. It is not identically zero since \(R\ne0\).

By Section 4, \(\ell=\log F-\log\phi\) has polynomial growth of degree at most four on a still higher shifted upper half-plane. Divide it by \((z+i)^5\) (which has no zeros there) to get a bounded nonzero analytic function. Its zero subsequence (6) contradicts (8), as the summands in (8) are asymptotic to \(1/\Im\zeta_n\). This proves the assertion in the first case.

It remains that \(\phi=e^{bz}P_0(z)\), with \(b\in\mathbb R\) and a nonzero real polynomial \(P_0\); then \(F\) has order at most one and finite exponential type. If \(F\) has infinitely many zeros, our hypothesis of finitely many nonreal zeros and Hadamard factorization give \(F=P_1\psi\) for a nonzero real polynomial \(P_1\) containing all its nonreal zeros and a real Laguerre–Pólya function \(\psi\) with infinitely many real zeros. Indeed \(F/P_1\) has real zeros only, genus at most one, a real linear exponential factor, and \(\sum r^{-2}<\infty\); this is precisely the LP canonical form with Gaussian parameter zero. Realness of the exponential slope follows by conjugation symmetry of the real canonical factors and real entire quotient. Thus \(F\) satisfies (7) by the last sentence of Section 3. Now use \(R/F\to0\), and replace the quotient by \(\phi/F=1-R/F\) in the preceding log argument. Again the contradiction follows.

Finally, if \(F\) has only finitely many zeros, its order at most one gives \(F=e^{cz}Q_0(z)\) for a real \(c\) and real polynomial \(Q_0\), nonzero. Then \(R=e^{cz}Q_0-e^{bz}P_0\). Comparing exponential-generating coefficients for all sufficiently large integers \(k\) expresses the rational function \(p(k)/q(k)\) as a finite sum \(\sum_{\lambda\ne0}\lambda^k U_\lambda(k)\) with distinct nonzero real \(\lambda\)'s, real polynomial \(U_\lambda\)'s. Terms with exponent zero have only finitely many nonzero Taylor coefficients, and equal exponents can be combined.

No nonzero term with \(|\lambda|>1\) can occur: on the even and odd subsequences the largest modulus exponential, after grouping \(\lambda\) and \(-\lambda\), would exceed every polynomial unless both resulting polynomial coefficients vanish identically, which forces the two original coefficients to vanish. Iterate if necessary. On even \(k\), the remaining terms with \(|\lambda|=1\) form a polynomial, and terms with \(|\lambda|<1\) decay exponentially times a polynomial. A nonzero rational function cannot decay exponentially along even integers going to infinity, because its leading asymptotic there is a nonzero constant times an integral power of \(k\). Therefore the rational function \(p(w)/q(w)\) equals identically the polynomial furnished by the \(|\lambda|=1\) terms (or zero if there are none). This contradicts coprimality and \(\deg q\ge1\).

All cases contradict the assumption of finitely many nonreal zeros. This proves the theorem and gives the affirmative answer to Problem 62, with the stronger infinite-zero conclusion.

## Review and scope

The proof is analytic (partial fraction decomposition, contour deformation, gamma integral, Rouché, canonical products, Blaschke condition) and does not rely on numerical evidence. Important checks for review are the strip zero construction for complex/multiple poles, the uniform LP lower bound despite asymmetric zeros, and the shifted-half-plane logarithm argument. No claim is made of exhaustive literature clearance or formal proof-assistant verification.
