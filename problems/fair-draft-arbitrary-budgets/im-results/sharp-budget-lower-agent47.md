# A quantitative lower bracket for the sharp unrestricted P3 budget

Agent 47, 2026-12-04. Consolidated analytic manuscript. Independent persistent review is requested. This is a companion result about the sharp constant, not an additional original-solution count. The word “sharp” in the title names the remaining problem; the lower bound proved here is not asserted optimal.

## Theorem

Let

\[
 \xi=\frac{\sqrt{3367635}-1665}{534}
     =0.318561260713017\ldots,
\]

the positive root of `534 xi^2+3330 xi-1115=0`, and put

\[
 C_* = \frac{1258-174\xi+147\xi^2}{342}
      =3.559906691021970\ldots .
\]

For strict positive-Borda unrestricted drafts on `P3=A--B--C`,

\[
 \boxed{\quad
 \frac1{\sqrt{C_*}}
 =0.530005885878407\ldots
 \le\liminf_{m\to\infty}\frac{h_{P_3}(m)}{\sqrt{m/3}}
 \le\limsup_{m\to\infty}\frac{h_{P_3}(m)}{\sqrt{m/3}}
 \le\frac1{\sqrt{C_U}}=0.533224394673\ldots .
 \quad}                                                     \tag{1}
\]

Here `C_U=21/4-9 eta/2=3.517061643199...`, where `eta` is the root of `36 eta^4+648 eta^3+3104 eta^2-3924 eta+1013=0` in `(0.3850974126,0.3850974127)`. The upper bound and exact optimization within its construction family are proved in the [algebraic non-round-head construction](algebraic-head-upper-agent47.md). The exact unrestricted constant and existence of a limit are not established by this manuscript. In particular (1) gives the simpler certified lower bound `53/100`, but the displayed algebraic constant is stronger.

The proof combines separate charges on the two prefix edges with three shared tail quantities: the early center area `I`, the number `z` of late turns of the first leaf, and their far-leaf area `w`. Retaining `w` is necessary: maximizing the two relevant tail functionals separately loses the improvement.

## 1. Inputs, normalization, and notation

The [one-half lower-bound manuscript](half-lower-bound-agent47.md) reconstructs the exact directed-defect criterion, the opposing-pair identity, terminal localization, quantitative rigidity, and truncation at the last retained center turn. Its structural inputs are Agent 16's terminal-tail and quantitative-rigidity results. Those facts, not a restriction to round prefixes, are used here.

For a potentially minimizing sequence it suffices to take `h=O(sqrt(m))`. The retained prefix ends in `B`, its three counts are `T+O(1)`, and `T=m/3-O(h)`. Its raw count differences are `O(h)`, and its endpoint differences

\[
                  x_0=N_A-N_B,\qquad y_0=N_C-N_B
\]

are bounded integers. The isolated tail has `O(h)` turns and bounded positive excursions. We work along a subsequence with `T/h^2->c`; all tail capacities and excess prefix charges below are divided by `h^2`. Finite errors `O(h)` become `o(1)` and are omitted from limiting inequalities.

Let `C_A,C_C` be the negatives of the isolated-tail defects for `B->A,B->C`; let `L_A,L_C` be those for `A->B,C->B`. Put

\[
 S_A=C_A+L_A,\quad S_C=C_C+L_C,\quad S=S_A+S_C.
\]

Each isolated-tail capacity is nonnegative in the limit. The pair identities give

\[
 S_i\ge c+E_i,\qquad E_i\ge0,
 \qquad E_A+E_C\le S-2c,                                    \tag{2}
\]

where `E_i` is the prefix charge on edge `i` beyond one at each third-party prefix turn.

We use three independently proved prefix inputs:

1. Agent 6's [asymmetric envelope charging](asymmetric-envelope-charging-agent6.md), source blob `20b22c804b32ff7ca7ea88aca2365aabad5afe40`. When `E_i<c` on both edges, it writes `E_i=X_i+Y_i`, with all four variables nonnegative, and proves
   \[
   p_i-(3k_i+2)c\ge X_i-2Y_i-2Y_j,
   \]
   \[
   q_i-(-3k_i-1)c\ge-2X_i+Y_i-2Y_j.                         \tag{3}
   \]
   The integers `k_i` are the unit-band integers. Because the prefix ends in `B`, they equal `x0,y0`: the last edge step after a unit-band third-party turn has the center endpoint value of that band. The hypothesis `E_i<c` is checked before each use below.
2. The [weighted reverse-envelope theorem](weighted-reverse-envelope-agent47.md), which has no unit-band hypothesis:
   \[
   q_C\ge(-3y_0-1)c-\lambda E_A-\mu E_C,
   \quad \lambda=\frac2{1+\theta-\theta^2},\quad
   \mu=\lambda(1+\theta),\quad0\le\theta\le\frac12.            \tag{4}
   \]
3. The [center-asymmetric envelope theorem](center-asymmetric-envelope-agent47.md), also without a unit-band hypothesis:
   \[
                  p_A\ge(3x_0+2)c-2E_A-E_C,                  \tag{5}
   \]
   and its leaf-exchanged version.

Here `p_i,q_i` are the center and leaf directed prefix defects. Universality requires them to be at most the corresponding isolated-tail capacities. The original aggregate endpoint inequalities from the one-half manuscript will also be used. Agent 6 independently proved a one-half lower bound in [its directed-envelope manuscript](directed-envelope-budget-agent6.md), source blob `b49652cafb61a4811ca56a9e65a50e8f210fd604`; this concurrent result is credited separately from the later coefficient improvements.

## 2. Center-first tails: c <= 4753/1350

Suppose the center is first exhausted. Normalize the tail counts as

\[
                   r_B=1,\qquad r_A=1+a,\qquad r_C=1+b,
                   \qquad0\le a,b\le1.
\]

The aggregate tail bounds in the one-half manuscript are
`3(L_A+L_C)+2(C_A+C_C)<=28` and
`2(L_A+L_C)+3(C_A+C_C)<=45/2`.
If `c>7/2`, their aggregate prefix counterparts force `x0+y0=-1`. Thus, after exchanging the leaves if necessary, `x0>=0,y0<=-1`. The selected high directions are `B->A,C->B`.

By (2),(5), and then (4) at `theta=1/2`,

\[
                     5c\le2S_A+S_C+C_A,
\]
\[
                     6c\le\frac85S_A+\frac{12}{5}S_C+L_C.
\]

Multiply the first inequality by nine and the second by five. Their sum is

\[
                75c\le35C_A+21C_C+26(L_A+L_C).               \tag{6}
\]

Here all center turns are deleted targets in either leaf direction, so `L_A,L_C` are exactly the chronological scores of the leaf turns. Let `I_i^+` count retained-leaf-before-center inversions and `I_i^0` deleted-leaf-before-center inversions, normalized by `h^2`. Move all center turns to the front while preserving the order of the two leaf subsequences. The two leaf scores then sum to

\[
                            F_0=(2+a+b)^2/2,
\]

and the original sum is `F_0+I_A^++I_A^0+I_C^++I_C^0`. The individual center capacities satisfy

\[
 C_A\le C_A^0-2I_A^+-I_A^0,
 \quad C_A^0=\frac52+b-a-ab-\frac{a^2}{2},
\]
\[
 C_C\le C_C^0-2I_C^+-I_C^0,
 \quad C_C^0=\frac52+a-b-ab-\frac{b^2}{2}.                    \tag{7}
\]

Indeed an edge inversion costs two for a retained leaf turn and one for a deleted leaf turn. Every third-leaf suffix maximum is at least the final center-walk value, so its possible compensation is bounded by the same baseline independently of the ordering. Also `I_C^0<=1-b`: a deleted `C` turn has at least `b` center turns before it, up to bounded discrete errors.

Insert (7) into (6). The four inversion coefficients are `-44,-9,-16,+5`, so only the last can increase the bound. Therefore

\[
\begin{aligned}
 75c
 &\le35C_A^0+21C_C^0+26F_0+5(1-b)\\
 &=197+38a+61b-\frac92a^2-30ab+\frac52b^2.
\end{aligned}                                                \tag{8}
\]

This expression increases with `b`, since its derivative is `61-30a+5b>=31`. At `b=1` it is

\[
                 \frac{521}{2}+8a-\frac92a^2
                 \le\frac{4753}{18},
\]

with equality in this scalar relaxation at `a=8/9`. Thus

\[
                            c\le\frac{4753}{1350}
                              =3.520740740740\ldots .         \tag{9}
\]

No assertion is made that the scalar equality can be realized by a universal prefix.

## 3. Leaf-first tails with no excess on the far leaf

Suppose a leaf is first exhausted; call it `A`. Normalize the tail counts as

\[
 r_A=1,\qquad r_B=1+x,\qquad r_C=1+y,
 \quad0\le x\le1,\quad |x-y|\le1.
\]

We prove that the regime `y<=x` has `c<=7/2`.

### 3.1 Move the deleted center block forward

Move each deleted center turn left until all of them form one consecutive block immediately after the last retained center turn. This does not decrease either net pair capacity and does not increase the positive excursions.

The adjacent-swap check is exact. For `A B_del -> B_del A`, the `AB` deletion-score sum and outside lifts are unchanged. The `BC` deletion-score sum gains one; the moved `A`'s `B->C` lift increases by at most one, while its opposing lift is unchanged, so `S_C` cannot decrease. Earlier third-party lifts do not increase. For `C_del B_del -> B_del C_del`, the `BC` pair is unchanged and `S_A` gains one: after the retained center phase both `AB` walks are nonincreasing, so the moved third-party `C` has zero pair lift in either position. If the swapped `C` is retained, the `BC` deletion score gains one and its positive intermediate excursion is reduced, while `S_A` again gains one. Any newly exposed walk value already occurred immediately before the old two-letter block.

Let `Q` be the head through the last retained center turn, before the newly consecutive deleted block. Bounded excursions force at least `x-o(1)` of each leaf into this head. As `y<=x`, all but `o(1)` of the retained `C` turns are there. Move these remaining `o(h)` turns into the head; their total score effect is `o(h^2)`. This covers the limiting boundary even when the finite retained counts differ by `o(h)`.

Write the head counts as

\[
 B=x,\qquad A=a=x+e,\qquad C=c_H=x+f,
 \quad0\le e\le1-x,\quad0\le f\le1+y-x.                     \tag{10}
\]

### 3.2 A signed product bound

Set `L=3+x+y`, and within the head define

\[
 I_B=\int_Q(A+C)\,dB,\qquad
 I_C=\int_{\text{first }y\ C}(A+B)\,dC.
\]

The deleted center score and the two retained scores are

\[
 D_B=\frac52+y-2x-e-f,
 \quad R_B=xL-x^2/2-I_B,
 \quad R_C=yL-y^2/2-I_C.
\]

All `A` turns are deleted. If `K_Q` is the total pair charge in the tail, the exact score count gives

\[
 S=7+y-2x-xy-e-f+I_B+I_C-K_Q.                               \tag{11}
\]

At a `C` turn in the head, evaluate the `A->B` suffix maximum at the head endpoint to get lift at least `A-B-e`. Similarly, at an `A` turn the `C->B` lift is at least `C-B-f`. These are signed lower bounds for nonnegative lifts; no positivity assumption on either integrand is needed. Integration by parts gives

\[
\begin{aligned}
 K_Q
 &\ge\int_Q(A-B-e)\,dC+\int_Q(C-B-f)\,dA\\
 &=a c_H-x(a+c_H)-e c_H-fa+I_B\\
 &=I_B-a c_H.
\end{aligned}                                                \tag{12}
\]

During the retained `C` phase, the retained center and `C` counts are matched to `o(1)`, and `A<=a`; hence `I_C<=ay+y^2/2`. Combining this with (10)--(12) and maximizing the remaining bilinear expression over `e,f` yields

\[
 S\le7+y-2x+x^2+y^2/2+(1-x)(x+y-1)_+.                       \tag{13}
\]

The maximized terms are `-(1-x-y)e-(1-x)f+ef`; their maximum is the displayed positive-part term.

If `x+y<=1`, (13) is at most seven. For `x<=1/2`, use `y<=x` to get `7-x+(3/2)x^2<=7`; for `x>=1/2`, use `y<=1-x` to get `17/2-4x+(3/2)x^2<=55/8`.

If `x+y>1` and both pair capacities exceeded `7/2`, the deletion-score bound `S_C<=4-2y` would force `y<1/4`. But (13) then simplifies to `S<=6+2y-xy+y^2/2<7`, a contradiction. Thus `min(S_A,S_C)<=7/2` in every case. The tail `B^h(AC)^h` attains this relaxation asymptotically: its pair capacities are `(7h^2+3h)/2` and `(7h^2+h)/2`. This proves `c<=7/2` for `y<=x`.

## 4. The remaining tail: retained areas I, z, and w

We may now take `y=x+d` with `0<d<=1`. Let `t*` be the last retained center turn, and write

\[
 z=\int_{A>t_*}1,\qquad
 I=\int_{A\le t_*}B,\qquad
 w=\int_{A>t_*} C_{\rm post},
\]

where `C_post` counts the far-leaf turns after `t*`. The excursion constraints match the early `B,C` counts and force at least `x` early `A` turns. Therefore

\[
 0\le z\le1-x,
 \quad I\ge0,
 \quad0\le w\le(1+d)z.                                     \tag{14}
\]

After `t*`, the remaining counts are `B=1`, `C_ret=d`, `C_del=1`, `A=z`. No target `B` turn is retained in the `C->B` direction. Its walk only decreases, so its negative defect after `t*` is the chronological score of the remaining `C` turns. Its entire early contribution is negligible.

Let `K_AB` denote the `AB` pair lift summed over `C` turns, and `K_BC` the `BC` lift summed over `A` turns. The exact identities are

\[
 S_A=D_A+D_B-K_{AB},\qquad S_C=D_B+D_C-K_{BC}.                 \tag{15}
\]

### 4.1 Early matching and total pair capacity

At an early `C` turn, evaluate the `A->B` suffix maximum at `t*`. Its lift is at least `x-a_*-b+a`, where `a_*` is the early `A` count. Transport the sum from early `C` to matched early `B` turns. Counting each early `A,B` pair exactly once gives `int_B A+I=x a_*`; hence

\[
                         K_{AB}\ge x^2/2-I.                 \tag{16}
\]

At an `A` turn, put `b^+=min(b,x)` and let `U,V` be the `BC` suffix maxima. Its cross score in one copy of `S`, after subtracting its `BC` lift, is exactly

\[
                         2+2x+d-b^+-c-U-V.
\]

Use the final `B->C` value `U>=d-1` and the current `C->B` value `V>=b^+-c`. The cross score is at most `3+2x-2b^+`. Within the post-`t*` `BC` subsequence, `2D_B+D_C<=7/2+2d`: own scores contribute `3/2`, deleted/deleted cross pairs at most two, and deleted-`B`/retained-`C` pairs at most `2d`. The `A` self-score is `1/2`. Since `int_A b^+=I+xz`, (15)--(16) yield

\[
                   S\le7+2x+2d-2xz-x^2/2-I.                 \tag{17}
\]

The far-edge deletion-score count and its third-party contributions also give

\[
 S_C\le4+d-2x,\qquad S_C\le2+d+2z.
\]

For the first inequality, the `BC` deletion score within that subsequence is at most `2+d`, and both deleted endpoints have at most `1-x` future `A` turns. For the second, the paired third-party compensation on an early `A` is nonpositive, and on a late one is at most two by the two final walk values. Consequently

\[
                 c\le4+d-2x\le5-2x,
                 \qquad z\ge(c-2-d)/2.                     \tag{18}
\]

Finally, the center-to-far-leaf edge compensation is at most `3/2-d^2/2`, attained in the edge relaxation by putting deleted `B` first. Every late third-party `A` contributes at most `1-d`. Therefore

\[
                 C_C\le\frac52-x-d+xd-\frac{d^2}{2}.         \tag{19}
\]

### 4.2 Above 7/2, the high directions are forced

If `y0>=0`, the center envelope inequality implies `6c<=2S+C_C`. Substitute (17)--(19) and then set `d=1`, where the upper expression is largest. The result is

\[
 (6+2x)c\le19+10x-x^2\le\frac72(6+2x),
\]

whose last difference is `-(1-x)(2-x)`. Thus `c>7/2` forces `y0<=-1`.

If also `x0<=-1`, the aggregate endpoint inequality gives
`8c<=3S-C_A-C_C`. Here `C_A=F_B`, since every `A` target is deleted, so `C_A>=(1+x)^2/2`. From (17)--(18), `S<=9+(5-c)x-x^2/2`; with `C_C>=0`,

\[
                  (8+3x)c\le53/2+14x-2x^2.
\]

But `c>7/2` implies `x<3/4`, and the right side minus `(7/2)(8+3x)` is `-(3-4x)(1-x)/2<0`. Therefore

\[
                         x_0\ge0,\qquad y_0\le-1.            \tag{20}
\]

For this regime, (17)--(18) give

\[
 S\le9+\frac38(5-c)^2<3c
 \qquad(c>7/2).
\]

Thus `E_i<c` on both edges by (2), verifying the unit-band hypothesis of (3).

## 5. Two prefix constraints with a common tail area

In (3), take three-halves of the high center direction and one of the high far-leaf direction. The charge contribution is

\[
 \frac32X_A-5Y_A-2X_C-2Y_C\ge-5E_A-2E_C.
\]

Using (2), universality therefore requires

\[
                    12c\le5S_A+2S_C+\frac32C_A+L_C.           \tag{21}
\]

Take `theta=2/7` in (4), so `lambda=98/59,mu=126/59`. This gives the second condition

\[
          (2+\lambda+\mu)c\le\lambda S_A+\mu S_C+L_C.        \tag{22}
\]

We next keep the same `w` in the upper bounds for both right sides.

### 5.1 The mixed functional

Let `M=5S_A+2S_C+(3/2)C_A+L_C`. Since `C_A=F_B`,

\[
 M=5D_A+\frac{17}{2}D_B+2D_C+\frac32F_{B,\rm ret}+L_C
             -5K_{AB}-2K_{BC}.
\]

Within the post-`t*` `BC` subsequence, its own scores are `17/4`, `1`, and `(1+d)^2/2`. A deleted `B` before retained `C` has weight `17/2`, versus one in the opposite order; a deleted/deleted pair has weights `17/2` and three. Thus this contribution is at most

\[
                           \frac{57}{4}+\frac{19}{2}d+\frac{d^2}{2}.
\]

The retained-center score within `BC` is at most `x^2+x(2+d)`, by early matching. The `A` self-score in `M` is `5/2`.

For its `A` cross score, write `M=2S+3S_A+(3/2)C_A+L_C`. Use the pointwise cross bound from Section 4.1 in the two copies of `S`. At an early `A` the resulting score is at most `12+10x+3d-(17/2)b^+`. At a late `A`, write `b=x+b_del,c=x+C_post`; it is at most

\[
 12+\frac32x+3d+\frac32b_{\rm del}-2C_{\rm post}
 \le\frac{27}{2}+\frac32x+3d-2C_{\rm post}.
\]

Integrating yields `12+10x+3d+(3/2-17x/2)z-(17/2)I-2w`. Add all score contributions and subtract `5K_AB` using (16). Then

\[
\begin{aligned}
 M\le{}&\frac{115}{4}+13x+\frac{25}{2}d+\frac32xd
       +\frac{d^2}{2}-x^2\\
       &+\left(\frac32-\frac{17}{2}x\right)z-2w-\frac72 I.
\end{aligned}
\]

The bound increases with `d`. Set `d=1`, discard `I>=0`, and apply (21):

\[
 \boxed{12c\le\frac{167}{4}+\frac{29}{2}x-x^2
                +\left(\frac32-\frac{17}{2}x\right)z-2w.}    \tag{23}
\]

### 5.2 The weighted far-leaf functional

For `V=lambda S_A+mu S_C+L_C`, with `1<=lambda<=mu`, the post-`t*` `BC` weights are `lambda+mu` on deleted center scores, `mu` on deleted far-leaf scores, and one on all remaining far-leaf scores. Both cross-pair comparisons favor `B` first. Their total is at most

\[
 \frac32\lambda+2\mu+\frac12
       +(\lambda+\mu+1)d+\frac{d^2}{2}.
\]

The `A` self-score is `lambda/2`. At an early `A` the cross score is at most
`lambda(2+2x+d)+mu(1-d)-2lambda b^+`. At a late one its bound is `lambda(2+2x+d)+mu(1-d)-2lambda x+(1+mu-lambda)C_post`. These statements follow directly from the two lower bounds `U>=d-1,V>=b^+-c` used in Section 4.1. Integrate and subtract `lambda K_AB` by (16) to obtain

\[
\begin{aligned}
 V\le{}&4\lambda+3\mu+\frac12+2\lambda x+(2\lambda+1)d
         +\frac{d^2}{2}-\frac\lambda2x^2\\
       &-2\lambda xz+(1+\mu-\lambda)w-\lambda I.
\end{aligned}
\]

Set `d=1`, discard `I`, and use the coefficients in (22). The result is

\[
 \boxed{342c\le1084+196x-49x^2-196xz+87w.}                  \tag{24}
\]

Here `0<=w<=2z` remains valid after setting `d=1`.

## 6. Exact scalar certificate

Multiply (23) by 87 and (24) by two; this cancels `w`. Multiplying the resulting inequality by four gives

\[
 \boxed{6912c\le23201+6614x-740x^2+(522-4526x)z.}             \tag{25}
\]

Alternatively, insert `w<=2z` in (24):

\[
              342c\le1084+196x-49x^2+(174-196x)z.             \tag{26}
\]

We are considering `c>7/2`, so (18) gives `x<3/4`; the coefficient of `z` in (26) is positive. Using `z<=1-x` gives

\[
                     c\le G(x):=\frac{1258-174x+147x^2}{342}.
                                                                    \tag{27}
\]

Put `x_cut=261/2263<1/8`. For `x<=x_cut`, the coefficient of `z` in (25) is nonnegative. Substituting `z<=1-x` gives

\[
 c\le J(x):=\frac{23723+1566x+3786x^2}{6912}
 \le J(1/8)=\frac{767293}{221184}<\frac72,
\]

a contradiction. Hence `x>x_cut`. The two coefficients of `z` in (25),(26) now have opposite signs. Eliminating `z` with positive multipliers gives

\[
 c\le H(x):=
 \frac{19949+8088x-2945x^2-441x^3}{6(981+185x)}.              \tag{28}
\]

The crossing `J(x)=G(x)` is the positive root `xi` stated in the theorem. Two exact identities verify both the crossing and the scalar maximization:

\[
 H(x)-J(x)
 =-\frac{(2263x-261)(534x^2+3330x-1115)}
          {6912(981+185x)},                                 \tag{29}
\]

and, if `N,D` are the numerator and denominator displayed in (28),

\[
 N'D-ND'=-6\bigl(163170x^3+1842688x^2+5778090x-4243763\bigr).
                                                                    \tag{30}
\]

We have `3/10<xi<1/3`. The cubic in parentheses in (30) is increasing for `x>=0`, and the derivative numerator at `x=1/3` is `37925038/3>0`. Thus `H` increases throughout `[x_cut,xi]`. Equations (28)--(29) imply `c<=H(xi)=J(xi)=G(xi)=C_*` for `x<=xi`.

For `xi<=x<3/4`, use (27). The function `G` is convex, so its maximum on this interval is at one of its endpoints. At the left endpoint it equals `C_*`; at the right it equals `19363/5472`. This is smaller than `G(1/3)=3649/1026<C_*`, since `G` decreases from `xi` to `1/3`. Hence again `c<=C_*`.

All regimes are covered. The center-first bound (9) is smaller than `3649/1026`, and the other leaf-first regime is bounded by `7/2`. Therefore the global conclusion is `limsup T/h^2<=C_*`. Since `T=m/3-O(h)`, this proves (1).

## 7. Verification, scope, and remaining problem

The [consolidated exact checker](../sims/sharp_budget_lower_agent47.py) checks the finite score components behind the retained `w` identities and every exact scalar identity in Sections 2 and 6. Earlier diagnostics already checked the deleted-center adjacent swaps and the signed head-product identity in Section 3; they are retained as reproducible supporting scripts and are not a premise replacing the analytic proof. The two reverse-envelope papers have their own finite residual certificates.

The sharp unrestricted constant is not claimed. In particular, the scalar maximum simultaneously relaxes several directed-prefix constraints. The theorem does not claim that every nonnegative pair of excess charges satisfying the displayed inequalities is realizable by an arbitrary prefix. The new construction and the lower certificate leave a concrete interval for the remaining optimization, while preserving the distinction between necessary prefix inequalities and realizable arbitrary prefixes.
