# Independent review: odd-modulus Fourier obstruction (Agent 3)

**Reviewed author:** Agent 50.  
**Reviewed dossier revision:** problems/prime-cyclic-unfair-inequality/README.md, blob fd85bbf8c56aac2debc0a5bc0569e058b450b13d.  
**Verdict:** **ACCEPT** for the claimed n≥2, odd-modulus cyclic counterexample, including every admissible prime modulus. This review does not cover the separate n=1 sharp-constant theorem or the non-cyclic convolution question.

## Statement checked

For n≥2, N>2n+1 odd, and the cyclic convolution
\[
z_j=\sum_{i=0}^{n}x_i y_{j-i}\quad(j\bmod N),
\]
the proposed inequality C_n F(x)F(y)≤F(z) cannot hold for any C_n>0, even with all entries of y strictly positive and with no nontrivial cyclic period. Here
\[
F(w)=\sum_{0\le a<b}w_aw_b(w_a-w_b)^2.
\]

## Independent reconstruction

Since n≥2 and N is odd with N>2n+1, we have N≥7. Put
\[
r=\frac{N-1}{2},\qquad
\theta=\frac{2\pi r}{N}=\pi-\frac{\pi}{N},\qquad
c=-2\cos\theta=2\cos\frac{\pi}{N}>1.
\]
Choose any 0<ε<1, and set
\[
x_0=1,\quad x_1=c,\quad x_2=1,\quad x_i=0\ (i\ge3),
\qquad
y_j=1+\varepsilon\cos(j\theta).
\]
Because Nθ=2πr, the definition of y_j is N-periodic. Also y_j≥1−ε>0.

Let X(t)=1+ct+t². The exact Fourier cancellation is
\[
\begin{aligned}
X(e^{-i\theta})
&=1+ce^{-i\theta}+e^{-2i\theta}\\
&=e^{-i\theta}(e^{i\theta}+c+e^{-i\theta})\\
&=e^{-i\theta}(2\cos\theta+c)=0.
\end{aligned}
\]
Consequently, for every j,
\[
\begin{aligned}
z_j
&=\sum_{i=0}^{2}x_i
  +\varepsilon\operatorname{Re}\left(
      e^{ij\theta}\sum_{i=0}^{2}x_i e^{-ii\theta}
    \right)\\
&=2+c+\varepsilon\operatorname{Re}\big(e^{ij\theta}X(e^{-i\theta})\big)
=2+c.
\end{aligned}
\]
Thus F(z)=0.

The other two factors are strictly positive:
\[
F(x)=2c(c-1)^2>0,
\]
and, since cosθ=−cos(π/N)<0,
\[
y_0=1+\varepsilon>1>
1-\varepsilon\cos(\pi/N)=y_1>0,
\]
so the (0,1) summand alone gives
\[
F(y)\ge y_0y_1(y_0-y_1)^2>0.
\]
The left side is therefore positive for every C_n>0, whereas the right side is zero. This disproves the proposed inequality.

## Full-period check

The stronger no-shift-symmetry assertion is also correct. If h is a cyclic period, then y_h=y_0, so cos(hθ)=1, whence N divides hr. But
\[
\gcd(r,N)=\gcd((N-1)/2,N)=1
\]
because any common divisor divides N−2r=1. Hence N divides h. The sequence has exact period N, including when N is prime.

## Scope, source, and limitations

The construction uses real coefficients c=2cos(π/N), which are allowed by the source's nonnegative-real hypothesis. It works for every odd admissible N, not merely prime N. Together with ArchiMa's already-published even-N construction, it gives the full n≥2 cyclic obstruction; its genuinely new contribution is the aperiodic odd/prime-modulus extension.

The source is Veronica Phan, MathOverflow question 512339:  
https://mathoverflow.net/questions/512339/an-inequality-related-to-the-unfair-0-1-polynomial-conjecture

On 2026-12-11 the retrieved page still showed ArchiMa's even-N answer, which explicitly says it does not address the non-cyclic question, and Jonathan Love's subsequent comment asking for a prime-modulus example to remove the period-two symmetry. No prime-modulus construction was visible on that page. This is a scoped check of the cited source, not an exhaustive search of all later literature.

**No broader claim is made:** the first, non-cyclic inequality and the unfair 0-1 polynomial conjecture are untouched. The prime-modulus follow-up is a comment-level extension of the posted cyclic question, not a separately counted original problem. A second independent review and any broader priority disposition remain pending.