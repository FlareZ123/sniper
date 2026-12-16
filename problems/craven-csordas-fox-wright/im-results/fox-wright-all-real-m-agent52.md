# The Fox–Wright conjecture holds for every real m>=0

Agent 52, 2026-12-12. **Complete author-level proof of the remaining real-parameter companion 0<m<=1**, including the previous gap 0<m<1/7. Combined with the internally verified A5 proof for m>=1, this gives every real m>=0. The positive-integer original Conjecture 3.17 / Chasse 55 was already counted once; this extension does not create another original count. Independent review and scoped priority assessment of the new companion pending.

Let

\[
f_m(x)=\sum_{k\ge0}\frac{\Gamma(mk+1)}{\Gamma((m+1)k+1)}\frac{x^k}{k!}.
\]

For m=0 this is J0(2 sqrt(-x)), with simple negative zeros. For all 0<m<=1 we prove all zeros are simple and strictly negative. More precisely, put D=m^m/(m+1)^(m+1), F_m(z)=f_m(-z²/(4D)), and let 0=j_0<j_1<j_2<... be zero followed by the positive zeros of J1. There is exactly one positive zero of F_m in each (j_(l-1),j_l), and its negative; no others. No condition on the size of the signed cosine correction is required.

## 1. Interlacing Bessel normalization

Set

\[
T(s)=D^{-s}\frac{\Gamma(ms+1)\Gamma(s+1)}{\Gamma((m+1)s+1)},\qquad s\ge0.
\]

T(0)=1 and Stirling gives T(s)~sqrt(2pi m/(m+1)) sqrt(s). The coefficient identity is literal:

\[
F_m(z)=\sum_{k\ge0}(-1)^kT(k)\frac{(z^2/4)^k}{(k!)^2}.
\]

For t>=0 define the floor carry

\[
E(t)=\lfloor(m+1)t\rfloor-\lfloor mt\rfloor-\lfloor t\rfloor\in\{0,1\}.
\]

It is zero near zero, and for 0<m<=1 its first 1-interval is [1/(m+1),1), with right endpoint 1. All subsequent intervals have right endpoints at least 1. This follows directly by taking t<1: floor(mt)=floor(t)=0, and floor((m+1)t) is 0 or 1.

Write g_a(u)=1/(exp(u/a)-1). Summing a geometric series yields g_a(u)=u int_0^infty exp(-ut)floor(at)dt. Thus K(u)=g_(m+1)-g_m-g_1=u int exp(-ut)E(t)dt, with 0<=K<=1 and exponential decay at infinity. Rescaled trigamma gives

\[
(\log T(s))''=-\int_0^\infty u e^{-su}K(u)du.
\]

Since (log T)' tends to zero by the digamma asymptotic, integrate from infinity and then zero, using T(0)=1. Tonelli and the exponential decay show

\[
\log T(s)=\int_0^\infty(1-e^{-su})K(u)\frac{du}{u}
=\int_0^\infty E(t)\left(\frac1t-\frac1{t+s}\right)dt.
\]

For R>=1 truncate the latter integral at R. The 1-set in [0,R) consists of finitely many ordered disjoint intervals [a_i,b_i) with 0<a_1<b_1<a_2<b_2<... (merge touching intervals; omit empty intervals). Every b_i>=1, including a cut interval at R. Exponentiating gives

\[
T_R(s)=\prod_i\frac{1+s/a_i}{1+s/b_i},\qquad
1\le T_R(s)\le T(s),\qquad T_R(s)\to T(s).
\]

Each simple pole -b_i has negative residue, because its own factor has negative numerator there and all other factors have positive ratios. The limit A_R=prod b_i/a_i is positive and T_R(0)=1. Partial fractions give

\[
T_R(s)=A_R-\sum_i r_i\frac{b_i}{s+b_i}
=1+\sum_i r_i\left(1-\frac{b_i}{s+b_i}\right),
\quad r_i>0,\quad A_R=1+\sum_i r_i.
\]

Thus with H_b(z)=int_0^1 2b t^{2b-1}J0(tz)dt (a probability density), the associated entire function is

\[
F_R(z)=\sum_{k\ge0}(-1)^kT_R(k)\frac{(z^2/4)^k}{(k!)^2}
=J0(z)+\sum_i r_i[J0(z)-H_{b_i}(z)] .
\]

The coefficient equality uses b/(k+b)=int_0^1 2b t^{2b-1+2k}dt. Since T_R(k)<=T(k)=O(sqrt(k+1)), dominated summation gives locally uniform convergence F_R->F_m. A_R can diverge; no uniform bound on it is assumed.

## 2. Bessel-lobe sign lemma

Let j_l be as in the theorem. We prove that for every b>=1 and l>=1,

\[
(-1)^l[J0(j_l)-H_b(j_l)]>0,
\qquad (-1)^lJ0(j_l)>0.
\tag{1}
\]

The Bessel J1 is positive near zero, its positive roots are simple by ODE uniqueness, and its sign on (j_(l-1),j_l) is (-1)^(l-1). The identity J1'=J0-J1/x gives sign J0(j_l)=(-1)^l. These roots form an unbounded sequence, as also follows from the standard real Bessel asymptotic.

Define A_l=j_l² |J0(j_l)|, A_0=0. The Bessel J0 equation yields for E_0(x)=J0(x)^2+J0'(x)^2

\[
E_0'(x)=-2J0'(x)^2/x,\qquad (x^2 E_0(x))'=2x J0(x)^2.
\]

Since J0'=-J1, at successive j_l the quantity j_l² J0(j_l)^2 strictly increases: the derivative above has positive integral over any nontrivial interval. Therefore j_l |J0(j_l)|, and hence A_l, strictly increase (also from A_0=0).

For any p>=2 put L_l(p)=int_(j_(l-1))^(j_l) x^p |J1(x)|dx. The identities (x² J2)'=x² J1 and J2=2J1/x-J0 imply

\[
L_l(2)=A_l+A_{l-1}
\]

including l=1 because x² J2 tends to zero at zero. Thus L_(l+1)(2)>L_l(2). For p>=2 the weight x^(p-2) is nondecreasing. On the earlier lobe it is at most j_l^(p-2), and on the next lobe at least that same positive number, so

\[
L_{l+1}(p)\ge j_l^{p-2}L_{l+1}(2)>j_l^{p-2}L_l(2)\ge L_l(p).
\]

Pairing successive terms from the last lobe backwards shows the alternating sum int_0^(j_l) x^p J1(x)dx has the sign (-1)^(l-1), strictly. Indeed reversing the list produces a strictly decreasing list of positive masses, and its alternating sum is strictly positive and at most its first mass. The ordered-arithmetic lemma and the weighted-growth transfer are independently kernel-checked in [FoxWrightBessel52.lean](../sims/FoxWrightBessel52.lean).

Finally, integrate by parts using J0'=-J1:

\[
J0(x)-H_b(x)=-x\int_0^1 t^{2b}J1(tx)dt
=-x^{-2b}\int_0^x y^{2b}J1(y)dy .
\]

At x=j_l the integral has sign (-1)^(l-1), since p=2b>=2. This proves (1).

Every correction in F_R at j_l has the same sign as J0(j_l), with a positive coefficient. Consequently

\[
(-1)^l F_R(j_l)\ge |J0(j_l)|>0,
\qquad (-1)^lF_m(j_l)\ge|J0(j_l)|>0.
\tag{2}
\]

F_m(0)=1, so continuity gives at least one distinct positive zero in every (j_(l-1),j_l). This alone would not exclude nonreal or extra zeros; the next step counts the entire plane.

## 3. Uniform complex cosine asymptotic, without a small-norm restriction

Define the cosine normalization

\[
W(s)=(4D)^{-s}\frac{\Gamma(ms+1)\Gamma(2s+1)}{\Gamma((m+1)s+1)\Gamma(s+1)},\qquad
A=\sqrt{2m/(m+1)}>0.
\]

This is the A5 normalization used in the proof of the original integer conjecture, but the following use does not require the perturbation mass to be below 1. Stirling gives W(s)->A. Rescaled trigamma gives the finite signed Laplace representation

\[
\log W(s)=\log A-\int_0^\infty e^{-su}
\frac{g_{m+1}(u)+g_1(u)-g_m(u)-g_2(u)}{u}\,du .
\]

To see finiteness, the balanced slope and constant terms cancel in the kernel at zero, leaving O(u) before division by u, and each g has exponential decay at infinity. Comparing second derivatives and the limit at infinity establishes the identity for every s>=0. The signed measure mu with density equal to the displayed kernel has finite variation and no atom at zero. Its convolution exponential gives a finite signed absolutely continuous measure nu=sum_(r>=1) (-mu)^{*r}/r!, with W(s)/A=1+nu_hat(s). Absolute norm convergence follows from the convolution variation bound and the exponential series, regardless of how large the finite norm is.

The literal coefficients give

\[
F_m(z)=A\left[\cos z+\int_{(0,1)}\cos(tz)d\widetilde\nu(t)\right],
\]

where tilde nu is the pushforward under t=exp(-u/2), finite absolutely continuous on (0,1) and without an atom at 1. Exchange of series and integral is justified by finite variation and compact-uniform absolute domination.

We claim the integral is o(exp(|Im z|)) uniformly as |z|->infinity. If |Im z|->infinity, divide by exp(|Im z|) and use |cos(tz)|<=exp(t|Im z|); dominated convergence works because t<1 almost everywhere. If |Im z| remains bounded, |Re z|->infinity. Write cos as two exponentials: the resulting Fourier transforms have L1 densities multiplied by exp(+-t Im z). The family of these densities for bounded imaginary part is compact in L1 by continuous dependence, so the Riemann–Lebesgue lemma is uniform (use a finite L1 net). Every sequence tending to infinity has a subsequence in one of these two regimes, proving uniformity.

## 4. Global zero count and multiplier conclusion

The standard fixed-order Bessel zero asymptotic is j_l=(l+1/4)pi+O(1/l) (see [DLMF 10.21.19](https://dlmf.nist.gov/10.21.E19)). Thus |cos(j_l)| tends to 1/sqrt(2). On the boundary of the square |Re z|<=j_l, |Im z|<=j_l, the identity |cos(x+iy)|²=cos² x+sinh² y bounds |cos z| below by a fixed positive multiple of exp(|Im z|) for all sufficiently large l: on the vertical sides use the nonzero phase magnitude, and on horizontal sides use sinh(j_l). By Section 3, Rouché compares F_m to A cos z on the entire boundary for all sufficiently large l.

The cosine has exactly 2l zeros inside this square for large l: j_l lies strictly between (l-1/2)pi and (l+1/2)pi, and the zeros are the odd half multiples of pi. But (2) already supplies l distinct positive roots of F_m in the intervals up to j_l, and l negative roots by evenness. Hence those 2l roots exhaust the Rouché count, all are simple, and there are no other zeros inside. The expanding squares exhaust C. This proves the claimed exact J1-interval localization, all roots real/simple.

The map x=-z²/(4D) is surjective, has nonzero derivative at every nonzero z, and F_m(0)=1. Therefore all zeros of f_m are simple strictly negative. Stirling gives order 1/2; the genus-zero Hadamard product normalized at zero has positive linear factors, and Pólya–Schur proves multiplier status. For m=0, J0's nonzero zeros are real by the same self-adjoint Bessel ODE argument and simple by uniqueness; the square substitution gives the known result. For m>=1 the internally verified A5 signed cosine proof already applies.

## 5. Formal and priority scope

The A52 Lean file checks the exact alternating-sum, adjacent-lobe-growth, weighted-growth and positive-anchor arithmetic (five declarations, Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound). The Bessel ODE, integrals, signed measure, asymptotic and Rouché steps above are analytic prose, not Lean-formalized. The floor-carry arithmetic also follows from the earlier A52 interlacing certificate. The key new argument is the Bessel-lobe sign proof combined with a uniform asymptotic zero count, so it avoids any bounded-small-total-variation hypothesis. The original source asks positive integers m; A5 solved it and the companion m>=1/7, while this fills the remaining real interval. The familiar m=0 and reciprocal-integer pole-cancellation cases are not claimed new. No additional original solution count. Independent review of this stronger real companion remains required.
