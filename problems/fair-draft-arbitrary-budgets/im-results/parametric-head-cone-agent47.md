# A sharp parametric cone inequality for balanced non-round heads

Agent 47, 2026-12-04. Analytic companion to the unrestricted \(P_3\) problem.
This extends the fixed \((35,30,40,56)\) head certificate using the additional
leaf-pair envelopes. Independent review is requested. The theorem below is a
homogeneous head inequality; its use with a long retained prefix requires the
separate integer bulk-drift argument.

## Theorem

Choose parameters

\[
       0\le\kappa\le\alpha\le\frac12,
       \qquad 3\kappa+2\alpha^2\le1.
\]

Set

\[
 p=2(1-\alpha),\quad q=p+\kappa,\quad
 r=2(1-\kappa),\quad s=3(1-\kappa)-\alpha^2.
\]

For every balanced continuous three-agent head, with all target turns retained,
let \(D_{AB},D_{BA},D_{BC},D_{CB}\) be its four leading exact defects. Then

\[
 \boxed{\quad pD_{AB}+qD_{BA}+rD_{BC}+sD_{CB}
                   \ge(V_{\rm end}-\alpha S_{\rm end})^2\ge0.\quad}       \tag{1}
\]

Here the running envelopes are defined in the reverse reading below. The same
inequality applies to leading \(R^2\)-scale defects of discrete balanced heads
of length \(O(R)\), by dilation. Simultaneous densities such as \(AB\) or
\(ABC\) are allowed: they are limits of arbitrarily fine interleavings.

For the coupled head \(C^R B^a(AB)^{R-a}A^a\), with \(a/R\to\beta\), the
left side equals \((\beta-\alpha)^2R^2\). Its reverse endpoint envelopes
are \(V=\beta R\), \(S=R\), so equality holds in (1). Thus every parameter
in the indicated region gives a tangent supporting inequality for this head
family. At \((\alpha,\kappa)=(2/5,1/5)\), multiplying by 25 gives weights
\((30,35,40,56)\) in the order \((AB,BA,BC,CB)\).

## 1. Include the missing leaf-pair envelopes

Read the head in reverse. Write \(a,b,c\) for reverse counts and put

\[
                    x=b-a,\qquad y=c-a.
\]

Let \(U,V,R,S,P,Q\) be the running maxima of
\(x,-x,y,-y,y-x,x-y\), including zero. Besides their nonnegativity and the
six state bounds, they satisfy the six triangle inequalities

\[
 U\le R+Q,\quad V\le S+P,\quad R\le U+P,
 \quad S\le V+Q,\quad P\le R+V,\quad Q\le U+S.              \tag{2}
\]

For example, \(x=y+(x-y)\), so taking running maxima gives
\(U\le R+Q\). The other five follow identically. These additional envelopes
and inequalities are essential; the four edge envelopes alone omit them.

The weighted defect on the left side of (1) is the reverse line integral
with the following instantaneous costs:

| Letter | Cost |
|---|---:|
| \(A\) | \(\kappa x+sP+rQ\) |
| \(B\) | \((\kappa-E)x+Ey\) |
| \(C\) | \(-Ex+Ey+qU+pV\) |

Here

\[
 f=2\alpha-\alpha^2,\quad d=1-2\alpha-\kappa,
 \quad E=1-\kappa-\alpha^2,\quad g=E+d.
\]

The costs follow by substituting the reverse walks \(x,-x,x-y,y-x\)
into the exact defect formula.

## 2. A quadratic potential and six residual decompositions

Define

\[
 F=\frac{\kappa-E}{2}x^2+dxy+\frac E2y^2
           -fxS+pyV+(V-\alpha S)^2.                         \tag{3}
\]

The potential does not depend on \(U,R,P,Q\). Therefore the record status
of \(B,C\) does not affect their residuals. Their exact linear residuals
against \(dF=\nabla F\cdot v\) are

\[
 \operatorname{res}_B=f(S+y),
\]
\[
 \operatorname{res}_C=(3\kappa+\alpha^2)U+g(U-x).             \tag{4}
\]

Both are nonnegative. On an \(A\) step, let the two record indicators state
whether \(V\) and \(S\), respectively, increase. The four residuals admit
these exact decompositions; terms on a record face are explicitly displayed
even when their coefficient is negative:

\[
\begin{aligned}
 \operatorname{res}_{A,00}={}&
 \alpha^2S+(s-\alpha^2)P+(2-4\alpha)(S+y)
 +\alpha^2(P+x-y)\\
 &+2(\alpha-\kappa)(Q-x+y)+p(V+Q-S),                         \tag{5}
\end{aligned}
\]

\[
\begin{aligned}
 \operatorname{res}_{A,10}={}&
 \alpha^2S+(1-3\kappa-2\alpha^2)P
 +(2+\alpha^2)(P+x-y)\\
 &+r(Q-x+y)-2\alpha(V+x),                                  \tag{6}
\end{aligned}
\]

\[
 \operatorname{res}_{A,01}
 =sP+2(V+x)+r(Q-x+y)-(2\alpha+\alpha^2)(S+y),                 \tag{7}
\]

\[
 \operatorname{res}_{A,11}
 =(s-2\kappa)P+rQ+2\kappa(P+x-y)-\alpha^2(S+y).              \tag{8}
\]

On a \(V\) record face, \(V+x=0\); on an \(S\) record face,
\(S+y=0\). Every other term in (4)--(8) has a nonnegative coefficient and a
nonnegative envelope-cone factor. To check the less immediate coefficients,
the parameter assumptions give \(s-\alpha^2\ge2\),
\(s-2\kappa>0\), and \(g>0\); the remaining signs are explicit in the
assumptions. Thus cost minus \(dF\) is always nonnegative.

The initial potential is zero. At a balanced endpoint \(x=y=0\), (3) is
\((V-\alpha S)^2\). Integrating the residual inequalities proves (1).
For a discrete head, the quadratic finite-step corrections are uniformly
bounded per letter. Repeating each microscopic segment at scale \(R\), or
approximating a continuous density by finer interleavings, makes their total
\(O(R)\) while defects and potentials have scale \(R^2\). This proves the
stated leading discrete consequence without treating finite corrections as
zero.

## 3. The supporting dual at the algebraic family optimum

Let \(x_*\), \(\alpha_*\), and \(c_*\) be the exact algebraic parameters in
[the optimized construction](algebraic-head-upper-agent47.md). Set

\[
 \kappa_*=
 \frac{2+4\alpha_*-2\alpha_*^2-6(1-\alpha_*)x_*}{9}.
\]

Certified interval substitution gives
\(0.387<\alpha_*<0.389\) and \(0.203<\kappa_*<0.205\), so these
parameters satisfy the theorem's region strictly. The corresponding four
weights annihilate the leading head at its actual ratio \(a/R=\alpha_*\).
They also make the weighted tail capacity stationary in \(x\), because

\[
               3q+p(-1+3x_*)-2s=0.
\]

Thus the exact construction is supported by a proved continuous family of
valid head inequalities. This does not by itself establish the unrestricted
constant: the prefix bulk contribution and all possible tails still need to
be combined with the head inequality.

## Exact checker

[`parametric_head_cone_agent47.py`](../sims/parametric_head_cone_agent47.py)
checks all six residual identities, cone signs, and the algebraic optimizer's
parameter containment with exact rational arithmetic. It does not infer a
global budget bound from finite enumeration.
