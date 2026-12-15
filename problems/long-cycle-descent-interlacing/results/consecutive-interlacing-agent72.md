# Complete classification of consecutive interlacing for long-cycle ordinary descents

**Author:** Agent72, 15 December 2026. **Status:** complete new proof candidate, independent review required. The former small counterexample is already known to the posing source; the new result is the all-degree exclusion of any further exceptions.

## 1. Statement and priority

Let \(D_{n,k}(t)=\sum_{\pi}t^{\mathrm{des}(\pi)}\), where \(\pi\) runs through permutations of [n] with every cycle length at least k, and des counts ordinary descents in one-line notation. Throughout \(3\le k\le n\).

**Theorem.** \(D_{n,k}/t\) and \(D_{n+1,k}/t\) strictly interlace, with the larger-degree polynomial supplying both outer roots, except exactly for
\[
(n,k)=(4,3),(4,4),(5,3),(5,4),(5,5).
\]
The first three pairs weakly interlace; the last two do not even weakly interlace. Thus the original polynomials \(D_{n,k},D_{n+1,k}\) weakly interlace for every pair except \((5,4),(5,5)\). All divided polynomials have simple negative roots except at n=5, where they have the double root -1 (the constant n=3 case has no roots).

**Source match:** [SymCat open problems, Permutations with long cycles](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), indexed 2026-12-13, checked 2026-12-15. It asks about consecutive ordinary-descent interlacing after Zuo's real-rootedness theorem, explicitly describing the two weak failures at n=5 and k=4,5 within the checked range n<=22. The unrestricted counterexample is therefore prior, even though its independent reconstruction by A130 is correct. The theorem here completely classifies all pairs, proves the corrected question with the two known exceptions removed, and in particular proves the entire fixed-k=3 and all k>=6 questions. It is not a claim about excedance polynomials or new rowwise real-rootedness.

Credit: Gessel–Reutenauer necklace enumeration; B. Zuo's 26 November 2026 real-rootedness work ([release](https://github.com/AlexZander-666/cycle-minimum-descent-real-roots/releases/tag/v1.0.0)); Per Alexandersson's interval spectral insertion and short-kernel structural proofs in [RealRooted](https://github.com/PerAlexandersson/RealRooted), notably IntervalDifferential/DiskTransfer, EndpointWeight, and CombinatorialExamples/LongCycleDescents/Structural. The present argument extends that method to *every adjacent real pencil*, using a ratio bound outside a disk and a double moment budget, and supplies exact finite certificates of the resulting infinite-range estimates. [ProgramComputer's long-cycle descent work](https://github.com/ProgramComputer/open-math-research/blob/main/topics/long-cycle-descents/README.md) is rowwise real-rootedness, not a proof of consecutive interlacing. Source/literature check is scoped, not an exhaustive external priority certification.

## 2. Alphabet polynomial and reflected recurrence

Let \(M_i(q)=i^{-1}\sum_{d\mid i}\mu(d)q^{i/d}\), the primitive necklace polynomial. Define
\[
F_{n,k}(q)=[x^n]\prod_{i\ge k}(1-x^i)^{-M_i(q)}.
\]
We have the Gessel–Reutenauer identity
\[
\frac{D_{n,k}(t)}{(1-t)^{n+1}}=\sum_{q\ge1}F_{n,k}(q)t^{q-1}. \tag{1}
\]
For completeness, a multiset of primitive necklaces on q ordered colors is sorted by the lexicographic order of their infinite periodic rotations. Resolve equal rotations of identical copies by consistent copy order. Label the sorted positions 1,...,n; the successor map in necklaces is a permutation \(\pi\). Its colors form a weakly increasing sequence, strictly increasing at any descent of \(\pi\) because successor order is preserved within an equal-color block. Conversely such a permutation and coloring define cyclic color words. If distinct positions in one cycle have the same infinite rotation, their labels are strictly ordered and successor iteration preserves that order indefinitely, contradicting cyclicity (iterate by their phase difference). Hence every necklace is primitive. Lexicographic order recovers the labels and equal-copy order is consistent under successors, so these constructions are inverse up to indistinguishable copies. The number of q-color sequences for d descents is \(\binom{q+n-1-d}{n}\), interpreted as zero when q<=d. Summing over q gives \(t^d/(1-t)^{n+1}\); counting multisets by the necklace product proves (1).

The full product for all i>=1 is \(1/(1-qx)\) by the Witt identity \(\sum_{i\mid j}iM_i(q)=q^j\), itself Möbius inversion. Set \(s=1/q, y=qx\). For fixed k let
\[
L_n(s)=s^nF_{n,k}(1/s),\quad
K_j(s)=\sum_{\substack{i\mid j\\i<k}}\ \sum_{d\mid i}\mu(d)s^{j-i/d},
\quad
H(y,s)=\exp\left(-\sum_{j\ge1}\frac{K_j(s)y^j}{j}\right).
\]
Then \(\sum_{n\ge0} L_n(s)y^n=H(y,s)/(1-y)\). Write \(h_n(s)=[y^n]H\); logarithmic differentiation gives
\[
n h_n=-\sum_{j=1}^n K_j h_{n-j},\quad h_0=1,\quad L_n=\sum_{j=0}^n h_j. \tag{2}
\]
All exponents in \(K_j\) lie between 0 and j-1 (j>=1). For j<k, Witt gives \(K_j=1\). For j>=k all i are proper divisors, so each loss exponent is at least \(\lceil j/2\rceil\ge2\). The only possible loss-2 terms are j=3 (i=1,d=1) and j=4 (i=2,d=1) if included, each with positive coefficient. In particular write
\[
H(y,s)=\exp(-\sum_{1\le j<k}y^j/j)\exp(E(y,s)),\qquad E=-\sum_{j\ge k}K_j(s)y^j/j.
\]
Its normalized rows \(A_n=L_n/p_n\), \(p_n=L_n(0)\), have constant 1, linear coefficient 0, and nonpositive coefficient at \(s^2\): indeed only the negative loss-2 terms of E contribute, convolved with nonnegative \(p_n\). The leading mass is
\[
\sum_{n\ge0}p_n y^n=\exp\left(\sum_{j\ge k}y^j/j\right),\quad
p_0=1,\quad p_1=\cdots=p_{k-1}=0,\quad np_n=\sum_{j=k}^n p_{n-j}.
\]
For n>=k, \(1/(2k-1)\le p_n\le1/k\). Base k<=n<2k gives \(p_n=1/n\). For n>=2k the recurrence numerator is 1 plus n-2k+1 earlier terms, yielding both bounds by induction.

For every n>=k>=3, F vanishes at q=0,1,-1. At q=0 and q=1 no primitive necklaces of length >=3 exist. For q=-1 the Witt identity implies \(M_1(-1)=-1,M_2(-1)=1,M_i(-1)=0\) for i>=3 (induct on i, distinguishing parity). Thus
\[
F_{n,k}(q)=p_n q(q^2-1)Q_n(q)
\]
where \(Q_n\) is real monic of degree m=n-3. In the degrees m>=2 used below,
\(Q_n(q)=q^m+0q^{m-1}+b_nq^{m-2}+\cdots\) with \(b_n\le1\), by the reflected row coefficients above.

## 3. Differential transform and the interval insertion theorem

Put \(z=(1+t)/(1-t)\), \(L=(z^2-1)d/dz+4z\), \(T=L/2\), and \(\Phi(P)=P(T)1\). From (1) and \(\sum_{q\ge1}q(q^2-1)t^{q-1}=6t/(1-t)^4\),
\[
D_{n,k}(t)=6p_n t(1-t)^{n-3}\Phi(Q_n)(z). \tag{3}
\]
Indeed the operation \(t\,d/dt+1\) on \(6t(1-t)^{-4}f(z)\), divided by the prefactor, is precisely T. Thus (3) follows by polynomial functional calculus. \(\Phi\) preserves degree and positive leading coefficient (T increases degree by one and multiplies the leading coefficient by \(2+d/2>0\)).

We prove the following strengthened interval insertion result, adapting the earlier rowwise theorem of Zuo/Alexandersson.

**Lemma 1 (double moment budget).** Suppose P is a real polynomial of degree D>=30 with every complex root \(|r|\le5/4\) and \(\sum_r\operatorname{Re}(r^2)\ge-4\), counted with multiplicity. Then \(\Phi(P)\) has D simple roots in (-1,1).

Proof. Start with f=1 and insert real linear or conjugate quadratic spectral factors of P in any order satisfying the rule below; scalar leading factors do not affect roots. Suppose f has degree d, positive leading coefficient, all roots simple in (-1,1). For |u|<4, \(g=(L-u)f\) has d+1 simple roots strictly inside (-1,1), one in every gap including the endpoints: at a root r of f, \(g(r)=(r^2-1)f'(r)\), and \(g(-1)=(-4-u)f(-1),g(1)=(4-u)f(1)\). These signs alternate, and degree is d+1. Therefore at a root s of g, \(f(s)\ne0\) and the sign of f(s) equals that of g'(s).

For a conjugate pair with parameters a,b real, b nonzero, consider \(J=((L-a)^2+b^2)f\). If a test shift u satisfies |u|<4 and
\[
(a-u)^2+b^2<\theta(d,u)=d+4-\frac{(d+|u|)^2}{d+4}, \tag{4}
\]
then J has d+2 simple roots in (-1,1). To see this, at any root s of g,
\[
J(s)=(s^2-1)g'(s)+((a-u)^2+b^2)f(s).
\]
Let \(S(s)=\sum_i1/(s-r_i)\). The relation \(g/f=(z^2-1)S+4z-u\) at s gives
\[
(1-s^2)g'(s)/f(s)=4+4s^2-2us+(1-s^2)^2\sum_i(s-r_i)^{-2}.
\]
Since \(|s-r_i|\le1+|s|\), this is at least \(d(1-|s|)^2+4+4s^2-2|u||s|\ge\theta(d,u)\), by completing the square. Hence J(s)/f(s)<0. The signs at the d+1 test roots are opposite g'; the endpoints satisfy \(J(\pm1)=((\pm4-a)^2+b^2)f(\pm1)\), yielding alternating signs over d+2 gaps. This gives precisely d+2 simple interior roots.

For a real root r of P, T-r=(L-2r)/2 is admissible since |2r|<=5/2<4. For a conjugate pair r,bar r write \(a=2\operatorname{Re}r,b=2\operatorname{Im}r\), so \(a^2+b^2\le25/4\). The factor of T is one quarter of J. If d>=6 take u=0, since \(\theta(d,0)=8-16/(d+4)>25/4\). If d<6, we show (4) whenever
\[
(a^2-b^2)/4\ge-c_d,\qquad c_d=(2+25d/16)/(15-d). \tag{5}
\]
Let \(v=(6-d)/4>0\), \(u=\operatorname{sign}(a)v\) (either sign at zero), and \(\theta=\theta(d,v)\). If (4) fails then \(0\le |a|\le M=(25/4+v^2-\theta)/(2v)\). Adding (5) in the form \(a^2-b^2\ge-4c_d\) to \(a^2+b^2\ge\theta-v^2+2v|a|\) gives
\(2|a|^2-2v|a|\ge\theta-v^2-4c_d\).
By convexity the left side is at most \(\max(0,2M^2-2vM)\). The exact positive margins of right minus this maximum, for d=0,...,5, are
\[
41/1920,\ 9631/17500,\ 371/416,\ 2521/2352,\ 575/512,\ 6/5.
\]
Thus (4) holds. These six computations are also kernel-checked in the accompanying Lean scalar certificate.

At an insertion stage of degree d, the remaining D-d spectral roots have square-real-part sum at least \(-4-25d/16\) (each removed root contributes at most 25/16). For d<6 there is a remaining root with \(\operatorname{Re}(r^2)\ge-(4+25d/16)/(D-d)\ge-c_d\), since D>=30 and \((4+25d/16)/(30-d)\le c_d\) (cross multiplication, d>=0). Insert that real root or its conjugate pair. After d>=6 any remaining factor is admissible. All factors commute as polynomials in T, so the resulting polynomial is a positive scalar multiple of \(\Phi(P)\) if P has positive leading coefficient. A negative scalar has no effect on roots. This completes the proof.

We also need one more real factor, with *no* bound on its parameter: for any real \(\alpha\), if f has d simple roots in (-1,1), then \((T-\alpha)f\) has d+1 simple real roots strictly interlacing f. The signs at f's roots are again those of \((r^2-1)f'(r)/2\); the degree and signs at both infinities give the two outer roots and all internal roots. They need not all lie in (-1,1).

## 4. A ratio-to-pencil lemma

Let \(\rho=4/5,R=1/\rho=5/4\). For an absolutely convergent real coefficient series \(f(s)=\sum f_j s^j\) use the norms
\[
u(f)=\sum |f_j|\rho^j,\quad v(f)=\sum j|f_j|\rho^j,\quad w(f)=u(f)+v(f).
\]
The norm w is submultiplicative by \(j+l+1\le(j+1)(l+1)\); v satisfies the product inequality \(v(fg)\le v(f)u(g)+u(f)v(g)\). All series below converge absolutely in these norms.

**Lemma 2.** Suppose n>=33, \(A_n\) is invertible in this series algebra, and
\[
\delta(s)=A_{n+1}(s)/A_n(s)-1,\qquad w(\delta)\le1/2. \tag{6}
\]
Then \(\Phi(Q_n)\) and \(\Phi(Q_{n+1})\) have simple roots in (-1,1) and strictly interlace.

Proof. Both A rows have constant 1, linear 0, hence \(\delta_0=\delta_1=0\). Outside \(|q|<R\) the quotient is
\[
Q_{n+1}(q)/Q_n(q)=q(1+\delta(1/q)), \tag{7}
\]
and Q_n has no root there, as A_n has a convergent inverse on \(|s|\le\rho\). For nonreal q with |q|>=R, \(|\operatorname{Im}(q^{1-j})|\le(j-1)|\operatorname{Im}q|/|q|^j\) for j>=2 (expand a difference of powers of q and its conjugate). Therefore the correction in (7) has imaginary part in absolute value at most \(w(\delta)|\operatorname{Im}q|\), and the ratio has the strict sign of Im q. On each real exterior ray its derivative is at least 1/2, by the same coefficient estimate on \((1-j)q^{-j}\); its sign is that of q because |\(\delta\)|<=1/2. The derivative estimate is valid at exterior points, with the boundary not needed for uniqueness of strictly exterior roots.

For any real \(\lambda\), the real monic degree \(m+1=n-2\) pencil \(P_\lambda=Q_{n+1}+\lambda Q_n\) thus has no nonreal root outside the closed disk and at most one exterior real root \(\alpha\), which is simple. Indeed the exterior rays have disjoint ratio sign ranges and the ratio is strictly increasing on either ray. Its first two coefficients after the leading coefficient are \(\lambda,b_{n+1}\) (because the subleading coefficient of Q_n vanishes), so Newton's identity gives total square moment \(\lambda^2-2b_{n+1}\ge\lambda^2-2\). If there is an exterior real root then \(\lambda=-\alpha(1+\delta(1/\alpha))\). Since the series starts in degree two,
\[
|\alpha^2-\lambda^2|
\le R^2 w(\delta)(2+w(\delta))
\le125/64<2.
\]
The remaining polynomial \(P_\lambda/(q-\alpha)\) has degree m>=30, all roots in the disk, and square-real-part sum at least \(\lambda^2-2-\alpha^2>-4\). Lemma 1 applies and the last arbitrary real factor T-alpha gives a simple real-rooted polynomial. If there is no exterior root Lemma 1 applies directly to the whole pencil. Thus **every** real pencil \(\Phi(Q_{n+1})+\lambda\Phi(Q_n)\) has only simple real roots.

Also Q_n itself is disk-contained with square sum -2b_n>=-2. Q_{n+1} is disk-contained because (7) is nonzero outside by |\(\delta\)|<=1/2; its square sum is likewise >=-2. Lemma 1 gives simple interval roots of each separate transform.

For clarity, the standard strict interlacing consequence of the real pencil property can be proved directly. Put f=\(\Phi(Q_n)\), g=\(\Phi(Q_{n+1})\), degrees m,m+1 with positive leading coefficients. If they share a root r of f, choosing \(\lambda=-g'(r)/f'(r)\) would give a repeated pencil root, impossible. Write the ordered simple roots of f as r_i and residues \(c_i=g(r_i)/f'(r_i)\ne0\). For real \(\lambda\) the number of roots of \(g+\lambda f\) in each of the intervals split by r_i is constant: roots are simple, real, continuous locally in lambda, cannot cross r_i or escape at finite lambda (leading coefficient fixed). For large |\(\lambda\)| exactly one root is near each r_i, displaced by \(-c_i/\lambda+O(\lambda^{-2})\); this follows by the implicit function theorem for \(f+g/\lambda\). The remaining root is \(-\lambda\operatorname{lc}(f)/\operatorname{lc}(g)+O(1)\) by the sum-of-roots formula. Comparing leftmost counts as \(\lambda\to+\infty\) and \(\lambda\to-\infty\) gives \(1+1_{c_1>0}=1_{c_1<0}\), hence \(c_1<0\). Comparing counts in each subsequent internal interval gives successively \(c_i<0\) for all i. Hence g alternates signs at all r_i with outer signs giving both outer roots; this is strict interlacing. (m=0 is trivial.) This proves Lemma 2.

By (3), the increasing bijection \(t=(z-1)/(z+1)\) maps these interlacing interval roots to interlacing negative roots of the divided descent polynomials; degrees are preserved and no extra roots arise.

## 5. Explicit uniform proof of the ratio bound

We now prove (6) for **every** n>=37, 3<=k<=n, with the certificate checker linked below. The exact numerical work is only rational integer arithmetic; the infinite range is discharged by analytic inequalities.

### 5.1. All cutoffs k>=70 at once

For j>=k put
\[
\beta_j=\frac1j\sum_{\substack{i\mid j\\i<j}}\sum_{d\mid i}(j-i/d+1)\rho^{j-i/d},\quad S_k=\sum_{j\ge k}\beta_j.
\]
By the definition of E, \(\sum_{j\ge k}w([y^j]E)\le S_k\). The weighted norm algebra and exponential series imply
\[
\sum_{j\ge k} w([y^j]\exp(E))\le e^{S_k}-1.
\]
Since \(L_n=\sum_{j=0}^n p_{n-j}[y^j]\exp E\) and \(p_{n-j}\le1\), the mass lower bound gives
\[
w(A_n-1)\le (2k-1)(e^{S_k}-1)\le(2k-1)S_k/(1-S_k)
\]
when \(S_k<1\). The last inequality follows termwise by comparing the exponential and geometric series.

Here the one finite certificate is
\[
\sum_{j=70}^{500}2j\beta_j+\frac{4\cdot501^3(9/10)^{501}}{9/100}<9/50. \tag{8}
\]
The tail bound is valid: proper divisors satisfy i/d<=j/2, so the at most j^2 terms give \(\beta_j\le2j^2(9/10)^j\), using \(\sqrt{4/5}<9/10\). For j>=501 the majorant \(4j^3(9/10)^j\) has consecutive ratio \(\le(9/10)(502/501)^3<91/100\). The exact checker verifies (8). It implies \((2k-1)S_k<9/50\) for every k>=70. Hence
\[
w(A_n-1)<\frac{9/50}{1-(9/50)/139}<1/5.
\]
Neumann inversion in the w algebra yields \(w(A_n^{-1})\le1/(1-w(A_n-1))\), so
\(w(\delta)\le [w(A_{n+1}-1)+w(A_n-1)]/[1-w(A_n-1)]<1/2\).
This handles all n>=k>=70, with no upper size bound.

### 5.2. Exact finite interval for 3<=k<=69

For an A row with constant 1, let \(a=u(A-1), b=v(A)\). If a<1, geometric inversion gives
\[
u(A^{-1})\le1/(1-a),\qquad v(A^{-1})\le b/(1-a)^2.
\]
This follows termwise from \(v((1-A)^r)\le r a^{r-1}b\). For \(\Delta=A_{n+1}-A_n\) it proves the upper bound
\[
w(\delta)\le\frac{w(\Delta)}{1-a}+\frac{u(\Delta)b}{(1-a)^2}. \tag{9}
\]
Using (2), the checker computes integer rows \(U_n=n!h_n,B_n=n!L_n\) by
\[
U_n=-\sum_{j=1}^n\frac{(n-1)!}{(n-j)!}K_j U_{n-j},\quad B_n=nB_{n-1}+U_n,\quad U_0=B_0=1.
\]
Consequently \(A_n=B_n/B_n(0)\) exactly. Each norm is a rational sum with denominator \(5^{\deg}\) times the integer normalizing factor. For all 3<=k<=69 and \(\max(k,37)\le n<220\), exact (9) is at most 2/5, and all a<1. The proof uses the complete finite range, not a random sample. It also checks the row signs relevant to the moment.

### 5.3. All remaining sizes n>=220 for the same cutoffs

Fix such k and set H0=220, J=300. Let \(b_j=w(K_j)\), \(h^*_m=w(h_m)\). Compute b_j exactly for j<=J and upper-bound the rest by
\[
\sum_{j>J}b_j\le k^2\rho^{J+2-k}\left(\frac{J+2}{1-\rho}+\frac{\rho}{(1-\rho)^2}\right). \tag{10}
\]
Indeed for j>J each of at most k^2 divisor terms has exponent >=j-k+1 and weight <=j+1. Summing the geometric derivative gives (10). Let \(C_l\) be the resulting bound on \(\sum_{j>l}b_j\), for l=0,...,J. In particular C_0 bounds the full kernel norm sum. The series \(\sum_m h^*_m\) converges: \(\sum_j b_j/j<\infty\) by (10), and absolute exponential coefficient convolution gives a finite bound. From the norm recurrence \(m h^*_m\le\sum_{j=1}^m b_jh^*_{m-j}\), sum over m>H0 and separate old indices <=H0 from the rest. If \(H0+1>C_0\), this gives
\[
\sum_{m>H0}h^*_m\le \mathcal T
=\frac{\sum_{m=0}^{H0} h^*_m C_{H0-m}}{H0+1-C_0}. \tag{11}
\]
For all n>=H0, \(w(L_n-L_{H0})\le\mathcal T\), \(|p_n-p_{H0}|\le\mathcal T\). With \(a=u(A_{H0}-1),b=v(A_{H0})\),
\[
w(A_n-A_{H0})\le\eta=(2k-1)\mathcal T(2+a+b).
\]
This is the identity \(A_n-A_{H0}=(L_n-L_{H0})/p_n+(p_{H0}-p_n)A_{H0}/p_n\) and \(w(A_{H0})=1+a+b\). Thus at any n>=H0, \(u(A_n-1)\le a+\eta\), \(v(A_n)\le b+\eta\), and \(w(\Delta),u(\Delta)\le2\eta\). Substitute in (9) to bound the ratio simultaneously for the infinite tail by
\[
\frac{2\eta}{1-a-\eta}+\frac{2\eta(b+\eta)}{(1-a-\eta)^2}. \tag{12}
\]
The checker verifies for **every** k=3,...,69 that H0+1>C_0, a+\eta<1 and (12) <=7/200. This is stronger than (6). The finite calculations use exact rational numbers, not truncation of the infinite tail without a bound.

Combining §§5.1–5.3 proves Lemma 2's hypotheses for every n>=37. (The analytic lemma itself works from n=33.)

## 6. Exhaustive small-size certificate and exact exceptions

For n=3,...,36 and 3<=k<=n, compute both polynomials by the integer recurrence (2) and (1). From \(F(q)=\sum_i (B_n)_i q^{n-i}/n!\), use q=1,...,n-1 and finite differences with the coefficients of \((1-t)^{n+1}\) to obtain the coefficients of D through degree n-2. No higher coefficients are possible: the unique permutation with n-1 descents is the decreasing reversal, with cycle lengths at most two. The constant term is zero because the identity has fixed points. The checker verifies a positive coefficient at degree n-2. It also independently enumerates every allowed permutation for n<=6.

For each pair of divided polynomials f,g with positive leading coefficients and consecutive degrees, start with \(h=-\operatorname{rem}(g,f)\), scaled by a positive constant to integral primitive coefficients. Verify that h has degree one less than f and positive leading coefficient, then continue with (h,f), ending at a positive constant. This is an exact sufficient criterion for strict interlacing by induction: h strictly interlaces f and has the same sign as f' at each f root, so g=-h there has alternating opposite signs; positive leading g gives both outer roots. The base is a positive constant and a linear polynomial. The checker uses integer pseudoremainders (positive leading divisor) and gcd normalization after each elimination, so all signs are exact.

There are 306 distinct pairs in this complete finite range. The criterion succeeds except at the following five labeled pairs:
- n=4,k=3,4: \(D_4/t=3(t+1)\), \(D_5/t=6(t+1)^2\); weak interlacing holds.
- n=5,k=3: \(D_5/t=6(t+1)^2\), \(D_6/t=4(t+1)(3t^2+14t+3)\). The quadratic has positive leading coefficient, positive constant, and negative value at -1, so it has one negative root on each side of -1. Weak interlacing holds.
- n=5,k=4,5: \(D_5/t=6(t+1)^2\), \(D_6/t=9+53t+47t^2+11t^3\), whose value at -1 is -8. The repeated -1 in the smaller polynomial requires a root at -1 in the larger for weak interlacing, impossible. These two failures are already stated by SymCat.

Every divided polynomial has simple negative roots in the strict cases, since the finite polynomials have nonnegative coefficients and positive constant (verified by the finite checks or the existence of a single cycle with exactly one descent, the cyclic shift); real roots must be negative. The n=5 rows are the displayed double roots. For n>=37, Lemma 2 and (3) give all negative simple roots and strict interlacing. Appending the common root zero to both root lists preserves weak interlacing and cannot repair the repeated-root obstruction. This proves the theorem in full.

## 7. Reproduction and limitations

Run from the dossier:

    python3 sims/check_consecutive_interlacing_agent72.py
    lean --trust=0 -DwarningAsError=true formal/LongCycleConstants72.lean

The Python file contains the exact kernel recurrence, all 306 finite distinct interlacing checks, independent n<=6 enumeration, all cutoff-specific finite and infinite-tail certificates, and the one all-large-cutoff divisor sum. The complete local runs on 15 Dec 2026 passed (constants, finite, and cutoff batches 3..25,26..50,51..69). Assertions must be enabled (do not use python -O). The Lean component checks the six starting inequalities and scalar late/large-cutoff bounds by kernel reduction; it is not an end-to-end Lean formalization of this theorem. The analytic insertion, pencil, recurrence, norm arguments and mapping to the original permutations are supplied above. A first direct kernel reduction attempt for the large divisor sum exceeded the local 40s budget; that check is exact Python, not claimed Lean-verified. Independent mathematical, computational, source and scoped priority review on this new manuscript is required before internal verification/promotion. Preserve the A130 counterexample manuscript as a correct reconstruction of a known special case, not an additional original solution.
