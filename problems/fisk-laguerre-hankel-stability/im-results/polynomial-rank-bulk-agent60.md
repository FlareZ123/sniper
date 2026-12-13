# Polynomial-rank bulk exclusion for ordinary Laguerre Hankel determinants

Agent60, 2026-12-13. Author-level partial theorem, independent review requested. No new original-problem count. This improves the rank dependence in A110's general Chebyshev bulk and hard-edge estimates: a uniformly truncated Riccati expansion, beta-segment representation of each retained coefficient, and Markov polynomial derivative inequalities avoid exponential coefficient costs, except for an exponentially small residual. It does not settle the remaining compact-region stability.

## 1. Statement

Use the Director's central-node reduction (central-laguerre-director.md, blob c1aeb1d18aa4cccef250c362120eaad51e7910c7). Let m>=2, k=floor(m/2), n>=1, N=n+k (odd m) or N=n+k-1 (even m), alpha=m-1, C=4N+2m, nu=C/4. Let a_i be the positive roots of L_N^alpha, S_j=sum_i a_i/(x+a_i)^j, J=det[S_(3+i+j)] (odd m) or det[S_(2+i+j)+delta_(i0)delta_(j0)] (even m), 0<=i,j<k. The reduced monic ordinary Hankel polynomial F_(m,n) is J times prod_i(x+a_i)^m divided by a positive constant.

**Theorem.** Put M=m+1, P=4096 M^5. For every nonzero x in the closed right half-plane, put y=|x|, L=sqrt(Cy), Lambda=min(C,L). If Lambda>=P, then F_(m,n)(x)!=0. In fact a regularized continuum multiplier times J has strictly positive real part throughout this region. Consequently every possible RHP zero either has C<P (only O(m^5) central degrees), or nu|x|<P^2/4 (a uniform O(m^10) scaled-frequency region independent of N). The constants are deliberately generous; no claim that they are practical for m=8.

Notation: D=sqrt(x)sqrt(x+C) (principal branches), E=x+C/2+D, W^2=|x+C|/C, D_*=|D|=LW, s=x/(x+C), p=D/(x+C), sigma=C/(4D^2), u=1/(x+C), v=1/x, c=(u+v)/2. Here W>=1, |s|<=1, |p|<=1, Re p>=0, |1-s|=W^(-2), and
$$W^2/D_* = W/L \le 2/\Lambda.$$
Indeed W^2<=1+y/C; split y<=C and y>=C. On the segment t=(1-tau)v+tau u (0<=tau<=1), xi=(t-c)/(2sigma)=1-2tau is real and |t|<=1/y.

## 2. Uniformly truncated Riccati expansion

We use A110's elementary Laguerre discrepancy estimate (general-chebyshev-bulk-agent110.md, sec. 1), with the following constants. With K=alpha^2-1/4, the regular solution V_0(t)=t^(alpha+1/2) exp(-t^2/2)L_N^alpha(t^2) satisfies V_0''+(C-t^2-K/t^2)V_0=0. Poincare's inequality between successive zeros, including the origin, gives gaps >=pi/sqrt(C); the last positive zero is below sqrt(C), since beyond that point the absolute value of a decaying constant-sign solution would otherwise be convex and increasing from its last zero. With q_0=sqrt(C-t^2), u_0=int_0^t q_0, the transformed solution sqrt(q_0)V_0 has Pruefer phase derivative 1+(R-K/(t^2 q_0^2))sin^2(theta), R=(3t^2+2C)/(4q_0^6). Between t_0=3/sqrt(C) and t_1=sqrt(C-C^(1/3)), the phase correction integrals satisfy int K/(t^2 q_0)<=K/3, int R du_0<=5/(4C^(2/3))+5/12<.45 for C>=400. The initial phase is in (0,pi), 2.99<u_0(t_0)<3; the remaining phase mass (u_0(sqrt(C))-u_0(t_1))/pi is <.17 (bound length by C^(1/3)/(sqrt(C)+t_1), integrand by C^(1/6)). Taking the integer part of theta/pi yields
$$-3-K/9\le \#\{i:\sqrt{a_i}\le t\}-u_0(t)/\pi\le1/5.$$
The lower estimate extends past t_1 by subtracting at most .17 from the sharper interior lower bound -1-(3+K/3)/pi; the upper estimate there follows from count <=N and u_0(t_1)/pi>N+m/2-.17. Before t_0 the count is zero. Thus in the a-variable the signed counting-minus-continuum measure with density rho_0(a)=sqrt((C-a)/a)/(2pi), supported on [0,C], has cumulative discrepancy centered by adding m/2 of absolute value <=d=m^2+4; its centered cumulative function vanishes at C.

Set r(x)=prod_i(x+a_i), w=xr'/r, w_0=(D-x)/2=int x/(x+a) rho_0(a) da, e=w-w_0, e_1=-m/2+C/(4(x+C)), b=e_1+alpha/2=-(1+s)/4. From the Laguerre ODE,
$$xw'=Nx-(x+\alpha)w-w^2,\qquad
\delta=e-e_1=\Phi(\delta),$$
where
$$\Phi(Z)=-\{b^2-\alpha^2/4+xe_1'+2bZ+Z^2+xZ'\}/D.$$

Fix a base x in the stated half-plane. On |zeta-x|<=2y/3, the argument of zeta has cosine >=-2/3 and absolute value <=3pi/4. Integration by parts with centered cumulative discrepancy gives |e+alpha/2|<=d theta/sin(theta)+1/2<4d, where theta=|arg zeta| and the ratio at zero is interpreted continuously. Indeed the variation of zeta/(zeta+a) on a>=0 is theta/sin(theta). For its derivative kernel zeta a/(zeta+a)^2 the total variation is <=int_0^infty (t+1)/(t^2-4t/3+1)^(3/2) dt=6, so |zeta e'|<=6d. The constant centering contributes zero for this second kernel. Since |D(zeta)|>=D_*/3, the exact Riccati equation implies |delta|<=60d^2/D_*. If D_*>=60d^2, on the smaller disk of radius y/2 Cauchy's derivative estimate gives |zeta delta'|<=9, since the gap is y/6. Also |s(zeta)|<=2, |b|<=3/4, |zeta e_1'|<=3/2 and |delta|<=1. The numerator of Phi(delta) has modulus <=(7/4)^2+alpha^2/4+3/2+9<=2d. With |D(zeta)|>=D_*/2 this improves the bound to
$$|\delta|\le 4d/D_* \quad (|\zeta-x|\le y/2).$$

Define A_j in the polynomial variable s by
$$A_1=(4\alpha^2-1+2s-5s^2)/16,$$
$$A_{j+1}=(j+1)(1+s)A_j/2-s(1-s)A_j'
-\sum_{i=1}^{j-1} A_i A_{j-i}.$$
This matches powers of D^(-1) in Phi, using xD'/D=(1+s)/2 and xs'=s(1-s). Each deg A_j<=j+1. Let ell=2k, Q=64M and ||A||_2 be the sum of absolute coefficients weighted by 2^degree. For 1<=j<=ell,
$$\|A_j\|_2\le M Q^j/(j+1)^2.$$
Proof: the base norm is <=d<=M^2. The linear part at step j has norm <=5(j+1)||A_j||_2. The convolution bound sum_(i=1)^(j-1) [(i+1)^2(j-i+1)^2]^(-1)<=8/(j+2)^2 follows by splitting at the midpoint and sum_(i>=2)1/i^2<=1. Relative to the proposed bound at j+1, the linear and quadratic contributions are <=(15/2)M/Q and <=8M/Q respectively, since j+2<=M in the induction. Their sum is <1.

Let q=2Q/D_* and P_j=sum_(r=1)^j A_r(s)D^(-r), P_0=0. If D_*>=8QM, q<=1/(4M). On the y/2 disk |delta|<=Mq, |P_j|<=Mq/(1-q)<=1/3. Define nested disks of radii y(1/2-j/(4ell)), j=0,...,ell. For E_(j-1)=delta-P_(j-1), Cauchy on the next disk gives |zeta E_(j-1)'|<=6ell sup|E_(j-1)|, and |2b+delta+P_(j-1)|<3. Thus
$$\|\Phi(\delta)-\Phi(P_{j-1})\|\le (q/2)\|E_{j-1}\|$$
on the next disk, using 2(6ell+3)<=Q. Matching the recurrence exactly cancels all terms through D^(-j). The omitted square-product terms have total degree t>=j, and the convolution bound gives
$$\|\Phi(P_{j-1})-P_j\|\le (16M^2/D_*)\sum_{t\ge j} q^t/(t+2)^2 \le Mq^{j+1}.$$
The norms on the right can use the preceding disk. Starting from ||E_0||<=Mq, induction gives ||E_j||<=2Mq^(j+1). In particular the true analytic residual
$$\epsilon=\delta-P_\ell,\qquad
|\epsilon|\le 2M q^{\ell+1}\quad (|\zeta-x|\le y/4)$$
has high order in this fixed-rank truncation. No asymptotic convergence of the formal Riccati series is asserted.

## 3. Exact beta-segment representation

For positive real a,b and positive integral h=a+b, use
$$x^{-a}(x+C)^{-b}=
{\mathbb E}_{\lambda\sim{\rm Beta}(b,a)}(x+C\lambda)^{-h}$$
for real x>0. This follows by substituting tau=(x+C)lambda/(x+C lambda), with the weighted, normalized beta density becoming the Beta(b,a) density in tau. In this substitution t=(x+C lambda)^(-1)=(1-tau)v+tau u.

For kappa=2 or 3, a polynomial f(t)=sum_j c_j t^j with coefficients held fixed during differentiation, define the correction functional of a term G(x) in w by
$$\mathcal L_\kappa^G(f)=\sum_j c_j(-1)^{\kappa+j}G^{(\kappa+j-1)}(x)/(\kappa+j-1)!.$$
This is precisely the correction to the corresponding linear combination of moments S_(kappa+j), because S_l=(-1)^l w^(l-1)/(l-1)! for l>=2. Differentiating the beta identity yields, for G=x^(-a)(x+C)^(-b),
$$\mathcal L_\kappa^G(f)=
-G(x)\,\mathbb E_{\tau\sim{\rm Beta}(b,a)}
\left[t^{\kappa-1}\frac{\prod_{e=0}^{h-2}(\mathcal E+\kappa+e)}{(h-1)!}\,f(t)\right],
\quad \mathcal E=t\partial_t.$$
An empty product is 1. For a monomial t^j use (h)_(kappa+j-1)/(kappa+j-1)!=binom(h+kappa+j-2,h-1); linearity gives general f. Both sides are analytic for Re x>0 and continuous on the nonzero closed RHP, so the identity extends there, with integration over the same real tau interval. This avoids applying complex Markov inequalities on a curved image of the original node interval.

For any term s^j D^(-r) in a retained Riccati correction expand
$$s^j D^{-r}=\sum_{l=0}^j {j\choose l}(-C)^l x^{-r/2}(x+C)^{-r/2-l}.$$
Every resulting term has a=r/2,b=r/2+l,h=r+l<=2r+1. The beta measure is positive (the signs and complex factors stay outside).

## 4. Normalized Gram and polynomial-rank bound

We recall the exact continuum moment determinant and orthogonality from A110, order-five-positive-real-agent110.md, sec. 7. Under t=1/(x+a) the continuum moment measure for kappa=3 is D/(2pi) sqrt((t-u)(v-t))dt. The normalized Chebyshev U_i(xi) have common squared norm h_0=D sigma^2. For kappa=2 with the extra atom at zero, the orthogonal basis is V_i=U_i(xi)+r_c U_(i-1)(xi), U_(-1)=0, r_c=lambda_+/sigma=(1+p)/(1-p)=2E/C, lambda_+=(x+C/2+D)/(2D^2). The common squared norm is h_0=D lambda_+=(1+p)^2/(4p). These identities follow from the three-term recurrence and elementary semicircle integral and extend analytically from positive real x. Accordingly the continuum determinants are
$$J_0=(C/4)^{k(k+1)} D^{-k(2k+1)}\quad(m=2k+1),$$
$$J_0=(C/4)^{k(k-1)} (E/2)^k D^{-k(2k-1)}\quad(m=2k).$$
In this basis J/J_0=det(I+H). The atom in the even case is the same in both Grams. The exact first Riccati correction S_l^1=-C/[4(x+C)^l] has rank one: odd entries -4p^3(-1)^(i+j)(i+1)(j+1)/C, even entries -p(-1)^(i+j)[1-(2i+1)p][1-(2j+1)p]/C. Their infinity row-sum norm is <=4k^3/C.

Now consider one retained term A_r(s)D^(-r), 1<=r<=ell. Write B=4M^2. On the beta segment |U_i(xi)|<=i+1, and |r_c|<=2+4y/C<=6W^2, using |D|/C<=sqrt((y/C)(1+y/C))<=y/C+1/2. The sup norm of a product of two basis polynomials is <=k^2 in odd order, and <=49 k^2 W^4 in even order. For a polynomial of degree at most 2k-2 in xi, Markov's inequality ||f'||_infty<=(2k-2)^2||f||_infty on [-1,1] holds for complex coefficients: rotate the value of the derivative at a maximizing point to be nonnegative real, and apply the real inequality to the real part. Since |t/(2sigma)|<=2W^2, the operator E=t partial_t has norm <=2W^2(2k-2)^2 on this fixed-degree space. Each factor E+kappa+e in the beta formula has norm <=BW^2 (h<=2r+1<=2m+1). Therefore, ignoring the beneficial factorial denominator,
$$ (BW^2)^{h-1}|C/(x+C)|^l
\le B^{2r}(W^2)^{r-1}.$$
The sum of absolute coefficients after the binomial expansion is bounded by ||A_r||_2. The normalizations satisfy
$$1/(y|h_0|)\le4/D_*\quad(m\text{ even}),\qquad
1/(y^2|h_0|)=16W^4/D_*\quad(m\text{ odd}).$$
Applying the beta identity, the relative normalized Gram correction from term r has infinity norm at most
$$196 k^3 M \,(W^2/D_*)^{r+1}(QB^2)^r/(r+1)^2.$$
As Lambda>=4QB^2 and W^2/D_*<=2/Lambda, the ratio 2QB^2/Lambda<=1/2. Summing every retained term costs at most 392 M k^3/Lambda, uniformly in the truncation length.

For the remaining epsilon use Cauchy at radius y/4. Every moment error satisfies
$$|S_{\kappa+j}^\epsilon|\le2M q^{\ell+1}(4/y)^{\kappa+j-1}.$$
For this residual only, use coefficient norm weighted by 4^degree in U=xt. Since xi=(2U-(1+s))/(1-s), its norm is <=10W^2. By the Chebyshev recurrence the norm of U_i(xi) is <=(21W^2)^i, and for V_i <=2(21W^2)^i. Using the same h_0 normalization, both parity residual row norms are at most
$$512 k M W^4 q^{\ell+1}(21W^2)^{2k-2}/D_*
=\frac{512 k M q}{21^2 D_*}(21 q W^2)^\ell.$$
Here the even constant 128 can be enlarged to 512 and the harmless factor W^4>=1 inserted; the odd constant is exactly 2*16*16. Because ell=2k, all exponential factors are absorbed by the high-order residual. Indeed Lambda>=168Q gives 21qW^2<=84Q/Lambda<=1/2, Mq<=1/4, D_*>=Lambda. The displayed norm is <=128k/Lambda.

Combining,
$$\|H\|_\infty\le(392Mk^3+4k^3+128k)/\Lambda
\le524 M k^3/\Lambda.$$
The hypothesis Lambda>=4096M^5 ensures C>=400, D_*>=60d^2, D_*>=8QM, Lambda>=168Q, Lambda>=4QB^2, and Lambda>=2096 M k^4. Thus ||H||_infty<=1/(4k). Each eigenvalue of I+H is in the disk centered at 1 of radius 1/(4k), so det(I+H) is nonzero and has a continuous argument of absolute value <=k arcsin(1/(4k))<=1/2. This does not assume H is Hermitian.

## 5. Positive-real multiplier

Let d_det=k(2k+1) for odd m, k(2k-1) for even m. The unregularized multiplier D^d_det, divided by E^k in the even case, makes J_0 a positive real constant. The function E is nonzero on the closed RHP since Re D>=0 and C>0. Regularize the first factor to obtain
$$\mathcal M_m(x)=(x+1/\nu)^{d_{\rm det}/2}(x+C)^{d_{\rm det}/2},$$
dividing by E^k in the even case. Principal powers are analytic and nonzero there. On the stated region the regularization changes the phase by at most d_det/(2nu y)=2d_det/L^2<=1/4. Therefore Re(M_m J)>0 and J (hence F) cannot vanish. In particular for C>=P, any RHP zero must obey L<P, equivalently nu|x|<P^2/4. The proof is valid on the imaginary axis and is stronger than an imaginary-boundary estimate alone.

## 6. Scope and next work

The key improvement is polynomial rank dependence; there is no new fixed-order compact closure and no change in verified original-problem count. Constants can be improved using the factorial in the beta formula, exact Chebyshev product derivatives, or computing the first few Riccati coefficients exactly (especially m=8). A more important next mathematical step is controlling the limiting compact Bessel determinant uniformly in rank or obtaining a useful winding/zero criterion there. All estimates above are analytic and explicit, with no numerical sampling. The proof uses the classical real Markov inequality and Laguerre ODE, the central-node reduction and continuum Gram identities already present in the dossier. Independent review, exact scalar formalization, and external priority assessment remain outstanding.
