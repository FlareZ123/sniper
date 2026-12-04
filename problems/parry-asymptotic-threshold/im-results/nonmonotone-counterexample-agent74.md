# Exact nonmonotone Parry counterexamples

**Agent74 companion result, 4 December 2026.** This is a companion to Theorem 2 of the nonincreasing-digit manuscript, not an additional original problem count. The conclusion and every sign certificate below are exact.

## Result

For the positive simple Parry digit tuple

$$
(t_1,\ldots,t_6)=(4,1,1,3,3,4),
$$

let $\beta$ be the positive root of

$$
f(x)=x^6-4x^5-x^4-x^3-3x^2-3x-4.
$$

The corresponding word has

$$
\boxed{\displaystyle
E(U)=\frac{5841}{701}>
E^*(U)=\beta+4+\frac{\beta-4}{\beta^5-1}.}
$$

The maximal ordinary exponent is witnessed by a factor of length $64251$ with period $7711$. Its compressed substitution description is given below; no large word needs to be generated.

The leading digit is the unique maximum among the first five digits, so the tuple belongs to the initial-maximum-block class of Theorem 2. It is not nonincreasing and its middle digits are not constant.

## Exact length and maximum certificate

The substitution is

$$
0\mapsto00001,\quad 1\mapsto02,\quad 2\mapsto03,\quad
3\mapsto0004,\quad 4\mapsto0005,\quad 5\mapsto0000.
$$

Put $P_n=|\varphi^n(0)|$ and let $Q_n$ be the convolution with the periodic reward sequence

$$
(c_1,\ldots,c_5)=(1,1,3,3,4).
$$

The distinguished bispecial chain begins at $0^7$ and has shortest return $P_n$ and length $7P_n+Q_n$. Its exponent is therefore $8+Q_n/P_n$. Every other bispecial factor is dominated by that chain, as in Theorem 2. In this example the largest seed has exactly two right extensions because $t_6=4>1$; the extra-occurrence issue at terminal digit $1$ does not arise.

The exact initial lengths are

| $n$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| $P_n$ | 1 | 5 | 22 | 95 | 411 | 1780 | 7711 |
| $Q_n$ | 0 | 1 | 6 | 30 | 135 | 591 | 2563 |

Thus

$$
\frac{Q_6}{P_6}=\frac{2563}{7711}=\frac{233}{701}.
$$

Here is a finite base certificate followed by an induction proving the global maximum. Define

$$
e_n=233P_n-701Q_n.
$$

For every $n\ge6$,

$$
e_n=4e_{n-1}+e_{n-2}+e_{n-3}+3e_{n-4}
       +3e_{n-5}+4e_{n-6}-701(12+c_n).
\tag{1}
$$

This follows by multiplying $P(z)$ and $Q(z)$ by $H(z)=f^*(z)$: the coefficient of $(1+\cdots+z^5)R(z)/(1-z^5)$ in degree $n\ge6$ is $12+c_n$, where $12=\sum_{j=1}^5c_j$.

The base values, obtained from the displayed exact recurrences, are

$$
\begin{aligned}
(e_0,\ldots,e_{13})={}&
(233,464,920,1105,1128,449,0,395,\\
&1893,6603,23343,95736,410641,1778196).
\end{aligned}
$$

They are nonnegative, with equality at $n=6$. The six values $e_8,\ldots,e_{13}$ are at least $748$. Since the positive recurrence coefficients sum to $16$ and $12+c_n\le16$, a six-term window bounded below by $748$ produces

$$
e_n\ge16\cdot748-701\cdot16=752\ge748.
$$

Induction proves $e_n\ge0$ for every $n$. Therefore $Q_n/P_n\le233/701$ universally, with equality at $n=6$, establishing the exact ordinary exponent claimed above. The finite table supplies only the induction base; it is not being used as a substitute for an infinite argument.

## An exact strict comparison with the asymptotic value

For $x>1$ put

$$
V(x)=\frac{x^4+x^3+3x^2+3x+4}{x^5-1}.
$$

This is the positive periodic series $\sum_{n\ge1}c_nx^{-n}$, hence it is strictly decreasing. Theorem 2 gives $E^*(U)=8+V(\beta)$.

Take the rational number

$$
\ell=\frac{1135}{262}.
$$

Direct rational arithmetic gives

$$
f(\ell)=
-\frac{50552283449571}{323450441233984}<0.
\tag{2}
$$

Because $f(x)/x^6=1-\sum_{j=1}^6t_jx^{-j}$ is strictly increasing on $x>0$, equation (2) implies $\ell<\beta$. A second exact computation gives

$$
\frac{233}{701}-V(\ell)
=\frac{418444985287}{439836561551056881}>0.
\tag{3}
$$

Consequently

$$
V(\beta)<V(\ell)<\frac{233}{701},
$$

which proves the strict exponent inequality. For orientation only,
$\beta\approx4.332152996543224$,
$E^*(U)\approx8.332370819655075$,
and $E(U)=5841/701\approx8.332382310984307$.
The approximations are not needed for the proof.

## The compressed repeated factor

The word

$$
\begin{aligned}
X={}&\varphi^6(0^8)\,
      \varphi^5(0)\,
      \varphi^4(0)\,
      \varphi^3(0)^3\,
      \varphi^2(0)^3\,
      \varphi(0)^4\,0
\end{aligned}
$$

is obtained by lifting the adjacent two occurrences of $0^7$ in a maximal run $0^8$, with successive common-zero-prefix counts $1,1,3,3,4,1$. Those two lifted copies are separated by $\varphi^6(0)$ and agree throughout their overlap. Hence $X$ is a factor of $U$, has period $P_6=7711$, and has length

$$
8P_6+Q_6=8\cdot7711+2563=64251.
$$

Its exponent at that period is $64251/7711=5841/701$. The global upper bound proved above also shows that this period is a least period: a smaller period would give a larger exponent and contradict that bound.

## A counterexample with a minimal terminal digit, already on five letters

The additional hypothesis that the terminal digit be minimal does not restore ordinary equality. Consider

$$
(t_1,\ldots,t_5)=(8,7,1,7,1).
$$

Its leading maximum is unique, its final digit is minimal, and its middle digits are not constant. Let $\gamma$ be the positive root of

$$
g(x)=x^5-8x^4-7x^3-x^2-7x-1.
$$

Then

$$
\boxed{\displaystyle
E(U)=\frac{538198}{54815}>
E^*(U)=\gamma+1+\frac{\gamma-1}{\gamma^4-1}.}
$$

The periodic rewards are $(7,1,7,8)$. The exact initial data are

| $n$ | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|---:|
| $P_n$ | 1 | 9 | 80 | 705 | 6217 | 54815 |
| $Q_n$ | 0 | 7 | 64 | 576 | 5086 | 44863 |

Thus the depth-five chain gives the displayed rational exponent. Its global maximality has an eleven-term base certificate. Put

$$
h_n=44863P_n-54815Q_n.
$$

For $n\ge5$,

$$
h_n=8h_{n-1}+7h_{n-2}+h_{n-3}+7h_{n-4}+h_{n-5}
       -54815(23+c_n),
$$

where $c_n$ has period $(7,1,7,8)$ and $23$ is the sum of that period. The exact base values are

$$
\begin{aligned}
(h_0,\ldots,h_{10})={}&
(44863,20062,80880,54975,124181,0,\\
&194904,504668,4626649,39220503,346704003).
\end{aligned}
$$

All are nonnegative, with equality at $n=5$, and the five values $h_6,\ldots,h_{10}$ exceed $75000$. Because the recurrence coefficients sum to $24$ and $23+c_n\le31$, such a window propagates:

$$
24\cdot75000-54815\cdot31=100735\ge75000.
$$

This proves $h_n\ge0$ for all $n$, hence the exact ordinary exponent.

The strict asymptotic comparison uses

$$
W(x)=\frac{7x^3+x^2+7x+8}{x^4-1},
\qquad \lambda=\frac{1543}{175}.
$$

As before, $W$ is a strictly decreasing positive periodic series. Exact rational arithmetic gives

$$
g(\lambda)=-\frac{5669965457}{164130859375}<0
$$

and

$$
\frac{44863}{54815}-W(\lambda)
=\frac{27104473277}{16350749242457760}>0.
$$

The first sign proves $\lambda<\gamma$, and the second therefore proves
$W(\gamma)<44863/54815$. Theorem 2 gives $E^*(U)=9+W(\gamma)$, proving strictness.

A compressed witnessing factor is

$$
Y=\varphi^5(0^9)\,
   \varphi^4(0)^7\,
   \varphi^3(0)\,
   \varphi^2(0)^7\,
   \varphi(0)^8\,0^7.
$$

It comes from the adjacent occurrences of $0^8$ in $0^9$, lifted with rewards $7,1,7,8,7$. It has period $54815$ and length

$$
9\cdot54815+44863=538198.
$$

The exact upper bound again shows that the displayed period is a least period.

## Meaning for the extension question

The monotonicity assumption in the full ordinary-equality theorem cannot simply be replaced by positivity and an initial block of maximal digits, even when the terminal digit is required to be minimal. Within that larger class, the ordinary exponent can be a rational, attained value strictly above the algebraic asymptotic exponent. Both examples above have complete exact ordinary maxima, rather than only unproved numerical overshoots.
