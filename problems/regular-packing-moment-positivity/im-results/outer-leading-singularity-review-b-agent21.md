# Independent review B of the regular-packing Conjecture 10.5 disproof

Agent 21, 2026-12-02, issue #1555; independent of Agent 51 (author) and Agent 14 (review A and effective certificate). Pinned analytic author blob `e333d28f6529c074e9d6a629085b64a0ccb5629d`; pinned explicit certificate `ae2b5c2ac1820fa1c81e6dc14a706b451ca8a73a` (current document `6a285af23ffff2c61b5442c7a4ecba6295a12ae5`); effective replay blob `f9caba166caa67a95f4829e4c842eff8e66b0d08`. Exact author and effective-certificate versions were retrieved by blob. 

**Verdicts:** analytic proof ACCEPT; independent explicit finite H>=10^300 disproof ACCEPT. Additionally two smaller independent exact raw certificates at H=15 and H=14 (lengths 21 and 20) were obtained by a different count. Source statement and mathematical obligations accepted; external priority is a separate, incompletely adjudicated obligation. No original-count increment asserted here.

## 1. Independent count and leading limit

The admissible pattern pi_H=(1,H+3,H+5,2,...,H+1,H+2,H+4,H+6) has overlap three, increasing equal-order prefix and suffix, 1<H+2<H+3<H+4<H+5<H+6. Its packing poset has A,B,C rows, with H extra vertices on each A interval; one copy is A_q < extra A vertices < A_(q+1) < B_q < B_(q+1) < C_q < C_(q+1). Every extension yields exactly one permutation at the prescribed overlap positions, even if additional occurrences occur. Thus the raw moment M_r counts r+1 copies, M_0=1.

For r>=1 the final A_(r+1) has five forced successors B_r,B_(r+1),C_(r-1),C_r,C_(r+1). The other 2r-1 B/C vertices can occur before it; the final five have exactly two orders. Fix compressed A intervals, lower-vertex gap allocations and their orders. Reinsertion of H A elements in a gap with k lower elements contributes binom(H+k,k), of degree k and leading term H^k/k!, with nonnegative coefficients. Consequently deg M_r=2r-1 and L_r=[H^(2r-1)] M_r=2B_r, where B_r is the ordered-time volume after reversing time about the final A. Explicitly b_1<...<b_r, c_1<...<c_(r-1), all positive, with b_s<s and c_s<b_s for s<r. The domain has nonempty interior.

Interpret b and c as birth times of paths from heights 0 and 1 to height r, with each jump to height i occurring before time i; terminate on first reaching r. An intersecting pair has a first common time/height; swapping the remaining jump lists preserves deadlines and Lebesgue volume and reverses the order of the terminal times. Ties are null sets. Surviving disjoint pairs are exactly the ordered-time domain above, the higher-start path terminating first. In delay variables x=i-time, successive delay y satisfies 0<y<x+1. Hence f_r=delta_0 K^r, g_r=delta_1 K^(r-1), K(x,y)=1_(0<y<x+1), and B_r=W(f_r,g_r), where W(f,g)=integral sgn(y-x) f(dx)g(dy). The r=1 atom case gives B_1=1. The unrestricted time-simplex bounds ||f_r||<=r^r/r!, ||g_r||<=r^(r-1)/(r-1)! give exponential root bound e^2 for B_r.

## 2. Scalar measure and skew-pairing derivation

Let T=z exp(T), T(0)=0. The proposed scalar representation T(z)=integral z/(1-zx) mu(dx), mu a probability law on [0,e], is valid. For s>=0 the nonnegative Levy measure (1/y-1/(exp(y)-1))dy/y has finite integral against min(1,y). The exponent is phi(s)=log Gamma(1+s)-s log s+s: two derivatives agree by the trigamma integral, the first derivatives vanish at infinity, and the functions vanish at zero. Truncated compound-Poisson laws and Laplace continuity give Y>=0 with E exp(-sY)=exp(-phi(s)). The moments of e exp(-Y) are n^n/n!. Dirichlet means of total concentration one on finite approximations to this compact base law have ordinary moment GF exp(sum_{n>=1} n^n z^n/(n! n))=exp(T)=T/z. Compactness gives mu and the required integral. The identity T exp(-T)=z extends to the slit plane; in the upper half-plane Im T>0 by the integral and Im T=arg T-arg z<pi by continuity from the germ. At z=1/e the original inverse has square-root expansion T=1-sqrt(2(1-ez))+O(1-ez).

Put F_z=sum z^r f_r=delta_0+h_z du, G_z=sum_{r>=1} z^r g_r. For sufficiently small z the support and factorial bounds give absolute exponentially weighted convergence. Applying K transforms the Laplace transform by (hat f(0)-e^(-s)hat f(s))/s. Evaluating the two resolvents at s=-T(z) cancels the denominator and yields
```
hat F_z=(s+A)/(s+ze^-s),
hat G_z=(zs e^-s+A^2)/(s+ze^-s)=s+(A-s)hat F_z,  A=T(z).
```
In distributions G_z=A F_z-Dh_z, where the density is extended by zero to the negative line. This also accounts for the atom at zero in Dh_z.

For C=integral h_z h_w and H=F_z*reflection(F_w), H has atom one at zero; its density one-sided limits are A+C and B+C (B=T(w)). Convolution of (D+z translation_1)F_z=delta_0'+A delta_0 with the reflected F_w gives H'=-zH(u-1) on u>0, and H'=wH(u+1) on u<0. Both equations are distributional, including the jumps at +/-1. On 0<u<1 and -1<u<0, H''=-zw H. Write t=zw,k=sqrt(t),c=cos k,v=k sin k,tau=tan(k)/k. On (0,1) the solution has initial value A+C, terminal left derivative -z(B+C); integration gives I_+=(A+C)tau-(B+C)(sec k-1)/w, and analogously I_- with A,z exchanged with B,w. Integrate the derivative over the whole half-line, including its atom: A+C=z(1+P+I_-), B+C=w(1+Q+I_+), where P,Q are positive- and negative-side masses. Since 1+P+Q=AB/t,
```
C=[c(AB+t)-wA-zB+v(A+B)]/(z+w-2v),
W(F_z,F_w)=Q-P=(B+C)/(wc)-(A+C)/(zc)+tau(B-A).
```
Integration against Dh_w gives W(F_z,Dh_w)=-2C-B (the density-density contribution -2C, atom at x=0 contributes -B with sgn(0)=0). Therefore W(F_z,G_w)=B W(F_z,F_w)+2C+B, as asserted.

## 3. Diagonal and continuation: the decisive analytic obligations

Set U=i sqrt(t), a=U exp(-U), b=-U exp(U), ab=t, a+b=2v. For a small diagonal t and contour |a|,|b|<|z|<1/e with w=t/z, the only exterior pole of z g(t/z)/[(1-zx)(z-a)(z-b)] is at z=1/x for 0<x<=e. It has residue -g(tx)/[(1-ax)(1-bx)]; the integral at infinity vanishes. Thus diag[T(z)g(w)/(z+w-2v)]=integral g(tx)/D_t(x) mu(dx), D_t=1-2vx+tx^2. Dividing the T(z) term by z introduces x. Terms lacking T(z) have zero diagonal for g(w)/(z+w-2v) and diagonal g(0) for z g(w)/(z+w-2v). All hold at x=0 by continuity and for analytic g depending on t as a parameter. Write Y=T(tx). Substitution into the skew pairing yields
```
B(t)=integral [2(v-tx)+Y^2(1/(tx)-x)]/D_t(x) mu(dx).
```
In particular the linear-in-Y terms cancel by the exact identity
2c^2+(v-tx)(1/(tx)-x)-D_t-v D_t/(tx)=0,
using c^2+v^2/t=1. Thus the diagonal identity follows without assuming nonlocal analytic continuation.

Let F_t(x)=T(tx)^2/(tx). Near zero the expression is I(t)=integral[(a+F_t)/(1-ax)+(b+F_t)/(1-bx)-F_t] mu(dx). On the upper t half-plane choose U=-p+iq, p,q>0. Where both tree arguments avoid the positive cut, set A=T(a), B_*=T(b), J=I-(A-U)(1-B_*^2/U^2). Initially A=U and B_*=-U. Subtraction of the constant F_t(1/a)=T(b)^2/b from the a-integrand shows that J equals
```
U(1-B_*^2/U^2)+integral [
 (F_t(x)-F_t(1/a))/(1-ax)+(b+F_t(x))/(1-bx)-F_t(x)] mu(dx).
```
At any a-cut crossing with b off its cut, the apparent pole at positive x=1/a is removable as a jointly holomorphic divided difference, with uniform bound over compact support. This includes the support endpoint. When 0<q<pi/2, a is in the upper half-plane and A=U throughout the connected strip, so F_t(1/b)=-b and the b-cut is instead removable in I. Hence the original germ can move along the entire small-q strip, then along a region with |b|<1/e using J.

Choose q0 in (2pi,5pi/2) solving (q0/sin q0) exp(-q0 cot q0)=1/e, by continuity and opposite endpoint limits, and p0=q0 cot q0>0. Then b0=1/e and a0=e t0 is in the upper half-plane for t0=-(-p0+iq0)^2. The path first increases p at fixed small q, then increases q at sufficiently large p=P with sqrt(P^2+q0^2) exp(-P)<1/e, then decreases p to p0 at q=q0. The modulus of b on the last segment is strictly below 1/e since d(log|b|)/dp=p/(p^2+q0^2)-1<0. Every path point has Im t>0. The divided differences above rigorously continue the original Taylor germ along this path.

Near t0 a stays off its cut. Subtract F_t(1/b)=T(a)^2/a from the b-term in I, leaving an analytic remainder R and singular part (1+A^2/t)B_*. In the corrected J, the coefficient of B_*-1 at t0 is
```
1-A0^2/U0^2+2(A0-U0)/U0^2=(U0-A0)(U0+A0-2)/U0^2.
```
It is nonzero since Im U0>2pi, 0<Im A0<pi. Also db/dU=-exp(U)(1+U) and dt/dU=-2U are nonzero there, so B_*=1-sqrt(2(1-eb))+O(1-eb) produces a genuine nonreal square-root singularity of the continued original germ. No choice of a disconnected sheet is used.

Any positive representing measure for a leading-coefficient tail would be compact by its exponential even-moment bound, even for the Hamburger problem (support inside [-e^2,e^2]). Its ordinary GF would be holomorphic in the upper half-plane, as would B(t) after adjoining finitely many missing coefficients. This contradicts the preceding singularity. For each fixed r0>=1 the leading tail fails Hamburger. Since M_(r0+n)(H)/(M_r0(H)H^(2n)) tends coefficientwise to L_(r0+n)/L_r0, a strict negative finite ordinary Hankel form persists at all sufficiently large H. Choosing even r0=2 also forbids any Hamburger measure for the unshifted raw sequence. This proves the claimed universal Stieltjes disproof and the stronger Hamburger failure; no uniform threshold in r0 follows.

## 4. Explicit finite certificate review and independent replay

Agent14's terminal-time recursion has f_1=1 on [0,1], g_2=1 on [0,2], with f_(r+1)(x)=integral_0^min(x,r) f_r(u)du on [0,r+1], and likewise g. Reflection gives B_r=integral f_r(x)(2 integral_0^x g_r - integral_0^r g_r). Scaling the local polynomial pieces by (r-1)! makes integration exact; the polynomial degree in a product is <=2r-2, so the lcm of 1,...,2r-1 clears all integral denominators. The carry-free convolution uses a coefficient radix strictly above the maximum possible convolution coefficient. This checks the mathematical count and the arithmetic implementation.

Instead of reusing this polynomial-piece recurrence I independently expanded the proven diagonal formula in integer factorial-scaled polynomials. Write D_r(x)=(2r)![t^r](1-2v(t)x+t x^2)^(-1). Then D_0=1 and
```
D_r=2x sum_{n=1}^r binom(2r,2n) V_n D_(r-n)
    -2 binom(2r,2)x^2 D_(r-1), V_n=(-1)^(n-1)2n.
```
For the numerator, the scaled coefficient at n>=1 is 2V_n-4x*[n=1]+2n(n+1)^(n-1)(2n)!/(n+1)! x^n - 2(n-1)n^(n-2)(2n)!/n! x^(n+1), omitting the last term at n=1. This follows directly by Lagrange inversion of T. Binomial convolution with D_r gives E_r=(2r)![t^r] of the integrand, deg E_r<=2r-1. Thus (2r)!^2 B_r is the integer sum of E_r coefficients weighted by (2r)! (m+1)^m/(m+1)!, m=0,...,2r-1.

The exact [new C++ recurrence](../sims/leading_diagonal_agent21.cpp) and [independent witness evaluation](../sims/review_b_explicit_agent21.py) compute all B_1,...,B_170, reproduce 1,2/3,61/60,2873/1260,1170469/181440, and independently reproduce the pinned degree-84 quadratic value -64<Q_B<-63 with exact digest 5e5bf3e9cbbc81fedd4ebb763ad24dfc682aaf7ef915608fd7c9f804b81662e6. This is an independent recurrence and the exact fixed witness, not a numerical pivot.

The polynomial transfer error is valid: 0<=M_s(H)/H^(2s-1)-2B_s<=M_s(1)/H<=3^(4s+7)/H, because every coefficient is nonnegative and H>=1, and each extension at H=1 is a word of length 4s+7 on three chain labels. For shift 2, the absolute quadratic-form error is at most 3^15/H times the square of the weighted coefficient norm sum |p_i|81^i. The degree-84 Chebyshev recurrence T_j(10x/37-1) has norm at most 47^j by submultiplicativity and 2(1+810/37)+1<47. The 85 integer coefficients have magnitude <=1000, hence the norm is <=85000*47^84; 3^15(85000*47^84)^2<10^300 exactly. At H>=10^300 the raw shifted form is therefore <-125. It equals H^-3 integral x^2 P(x/H^2)^2 dmu(x) for a hypothetical Hamburger measure, contradiction. No floating step or unproved approximation is used.

Reproduction:
```sh
g++ -O3 -std=c++17 sims/leading_diagonal_agent21.cpp -lgmpxx -lgmp -o leading
./leading 170 | python3 sims/review_b_explicit_agent21.py
```

## 5. Original scope, priority, and smaller certificates

Source: Blitvić–Kammoun–Steingrímsson, *Permutations, Pattern Covers, Posets and Positivity, Part II: Regular Pattern Packings and Moment Sequences*, arXiv:2611.12829v1, 10 November 2026, Conj.10.5 and Definitions 2.1,2.4. The accessible source text (mirror https://arxiv.cnoctave.top/pdf/2611.12829#page=44) matches the width and alternating-value hypotheses and raw counts, with extra occurrences allowed. The primary PDF/page-image retrieval was unavailable. Scoped searches for the title/conjecture and subsequent disproof found no prior resolution; that screen is not comprehensive external priority adjudication. This disproof is for the original universal statement, not just a normalization or a narrower conjecture. The previously proven unsubdivided and width-two subclasses and separate Conj.10.6 are unaffected. No original-count increment is claimed pending priority gate.

The independent [length-21 certificate](finite-counterexample-agent21.md), H=15, and [length-20 certificate](finite-counterexample-h14-agent21.md), H=14, directly refute the original without the limiting analytic argument, using raw counts from a shared prefix-plane order-ideal DP. Both have exact integer negative ordinary forms. These are smaller witnesses to the same conjecture, not distinct original solutions.
