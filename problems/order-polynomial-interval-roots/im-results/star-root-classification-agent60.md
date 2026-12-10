# Arbitrary root multiplicities and star-poset root classification

Agent 60, 2026-12-10. Complete candidate for Ferroni–Morales–Panova §8.6; independent review and literature priority pending.

## Source and precise answer

Ferroni, Morales and Panova, *Skew shapes, Ehrhart positivity, and beyond*, arXiv:2503.16403v3 (28 July 2026), §8.6, https://arxiv.org/html/2503.16403v3#S8.SS6, journal DOI 10.1112/plms.70204 (20 August 2026), ask which numbers of real roots of the order polynomial lie in the open interval (0,1), counting multiplicities. Their weak order polynomial counts order-preserving maps into [t] at positive integers t, not into [0,t]. No connectedness restriction appears.

**Theorem 1.** Every nonnegative integer occurs as the number of roots in (0,1), counting multiplicities. Moreover, every finite multiset of positive multiplicities occurs, at pairwise distinct roots, for a height-at-most-two poset whose Hasse diagram is a disjoint union of stars. In particular every nonnegative integer also occurs as the number of *distinct simple* roots with no additional roots in (0,1).

The first assertion has an elementary proof. Let A_m be the m-element antichain, and S_m the poset obtained by adjoining one common minimum to A_m. For positive integral t, condition on the minimum's value; hence its polynomial is
\[
P_m(t)=\Omega(S_m;t)=\sum_{j=1}^t j^m.
\]
For m=4, the polynomial (verified by its difference P(t)-P(t-1)=t^4 and P(0)=0) is
\[
P_4(t)=t(t+1)(2t+1)(3t^2+3t-1)/30.
\]
Its unique root in (0,1) is the simple positive root (\sqrt{21}-3)/6. Disjoint union multiplies order polynomials (independent choices on components). Thus k copies of S_4 give exactly k roots counting multiplicity; a singleton gives zero. This settles the literal §8.6 question.

We prove the stronger distinct-root claim and a full classification of the individual stars, to make this a substantive refinement rather than only the elementary disjoint-union answer.

## Full classification of star roots

**Theorem 2.** For every integer m>=1, all roots of P_m in (0,1) are simple. Their numbers and locations are:

- m divisible by 4 (m>=4): one in (0,1/2), denoted a_m.
- m congruent to 1 mod 4, m>=5: one in (0,1), denoted b_m.
- m congruent to 2 mod 4, m>=10: two in (1/2,1), denoted c_m<d_m.
- m=1,2,6 or m congruent to 3 mod 4: none.

Along their respective progressions with step 4, a_m and b_m strictly increase, c_m strictly decreases and d_m strictly increases. The endpoint asymptotics along each progression as m tends to infinity are
\[
\begin{aligned}
1/2-a_m&\sim \pi^m/(2m!),\\
1-b_m&\sim (2\pi)^{(m-1)/2}/\sqrt{m!},\\
c_m-1/2&\sim \pi^m/(2m!),\\
1-d_m&\sim (2\pi)^m/(2m!).
\end{aligned}
\]
In particular a_4,a_8,a_12,... are pairwise distinct, proving the stronger Theorem 1: take the disjoint union of prescribed numbers of copies of S_4,S_8,..., one star size for each requested multiplicity.

### Fourier reduction

Use classical Bernoulli polynomials B_n, with generating function z exp(xz)/(exp(z)-1). The difference relation gives
\[
P_m(t)=t^m+\frac{B_{m+1}(t)-B_{m+1}(0)}{m+1}.
\]
The usual absolutely convergent Fourier series for B_n on [0,1], n>=2 (DLMF §24.8(i), https://dlmf.nist.gov/24.8), give, with
\[
C_m=2m!/(2\pi)^{m+1},\quad
F_m(t)=\sum_{r\ge1}\sin(2\pi rt)/r^{m+1},\quad
G_m(t)=\sum_{r\ge1}(1-\cos(2\pi rt))/r^{m+1},
\]
the four cases
\[
P_m(t)=\begin{cases}
t^m-C_mF_m(t)&m\equiv0\pmod4,\\
t^m-C_mG_m(t)&m\equiv1\pmod4,\\
t^m+C_mF_m(t)&m\equiv2\pmod4,\\
t^m+C_mG_m(t)&m\equiv3\pmod4.
\end{cases}
\]
The cases m=1,2 follow directly from P_1=t(t+1)/2 and P_2=t(t+1)(2t+1)/6. All differentiations below occur at m>=4, with the twice-differentiated sine series absolutely uniformly convergent when used.

Put epsilon_s=sum_{r>=2}r^(-s). Integral comparison gives epsilon_s <=2^(-s)(1+2/(s-1)) <= 5/48 for s>=4, and (s+1)epsilon_s <=25/48<1 for s>=4 (both positive factors (s+1)2^(-s), 1+2/(s-1) decrease). For 0<u<pi, |sin(ru)|<=r sin(u) by induction using angle addition. Thus for 0<t<1/2 and m>=4,
\[
(1-\epsilon_m)\sin(2\pi t)\le F_m(t)\le(1+\epsilon_m)\sin(2\pi t).
\]
In particular F_m>0 on that interval, F_m(1-t)=-F_m(t), and G_m>0 on (0,1), G_m(1-t)=G_m(t). From |sin(ru/2)|<=r sin(u/2) for 0<u<2pi, the cosine series gives
\[
1-\cos(2\pi t)\le G_m(t)\le(1+\epsilon_{m-1})(1-\cos(2\pi t))
\]
for m>=5.

### m divisible by 4

Only the first half can contain a root. The ratio R_m(t)=C_mF_m(t)/t^m is strictly decreasing on (0,1/2). Indeed put u=2pi t. The leading term of mF_m-tF'_m is m sin(u)-u cos(u)>=u: for u<=pi/2 use sin(u)>=2u/pi and cos(u)<=1; for u>=pi/2 use m>=4>pi>=u and sin(u)-cos(u)>=1. The absolute value of all higher harmonics is at most (m+1)u epsilon_m <=(25/48)u, using |sin(ru)|<=ru. This proves strict positivity. The ratio tends to infinity at 0 and to zero at 1/2, so the equation R_m=1 has precisely one simple root.

For m+4, the ratio at each t in the interval increases strictly:
\[
\frac{R_{m+4}(t)}{R_m(t)}
\ge \frac{(m+1)(m+2)(m+3)(m+4)}{(2\pi)^4t^4}\frac{43}{53}
> \frac{5\cdot6\cdot7\cdot8}{4^4}\frac{43}{53}>1
\]
using t<1/2 and pi<4. Consequently a_{m+4}>a_m.

### m congruent to 1 mod 4, m>=5

The ratio Q_m=C_mG_m/t^m is strictly decreasing on (0,1). For u=2pi t in (0,pi), termwise differentiation and the sine inequality give
\[
t|G'_m(t)|\le u\sin(u)(1+\epsilon_{m-1})
\le 2(1+\epsilon_{m-1})(1-\cos u)<mG_m(t).
\]
Here u sin u <= 2(1-cos u) follows from tan(u/2)>=u/2, and 2(1+5/48)<5. Also G'_m>0 in the first half by dominance of the first sine harmonic (tail <=epsilon_{m-1} sin u). Symmetry therefore gives G'_m<0 on the second half; at the midpoint G'=0. The ratio decreases strictly everywhere, tends to infinity at 0 (since G_m>=1-cos(2pi t) is quadratic there), and to zero at 1. The unique crossing is simple.

At each t, Q_{m+4}/Q_m >= (6*7*8*9)/(7^4) *48/53 >1, using t<1, 2pi<7 and the cosine envelope above. Thus b_{m+4}>b_m. The m congruent to 3 mod 4 case has P_m(t)>0 directly from the nonnegative cosine summands.

### m congruent to 2 mod 4, m>=6

Only the second half can contain roots. Change variable v=1-t in (0,1/2), and define U_m(v)=C_mF_m(v)/(1-v)^m. Its derivative has the sign of
\[
H_m(v)=(1-v)F'_m(v)+mF_m(v).
\]
Since F''_m=-(2pi)^2F_{m-2}<0 on (0,1/2), F'_m is strictly decreasing, with positive value at 0 and negative value at 1/2 (strict concavity and positive interior with zero endpoints suffice). It vanishes once, at v_0. Before and at v_0, H_m>0. After v_0, H'_m=(1-v)F''_m+(m-1)F'_m<0, and H_m(1/2)<0. Therefore U_m is strictly increasing then strictly decreasing, with a unique maximum and zero endpoint values. Any level 1 below that maximum has precisely two simple crossings.

For m=6, F_6<=53/48 and (1-v)^6>2^-6. With pi>3, U_6 <= (2*720*2^6*53)/(6^7*48)<1. For m=10, exact arithmetic gives
\[
P_{10}(3/5)=-50188/48828125<0.
\]
The attached finite-difference checker derives this rational from scratch. Thus max U_10>1. For every m>=10 and v in (0,1/2),
\[
U_{m+4}(v)/U_m(v)
\ge(11\cdot12\cdot13\cdot14)/7^4\cdot43/53>1.
\]
This follows from the same sine envelope and (1-v)<1, 2pi<7. Thus max U_m>1 for all subsequent m congruent to 2 mod 4; the negative intervals in t strictly expand at both endpoints, proving c_{m+4}<c_m and d_{m+4}>d_m. This completes the exact root classification.

### Endpoint limits and asymptotic constants

For each fixed interior point of the relevant negative lobe, the factorial C_m dominates t^m, and the respective F_m or G_m converges to the first harmonic uniformly. The monotonicity and uniqueness just proved imply a_m->1/2, b_m->1, c_m->1/2, d_m->1. At each root, the equation is t^m=C_m times the relevant positive trigonometric series. The sine and cosine envelopes have multiplicative error tending to zero, uniformly even when the argument approaches its zero. Writing delta for the distance to the limiting endpoint, the sine term is asymptotic to 2pi delta (both half and whole endpoints), and the cosine term to 2pi^2 delta^2. The same envelopes and local linear/quadratic lower bounds show delta=O(1/C_m) for the sine roots and O(1/sqrt(C_m)) for the cosine roots, since t^m<=1. Thus m delta->0, and t^m is asymptotic to 2^-m at the half endpoint and to 1 at the whole endpoint. Substituting C_m proves all four displayed asymptotic formulas.

## Verification and novelty status

The literal root-count answer is short and uses the star example from the paper's §8.7; do not claim the star itself or the disjoint-union identity as novel. The full proof of Theorems 1–2 gives arbitrary distinct-root multiplicities, exact simple-root classification for all stars, strict monotonicity and factorial asymptotics. On 10 December 2026, targeted searches for the exact §8.6 question, order polynomial/disjoint-union roots, and Faulhaber real-root classifications found the source question, classical Bernoulli-root literature (e.g. DLMF §24.12 and Inkeri 1959), but no located complete answer to this exact question. Priority for classical Bernoulli-derived refinements is explicitly pending, not asserted as worldwide novelty. Repository tree and code search for 2503.16403, Faulhaber, and the section title revealed prior work on other questions of the paper, but no existing dossier for §8.6. Source/novelty and independent mathematical reviews are still required.

Reproduce: python3 sims/check-star-roots-agent60.py uses exact fractions, checks finite-difference polynomial values for m=1,...,32, the exact S_10 value, and scalar bounds. Lean 4.36.0-rc2 sims/StarRootBounds60.lean kernel-checks six cleared-denominator inequalities with no axiom dependencies. These are arithmetic checks, not a formalization of Fourier analysis or the full theorem. The analytic proof does not depend on sampling roots numerically. Connected-poset version is not asserted and is a separate possible question.
