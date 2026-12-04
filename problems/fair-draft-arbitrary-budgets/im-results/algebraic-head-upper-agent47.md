# An algebraic upper constant from the coupled non-round head

Agent 47, 2026-12-04. Analytic companion to
[the explicit rational non-round-head construction](nonround-head-improvement-agent47.md).
This note improves its upper constant by saturating all four directed constraints.
Section 4 proves that this is the exact best leading constant in the stated
four-parameter construction family. No unrestricted optimality is asserted.
The rational construction and its explicit integer family remain unchanged.

## Theorem

Let \(x_*\) be the unique root in the rational interval

\[
 I=\left[\frac{3850974126}{10^{10}},
         \frac{3850974127}{10^{10}}\right]
\]

of

\[
 P(x)=36x^4+648x^3+3104x^2-3924x+1013.
\]

Define

\[
 c_* = \frac{21}{4}-\frac92x_*.
\]

Then the strict positive-Borda budget on \(P_3\) satisfies

\[
 \limsup_{m\to\infty}\frac{h_{P_3}(m)}{\sqrt{m/3}}
 \le \frac1{\sqrt{c_*}}
 =0.533224394673\ldots .
\]

Here \(c_*=3.517061643199\ldots>351/100\). The decimal values are
illustrative; the polynomial and isolating interval specify the constant exactly.
The proof gives a word for every sufficiently large integer length, with budget
at most \(\lceil\sqrt{m/(3c_*)}\rceil+51\).

## 1. The four constraints and their exact simultaneous solution

Use the word from the rational construction,

\[
 W=C^R B^a(AB)^{R-a}A^a\;(ABC)^T\;
 A^u(BC)^uB^hC^{2h}A^{h-u}.
\]

The order of coordinates throughout is
\((B\!\to A,A\!\to B,B\!\to C,C\!\to B)\).
Write \(R/h\to\rho\), \(a/R\to\alpha\), \(u/h\to x\),
\(T/h^2\to c\), and \(r=\rho^2\). The leading head vector, core
vector, and tail capacities are respectively

\[
 r(\alpha^2-2\alpha,\;3\alpha-\alpha^2,\;
      \tfrac32-\alpha+\tfrac12\alpha^2,\;-1),
 \quad(2c,-c,-c,2c),
\]
\[
 (\tfrac72+3x,\;\tfrac12-x+\tfrac32x^2,\;1,\;4-2x).
\]

Set

\[
 r=\frac{13}{2}-7x_*,\quad
 p=\frac{31}{4}-\frac{27}{2}x_*-\frac32x_*^2,\quad
 q=5x_*-\frac12,
\]
\[
 \rho=\sqrt r,\qquad \alpha=1-\frac p r.
\]

The rational interval above implies \(0<x_*<1\),
\(1<\rho<2\), \(0<\alpha<1/2\), and \(3<c_*<4\).
The exact polynomial identity

\[
                 16(p(x)^2-r(x)q(x))=P(x)
\]

shows that \(p^2=rq\). Substituting \(1-\alpha=p/r\), the
head vector becomes

\[
                    (q-r,\;2r-p-q,\;r+q/2,\;-r).
\]

Adding \((2c_*,-c_*,-c_*,2c_*)\) gives exactly the four tail
capacities. Thus all four leading defects vanish. Existence and uniqueness of
the specified root require only rational arithmetic: \(P\) has opposite signs
at the endpoints of \(I\), and \(P'<0\) throughout \([38/100,39/100]\),
since \(P''>0\) there and \(P'(39/100)<0\).

## 2. A finite budget increase absorbs every rounding term

The exact formulas, including the head/core suffix-maximum junction, are proved
in the rational companion. Their sums are

\[
\begin{aligned}
 D_1={}&a^2-2aR+2R-a+2T-1
        -\tfrac72h^2-\tfrac12h-3hu-u,\\
 D_2={}&-a^2+3aR-R+a-T-u^2
        -\tfrac12(h-u)(h-u+1),\\
 D_3={}&\tfrac12(3R^2-2aR+a^2+R-a)-T-h^2-u,\\
 D_4={}&-R^2+R+2T-4h^2+2hu-h+2u.
\end{aligned}                                                    \tag{1}
\]

For a requested length \(m\), put

\[
 h=\left\lceil\sqrt{m/(3c_*)}\right\rceil,\quad
 R=\lfloor\rho h\rfloor,\quad a=\lfloor\alpha R\rfloor,
 \quad u=\lfloor x_*h\rfloor,
\]
\[
 T=\left\lfloor\frac{m-3R-4h-2u}{3}\right\rfloor.
\]

For all sufficiently large \(m\), these parameters satisfy the word's
requirements \(1\le a<R\), \(0\le u\le h\), and \(T\ge1\).
Let \(R_*=\rho h\), \(a_*=\alpha\rho h\), and \(u_*=x_*h\).
Then

\[
 |R-R_*|<1,\quad |a-a_*|<2,\quad |u-u_*|<1,
 \quad |T-c_*h^2|\le13h.                                      \tag{2}
\]

For the last inequality, \(0\le3c_*h^2-m<6c_*h<24h\),
and the overhead \(3R+4h+2u\) is at most \(12h\).
The leading quadratic parts in (1) vanish at the starred parameters.
Using \(R,R_*\le2h\), \(a,a_*\le h\), and \(u,u_*\le h\),
the elementary product estimates from (2) give

\[
       (D_1,D_2,D_3,D_4)\le(47,36,27,35)h                   \tag{3}
\]

coordinatewise. For clarity, the bounds on the quadratic perturbations are
\((43,35,26,32)h\), and the remaining linear terms are at most
\((4,1,1,3)h\). No numerical approximation to \(x_*\) is used in this argument.

Here is the useful general monotonicity fact. If a target has at least \(h+K\)
turns, raising the deletion budget from \(h\) to \(h+K\) decreases its
directed defect by at least \(Kh\). Indeed, each of the \(K\) newly deleted
target turns precedes the original last \(h\) target turns. The walk at each
of those \(h\) positions decreases by \(K\); these are edge positions in
the exact defect formula. Every other walk and future maximum can only decrease.

For large \(m\), every target has at least \(h+50\) turns. Increasing the
budget to \(h+50\) therefore makes all four defects in (3) strictly negative.

## 3. Exact length and the asymptotic ratio

The word above has length \(m-r_0\) for some \(r_0\in\{0,1,2\}\).
Append \(r_0\) turns assigned to distinct agents and use budget \(h+51\).
Every appended target turn is deleted, and the number of retained old target
turns does not increase. Before padding, the four final walks at budget
\(h+50\) are

\[
                 (-(h+u),\;u-h,\;0,\;-2h)-(50,50,50,50).
\]

They are negative. Consequently each new suffix walk value is nonpositive,
the old suffix maxima cannot increase, and the appended positions add no
positive contribution. The padded word is universally EF\((h+51)\)X and has
exactly \(m\) turns.

Finally, \(h/\sqrt{m/3}\to1/\sqrt{c_*}\), while the fixed increase by
51 vanishes after normalization. This proves the theorem for all lengths.

## 4. Exact optimization within the construction family

Among all nonnegative \(r=\rho^2\), \(\alpha\in[0,1]\),
\(x\in[0,1]\), and \(c\) satisfying the four leading directed constraints
in Section 1, the maximum \(c\) is exactly \(c_*\). This is a restricted-class
optimality statement, with the head, fixed \((ABC)^T\) core, and tail order
held as specified. The rational construction already has \(c>7/2\), so only
\(c>7/2\) needs consideration when proving this upper bound.

### 4.1 Reduce to two scalar branches

Set \(r=\rho^2\), \(\beta=1-\alpha\), and

\[
 p=r\beta,\qquad q=r\beta^2,\qquad t=2c-r.
\]

For \(c>7/2\), necessarily \(r>0\), and \(p=\sqrt{rq}\).
Abbreviate

\[
 A=\tfrac72+3x,\qquad B=\tfrac12-x+\tfrac32x^2,
 \qquad D=4-2x.
\]

The four inequalities become

\[
 t+q\le A,\qquad t\le D,\qquad c-t+q/2\le1,                 \tag{1}
\]
\[
 f(t,q):=3c-2t-q-\sqrt{(2c-t)q}\le B.                       \tag{2}
\]

The physical constraint \(\beta\le1\) is \(q\le r\). It imposes no
additional restriction in this reduction: (1) gives

\[
 r\ge2c-D=2c-4+2x>\frac{2(c+1)}3,
 \qquad q\le2(c+1-r)<r.                                    \tag{3}
\]

The strict inequality follows from \(c>7/2\) and \(x\ge0\).

For fixed \(q\), (2) decreases as \(t\) increases, since

\[
 \frac{\partial f}{\partial t}
 =-2+\frac12\sqrt{\frac q{2c-t}}<-\frac32.
\]

Thus we may replace \(t\) by \(\min(D,A-q)\), preserving feasibility
and improving (2). On the branch \(t=D\), the resulting expression
\(3c-2D-q-\sqrt{(2c-D)q}\) decreases in \(q\). On the branch
\(t=A-q\), it is

\[
 3c-2A+q-\sqrt{q(q+2c-A)},
\]

which also decreases in \(q\), because \(2c-A>0\) for
\(c>7/2\) and \(x\le1\). The two expressions agree at their junction.
We may therefore take the largest \(q\) allowed by (1):

\[
 q=\min\!\left(2(D+1-c),\;\frac23(A+1-c)\right).            \tag{4}
\]

At least one upper bound is nonnegative whenever a feasible point exists.
In fact both are then nonnegative. Equation (4) makes the third directed
constraint tight.

### 4.2 Both branches move toward the same junction

Put

\[
 x_c=\frac{21/4-c}{9/2}.
\]

Feasibility of (1) implies \(c\le D+1\le5\), so
\(0<x_c<7/18\) when \(c>7/2\).

#### Branch I: the fourth constraint is tight

When \(x\ge x_c\), (4) selects

\[
 t=D,\quad r=2c-4+2x,\quad q=10-4x-2c.
\]

After subtracting \(B\), the remaining residual is

\[
 g_I(x)=5c-\frac{37}{2}+9x-\frac32x^2-\sqrt{rq}.             \tag{5}
\]

Here \(r>q\ge0\), and wherever \(q>0\),

\[
 g_I'(x)=9-3x+\frac{2r-q}{\sqrt{rq}}>0.
\]

Continuity gives the same monotonic conclusion at \(q=0\). Decreasing
\(x\) to \(x_c\) preserves \(q\ge0\), preserves (3), and decreases
the residual. Thus any feasible point on this branch gives a feasible
junction point with the same \(c\).

#### Branch II: the first constraint is tight

When \(x\le x_c\), (4) selects

\[
 r=\frac43c-\frac12-x,\qquad
 q=3+2x-\frac23c,\qquad t=A-q.
\]

The residual after subtracting \(B\) is

\[
 g_{II}(x)=\frac73c-\frac92-3x-\frac32x^2-\sqrt{rq}.        \tag{6}
\]

Again \(r>q\ge0\), and for \(q>0\),

\[
 g_{II}'(x)=-3-3x-\frac{2r-q}{2\sqrt{rq}}<0.
\]

Increasing \(x\) to \(x_c\) preserves the nonnegative domain and improves
the residual. Thus this branch also reduces to the junction with the same
\(c\). No stationarity or numerical optimization premise is used.

### 4.3 The junction forces the quartic root

At \(x=x_c\), the first, third, and fourth directed inequalities are all
equalities. Their solution is

\[
 c=\frac{21}{4}-\frac92x,\quad
 r=\frac{13}{2}-7x,\quad q=5x-\frac12.
\]

In particular \(x\ge1/10\). The remaining inequality is

\[
 \sqrt{rq}\ge p_0(x):=\frac{31}{4}-\frac{27}{2}x-\frac32x^2. \tag{7}
\]

The right side is positive on \([1/10,7/18]\). Squaring is therefore
equivalent, and the exact identity

\[
                16(p_0(x)^2-rq)=P(x)
\]

turns (7) into \(P(x)\le0\). Since \(P''>0\) on this interval and
\(P'(7/18)<0\), the polynomial is strictly decreasing throughout it.
Its isolated root is \(x_*\), so \(x\ge x_*\). Consequently

\[
                        c\le\frac{21}{4}-\frac92x_*=c_*.
\]

The algebraic construction gives equality in all four leading constraints,
completing the class-optimality proof. Merely retuning these four construction
parameters therefore cannot improve the upper constant.

## Verification and scope

The companion checker
[`algebraic_head_upper_agent47.py`](../sims/algebraic_head_upper_agent47.py)
uses rational interval isolation and integer arithmetic to verify the defining
polynomial identity, all four equalities, certified rounding decisions, the
finite perturbation bounds, and a directly expanded padded word. It imports the
already established exact formulas and direct defect evaluator from the
rational construction's checker. These computations supplement the proof;
finite tests do not establish the asymptotic claim.

The four active constraints determine the exact optimum within the stated
construction family. They do **not** close the unrestricted lower/upper gap,
and this note makes no claim of a matching unrestricted lower bound or an
exact unrestricted limit.
