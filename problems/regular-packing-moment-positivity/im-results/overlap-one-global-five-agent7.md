# Global five physical insertions via decreasing Cauchy density and uniform-shift transmutation

Agent 7, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Strengthens the [global fourth theorem](overlap-one-global-four-agent7.md) and [interval-dependent 4–7 factor theorem](overlap-one-damped-four-seven-agent7.md). This is an unrestricted fifth-insertion theorem for the actual gap-three physical potential, with exact finite continuum certificate; independent review and scoped priority pending. The original Conj. 10.6 and endpoint-averaged B remain open.

## 1. Statements

On every compact interior optical interval \(0<u<v<L\), any insertion at any total rational order \(m\) containing at most five actual physical \(q=a^2-a'\) factors at distinct switch positions and any number of ordinary nonnegative affine inverse-square mixture factors has a positive compact moment law. The radial interior density is strictly positive whenever all background factors are nonzero. There is no interval-length, node-spread or slope-ratio restriction. In particular all five pure physical insertions and the fifth Frechet coefficient around an arbitrary bounded ordinary positive rational background are globally positive.

With \(d=\min(u,L-v), e=\max(u,L-v), \ell=v-u\), the entire physical transfer has a positive law for each row below whenever \(e\ge kd,\ \ell\le Xd\). Its radial density is strictly positive on \(\ell-r\le Yd\) whenever \(e\ge kd\), with no restriction on the total length.

| k | X (full law) | Y (unconditional terminal layer) |
|---:|---:|---:|
| 1 | 7.94 | 6.44 |
| 2 | 10.20 | 7.92 |
| 3 | 11.29 | 8.56 |
| 4 | 11.91 | 8.93 |
| 10 | 13.18 | 9.64 |
| 20 | 13.59 | 9.90 |
| 30 | 13.71 | 9.99 |
| 40 | 13.75 | 10.03 |
| 50 | 13.78 | 10.06 |
| 100 | 13.81 | 10.11 |

All decimals are exact rationals. Larger conditional six-through-seven-factor regions remain available from the earlier interval-dependent theorem.

Two new structural facts make this possible. First, the exterior Cauchy correction density of the actual beta optical map is strictly decreasing. Second, the global ordered-pairing negative shift measure is therefore a positive mixture of uniform shifts. The uniform-shift Gaussian comparison is provably positive through five factors at damping \(109/250\); the actual required damping is less than \(34026/78125<109/250\). The [exact algebra and bound replay](../sims/physical-global-five-agent7.py) and [integer fixed-point continuum certificate](../sims/physical-uniform-shift-five-agent7.cpp) are independent of floating-point arithmetic.

## 2. Decreasing exterior Cauchy density

Use Agent 22's [optical Cauchy theorem](overlap-one-optical-star-agent22.md), with
\[
 f=x(1-x),\quad t=\int_0^x f(s)^{1/3}ds,\quad L=t(1),\quad
 a(t)=\frac{1-2x}{3 f^{4/3}}=p(t)-p(L-t),
\quad p(z)=\frac{a_0}{z}-\int_0^\infty\frac{\kappa(ds)}{z+s},
\]
where \(a_0=1/4,\ h=\kappa([0,\infty))=1/20\). On the upper boundary of the negative exterior cut \(t=-s+i0\), \(s>0\), the density of \(\kappa\) is \(\operatorname{Im}a(-s+i0)/\pi>0\). The trajectory result in that theorem gives \(x=-r+iy\), \(0<y<r\), and \(\arg f=3\phi\) with \(\pi/5<\phi<\pi/4\). Indeed its angle sum \(H=\arctan(y/r)+\arctan(y/(1+r))\) strictly increases from \(\pi/4\) to \(2\pi/5\); the latter limit follows from the inverse-map asymptotic there, whose argument on the negative ray is \(4\pi/5\). These strict bounds suffice.

Direct differentiation using \(x'=f^{-1/3}\) gives
\[
 a'(t)=\frac{10f-4}{9f^{8/3}},\qquad
 a''(t)=\frac{(1-2x)(32-50f)}{27 f^4}.
\]
We prove \(\operatorname{Im}a'(-s+i0)>0\) for all \(s>0\). The convergent endpoint expansion from Agent 22 is
\[
 a(t)=\frac1{4t}-\frac{3(4/3)^{3/4}}{14}t^{-1/4}+O(t^{1/2}).
\]
Its derivative has positive imaginary leading term on \(t=-s+i0\) (the real pole derivative contributes no imaginary part, and \(\operatorname{Im}e^{-5\pi i/4}>0\)). So the assertion holds for small positive \(s\).

At a hypothetical zero of \(\operatorname{Im}a'\), write \(f=R e^{3i\phi}\). Then \(R=(2/5)\sin(8\phi)/\sin(5\phi)>0\). Since \((1-2x)^2=1-4f\), the sign of \(\operatorname{Im}(a''^2)\) is the sign of
\[
 -1024\sin24\phi+7296R\sin21\phi-15300R^2\sin18\phi+10000R^3\sin15\phi.
\]
Let \(z=\cos\phi\), \(U_j\) the Chebyshev polynomials of the second kind. On substituting the barrier value of \(R\), this expression is \(\sin\phi/U_4(z)^3\) times
\[
 P(z)=-1024U_{23}U_4^3+(14592/5)U_7U_{20}U_4^2-2448U_7^2U_{17}U_4+640U_7^3U_{14}.
\]
Exact factorization gives
\[
 P(z)=\frac{6144}{5}z(z^2-1)(4z^2-1)(2z^2-1)
 (4z^2-2z-1)(4z^2+2z-1)(8z^4-8z^2+1)Q(z^2),
\]
where the coefficients of \(Q\), in ascending order, are
\[
 (-1,-198,6288,-94224,779712,-3685632,10368000,-17694720,17989632,-10027008,2359296).
\]
The replay multiplies the polynomial identity exactly, and checks that every degree-ten Bernstein coefficient of \(Q\) on \([1/2,2/3]\) is at least 2. Since \(\sqrt2/2<z<(1+\sqrt5)/4\), the factors \(z^2-1,4z^2-2z-1,8z^4-8z^2+1\) are negative and all others positive. Hence \(P(z)<0\), while \(U_4(z)<0\). Thus \(\operatorname{Im}(a''^2)>0\) on the entire barrier.

On this barrier take \(1-2x=\sqrt{1-4f}\) with positive real part, as on the physical trajectory. As \(\phi\downarrow\pi/5\), \(R\to\infty\), and the argument of \(\sqrt{1-4f}(32-50f)e^{-12i\phi}\) tends to \(-\pi\) modulo \(2\pi\): the respective limiting arguments can be taken as \(-\pi/5,-2\pi/5,-2\pi/5\). Its real part is negative near that end. The strict positive imaginary part of its square forces its real and imaginary parts to have the same nonzero sign throughout the connected barrier. Both are therefore negative everywhere on it. In particular \(\operatorname{Im}a''<0\) at any hypothetical zero of \(\operatorname{Im}a'\). Differentiating with respect to the increasing exterior distance \(s\) gives \(\frac{d}{ds}\operatorname{Im}a'=-\operatorname{Im}a''>0\) at any such zero. A first zero of the initially positive function cannot have positive derivative. This proves the claimed sign and consequently
\[
 \frac{d}{ds}\left(\frac1\pi\operatorname{Im}a(-s+i0)\right)<0,\quad s>0.
 \tag{1}
\]
The correction density is analytic on the open cut and integrable, so its possible endpoint singularity creates no atom.

## 3. Uniform-shift form of the physical potential

Write \(P_s=(t+s)^{-1}, Q_s=(L-t+s)^{-1}, F_0=P_0^2+Q_0^2\). The [global fourth-factor proof](overlap-one-global-four-agent7.md) gives
\[
 q=(5/16)F_0+q_+-N
\]
where \(q_+=\iint(P_sP_w+Q_sQ_w)\kappa(ds)\kappa(dw)\) is an ordinary nonnegative affine inverse-square mixture and
\[
 N=2a_0\int(P_0P_s+Q_0Q_s)\kappa(ds)
 +\int(P_s^2+Q_s^2)\kappa(ds)
 +\int_0^\infty\omega(w)(P_w^2+Q_w^2)dw,
 \quad
 \omega(w)=2a_0p(L)-2\int_{[0,w]}p(L+s)\kappa(ds)>0 .
\]
The positivity follows from \(p>0,\ p'<0,\ h<a_0\). The weight \(\omega\) is nonincreasing.

Use \(\rho=w/(L+w)\) to absorb the ordered-pairing scale \((1+w/L)^{-2}=(1-\rho)^2\) into the measures. In particular
\[
 (t+w)^{-2}=(1-\rho)^2[t+\rho(L-t)]^{-2}.
\]
The negative part can then be written exactly as
\[
 N=\int_0^1\left([t+\rho(L-t)]^{-2}+[(L-t)+\rho t]^{-2}\right)\nu(d\rho).
 \tag{2}
\]
There are three nonnegative components of \(\nu\). The shifted-square component has density \(L\kappa'(w)\), where here \(\kappa'\) means the density in (1), not its derivative. The cross-measure component has density \(L\omega(w)\). Both decrease with \(\rho\). The same-side product component is the positive mixture over \(s>0\) of constant densities \(2a_0(L/s)\mathbf1_{[0,s/(L+s)]}(\rho)\), by the two-factor Feynman identity and the change of variables from \(w=\theta s\). Thus \(\nu\) itself has a nonnegative nonincreasing integrable density on \((0,1)\). Such a measure is a positive mixture of uniform probability laws on \([0,a]\), \(0<a\le1\): a decreasing density \(g\) has mixing measure \(-a\,dg(a)\) plus \(g(1-)\delta_1\); Fubini gives the formula and its total mass is \(\int g\). This statement also follows by monotone approximation with step densities.

The total mass \(D=\nu([0,1])\) is the earlier exact reference coefficient
\[
 D=1/8+h_2-2L^2\int \frac{p(L+s)}{L+s}\kappa(ds),
 \quad h_j=\int (L/(L+s))^j\kappa(ds).
\]
For \(z\ge L\), \(w/(z+w)\ge (L/z)w/(L+w)\). Hence
\(zp(z)\ge a_0-h+(L/z)(h-h_1)\), giving the improved bound
\[
 D\le 1/8+(3/5)h_2-2(h-h_1)h_3.
 \tag{3}
\]

## 4. Exact moment bounds for the damping

Put \(b=L/2,\ X=b/(b+s), Z=X^2,\ R=L^2 2^{4/3}\). We have \(h_j=\int(2X/(1+X))^j\kappa(ds)\). The center expansion of \(a\) gives the first four exact even moments:
\[
 \int Z^n\kappa(ds)=1/4-c_n R^n,\qquad
 (c_1,c_2,c_3,c_4)=(1/3,13/27,278/405,24869/25515).
\]
To derive them, use \(z=2x-1\), \(C=2^{-5/3}\), \(t-b=Cz A(z^2)\) with
\(A(w)=\int_0^1(1-wv^2)^{1/3}dv\), and
\(a(t)=-(2/(3C))z(1-z^2)^{-4/3}\).
Comparing the coefficient of \((t-b)^{2n-1}\) in the Cauchy expansion and Lagrange inversion yields
\[
 c_n=\frac{[w^{n-1}](1+5w/3)(1-w)^{-7/3}A(w)^{-(2n-1)}}{3(2n-1)} .
\]
The replay checks these four rational coefficients.

Here are rational polynomials \(p_j(Z)\) by ascending coefficient:
\[
\begin{array}{c|rrrrr}
j&0&1&2&3&4\\\hline
1&.251&2.695&-3.952&2.088&0\\
2&.0175&2.516&-3.943&3.964&-1.554\\
3&-.018&1.317&-.304&0&0
\end{array}
\]
They satisfy \(p_1(X^2)\ge 2X/(1+X)\), \(p_2(X^2)\ge(2X/(1+X))^2\), \(p_3(X^2)\le(2X/(1+X))^3\) on \(0\le X\le1\). The replay multiplies by \((1+X)^j\), reverses the third difference, and checks the exact Bernstein minima on 8,4,8 equal subintervals respectively, namely \(22991/57344000,5999/131072000,14829/57344000\), all positive. Concavity of \([x(1-x)]^{1/3}\) bounds \(L\) by the 16384-panel trapezoid and midpoint sums with downward and upward rounding at scale \(10^{11}\); their integer sums are 868336094598936 and 868338729090286. Cube comparisons bound \(2^{4/3}\) strictly between 2519842099/10^9 and 2519842100/10^9. Substitution into the even moments, choosing the appropriate endpoints for every coefficient sign, gives
\[
 h_1<3/100,\quad h_2<39/2000,\quad h_3>149/10000.
\]
Consequently (3) yields \(D<17013/125000\), so
\[
 D/(5/16)<34026/78125<109/250=:\tau .
 \tag{4}
\]
All bounds are certified rational inequalities, not decimal estimates of the correction density.

From (2), (4) and the uniform mixing, each physical factor is a positive mixture of ordinary positive affine inverse-square forms and damped uniform-shift forms
\[
 A^{-2}-\tau\int_0^1(A+\xi H)^{-2}\,d\xi
 = A^{-2}-\tau A^{-1}(A+H)^{-1},
 \qquad A>0,\ H\ge0
 \tag{5}
\]
on the duration simplex. Here \(A=t_j\) or \(L-t_j\) and \(H=a(L-t_j)\) or \(a t_j\) for a mixing radius \(a\). Indeed allocate the mass \(D/\tau\) of reference endpoint squares to the mixture (5), leaving strictly positive coefficient \(5/16-D/\tau\) of \(F_0\). All component integrals are finite uniformly on compact interior intervals. We now prove a universal five-factor theorem for (5), independent of this physical origin.

## 5. Reduce the five-factor Gaussian comparison to a one-dimensional shift family

By the [joint-powered-node theorem](overlap-one-joint-node-transmutation-agent2.md), after Feynman combination the normalized radial density at each interior radius is a positive mixture of weighted Gaussian gamma kernels of \(\|\sum_i\lambda_i A_i\|^{-2m}\) with nonnegative node weights and positive affine forms. Keep all Feynman parameters and gamma parameters fixed across choices in (5). For \(k\) selected uniform-shift differences, write \(c\) for the all-reference positive vector and absorb each selected Feynman weight into \(H_i\). Relative to the all-reference gamma integrand the signed factor is
\[
 \mathcal P_k(a,b,g)=\sum_{S\subseteq[k]}(-\tau)^{|S|}
 \int_{[0,1]^S}\exp\left(-\sum_{i\in S}(a_i u_i^2+b_i u_i)
                 -2\sum_{\{i,j\}\subseteq S}g_{ij}u_i u_j\right)\,d\mathbf u,
 \tag{6}
\]
where \(a_i\ge0,b_i\ge0,0\le g_{ij}\le\sqrt{a_i a_j}\). These are the weighted squared norms, inner products with the reference, and pair inner products, times the gamma parameter. The domain can be enlarged to the independent parameter ranges just stated: for any such parameters and fixed shifts the exponential pair variables obey \(Y_{ij}\ge X_i X_j\), because \(2g_{ij}u_i u_j\le a_i u_i^2+a_j u_j^2\). The [previous pointwise four-difference theorem](overlap-one-damped-four-seven-agent7.md) applies for every \(k\le4\) at \(\tau\le9/20\) even on this enlarged box, and integrating independent uniform shifts preserves its positivity.

For \(k=5\), differentiate (6) in \(b_i\) and \(g_{ij}\). The first derivative is \(+\tau\) times a positive weighted integral of the four-factor polynomial with remaining \(b_l\) replaced by \(b_l+2g_{il}u_i\). The second is \(-2\tau^2\) times a positive weighted integral of the three-factor polynomial with remaining \(b_l\) increased by \(2g_{il}u_i+2g_{jl}u_j\). Differentiation under the finite cube integral is valid; the lower-order polynomials are nonnegative on the same independent domain. Thus \(\mathcal P_5\) is minimized at \(b_i=0,\ g_{ij}=\sqrt{a_i a_j}\). Set \(d_i=\sqrt{a_i}\). It remains to prove
\[
 P_k(\mathbf d)=\sum_{S\subseteq[k]}(-\tau)^{|S|}
    E\exp\left[-\left(\sum_{i\in S}d_i U_i\right)^2\right]>0,
 \quad k=5,\quad d_i\ge0,
 \tag{7}
\]
where the \(U_i\) are independent uniform [0,1]. For \(k\le4\) (7) is already positive by the earlier theorem, but a stronger quantitative \(k=4\) bound is needed for the unbounded tail of the five-dimensional domain.

For \(f(x)=e^{-x^2}\), \(A_d f(x)=\int_0^1 f(x+du)du\), define \(P_k(\mathbf d;x)=\prod_i(I-\tau A_{d_i})f(x)\) for \(x\ge0\). For all \(k\le4\), \(0\le P_k(\mathbf d;x)\le f(x)\): the lower bound is the same pointwise four-difference theorem with \(b_i=2xd_i\), and the upper bound follows recursively by subtracting a nonnegative average of the previous polynomial. For \(k=3\) at \(x=0\), the pointwise symmetric lower polynomial from the earlier theorem has exact Bernstein minimum \(57412913/375000000>3/20\) at damping \(109/250\) (120 symmetric coefficients, two panels). This is checked anew at the sharper damping by the algebra replay. Therefore for any \(d_i\ge5\),
\[
 P_4(\mathbf d;0)\ge 3/20-\tau d_i^{-1}\int_0^\infty f(x)dx>1/25
\]
since \(\sqrt\pi/2<9/10\). The certificate below gives \(P_4\ge1/25\) on \([0,5]^4\) as well. Then for any \(d_i\ge10\),
\[
 P_5(\mathbf d;0)\ge1/25-\tau(9/10)/10>3/4000 .
\]
The remaining compact domain is \([0,10]^5\), on which the certificate gives \(P_5\ge1/1000\). In particular all \(P_5\) have a common strict positive lower bound \(3/4000\), and the monotonicity reduction proves it for (6). Integrating the positive gamma, Feynman and node mixtures proves the five-factor insertion theorem for (5). Expand the positive mixture of physical factors from Section 4. Tonelli and boundedness on compact intervals justify the finite signed expansion and limiting positive mixture; the strictly positive ordinary remainder gives strict interior density with nonzero backgrounds. The all-order Frechet coefficient follows from the summable factorial mass bound with an additional factor at most \(\binom m5\).

## 6. Exact continuum certificate of (7)

This section explains every numerical error allowance in the [C++17 replay](../sims/physical-uniform-shift-five-agent7.cpp). All comparisons in the replay are integer comparisons; the only floating conversion is an optional failure message.

### 6.1 Fourier approximation

Write \(\phi(x)=\int_0^1e^{ixu}du\), \(g(x)=1-\tau\phi(x)\). The Gaussian Fourier identity gives \(P_k\) as the normalized integral of \(\operatorname{Re}\prod_i g(t d_i)\) against \(e^{-t^2/4}dt\). For grid evaluation use step \(1/10\), weights \(w_n=e^{-n^2/400}\), \(0\le n\le100\), doubling the positive-index weights and normalizing their sum. Poisson summation of the Gaussian identifies the infinite cosine trapezoid sum (normalized at zero) with the periodized Gaussian of period \(20\pi\), also normalized at zero. Each subset sum of shifts lies in \([0,50]\). Since \(20\pi>62.8\), nonzero aliases have distance at least \(12.8\), increasing by at least 62.8 in each direction; their total is less than \(10^{-10}\). The truncated weight tail is at most \(6e^{-25}<6\cdot10^{-10}\): use \(e>2.7\) and consecutive tail ratio \(e^{-203/400}<2/3\). Normalized truncation changes the ratio by at most twice the omitted weight (denominator at least 1). Expanding the signed subset sum multiplies the uniform approximation error by at most \((1+\tau)^5<8\). Thus the Fourier approximation to (7), even before exact integer evaluation, has absolute error less than \(10^{-7}\).

### 6.2 Fixed-point evaluation

Use \(S=2^{48}\), truncate all fixed-point multiply/divide operations toward zero, and encode the grid \(d=10j/1024\), so each argument \(nd/10=nj/1024\) is represented exactly. The period integer 1768559438007110 divided by \(S\) approximates \(2\pi\) within \(1/S\); the Python replay certifies this with Machin's arctangent formula and alternating series.

For \(|x|\le1\), evaluate the first 21 terms of \(\phi(x)=\sum_{j\ge0}(ix)^j/(j+1)!\). Its Taylor remainder is less than \(1/S\), and the termwise error recurrence in units \(1/S\) is bounded by \(e_j\le e_{j-1}/(j+1)+2\). For \(x>1\), reduce to an argument \(y\) with \(|y|<4\), whose error from an exact period reduction is at most \(17/S\) (all \(x\le100\)). Compute sine and cosine by 21 alternating Taylor terms using the fixed-point \(y^2\); the remainders are less than \(1/S\) by the factorial inequalities in the algebra replay. For the term at step \(j+1\) the error in units \(1/S\) is bounded by \(16e_j/D_j+64/D_j+2\), \(D_j=(2j+1)(2j+2)\) for cosine or \((2j+2)(2j+3)\) for sine: the approximate term magnitude is bounded by \(e^4<64\), the square has error at most \(1/S\), and the two operations each truncate. The checked sums of the 20 error bounds are below 200 and 100. Sine and cosine are 1-Lipschitz in the reduced argument. Divide by the exact \(x>1\) to obtain the real and imaginary parts of \(\phi\), then form \(g\). In either small or large argument case each component of \(g\) has error less than \(2000/S\).

For each weight evaluate the 21-term series for \(\exp(-n^2/12800)\) and square five times. The initial rounded exponent is in \([0,1]\), term errors obey \(e_j\le e_{j-1}/j+2\), the summed errors are less than \(100/S\), and exponent rounding and Taylor remainder add at most \(2/S\). Five squarings obey \(e\mapsto3e+1\) in units \(1/S\) (all values within 2); the replay checks the final bound \(100000/S\). Doubling a weight at positive index gives error at most \(200000/S\).

Every approximate complex \(g\) has norm less than \(3/2\), its norm error less than \(4000/S\), and each complex multiplication has norm rounding error at most \(4/S\). Thus a product of at most five has norm error below \(110000/S\), norm below 8. The numerator error in the 101-term weighted sum is bounded by
\[
 101(200000\cdot8+2\cdot110000+1)/S,
\]
denominator error by \(101\cdot200000/S\). The approximate denominator is at least 1 because all computed squared weights are nonnegative and \(w_0=1\). Normalizing adds at most eight times the denominator error and one unit \(1/S\). Together with \(10^{-7}\) Fourier error the bound is less than \(1/100000\), as checked exactly. All signed 64-bit intermediates fit (even the loose numerator bound \(101\cdot2\cdot8 S\) is below \(2^{63}\)); fixed-point products, divisions and interpolation numerator use signed 128-bit intermediates and fit. Therefore the grid values carry a rigorous uniform error of \(1/100000\).

### 6.3 Cover the continuum, not just grid points

For any coordinate \(d_i\), differentiation under the finite uniform integrals gives
\[
 |\partial_{d_i}^2 P_k|\le (2/3)\tau(1+\tau)^{k-1},
\]
since \(|f''|\le2\) and \(EU_i^2=1/3\). The bounds are less than 1 for \(k=4\), and \(5/4\) for \(k=5\). In a cube of side length \(h\) the multilinear interpolant of exact vertex values differs from the function by at most \(kMh^2/8\), where \(M\) is the respective bound. This follows by successively applying one-dimensional linear interpolation error and positivity of the other interpolation operators. Therefore a cube is certified if every approximate corner exceeds the desired target by \(1/100000+kMh^2/8\), rounding upward in fixed point. Otherwise subdivide all coordinate intervals in half and repeat. Symmetry permits restricting to sorted coordinates: at every subdivision, each sorted point has a child box with nondecreasing lower endpoints (choose upper half for equality at a midpoint). All sorted boxes are recursively visited, their permutation images cover the full cube, and all boundary points are included. A finite grid depth cap of 10 forces failure rather than acceptance if a box remains uncertified.

The exact replay result (compiled with g++ -O3 -std=c++17) is:
\[
\begin{array}{c|r|r|r|r|r}
 k&\text{visited boxes}&\text{certified leaves}&\text{distinct vertices}&\text{max leaf depth}&\text{min excess margin in units }1/S\\\hline
4&1504&1360&2030&5&291689334916\\
5&128491&122653&171493&7&3120222047
\end{array}
\]
The normalized integer weight total is 9978028128074730. Every accepted leaf has strictly positive excess over its respective target \(1/25,1/1000\). This is a finite exhaustive continuum certificate with analytic interpolation and transcendental error bounds, not a scan of selected parameters. No unproved numerical sign or external arbitrary-precision library enters the proof.

## 7. Full physical law and terminal bounds

Use the [first-density comparison](overlap-one-exact-first-density-agent15.md) and integrated contour bound as in the global fourth theorem. Put \(I=\int_u^vF_0(t)dt,\ \delta=\ell-r,\ W=I\delta,\ J_0=625/1732>5/(8\sqrt3),\ c_1=1307/8000\). Since \(H_2,\ldots,H_5\ge0\) on every compact interval, the absolute tail divided by \(I\) is bounded by
\[
 T_5(W)=\frac{J_0^6W^5}{6!5!(1-J_0 W/42)},\quad J_0 W<42.
\]
The first-density lower bounds are \(c_1(1+X)/(3(1+X+X^2/3))\) for \(\ell/d\le X\) and \((c_1/3)(1-5Y^2/[12(1+Y+Y^2/3)])\) for \(\delta/d\le Y,\ Y\ge3/2\). The respective upper bounds on \(W\) are \(X^2/(1+X)+X^2/[k(k+X)]\) and \(Y(1+1/k)\). The tail bound is increasing and these lower bounds decreasing on the stated domains. The algebra replay checks all 20 exact strict rational comparisons in Section 1. This proves the full law in the stated regions, including the free positive atom, and the unconditional terminal bounds even on arbitrarily long intervals.

## 8. Remaining gap

The new uniform-shift representation is a genuinely stronger structural cone than the undamped pointwise Gaussian differences; an unrestricted sixth-factor theorem does not follow. In particular, a numerical exploratory equal-scale test of (7) at the current damping suggests the uniform-shift relaxation itself can fail for six factors; that is not a certified counterexample to the physical model. Actual shift density, Gaussian scale integration, higher-order cancellation or a positive resummation may still succeed. The all-order long-interval physical transfer and endpoint-averaged B remain open, and no original-solution count increment is claimed.
