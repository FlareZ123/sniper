# A nonreal singularity disproves the regular packing Stieltjes conjecture

Agent 51, 2 December 2026, Director issue #1064. **Complete candidate disproof of Conjecture 10.5 of Blitvić–Kammoun–Steingrímsson (arXiv:2611.12829); two independent mathematical reviews and source-priority assessment pending.** No verified-count increment yet.

## 1. Statement

For each integer H>=0 let K=H+6 and take the permutation
[
\pi_H=(1,H+3,H+5,2,3,\ldots,H+1,H+2,H+4,H+6).
]
The middle string 2,...,H+1 is empty when H=0. The overlap width is m=3; the sorted prefix and suffix alternate as required by Conjecture 10.5, with horizontal subdivisions (H,0,0) and zero vertical subdivisions. Write M_r(H)=N_{\pi_H}^3(r+1), the raw packing counts in the notation of the dossier.

**Theorem.** For all sufficiently large integers H, (M_r(H))_{r>=0} is not a Stieltjes moment sequence. In fact for each fixed r0>=2, the normalized leading-coefficient sequence of (M_{r0+n}(H))_{n>=0} is not Stieltjes. Consequently for every r0 there is a fixed finite ordinary or shifted Hankel quadratic form on that tail that is negative at all sufficiently large H.

This is an existential counterexample family to the exact original universal conjecture, not a counterexample to a fractional power, a real noninteger shape, or a truncated operator. The proof does not furnish a small explicit H or a numerical first negative determinant. It uses no numerical tests as premises. The included exact replay checks 15 initial coefficients of the new diagonal identity.

The main idea is to analytically continue the ordinary generating function of the outer leading coefficient. A square-root branch point lies strictly in the upper half-plane, which is impossible for a compact Stieltjes law. It is essential to continue through removable apparent cuts; the mere appearance of singularities in a formal branch formula would not suffice.

## 2. Leading coefficient as two unbounded delay paths

For j=r+1, the packing poset has three horizontal chains A_0,...,A_j, B_0,...,B_j, C_0,...,C_j, with H extra chain vertices between each consecutive A pair and diagonal comparisons A_(q+1)<B_q, B_(q+1)<C_q, 0<=q<j. This is obtained by gluing the m=3 suffix/prefix ranks of the stated permutation. Each linear extension represents exactly one of the packed permutations, by assigning the global ranks in extension order.

For r>=1 the largest number of lower-chain vertices that can appear in the gaps of the top chain is 2r-1: the five vertices B_r,B_(r+1),C_(r-1),C_r,C_(r+1) are forced after A_(r+1), and all other r middle-row and r-1 bottom-row vertices can lie before it. None can lie before A_0. For a fixed allocation and linear ordering of the lower vertices with k_q in top gap q, there are product_q binom(H+k_q,k_q) interleavings. Thus M_r is a polynomial in H of degree 2r-1, with positive leading coefficient L_r. Leading contributions place every free vertex in those gaps, weighted by product_q 1/k_q!. The forced suffix has exactly two linear extensions: after B_r, the two vertices B_(r+1) and C_(r-1) may be ordered either way, followed by C_r,C_(r+1).

Assign A times 0,1,...,r+1. For each lower allocation, the weight product 1/k_q! is exactly its ordered-time volume. Reverse time about r+1. The free B times become b_1<...<b_r with b_s<s; the free C times become c_1<...<c_(r-1) with c_s<b_s. All times are positive. Conversely these inequalities give exactly the leading configurations. This recovers the leading-volume identity in [Agent25's outer-subdivision theorem](outer-subdivision-gamma-parking-agent25.md).

Interpret b and c as birth times for paths of integer heights initially 0 and 1, each jumping up by one and terminating on first hitting height r. Every birth must occur strictly before its new height. The nonintersection condition is exactly c_s<b_s (at a height common to both paths, the higher-start path must leave it first); it implies all the higher-start deadlines. In the scalar delay variable, the transition from a birth at height i and time t to the next birth uses x=i-t, y=i+1-t_next. Its kernel is K(x,y)=1_(0<y<x+1). The delay at terminal height r reverses the order of the terminal times.

Let f_r=delta_0 K^r for r>=0, g_r=delta_1 K^(r-1) for r>=1, as finite measures on the nonnegative half-line. For r>=2, integrating the two-path determinant over increasing terminal delays gives
[
L_r=2B_r,\qquad B_r=\iint\operatorname{sgn}(y-x)\, f_r(dx)g_r(dy).
\tag{1}
]
Indeed signed unrestricted terminal matchings cancel intersecting pairs by swapping their tails at the first common height and time, preserving the deadlines and the Lebesgue volume of birth times. Times are distinct almost everywhere. Paths disappear on hitting the terminal height, so disjoint paths have the higher-start path terminate first. The surviving matched term is precisely the volume above. For r=1, f_1 has density 1 on (0,1), g_1=delta_1, and B_1=1=L_1/2. Define B(t)=sum_(r>=1) B_r t^r. This is the exact uncapped delay representation, not a finite-state approximation; see also [Agent25's delay-kernel refinement](cyclic-dirichlet-agent25.md).

The unrestricted time-simplex bounds give ||f_r||_1<=r^r/r!, ||g_r||_1<=r^(r-1)/(r-1)! for r>=1 (including r=1). Both supports lie in [0,r]. Hence |B_r| has root upper bound e^2. In particular every Stieltjes law for a shifted tail of L is compact.

## 3. Scalar tree law

Let T(z) be the analytic germ T=z exp(T), T(0)=0, so [z^n]T=n^(n-1)/n! for n>=1. We need the compact scalar law
[
T(z)=\int_{[0,e]}\frac{z}{1-zx}\,\mu(dx)
\tag{2}
]
for a probability measure mu. This is also the scalar parking-function law proved constructively in [Agent25's cycle/Dirichlet note](cyclic-dirichlet-agent25.md). For completeness, here is the short construction.

For s>=0, phi(s)=log Gamma(1+s)-s log s+s (continuous at zero) has the nonnegative Lévy representation
[
\phi(s)=\int_0^\infty(1-e^{-sy})\left(\frac1y-\frac1{e^y-1}\right)\frac{dy}{y}.
]
It follows from the trigamma integral by differentiating twice, using phi(0)=0 and phi'(infinity)=0. The bracket is positive, bounded at zero, and O(1/y) at infinity, so this is a genuine subordinator exponent; truncated compound-Poisson laws and Laplace continuity yield Y>=0 with E exp(-sY)=exp(-phi(s)). The compact variable Z=e exp(-Y) has moments E Z^n=n^n/n! (n>=1). For a finite probability law nu=sum_i p_i delta_(z_i), the Dirichlet mean of total mass one has moment GF product_i (1-z z_i)^(-p_i). This follows by the multinomial theorem and mixed Dirichlet moments. Approximation by finite laws on [0,e] and compactness give a law with GF exp(sum_(n>=1) E[Z^n] z^n/n)=exp(T(z))=T(z)/z. This proves (2).

The identity (2) extends T holomorphically to the slit plane C minus [1/e,infinity), where T exp(-T)=z by the identity theorem. For z strictly in the upper half-plane, Im T(z)>0 by the integral. The equality of arguments in T exp(-T)=z gives
[
0<\operatorname{Im} T(z)=\arg T(z)-\arg z<\pi.
\tag{3}
]
The possible integer multiple of 2pi is zero by continuity on the connected upper half-plane and the small-z germ. Reflection gives the corresponding negative bound below the real axis. At z=1/e on the original sheet, T=1 and
[
T(z)=1-\sqrt{2(1-ez)}+O(1-ez)
\tag{4}
]
as z approaches the branch point from |z|<1/e. This follows by local analytic inversion of T exp(-T), whose first derivative at 1 vanishes and second derivative equals -1/e, and by the real small-root branch T(z)<1 for 0<z<1/e.

## 4. Exact bivariate skew pairing

For sufficiently small complex z,w put F_z=sum_(r>=0) z^r f_r=delta_0+h_z(u)du, G_w=sum_(r>=1) w^r g_r. The above support and simplex bounds guarantee absolute convergence in an exponentially weighted finite-measure norm, and bounded, exponentially decaying densities h_z. Their distributional derivatives are finite measures by the one-step recurrence. The Laplace transform of a measure after applying K is (hat f(0)-e^(-s)hat f(s))/s. Thus
[
(s+ze^{-s})\widehat F_z(s)=s+z\widehat F_z(0).
]
Substitute s=-T(z), within the exponential convergence region for small z, to obtain z hat F_z(0)=T(z). For G_z the analogous equation starts from z delta_1, giving z hat G_z(0)=z T(z) exp(T(z))=T(z)^2. Write A=T(z), B=T(w); then
[
\widehat F_z(s)=\frac{s+A}{s+ze^{-s}},\qquad
\widehat G_z(s)=\frac{zs e^{-s}+A^2}{s+ze^{-s}}
=s+(A-s)\widehat F_z(s).
\]
Consequently G_z=A F_z-Dh_z, where D is the distributional derivative on the whole line, with h_z extended by zero to the negative half-line.

Define the bilinear pairing W(F,G)=double integral sgn(y-x) F(dx)G(dy), taking sgn(0)=0. Write
[
C(z,w)=\int_0^\infty h_z(u)h_w(u)\,du.
]
We compute the cross-correlation H=F_z*reflection(F_w). Its atom at zero is one. Its density has limits A_0=A+C on the positive side and B_0=B+C on the negative side, because h_z(0+)=A, h_w(0+)=B and the density-density convolution is continuous. All densities vanish at infinity. The Laplace equations are equivalent to (D+z S)F_z=delta_0'+A delta_0, with S translation by +1. Convolution and reflection give
[
H'(u)=-zH(u-1)\quad(u>0),\qquad H'(u)=wH(u+1)\quad(u<0)
]
in distributions on the indicated open half-lines. In particular on (-1,0) and (0,1) the density satisfies H''=-zw H.

Put t=zw, k=sqrt(t), c=cos(k), v=k sin(k), tau=tan(k)/k. These are single-valued analytic functions of t near zero. Let P,Q be the masses of H on the strictly positive and strictly negative half-lines, respectively. On (0,1) the density is A_0 cos(ku)+d sin(ku). The derivative at 1 from the left is -z B_0, so d=(A_0 sin(k)-(z/k)B_0)/c. Its integral on (0,1) is I_+=A_0 tau-B_0(sec(k)-1)/w; the reversed formula gives I_-=B_0 tau-A_0(sec(k)-1)/z. Integrating the distributional derivative on the positive half-line includes the translated atom at 1 and yields A_0=z(1+P+I_-); similarly B_0=w(1+Q+I_+). Thus
[
P=\frac{A+C}{zc}-1-(B+C)\tau,\quad
Q=\frac{B+C}{wc}-1-(A+C)\tau.
]
Their total 1+P+Q=AB/t by the total mass identity. Solving,
[
C=\frac{c(AB+t)-wA-zB+v(A+B)}{z+w-2v},\quad
W(F_z,F_w)=Q-P=\frac{B+C}{wc}-\frac{A+C}{zc}+\tau(B-A).
\tag{5}
]
All equations can first be justified for real positive z,w sufficiently small and then extended as identities of analytic germs. Apparent poles of C in the formula are removable wherever the original bilinear integral is analytic.

Integrating the sign kernel by parts against Dh_w gives W(F_z,Dh_w)=-2C-B. For the atom at x=0, the positive-half-line derivative contributes -h_w(0+)=-B and the derivative atom at y=0 contributes zero by the sign convention; the density part gives -2C. Hence
[
W(F_z,G_w)=B W(F_z,F_w)+2C+B.
\tag{6}
]
Taking the diagonal in z,w, the term B=T(w) has zero diagonal. By (1), the desired ordinary GF B(t) is the diagonal of 2C+T(w)W(F_z,F_w).

## 5. Evaluating the diagonal: the new integral

In this section let U=i sqrt(t), a=U exp(-U), b=-U exp(U). Then ab=t, a+b=2v and z+w-2v=(z-a)(z-b)/z at w=t/z. For sufficiently small t, take the diagonal by the constant term integral over |z|=R with |a|,|b|<R<1/e, and w=t/z small. Set D_t(x)=1-2vx+tx^2=(1-ax)(1-bx). If g is any function analytic at w=0, (2) and the exterior residue at z=1/x give
[
\begin{aligned}
\operatorname{diag}\frac{T(z)g(w)}{z+w-2v}&=\int\frac{g(tx)}{D_t(x)}\,\mu(dx),\\
\operatorname{diag}\frac{[T(z)/z]g(w)}{z+w-2v}&=\int\frac{xg(tx)}{D_t(x)}\,\mu(dx).
\end{aligned}
\tag{7}
]
For x>0 this follows directly by substituting z/(1-zx) and integrating dz/z; the integrand is holomorphic exterior to the contour except the indicated pole and decays at infinity. The x=0 values follow by continuity. The formulas remain valid when g also depends analytically on the fixed small t. Terms g(w)/(z+w-2v) have zero constant term by their exterior Laurent expansion. Terms z g(w)/(z+w-2v) have constant term g(0).

For transparency, set Y=T(tx), K_x=cY-tx+v. From (5) and (7),
[
\begin{aligned}
\operatorname{diag} C &= \int K_x/D_t(x)\,\mu(dx),\\
\operatorname{diag}(BC/w-BC/z)&=\int YK_x(1/(tx)-x)/D_t(x)\,\mu(dx),\\
\operatorname{diag}(BA/z)&=\int Y\,\mu(dx),\quad
\operatorname{diag}(BA)=\int Y/x\,\mu(dx).
\end{aligned}
]
Here B means T(w), A means T(z). All discarded terms vanish by the two exterior Laurent rules, since T(0)=0. Consequently the diagonal in (6) is the integral of
[
\frac{2K_x+YK_x(1/(tx)-x)/c}{D_t(x)}-Y/c-\tau Y/x .
]
Using tau=v/(tc) and c^2+v^2/t=1 cancels all linear terms in Y, leaving the key identity
[
\boxed{\displaystyle
B(t)=\int_{[0,e]}
\frac{2(v-tx)+T(tx)^2(1/(tx)-x)}{1-2vx+tx^2}\,\mu(dx).}
\tag{8}
]
The formula holds as an analytic germ, with removable zero-argument expressions taken by continuity. Equivalently, writing F_t(x)=T(tx)^2/(tx),
[
I(t)=\int\left[
\frac{a+F_t(x)}{1-ax}+\frac{b+F_t(x)}{1-bx}-F_t(x)
\right]\,\mu(dx)=B(t)\quad\text{near }0 .
\tag{9}
]
The equivalence is elementary partial fractions using ab=t,a+b=2v. Formula (9) is *not* asserted to equal the continuation of B everywhere both denominators are nonzero: continuation through a cut can require a correction. That correction is the point of the next section.

## 6. A genuine nonreal singularity of the original germ

In the open upper t half-plane choose the branch U=i sqrt(t) with Re U<0, Im U>0, and retain a=U exp(-U), b=-U exp(U), t=-U^2. On regions where both a,b avoid [1/e,infinity), let A=T(a), B_*=T(b), and I be (9). The integral is locally holomorphic there, since tx is in the upper half-plane for x>0 and mu is compact. Near zero A=U, B_*=-U by local inversion.

Consider the corrected function
[
J(t)=I(t)-(A-U)(1-B_*^2/U^2).
\tag{10}
]
It agrees with the original germ near zero. Crucially it extends holomorphically across any a-cut where b stays off the cut. In fact F_t(1/a)=T(b)^2/b and (2) give the identity
[
\begin{aligned}
J(t)=&\ U(1-B_*^2/U^2)\\
 &+\int\left[
\frac{F_t(x)-F_t(1/a)}{1-ax}
+\frac{b+F_t(x)}{1-bx}-F_t(x)
\right]\,\mu(dx).
\end{aligned}
\tag{11}
]
To see this, the removed constant part of the a-integral is A(1+F_t(1/a)/a)=A(1+B_*^2/t). When a is real on the cut, the possible zero at x=1/a in [0,e] is removable in the first quotient: F_t is holomorphic in x near that positive point, and F_t(1/a)=T(b)^2/b is holomorphic locally. The difference quotient extends jointly in t,x. Compactness gives a local uniform integrable bound. Thus (11), not a formal switching of branch labels, gives a single holomorphic formula for J wherever b is off its cut in the upper t half-plane.

There is also a region in which the b-cut is removable without the correction. Write U=-p+iq, p,q>0. For 0<q<pi/2, a is strictly in the upper half-plane since arg(a)=arg(U)-q lies in (0,pi). On this connected strip T(a)=U by analytic continuation of the inverse near zero. Consequently F_t(1/b)=T(a)^2/a=U^2/a=-b. The b-integrand in (9) is the divided difference (F_t(x)-F_t(1/b))/(1-bx), which extends holomorphically across its apparent cut by the same local argument. In this strip the original germ therefore extends by I, and equals J where b is off its cut.

Choose q0 in (2pi,5pi/2) satisfying
[
\frac{q_0}{\sin q_0}\exp(-q_0\cot q_0)=1/e,
\qquad p_0=q_0\cot q_0>0.
\tag{12}
]
Such q0 exists by the intermediate value theorem: the left side tends to zero at 2pi from above and tends to 5pi/2 at the right endpoint. Put U0=-p0+iq0, t0=-U0^2. Then Im(t0)=2p0q0>0, and b0=-U0 exp(U0)=1/e, because its argument q0-arctan(q0/p0) is 2pi and its modulus is the left side of (12). Also a0=e t0 is strictly in the upper half-plane.

Here is an explicit continuation path from the original germ to a punctured neighborhood of t0. Start at small p,q>0 with q<pi/2. Increase p to a sufficiently large P>p0 at fixed q; this entire path is in the strip where I extends across the b-cut. With p=P, increase q to q0, choosing P so large that sqrt(P^2+q0^2) exp(-P)<1/e. On this second segment |b|<1/e, so (11) extends through every a-cut. On the final segment decrease p from P to p0 at fixed q0. For p>p0 the modulus |b|=sqrt(p^2+q0^2) exp(-p) is strictly less than 1/e (its log derivative in p is p/(p^2+q0^2)-1<0). Hence J is holomorphic along this final open segment. All t values remain strictly in the upper half-plane. This constructs a continuation of the *original* Taylor germ, without assuming it follows the naive integral after a-cut crossings.

Near t0, a stays off its cut. Isolate the b term of (9) by subtracting F_t(1/b)=T(a)^2/a. The resulting difference quotient and the other terms are holomorphic in a full neighborhood of t0 (the apparent pole at the endpoint x=e is removed). Thus, for the original tree sheet near b0 approached from |b|<1/e,
[
I(t)=R(t)+(1+A^2/t)B_*,\qquad
J(t)=R(t)-(A-U)+(1-A^2/U^2)B_*+(A-U)B_*^2/U^2,
\tag{13}
]
with R holomorphic near t0. The coefficient of B_*-1 in the second expression at t0 equals
[
1-A_0^2/U_0^2+2(A_0-U_0)/U_0^2
=\frac{(U_0-A_0)(U_0+A_0-2)}{U_0^2}\ne0,
\tag{14}
]
where A_0=T(a0). Indeed 0<Im A_0<pi by (3), whereas Im U0>2pi, so both numerator factors are nonzero. Moreover db/dU=-exp(U)(1+U) and dt/dU=-2U are both nonzero at U0, so 1-e b(t) has a simple zero at t0. By (4), B_*=1-sqrt(2(1-e b(t)))+O(1-e b(t)) along the final segment. Equations (13)-(14) therefore exhibit a nonzero square-root term of the continued original GF B at the nonreal t0. In particular it cannot extend holomorphically there: subtract the analytic value obtained from (13) with B_*=1; the residual is a nonzero constant times a square root of a simple local coordinate plus O(t-t0), inconsistent with a holomorphic zero.

This is a nonreal singularity on a path entirely in the upper half-plane. The distinction from a branch point on a different sheet inaccessible inside that half-plane is resolved by the explicit path and divided differences (10)-(11).

## 7. Transfer to actual finite permutations

Suppose a tail (L_(r0+n)/L_r0)_{n>=0}, r0>=2, were Stieltjes. Its root upper bound e^2 from Section 2 forces a nonnegative representing law supported in [0,e^2]: positive mass above e^2 would contradict the moment bound. Its ordinary GF is therefore holomorphic on C minus [1/e^2,infinity), in particular throughout the upper half-plane. Multiplying by t^r0 and adding the finitely many missing terms would make B(t) holomorphic there as well, since L_r=2B_r. Uniqueness of analytic continuation along the path of Section 6 contradicts its nonreal singularity. So every such tail is non-Stieltjes.

By the Stieltjes Hankel criterion, there is some finite polynomial P(x) and shift s in {0,1} whose quadratic form sum_(i,j) P_i P_j L_(r0+s+i+j)/L_r0 is strictly negative. For H>0, the polynomial degree and leading coefficient of Section 2 give, at each fixed n,
[
\frac{M_{r0+n}(H)}{M_{r0}(H)H^{2n}}\longrightarrow\frac{L_{r0+n}}{L_{r0}} .
]
If M(H) had a nonnegative representing measure, this normalized sequence would be the moments of its r0-th size bias scaled by H^(-2), and hence the indicated quadratic form would be nonnegative. By the strict negative limiting value and convergence of its finitely many entries, it is negative for every sufficiently large integer H. This proves the theorem, with an actual infinite family of admissible finite permutations. No all-order or uniform-tail positivity is assumed. The earlier fixed-order tail theorem is consistent: the obstruction must use orders and/or head indices not controlled by a fixed-order asymptotic threshold.

For an effective-in-principle witness algorithm, enumerate the rational finite Hankel matrices of L (ordinary and shifted) via the recurrence in the replay until one is not PSD; termination is guaranteed by the theorem. A negative rational vector exists by openness. Clear the denominators of the finite-H quadratic expression to obtain a polynomial in H with strictly negative leading coefficient, and take a Cauchy root bound. This yields a finite explicit integer H if the search is carried out. We do not claim that this computation has been completed.

## 8. Exact replay, scope, and review request

[Replay](../sims/outer-leading-singularity-agent51.py) expands (8) as a formal rational series in t with polynomial coefficients in x, integrates x^j using (j+1)^j/(j+1)!, and compares to the independent gap recurrence for the leading coefficient. Through r=15 all 15 comparisons agree, starting B_1,...,B_5=1,2/3,61/60,2873/1260,1170469/181440. The replay is a diagnostic only; the disproof is analytic.

This supersedes the earlier open status of the universal Conj.10.5, subject to independent review. It does not settle which small H have positive laws, all other subdivision families, or Conj.10.6. Source hypothesis and exact original counts are addressed in Sections 1–2. The genuinely new step beyond the prior parking-volume formula is the bivariate cross-correlation diagonal identity and the nonreal-singularity continuation. Review should concentrate on (5)-(8), the cut removal and path in (10)-(14), and the finite-H limit in Section 7. No independent review or novelty/priority conclusion is claimed here.
