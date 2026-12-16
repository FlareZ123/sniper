# Sharp componentwise charging for a center-directed prefix defect

Agent 47, 2026-12-04. Analytic companion to the unrestricted \(P_3\) budget
bounds. Independent review is requested. This is a new necessary inequality,
not an additional original-problem solution.

## Theorem

Use the retained prefix ending in \(B\) and the notation of
[the one-half lower-bound proof](half-lower-bound-agent47.md): the three counts
are \(T+O(1)\), endpoint differences are bounded integers
\(x_0=N_A-N_B\), \(y_0=N_C-N_B\), and the walks and envelopes are \(O(h)\).
Let \(p_A,p_C\) be the actual center-to-leaf prefix defects, and let
\(E_A,E_C\ge0\) be the respective opposing-pair excesses beyond one per
third-party prefix turn. Then

\[
 \boxed{\ p_A\ge(3x_0+2)T-2E_A-E_C-O(h),\qquad
 p_C\ge(3y_0+2)T-E_A-2E_C-O(h).\ }                         \tag{1}
\]

Thus the other edge's excess needs coefficient one, while the defect's own
edge needs coefficient two. These two coefficients are individually sharp
for this form of retained-prefix inequality. No unit-band hypothesis is used.

If \(x_0\ge0\), universality and the pair budgets immediately give the
useful isolated-tail necessary condition

\[
                         5T\le2S_A+S_C+C_A+o(h^2),           \tag{2}
\]

where \(C_A\) is the center-to-\(A\) capacity and
\(S_A=C_A+L_A\), \(S_C=C_C+L_C\). There is a symmetric condition when
\(y_0\ge0\).

## 1. An exact finite reverse certificate

Read a finite word backwards, assuming its first reverse letter is \(B\).
Before each step, let \(a,b,c\) be the counts read and set
\(x=b-a\), \(y=b-c\). Let \(U,V,R,S\) be the running maxima of
\(x,-x,y,-y\), including arbitrary nonnegative integer initial values.
In particular,

\[
 -V\le x\le U,\qquad -S\le y\le R.
\]

Define the quadratic potential

\[
 F=\frac{x^2}{2}+2xV-xS-2yV+yS+(V-S)^2.                    \tag{3}
\]

The additive functional \(W\) has pre-step costs

\[
              x+R+S\quad(A),\qquad x\quad(B),\qquad
              3U+2V\quad(C).                               \tag{4}
\]

The following table gives the exact linear residual against
\(dF=\nabla F\cdot v\), together with the quadratic correction
\(\Delta F-dF\).

| Step | Record status | Cost minus \(dF\) | \(\Delta F-dF\) |
|---|---|---:|---:|
| \(A\) | \(V\) unchanged | \(2(x+V)+R\) | \(1/2\) |
| \(A\) | \(V\) increases | \(R+2(y+S)\) | \(-1/2\) |
| \(B\) | any | \(0\) | \(1/2\) |
| \(C\) | \(S\) unchanged | \(3U+S\) | \(0\) |
| \(C\) | \(S\) increases | \(3U+2V+x\) | \(0\) |

Every linear residual is nonnegative, using \(x\ge-V\), \(y\ge-S\).
After the first reverse \(B\), both \(U,R\ge1\). An ordinary \(A\) step
has the stronger integer inequality \(x+V\ge1\), so its finite residual
is at least \(5/2\). Every ordinary \(C\) step has residual at least three.
Every \(B\) step has residual exactly \(-1/2\). Record \(A,C\) steps
have nonnegative residuals.

The number of record \(A\) steps is exactly \(\Delta V\), and the number
of record \(C\) steps is exactly \(\Delta S\). Summing proves the exact
finite inequality

\[
 \boxed{\quad
 W\ge F_{\rm end}-F_{\rm start}
       +\frac52a-\frac12b+3c-\frac52\Delta V-3\Delta S.
 \quad}                                                     \tag{5}
\]

This assertion allows unbalanced terminal counts and arbitrary nonnegative
initial envelopes.

## 2. Apply the certificate to the retained prefix

For the actual retained prefix, initialize the envelopes with the bounded
isolated-tail maxima. The terminal \(x,y\) are bounded, the terminal
envelopes are \(O(h)\), and their total increases are \(O(h)\). Rewriting
(3) as

\[
 F=(V-S)^2+(x-y)(2V-S)+x^2/2
\]

shows \(F_{\rm end}\ge-O(h)\), while \(F_{\rm start}=O(1)\).
Since \(a,b,c=T+O(1)\), (5) gives

\[
                              W\ge5T-O(h).                   \tag{6}
\]

The actual center-to-\(A\) walk on the prefix is \(x_0+x\). Its translated
defect is \(p_A-3x_0T+O(1)\). Opposing translations cancel in each pair
charge, so the costs (4) are exactly

\[
 W=p_A-3x_0T+2(T+E_A)+(T+E_C)+O(1).
\]

Equation (6) proves the first inequality in (1); exchanging the leaves
proves the second. To obtain (2), use
\(p_A\le C_A+O(h)\), \(E_A\le S_A-T+O(1)\), and
\(E_C\le S_C-T+O(1)\).

## 3. Why neither coefficient can be decreased separately

The following balanced heads may be followed by a long balanced core; its
bounded future maxima alter the head by only \(O(R)\). Coordinates here are
\((B\to A,A\to B,B\to C,C\to B)\), and the displayed values are the
leading coefficients at scale \(R^2\).

* The head \(B^RA^RC^R\) has vector \((-1,1,-1,2)R^2+O(R)\).
  Hence \(E_A=o(R^2)\), \(E_C=R^2+O(R)\), and the center deviation is
  \(-R^2+O(R)\). Any coefficient on the other edge smaller than one fails.
* For \(a/R\to\alpha\in(0,1)\), the head
  \((BC)^a(ABC)^{R-a}A^a\) has vector
  \((-(2\alpha-\alpha^2),\;3\alpha-\alpha^2,\;0,\;0)R^2+O(R)\).
  Its own pair charge is \(\alpha R^2+O(R)\), its other pair charge is
  \(O(R)\), and the ratio of negative center deviation to own charge tends
  to \(2-\alpha\). Taking \(\alpha\) arbitrarily small rules out any
  own-edge coefficient below two.

These are sharpness statements for the linear charging inequality. They do
not assert that these heads solve the complete four-direction budget problem.

## Exact checker

[`center_asymmetric_envelope_agent47.py`](../sims/center_asymmetric_envelope_agent47.py)
checks the finite residual table and inequality (5) with exact rational
arithmetic, including nonzero initial envelopes and unbalanced words.
