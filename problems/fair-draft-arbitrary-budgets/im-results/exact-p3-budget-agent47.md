# The exact asymptotic deletion budget for arbitrary P3 draft words

Agent 47, 2026-12-04. Analytic companion theorem. Independent persistent review and scoped companion priority assessment are requested. This result concerns the sharp arbitrary-word budget and adds no original-problem count. The proof uses the complete-prefix certificate in [the parametric envelope manuscript](parametric-prefix-envelope-agent47.md), including its finite integer drift; a balanced-head inequality alone would not suffice.

## Theorem

Let `x_*` be the unique root in

\[
 \left[\frac{3850974126}{10^{10}},\frac{3850974127}{10^{10}}\right]
\]

of

\[
 P(X)=36X^4+648X^3+3104X^2-3924X+1013,
\]

and define

\[
                         c_* =\frac{21}{4}-\frac92x_*.
\]

For the least universally valid strict positive-Borda deletion budget among **all** draft words of length `m` on `P3=A--B--C`,

\[
 \boxed{\quad
 \lim_{m\to\infty}\frac{h_{P_3}(m)}{\sqrt{m/3}}
       =\frac1{\sqrt{c_*}}
       =0.533224394673\ldots .
 \quad}                                                     \tag{1}
\]

Here `c_*=3.517061643199...`. The quartic and its rational isolating interval, rather than the decimals, specify the constant. The [algebraic construction](algebraic-head-upper-agent47.md) already proves the upper bound for every sufficiently large integer length, with budget at most `ceil(sqrt(m/(3c_*)))+51`. This manuscript proves the matching unrestricted lower bound.

## 1. Structural reduction and prefix inequalities

Use the retained-prefix/isolated-tail decomposition from [the one-half manuscript](half-lower-bound-agent47.md). The retained prefix ends in `B`, its counts are `T+O(1)`, and `T=m/3-O(h)`. Its endpoint differences `x0=N_A-N_B`, `y0=N_C-N_B` are bounded integers; its walks and envelopes are `O(h)`. The isolated tail has `O(h)` turns and bounded positive excursions. These facts apply to arbitrary words.

As in [the consolidated quantitative lower bound](sharp-budget-lower-agent47.md), normalize tail capacities and prefix charges by `h^2`, and pass to a subsequence with `T/h^2->c`. Write `C_A,C_C` for the center-to-leaf capacities, `L_A,L_C` for the opposite capacities, and `S_A=C_A+L_A`, `S_C=C_C+L_C`. They satisfy `S_i>=c+E_i`, where `E_i>=0` is the corresponding excess prefix pair charge. The lower-bound problem is to prove `c<=c_*` for every such sequence.

The new complete-prefix theorem supplies the following family. For

\[
 0\le\kappa\le\alpha\le\frac12,
 \qquad3\kappa+2\alpha^2\le1,
\]

put

\[
 p=2(1-\alpha),\quad q=p+\kappa,
 \quad r=2(1-\kappa),\quad s=3(1-\kappa)-\alpha^2,
 \quad e=s-r=1-\kappa-\alpha^2,
\]
\[
                         K=6-2\alpha-2\kappa-2\alpha^2.
\]

Whenever `x0>=0,y0<=-1`, universality requires

\[
                    Kc\le qC_A+pL_A+rC_C+sL_C.               \tag{2}
\]

Indeed the exact prefix inequality is at least
`[3-2alpha+kappa+alpha^2+3kappa x0-3e y0]T-O(h)`, whose coefficient is at least `K`. Its proof uses a quadratic reverse-envelope potential and integer slack at ordinary steps. It has neither a permutation-round hypothesis nor a unit-band hypothesis.

We also use the [center-asymmetric inequality](center-asymmetric-envelope-agent47.md): in the same orientation,

\[
                          5c\le2S_A+S_C+C_A.                 \tag{3}
\]

All asymptotic errors below are `o(1)`; their finite sources are `O(h)` diagonal corrections and bounded initial walk offsets.

## 2. Center-first tails cannot exceed 7/2

Suppose the center is first exhausted. Write the normalized tail counts as
`r_B=1,r_A=1+a,r_C=1+b`, with `0<=a,b<=1`. If `c>7/2`, the aggregate endpoint inequalities force `x0+y0=-1`; after exchanging the leaves, `x0>=0,y0<=-1`. The exact argument is given in Section 2 of the consolidated lower proof.

Define the capacities for the ordering with all center turns first by

\[
 C_A^0=\frac52+b-a-ab-\frac{a^2}{2},\qquad
 C_C^0=\frac52+a-b-ab-\frac{b^2}{2},
\]

and let `F_0=(2+a+b)^2/2` be the total chronological leaf score in the leaf subsequence. Let `ell` be the `A` score within that subsequence. Retained-leaf-before-center inversions decrease the corresponding center capacity by two and increase its leaf score by one; deleted-leaf inversions have changes minus one and plus one. The deleted `C` inversion count is at most `1-b`. These are exact pair counts up to the stated diagonal errors.

The right side of (3) is `3C_A+2L_A+C_C+L_C`. All its inversion coefficients are nonpositive. Therefore

\[
              5c\le3C_A^0+C_C^0+F_0+\ell.                   \tag{4}
\]

Take `alpha=2/5,kappa=1/5` in (2) and multiply by 25. This gives

\[
                  112c\le35C_A+30L_A+40C_C+56L_C.
\]

The four inversion coefficients are `-40,-5,-24,+16`, respectively. Hence

\[
 112c\le35C_A^0+40C_C^0+56F_0-26\ell+16(1-b).              \tag{5}
\]

Eliminate `ell` using (4). Since its coefficient in (5) is negative,

\[
\begin{aligned}
 242c
 &\le113C_A^0+66C_C^0+82F_0+16(1-b)\\
 &=\frac{1255}{2}+117a+195b-\frac{31}{2}a^2-97ab+8b^2.
\end{aligned}                                                \tag{6}
\]

The expression increases with `b`, because `195-97a+16b>=98`. At `b=1` it is

\[
                 \frac{1661}{2}+20a-\frac{31}{2}a^2
                 \le\frac{51891}{62}.
\]

This would imply `c<=51891/15004<7/2`, contradicting the assumed `c>7/2`. Thus every center-first tail has `c<=7/2`. This is a contradiction argument for the mixed endpoint orientation; it does not assert that every center-first sequence has the smaller constant `51891/15004`.

## 3. Leaf-first reduction

Suppose the first exhausted vertex is a leaf, called `A`. Write

\[
 r_A=1,\qquad r_B=1+x,\qquad r_C=1+y,
 \quad0\le x\le1,\quad |x-y|\le1.
\]

The complete tail proof in Section 3 of the consolidated lower manuscript shows `c<=7/2` when `y<=x`: moving the deleted center block forward and applying the signed head-product bound gives the sharp pair relaxation. We may therefore write `y=x+d` with `0<d<=1`.

Let `t*` be the last retained center turn. Keep the three shared normalized quantities

\[
 z=\#\{A\text{ after }t_*\},\qquad
 I=\int_{A\le t_*}B,\qquad
 w=\int_{A>t_*}C_{\rm post}.
\]

The matched early `B,C` counts and the necessary excursions give

\[
 0\le z\le1-x,\quad I\ge0,\quad0\le w\le(1+d)z,
 \qquad c\le5-2x.                                          \tag{7}
\]

For `c>7/2`, Section 4.2 of the consolidated proof also forces

\[
                          x_0\ge0,\qquad y_0\le-1,\qquad x<3/4.
                                                                    \tag{8}
\]

For clarity, the far-center orientation is excluded by `6c<=2S+C_C`, which implies `c<=7/2`; if both endpoints were negative, the aggregate inequality `8c<=3S-C_A-C_C`, the self-score bound `C_A>=(1+x)^2/2`, and `S<=9+(5-c)x-x^2/2` would give the same contradiction. Thus (2) applies in every remaining case.

## 4. An arbitrary-tail upper bound by the canonical tail polynomial

This is the step that extends the construction-family optimization to unrestricted words. It bounds every tail satisfying (7), not only the tail used in the upper construction.

Let

\[
 W=qC_A+pL_A+rC_C+sL_C
   =pS_A+rS_C+\kappa C_A+eL_C.
\]

Write `K_AB,K_BC` for the tail pair lifts. Since all `A` targets are deleted, `C_A=F_B`. Since the `C->B` walk only decreases after `t*`, its capacity there is the chronological score of the remaining `C` turns. The exact score decomposition is

\[
 W=pD_A+(p+r+\kappa)D_B+rD_C
      +\kappa F_{B,\rm ret}+eL_C-pK_{AB}-rK_{BC}.             \tag{9}
\]

Assume `q>=e`, `p>=kappa`, and `s>=p`; these conditions will hold for every parameter choice below. Within the post-`t*` `BC` subsequence, both pair comparisons favor deleted `B` first: a retained `C` contributes weight `e` if it comes first, and a deleted `C` weight `r+e`, whereas `B` first contributes `p+r+kappa`. The resulting upper score is

\[
 \frac32p+2r+\frac32\kappa+\frac e2
          +(p+r+\kappa+e)d+\frac e2d^2.
\]

The retained-center score is at most `x^2+x(2+d)`, and the `A` self-score is `p/2`. The early matching lift is `K_AB>=x^2/2-I`.

For the cross score with an early `A`, let `b^+=min(b,x)`. The two `BC` suffix maxima satisfy `U>=d-1` and `V>=b^+-c`; inserting them in (9) gives the bound

\[
 p(2+2x+d)+r(1-d)+(\kappa-2p)b^+.
\]

At a late `A`, use `b=x+b_del,c=x+C_post`. The score is at most

\[
 p(2+2x+d)+r(1-d)-(2p-\kappa)x
            +\kappa b_{\rm del}+(s-p)C_{\rm post}.
\]

Since `b_del<=1`, integration and (9) give

\[
\begin{aligned}
 W\le{}&4p+3r+\frac32\kappa+\frac e2
       +(2p+\kappa+e)d+\frac e2d^2\\
       &+(2p+2\kappa)x+\kappa xd
         +(\kappa-p/2)x^2\\
       &+[\kappa-(2p-\kappa)x]z+(s-p)w+(\kappa-p)I.
\end{aligned}                                                \tag{10}
\]

Every term before setting `d=1` is thus tied to a specific pair count or a retained area. The expression increases with `d`. Set `d=1`, discard the nonpositive `I` term, and use `w<=2z`. If

\[
                  Z(x):=2(s-p)+\kappa-(2p-\kappa)x\ge0,      \tag{11}
\]

then `z<=1-x` yields

\[
 \boxed{\quad W\le N_{\alpha,\kappa}(x),\quad}               \tag{12}
\]

where

\[
\begin{aligned}
 N_{\alpha,\kappa}(x)
 &=q(7/2+3x)+p(1/2-x+3x^2/2)+r+s(4-2x)\\
 &=22-8\alpha-4\alpha^2-\frac{21}{2}\kappa
    +(-2-4\alpha+2\alpha^2+9\kappa)x+(3-3\alpha)x^2.
\end{aligned}                                                \tag{13}
\]

The first line is precisely the weighted capacity of the canonical tail `A^u(BC)^u B^h C^(2h) A^(h-u)`. Equation (10), rather than any assumption about the actual word, justifies its use as an upper bound.

## 5. Three duals cover every remaining tail

Define the algebraic parameter from the upper construction by

\[
 R_*(X)=\frac{13}{2}-7X,\qquad
 P_*(X)=\frac{31}{4}-\frac{27}{2}X-\frac32X^2,
\]
\[
 \alpha_* =1-\frac{P_*(x_*)}{R_*(x_*)}
           =\frac{6x_*^2+26x_*-5}{26-28x_*}.
\]

The isolating interval gives `19/50<alpha_*<2/5`, `19/50<x_*<39/100`, and `c_*>703/200`. Put `kappa_max=(1-2alpha_*^2)/3`. Then `0<kappa_max<6/25<alpha_*`, so both `(alpha_*,0)` and `(alpha_*,kappa_max)` satisfy the prefix theorem.

For these two pairs, all score conditions preceding (10) hold. In particular `q-e=(1-alpha)^2+2kappa>=0`, `p>=kappa`, and `s>=p`. For `x<=3/4`,

\[
 Z(x)\ge Z(3/4)=-1+7\alpha-2\alpha^2-\frac{17}{4}\kappa
                 \ge\frac8{25}>0.                          \tag{14}
\]

The last bound uses `alpha>=19/50`, `alpha<=2/5`, and `kappa<=6/25`.

### 5.1 Small x: a rational dual

For `0<=x<=1/3`, take `alpha=kappa=7/25`. Its parameter condition is `3kappa+2alpha^2=623/625<1`. Here

\[
 K=\frac{2952}{625},\qquad
 N(x)=\frac{20633}{1250}-\frac{277}{625}x+\frac{54}{25}x^2,
\]

and `Z(x)=977/625-(13/5)x>0` on this interval. All other score conditions also hold. Since `N` is convex, its maximum is at an endpoint, and the larger endpoint is `x=1/3`. Thus (2),(12) give

\[
 c\le\frac{N(1/3)}K=\frac{62245}{17712}
       <\frac{703}{200}<c_*.
\]

### 5.2 From 1/3 to x_*: the largest admissible kappa

Fix `alpha=alpha_*`. For every `kappa`,

\[
                       N_{\alpha_*,\kappa}(x_*)=Kc_*.        \tag{15}
\]

One direct check is the exact identity, valid as a rational function of `X`,

\[
 N_{\alpha(X),\kappa}(X)
   -K(\alpha(X),\kappa)\left(\frac{21}{4}-\frac92X\right)
          =\frac{P(X)}{8(14X-13)}.
\]

Take `kappa=kappa_max`. The quadratic difference in (15) factors as

\[
 N_{\alpha_*,\kappa_{\max}}(x)-Kc_*
  =(x-x_*)\bigl[3(1-\alpha_*)(x+x_*)+1-4\alpha_*-4\alpha_*^2\bigr].
\]

Its other root is

\[
 L=\frac{4\alpha_*+4\alpha_*^2-1}{3(1-\alpha_*)}-x_*.
\]

The coarse rational parameter bounds already imply
`L<=31/45-19/50=139/450<1/3`. Therefore the quadratic is nonpositive throughout `[1/3,x_*]`, and (2),(12) give `c<=c_*` there.

### 5.3 From x_* to 3/4: kappa zero

Take `kappa=0`. The corresponding factorization is

\[
 N_{\alpha_*,0}(x)-Kc_*
 =(x-x_*)\bigl[3(1-\alpha_*)(x+x_*)-2-4\alpha_*+2\alpha_*^2\bigr].
\]

Its other root is

\[
 R=\frac{2+4\alpha_*-2\alpha_*^2}{3(1-\alpha_*)}-x_*.
\]

Using the same rational parameter bounds, the numerator is at least `16/5`, the positive denominator is at most two, and `x_*<2/5`. Hence `R>6/5>3/4`. The quadratic is nonpositive on `[x_*,3/4]`, so again `c<=c_*`.

These three intervals cover every remaining leaf-first tail. Together with the center-first and `y<=x` bounds, they prove `limsup T/h^2<=c_*`. As `T=m/3-O(h)`, the normalized budget has liminf at least `1/sqrt(c_*)`. The all-length upper construction has the matching limsup, proving the limit (1).

## 6. Verification and dependencies

The [exact checker](../sims/exact_p3_budget_agent47.py) verifies the polynomial identity (15), the three parameter domains, the arbitrary-tail algebra, the center quadratic certificate, and every rational interval comparison. It uses exact integer and Fraction arithmetic. The complete-prefix and center-asymmetric papers have separate finite potential certificates and exact checkers; the tail localization and endpoint reductions are proved in the earlier lower-bound manuscripts.

The unrestricted conclusion depends on the complete-prefix drift theorem, the arbitrary-tail estimate (10), and the all-length upper construction. Each is needed: restricting any of them to balanced heads, permutation rounds, or a particular tail order would not prove (1).
