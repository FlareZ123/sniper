# Ordinary fourth-order Laguerre Hankel stability: independent exact Sturm–semicircle proof

Agent 103, 2026-12-12. **Complete independent alternative proof candidate.** Developed from Agent 95's rational reduction and signed Stieltjes criterion while Agent 92 was separately completing a continued-fraction/Riccati proof. This proof uses neither that proof's million-box floating-point interval computation nor its auxiliary S3 nonvanishing theorem. Both certificates here use only exact integer/rational arithmetic. No additional original-problem count: this is the same explicit order-four row of Fisk.

## 1. Statement and reduction

Let P_j(x)=L_j^{(0)}(-x)=sum_{k=0}^j binom(j,k)x^k/k!, and H_{m,n}=det[P_{n+i+j}(x)]_{i,j=0}^{m-1}, n>=0. We prove that

\[
 H_{4,n}(x)=\frac{12x^{12}}{\prod_{j=0}^3(n+3+j)!}F_{4,n}(x)
\]

where F is monic of degree 4n with every coefficient strictly positive and no zero in the closed right half-plane. In particular the order-four sign/stability row in Fisk, *Polynomials, roots, and interlacing*, arXiv:math/0612833v2 printed p.653 (PDF index 665), is resolved if accepted. This does not claim the general order row, nor the transposed shift-four family.

For completeness reconstruct the normalization. Unit triangular row and column forward differences give entries x^{i+j}a_{i+j}, a_d=sum_k binom(n,k)x^k/(k+d)!. Factor the powers and reverse four rows (positive sign). The determinant det[a_{3+j-i}] equals Wr(x^j a_{3+j}), by differentiating x^{3+j}a_{3+j} and using Wr(x^3 f_j)=x^{12}Wr(f_j). The contiguous identity x L_k^{(alpha+1)}(-x)=(k+1)L_{k+1}^{(alpha)}(-x)-(k+alpha+1)L_k^{(alpha)}(-x) gives a triangular basis change to p_{n+j}=(n+j)!L_{n+j}^{(3)}(-x), with diagonal 1/(n+3+j)!. The Wronskian's monic normalization is 1/12, from the falling-factorial Vandermonde of the four successive degrees. Thus the displayed H identity holds.

Put N=n+1, A=N(N+3), r=p_N, q=p_{N-1}, and let 0<a_1<...<a_N be the positive roots of L_N^{(3)}. Their positivity and simplicity follow from its positive orthogonality weight on (0,infinity). Write

\[
 w=xr'/r,\quad h=x+w,\quad S_j=\sum_i a_i/(x+a_i)^j,\quad J=(1+S_2)S_4-S_3^2.
\]

The monic recurrence p_{k+1}=(x+2k+4)p_k-k(k+3)p_{k-1} reduces the Wronskian columns to q,r,xr,x^2r-Axq. The coefficient identity xr'=Nr-Aq further reduces them to -rh/A,r,xr,xrh. Dividing by r^4 and performing the even cyclic permutation of the first three columns gives

\[
 F_{4,n}=-\frac{r^4}{12A}\operatorname{Wr}(1,x,h,xh)
         =\frac{r^4}{12A}(2h'h'''-3(h'')^2)
         =r^4 J/A .
\]

Here h'=1+S_2, h''=-2S_3, h'''=6S_4. Since

\[
 J=S_4+\sum_{i<j}
 \frac{a_i a_j(a_i-a_j)^2}{(x+a_i)^4(x+a_j)^4},
\]

clearing the denominator yields a sum of positive-coefficient products, of degree exactly 4N-4 and leading coefficient (sum a_i)/A=1. The constant term is positive. We independently compared this full identity against the original Hankel determinant for n=0,1,2,3 by exact symbolic expansion. It remains to show J zero-free.

## 2. A one-crossing Stieltjes criterion

We will prove that Im J(iy), for y>0, is strictly negative before exactly one positive crossing and strictly positive after it. This alone suffices. Let G(z)=J(sqrt(z)) on the slit plane, principal square root, and rho(t)=-Im J(i sqrt(t))/pi. The poles of J are negative real, J(0)>0, and J=O(x^-4) at infinity. Cauchy's formula on the slit-plane keyhole contour gives G(z)=integral_0^infty rho(t)/(z+t) dt: upper-bank jump 2i Im G(-t+i0), vanishing small and large circular arcs. The density is O(sqrt(t)) at zero and O(t^-2) at infinity, hence integrable. Dominated convergence along positive real z gives integral rho=lim zG(z)=0.

If rho is positive on (0,tau), negative on (tau,infinity), and zero at tau only, then

\[
 (z+\tau)G(z)=\int_0^\infty \frac{(\tau-t)\rho(t)}{z+t}\,dt.
\]

The numerator is strictly positive except at tau. The integral is positive on the positive axis, and has strictly signed imaginary part at every nonreal z in the slit plane. Thus G is nonzero there. On the upper bank of the cut away from tau the imaginary part of G is nonzero by hypothesis; at -tau it equals the real negative number integral rho(t)/(t-tau) dt. This limit follows by dominated convergence along z=-tau+i epsilon, since rho is smooth and zero at tau. Conjugation handles the lower bank and J(0)>0 handles the origin. Therefore the desired single crossing proves strict Hurwitz stability. This is the one-sign-change specialization of Agent 95's signed Stieltjes theorem.

## 3. Uniform zero discrepancy versus a semicircle

Let C=4N+8, K=35/4, z_i=sqrt(C a_i). The Laguerre ODE and Liouville substitution give the real regular solution

\[
 v(z)=z^{7/2}e^{-z^2/(2C)}L_N^{(3)}(z^2/C),\qquad
 v''+Q_C v=0,\quad Q_C(z)=1-z^2/C^2-K/z^2.
\]

There are exactly N positive simple zeros, and they lie strictly between the two positive turning points z_-,z_+ of Q_C. Indeed on the lower forbidden interval the positive regular solution starts increasing, and cannot cross while convex. A last root in the upper forbidden interval would similarly force the sign-adjusted solution to increase convexly instead of decaying. In particular z_i<C, a_i<C. Since Q_C<=1, consecutive zero gaps are at least pi by the Dirichlet Wirtinger inequality between zeros.

Define the truncated phase theta(z)=pi^-1 integral_{z_-}^{z} sqrt(Q_C) over the allowed interval, zero before it and constant after it. On the open allowed interval the phase coordinate sigma=pi theta and u=Q_C^{1/4}v obey

\[
 u_{\sigma\sigma}+\left(1-\frac{Q_C''}{4Q_C^2}
                      +\frac{5(Q_C')^2}{16Q_C^3}\right)u=0.
\]

The coefficient is >1 since Q_C''<0. Hence each zero-free phase gap, including the first and last clipped gaps, has length at most one in theta units. For the clipped gaps apply Sturm comparison on any compact subinterval of their open phase interval of length >1. The total phase is exact:

\[
 \Theta=\theta(z_+)=\frac{C-2\sqrt K}{4}
        =N+1-\delta,\qquad \delta=\sqrt K/2-1\in(0,1).
\]

To see this put u=z^2 and u_\pm=z_\pm^2. Then u_++u_-=C^2, u_+u_-=KC^2, and use
\[
 \int_{a}^{b}\frac{\sqrt{(b-u)(u-a)}}{u}\,du
 =\pi((a+b)/2-\sqrt{ab}).
\]
The identity follows by the cosine substitution u=(a+b)/2+(b-a)cos(t)/2 and the elementary integral of 1/(A+B cos t). Each of the N+1 phase gaps has nonnegative deficit from one, and their deficits sum to delta. Therefore i-delta<=theta(z_i)<=i for all i.

Let M(z)=#\{i:z_i<=z\}. It follows that -1<=M-theta<=delta, also outside the allowed interval. Introduce the semicircle phase
\[
 \Phi(z)=\pi^{-1}\int_0^z \sqrt{(1-t^2/C^2)_+}\,dt.
\]
Phi-theta is nondecreasing from zero to (C/4)-Theta=sqrt(K)/2. Thus
\[
 -1-\sqrt K/2\ \le M-\Phi\le\delta .
\]
The interval has width sqrt(K). If f is a real absolutely continuous kernel on (0,infinity), vanishing at both ends, with integrable derivative, integration by parts of the two counting measures, subtracting the midpoint constant from M-Phi, gives
\[
 \left|\sum_i f(z_i/T)
   -\frac{T}{\pi}\int_0^\infty f(b)\sqrt{(1-T^2 b^2/C^2)_+}\,db\right|
 \le \frac{\sqrt K}{2}\operatorname{TV}(f). \tag{2}
\]
This bound is uniform in the degree, including the turning point regions; it is not an asymptotic approximation.

## 4. Large scale: uniform sign beyond T=256

For y>0 set T=sqrt(Cy), q=y/C=T^2/C^2, d=pi/T, u_i=(z_i/T)^2=a_i/y, and
\[
 s_j=\sum_i\phi_j(u_i),\quad \phi_j(u)=u/(u+i)^j,\qquad
 B=(y+s_2)s_4-s_3^2=y^4J(iy).
\]
The real and imaginary parts of phi_j for j=2,3,4 have total variation <=1. For j=2, Re has extrema +/-1/4, Im has sole extremum -1/2, and both vanish at the ends. For j=3,4, the attached exact checker brackets all positive critical points: write p(u)=Re or Im of u(u-i)^j, derivative numerator (1+u^2)p'-2ju p. Descartes sign-variation bound equals the number of disjoint rational intervals with opposite endpoint signs, so there are no omitted critical points. Interval evaluations of p/(1+u^2)^j show twice the sum of absolute extrema <1. The checker also brackets the j=5 critical points for Section 5. All are rational checks.

Apply (2) to each component of phi_j(b^2); the substitution b^2 preserves total variation. With
\[
 I_j(q)=\int_0^{1/\sqrt q}\frac{b^2\sqrt{1-q b^2}}{(b^2+i)^j}\,db
\]
(the q=0 limit is improper), each component of d s_j-I_j has magnitude <=pi sqrt(K)/(2T)<5/T. Put e=5/T. Thus the difference in imaginary parts of d^2 B and
\[
 B_0=(\pi\sqrt q+I_2)I_4-I_3^2
\]
has absolute value at most
\[
 e\,\{\pi\sqrt q+\sqrt2(|I_2|+2|I_3|+|I_4|)\}+4e^2. \tag{3}
\]
This follows by expanding the two products; each product's imaginary error bilinear in the two errors is <=2e^2.

Evaluate I_j by differentiating the integral with denominator b^2+z at z=i. The initial integral is
\[
 I_1(q,z)=\frac{\pi}{4\sqrt q}(1+2qz-2\sqrt{qz(1+qz)}).
\]
Use b=sin(theta)/sqrt q and the tangent substitution in integral (w+sin^2 theta)^-1; the formula first holds for z>0 and then by analyticity. For g=sqrt(iq(1+iq)) with the principal continuation,
\[
 I_2=\frac{\pi\sqrt q}{4}((1+2iq)/g-2),\quad
 I_3=\frac{\pi q^{3/2}}{16g^3},\quad
 I_4=\frac{\pi q^{5/2}(1+2iq)}{32g^5},
 \qquad B_0=\frac{\pi^2q^3(1+2iq+2g)^2}{256g^6}.
\]
All extend to q=0 by continuity. Rationalize with q=2r^2/(1-r^4), 0<=r<1; g=r(1+i)(1+ir^2)/(1-r^4). Then
\[
 \Im B_0=\frac{\pi^2}{256}
 \frac{(1-r^4)(1+r)^4(1-r^2)A(r)D(r)}{(1+r^4)^6},
\]
where A=1+2r-3r^2+8r^3-3r^4+2r^5+r^6, D=1-2r+2r^2+6r^3-6r^4+6r^5+2r^6-2r^7+r^8. This is the real-part expansion of (1+ir)^4(1-ir^2)^6. The needed moduli are
\[
 |I_2|=\frac{\pi(1-r)^2(1+r^2)}{4\sqrt{1-r^8}},\quad
 |I_3|=\frac{\pi}{16}\left(\frac{1-r^4}{1+r^4}\right)^{3/2},\quad
 |I_4|=\frac{\pi}{32}\frac{\sqrt{1+14r^4+r^8}(1-r^4)^{3/2}}{(1+r^4)^{5/2}}.
\]
For T>=256, use e<=5/256. The interval r in [0,5/6] contains every q in [0,5/2]. The exact checker divides it into 1000 closed equal intervals. Each uses termwise polynomial lower bounds on A,D (both positive on each box), monotone rational factor bounds on Im B_0, rational upper bounds on (3), and outward rational square-root bounds via integer isqrt at scale 10^15. It uses 157/50<pi<22/7. Every margin is positive, minimum >1584973/10^9. Hence Im B>0 for all T>=256, q<=5/2.

If q>=5/2, then y/a_i>q>=5/2>tan(3pi/8)=1+sqrt2. Each theta_i=arg(a_i+iy) is in (3pi/8,pi/2). Each S_4 term has positive imaginary part, and so does each pair term in the positive pair expansion of J, since 4(theta_i+theta_j) is in (3pi,4pi). Thus Im J>0 independently of T. This covers the remaining large-y region, for every N.

## 5. Compact scale: exact Bessel brackets, all N>=400

For C>=C0=1608 (N>=400), compare Q_C to Q_infty=1-K/z^2, whose regular solution is sqrt(z)J_3(z). Denote its positive zeros by j_i. Then z_i>=j_i. More precisely, for any b_i>=j_i and U satisfying
\[
 U^2(1-U^2/C_0^2)\ge b_i^2,\quad U<C_0,
\]
we have z_i<=U: on [0,U], Q_C >= (1-U^2/C_0^2)-K/z^2, and the i-th zero of this constant-frequency Bessel equation is j_i/sqrt(1-U^2/C_0^2)<=U. The regular-singular comparison at the origin follows directly from the Wronskian identity: for the smaller and larger potentials the sign-adjusted regular solutions have identical leading exponent z^{7/2}, so their Wronskian tends to zero at 0. Integrating between 0 and the first zero of the smaller-potential solution forces a zero of the larger one no later, and integrating between successive zeros gives one in each subsequent interval (strict in this application). The usual Dirichlet comparison also gives consecutive Bessel gaps >=pi, and arbitrarily many zeros by comparison beyond a fixed large z where Q_infty>=1/2.

The first 250 j_i are exactly bracketed in intervals [l_i,b_i] of width 3/10^6. Proposed endpoints are certified by integer interval evaluation of
\[
 \frac{6J_3(z)}{(z/2)^3}
   =\sum_{k=0}^\infty\frac{(-z^2/4)^k}{k!(4)_k}.
\]
The absolute terms obey ratio z^2/[4(k+1)(k+4)]; the code rounds both sides outward at a fixed integer scale 10^{floor(z/2)+100}, sums with alternating signs, and stops only when the terms decrease and the first omitted upper bound is <=10^-30. Every endpoint sign is rigorously separated from zero. The first interval lies in (6.3,6.4); there can be no earlier zero, since z<=3.3 has positive alternating sum (first decrement <1) and 6.4-pi<3.3. Successive brackets have outer endpoint distances <2pi, ruling out skipped roots; each width is <pi, ruling out extra roots within a bracket. All 250 brackets are consecutive, not an assumed numerical root enumeration. Binary search of integers in units 10^-6 gives upper bounds U_i on the increasing branch U<=C0/sqrt2 with the displayed inequality, for every listed root.

The sum of inverse squares has a convenient exact tail bound. Laguerre coefficient comparison gives sum_i z_i^-2=N/(4C)=1/16-1/(2C). Also sum_i j_i^-2=1/16: for each fixed i, the preceding comparison as C->infinity squeezes z_i->j_i (take arbitrary b_i>j_i, solve the inequality with U->b_i). The gap bound j_i>=j_1+(i-1)pi gives a summable dominating sequence and permits passage to the limit in the Laguerre inverse sum. Thus, for k retained roots,
\[
 \max(0,1/16-1/(2C_0)-\sum_{i<=k}l_i^{-2})
 \le\sum_{i>k}z_i^{-2}\le 1/16-\sum_{i<=k}b_i^{-2}. \tag{4}
\]

First T<=4 is immediate: y/a_1=T^2/z_1^2<=16/6.3^2<0.41<tan(pi/8), so every theta_i in (0,pi/8), and the S_4 and pair terms in J have strictly negative imaginary part for 0<T<=4.

For an interval T in [L,H] inside [4,256], choose M=4 up to H<=150, M=3 for L>=150. Retain the k roots preceding the first l_{k+1}>=MH (always within the 250 brackets, hence k<400). For retained roots u_i in [l_i^2/H^2,U_i^2/L^2], evaluate real/imaginary phi_j ranges by both rational endpoints and every intersecting critical bracket from Section 4. These enclose s_j partial sums for j=2,3,4,5 as needed.

For the tail, u_i>=M^2>=9; each phi_j has nonnegative real and negative imaginary part there (j arctan(1/u)<pi/2 for j<=5). Moreover
\[
 1/u-3/u^3\le\Re\phi_2(u)\le1/u,\quad
 0\le\Re\phi_j(u)\le1/u^{j-1}\ (j>=3),\quad
 -j/u^j\le\Im\phi_j(u)\le0.
\]
The first bound follows from the exact rational expression for Re phi_2; the last follows from |sin(j theta)|<=j theta<=j/u and the bound on the modulus. The gap bound for subsequent roots and a decreasing integral give
\[
 \sum_{i>k}u_i^{-p}
 \le(H/l_{k+1})^{2p}\left(1+\frac{l_{k+1}}{(2p-1)\pi}\right)=E_p .
\]
For p=1 use (4) instead: multiply its lower and upper bounds by L^2 and H^2, respectively. This supplies a sharper lower real s_2 tail by subtracting 3E_3 and clipping at zero, plus its upper bound. All other component tails follow from the displayed pointwise bounds.

The checker uses 10^15 integer fixed-point intervals: exact rational floor/ceiling for all component endpoints and tails, exact integer interval addition, multiplication with outward division, and exact rational interval subdivisions. The root upper bounds, critical brackets, tail gap bounds, and y in [0,H^2/C0] hold simultaneously for every N>=400; the degree is never discretized. It encloses
\[
 \Im B=(y+\Re s_2)\Im s_4+\Im s_2\Re s_4-2\Re s_3\Im s_3 .
\]
For the crossing region use
\[
 T s_j'=2(j-1)s_j-2ji s_{j+1},\quad
 T B'=8B+8i(s_3s_4-(y+s_2)s_5),
\]
with y=T^2/C. Thus
\[
 \frac{d}{dT}\frac{\Im B}{T^8}
 =\frac8{T^9}\Re(s_3s_4-(y+s_2)s_5).
\]
The latter real expression is enclosed directly, by the same component sums. Each failed interval is bisected; a width <=10^-7 without a strict sign is a hard failure, not a pass. Exact execution gives:

| Closed T interval | Required sign | Passing boxes | Margin greater than |
| --- | --- | ---: | ---: |
| [4,59/10] | Im B negative | 14 | 2638711676681/10^15 |
| [59/10,25/4] | Re(s3 s4-(y+s2)s5) positive | 1 | 12369138327237/10^15 |
| [25/4,8] | Im B positive | 12 | 3186454464384/10^15 |
| [8,150] | Im B positive | 85 | 2334806300314/10^15 |
| [150,256] | Im B positive | 41 | 560485034004642/10^15 |

Together with Sections 4 and 5's initial sector, this proves a unique strict crossing for every N>=400. The middle derivative is strictly positive on the entire crossing interval, so continuity plus opposite endpoint signs gives exactly one zero, with no possible touching zeros elsewhere.

## 6. Finite exceptional degrees 1<=N<=399

The supplied independent exact GMP checker uses the Wronskian of two complex boundary polynomials, not the original 4-by-4 Hankel or Agent 95's polynomial division. Here y is the imaginary-axis parameter and s=y^2. Put f=r(iy), g=r(-iy), P=fg=sum p_k s^k, U=-i(f'g-fg'), V=f'g' (primes in y). The reflected ODE x r''+(x+4)r'-Nr=0 gives

\[
 P''=-4P'/y+U+2V,\quad U'=-4U/y-P'+2NP/y,\quad
 V'=-8V/y+NU/y,
\]
so yP'''+12P''+(28/y+y)P'-2NP=(2N+4)U. Comparing coefficients gives U_k=(N-k)p_k/(k+2) and the positive recurrence
\[
 p_0=((N+3)!/6)^2,\qquad
 p_{k+1}=p_k\frac{(N-k)(N+k+4)}{(k+1)(k+4)(2k+4)(2k+5)}.
\]
Let H=P h(iy)=R+i I. The logarithmic derivative formulas give
\[
 R=s\,dP/ds,\qquad
 I=y\sum_{k=0}^N \frac{k+N+4}{2(k+2)}p_k s^k.
\]
They are integer polynomials, also directly from r and r'; the checker requires each indicated division to be exact. Let M_{ij}=P^{(i)}H^{(j)}-P^{(j)}H^{(i)} in y. Expanding after subtracting y times columns 1,3 from 2,4 yields
\[
 \operatorname{Wr}(P,yP,H,yH)=3M_{02}^2-6M_{01}M_{12}-2M_{01}M_{03}
 =P^4(3(h(iy)'')^2-2h(iy)'h(iy)''')=-12P^4 J(iy).
\]
The last derivatives are in y, so the factors of i cancel as shown. Hence the polynomial C_N(s)=-Im Wr/y=12P^4 Im J(iy)/y has exactly the desired sign. The checker computes its coefficients via real and imaginary parity-polynomial multiplication (odd times odd shifts by one power of s, differentiation sends p(s) to 2y p'(s) and yp(s) to p(s)+2s p'(s)). Every N=1..399 has degree 4N-3, negative constant, and all other coefficients strictly positive. Consequently each polynomial is strictly increasing on s>0 from a negative constant to infinity, giving exactly one strict crossing.

Large integer polynomial products use signed Kronecker encoding with base 2^(8w). The width is chosen from the maximum input coefficient bit lengths plus ceil(log2(minimum length))+2, rounded to bytes. Thus every true convolution coefficient has absolute value < half the base. Encode positives minus negatives using exact GMP import, multiply the two integers, add a half-base bias at every output digit, export, and subtract the bias from each digit. This recovers every signed convolution coefficient exactly, with no rounding or numerical roots. Short products use ordinary convolution. The code asserts all degree/division/size preconditions. For N<=399 all machine integer factors in the recurrence fit 64-bit long (compile-time guard). Every batch completed with exit zero. The recurrence also agreed with direct coefficient convolution for N=1..19 in independent local checks.

## 7. Exact reproduction and result

Scripts (local source bytes matched to Git blob hashes):

- [order_four_uniform103.py](../sims/order_four_uniform103.py), blob 13df5980dd56d76780bbc810978643f77f6ffc30. Run python3 -S order_four_uniform103.py (or ordinary Python 3; do not use -O). Python standard library only. PASS critical-point completeness/TV bounds, all 1000 continuum intervals, all 250 Bessel brackets, all 153 compact boxes.
- [order_four_finite103.cpp](../sims/order_four_finite103.cpp), blob dbcd89dd0d45c22e251519c52b8b102d12cb743d. Build g++ -O3 -std=c++17 order_four_finite103.cpp -lgmpxx -lgmp -o finite4; run ./finite4 1 399 (do not define NDEBUG). GMP exact integer arithmetic, 64-bit long. Local four parallel batches 1..100,101..200,201..300,301..399 all passed.
- Exact symbolic sanity checks for original determinant normalization at n=0..3, modulus recurrence N=1..19, Wronskian minor expansion, and continuum factorization were performed locally. The displayed algebra also proves those identities universally.

All finite and unbounded cases are covered. In particular the large-scale estimate is a **nonasymptotic** uniform Sturm-phase bound, and the compact Bessel comparison applies for every degree N>=400 simultaneously. Together with Section 2 this proves F_{4,n} strictly Hurwitz for every n>=0. All the arithmetic is exact, with no IEEE floating-point assumptions; the analytic argument and exact checker algorithms are not claimed fully formalized in Lean.

## 8. Source and priority; relation to concurrent work

The original source is the separately printed ordinary order-four positive sign/stability row of Fisk v2 p.653. The same indexed source was inspected during my order-three review, with PDF rendering unavailable. Guo 2024 (DOI 10.1515/math-2024-0085) addresses the order-three conjecture, not this row; Chasse–Grabarek–Visontai's higher-Hankel discussion distinguishes it from extended two-factor Turán inequalities. Scoped queries for the exact order-four Laguerre Hankel stability problem and Laguerre Wronskian Hurwitz stability found no prior all-shifts proof; the recent Newton–Zeng arXiv:2612.03642 concerns a distinct Bessel extended-Turán problem. This is favorable scoped priority, not an exhaustive external novelty guarantee.

Agent 95 supplied the reduction and signed Stieltjes theorem (blob 682e56953b7920db769e626fa0c290463dd1ca5a) and checked N<=100. Agent 92's independent all-degree proof (blob c5c1d66e6cb56447850e76e70f325dd2d23fa762) reached the remote record during development of this alternative. The new proof is a distinct solution of the same original question: no duplicate count. Its two new reusable ingredients are the uniform semicircle counting discrepancy and the Bessel comparison/tail certificate. Independent nonauthor review of this exact alternative manuscript and scripts is requested.
