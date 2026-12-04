# A weighted reverse-envelope certificate for arbitrary retained prefixes

Agent 47, 2026-12-04. Analytic companion to the unrestricted \(P_3\) budget
bounds. This is a new necessary inequality, not a complete sharp solution or a
separate original-problem count. Independent review is requested.

## Theorem and intended use

Use the retained-prefix/terminal-tail decomposition from
[the one-half lower-bound manuscript](half-lower-bound-agent47.md).
The retained prefix ends in the center \(B\), has counts \(T+O(1)\),
has bounded endpoint differences
\(x_0=N_A-N_B\), \(y_0=N_C-N_B\), and has raw walks and envelopes
of size \(O(h)\). Let \(E_A,E_C\ge0\) be the excess opposing-pair
charges beyond one per third-party prefix turn. Let \(q_C\) denote the
leaf-to-center prefix defect on \(C\to B\), using the complete-word
future maxima.

For every fixed \(0\le\theta\le1/2\), put

\[
 \lambda=\frac2{1+\theta-\theta^2},\qquad
 \mu=\lambda(1+\theta).
\]

Then

\[
 \boxed{\quad q_C\ge(-3y_0-1)T-\lambda E_A-\mu E_C-O(h).\quad}       \tag{1}
\]

The same statement holds after exchanging \(A,C\). There is no separate
unit-band hypothesis. At \(\theta=0\), (1) is the leaf-directed coefficient
two bound. Positive \(\theta\) decreases the coefficient on the other edge's
charge, at the cost of increasing the coefficient on the leaf's own edge.
For example,

\[
 \theta=\tfrac15:\qquad
 q_C\ge(-3y_0-1)T-\frac{50}{29}E_A-\frac{60}{29}E_C-O(h),
\]
\[
 \theta=\tfrac12:\qquad
 q_C\ge(-3y_0-1)T-\frac85E_A-\frac{12}{5}E_C-O(h).
\]

This detects some allocations of pair charge that the bound
\(-2(E_A+E_C)\) cannot detect.

## 1. Reverse variables and a quadratic potential

Reverse the retained prefix. Before each reverse step, let \(a,b,c\) be
the counts already read and set

\[
 x=b-a,\qquad y=b-c.
\]

Let \(U,V,R,S\) be the running maxima of \(x,-x,y,-y\), including any
prescribed nonnegative integer initial envelopes. Thus

\[
 -V\le x\le U,\qquad -S\le y\le R.
\]

An envelope increases by one exactly when the corresponding step makes a new
record. All costs below use the state immediately before the step. Define

\[
 F=\frac\lambda2(x+V-\theta R)^2-\lambda xR
       +\frac{y^2}{2}-\lambda y(U+V).                         \tag{2}
\]

Consider the additive functional \(W\) whose costs are

| Reverse letter | Cost |
|---|---:|
| \(A\) | \(\mu R+(\mu+1)S\) |
| \(B\) | \(-y\) |
| \(C\) | \(-y+\lambda(U+V)\) |

Its interpretation is the translated leaf defect plus \(\lambda\) times
the \(AB\) pair charge and \(\mu\) times the \(BC\) pair charge.

The parameters satisfy

\[
 \mu=\lambda(1+\theta),\quad
 \lambda\theta(1-\theta)=2-\lambda,\quad
 \frac85\le\lambda\le2,\quad 2\le\mu\le\frac{12}{5}.        \tag{3}
\]

## 2. All one-step residuals

For a step direction \(v\), write \(dF=\nabla F\cdot v\). The table gives
the exact linear residual \(\text{cost}-dF\); the quadratic correction to
the finite increment is treated immediately afterward.

| Step | Record status | \(\text{cost}-dF\) |
|---|---|---:|
| \(A\) | \(V\) unchanged | \(\lambda(x+V)+(\mu+1)S\) |
| \(A\) | \(V\) increases | \((\mu-\lambda)R+\lambda y+(\mu+1)S\) |
| \(B\) | \(U,R\) unchanged | \((\mu-2)R+2(R-y)+\lambda(U-x)\) |
| \(B\) | only \(U\) increases | \(\mu R+(\lambda-2)y\) |
| \(B\) | only \(R\) increases | \(\lambda\theta(x+V)+\lambda U\) |
| \(B\) | both increase | \(\lambda R+\lambda\theta(x+V)+\lambda U\) |
| \(C\) | either status of \(S\) | \(0\) |

Every entry is nonnegative. For the second row, use \(y\ge-S\);
for the fourth use \(y\le R\) and \(\lambda\le2\). All other signs are
immediate from the envelope inequalities and (3).

The exact finite correction \(F(z+v)-F(z)-dF\) is \(\lambda/2\) on an
ordinary \(A\) step and zero on an \(A\) record. It is \(1/2\) on every
\(C\) step. On a \(B\) step, if \(\epsilon_U,\epsilon_R\in\{0,1\}\)
indicate its records, the correction is

\[
 \frac\lambda2(1-\theta\epsilon_R)^2+\frac12
                  -\lambda(\epsilon_U+\epsilon_R)
 \le\frac{\lambda+1}{2}.                                   \tag{4}
\]

The first reverse letter is \(B\), so \(R\ge1\) at every subsequent step.
On an ordinary \(A\) step, integrality gives \(x+V\ge1\).
On an ordinary \(B\) step, it gives \(R-y\ge1\) and \(U-x\ge1\).
(If the first \(B\) is ordinary, its initial \(R\) is already at least one.)
The first and third table rows therefore imply

\[
 \text{cost}-\Delta F\ge\lambda/2\quad\text{on ordinary }A,
\]
\[
 \text{cost}-\Delta F\ge\lambda+\mu-(\lambda+1)/2
                         \quad\text{on ordinary }B.          \tag{5}
\]

Record \(A\) steps have nonnegative residual. Record \(B\) steps have
residual at least \(-(\lambda+1)/2\). Every \(C\) step has residual
exactly \(-1/2\).

## 3. A finite inequality and its prefix consequence

Let \(\Delta U,\Delta V,\Delta R\) denote the total increases of the
three indicated envelopes over the reversed word. There are exactly
\(\Delta V\) record \(A\) steps and at most \(\Delta U+\Delta R\)
record \(B\) steps. Summing (5) and the remaining residual bounds proves
the following finite inequality:

\[
\begin{aligned}
 W\ge{}&F_{\rm end}-F_{\rm start}
 +\frac\lambda2a+
   \left(\frac\lambda2+\mu-\frac12\right)b-\frac c2\\
 &-\frac\lambda2\Delta V
  -(\lambda+\mu)(\Delta U+\Delta R).                         \tag{6}
\end{aligned}
\]

For the retained prefix, all three terminal counts are \(T+O(1)\),
the terminal \(x,y\) are bounded, the terminal envelopes are \(O(h)\),
and the initial envelopes are bounded. The square in (2) is nonnegative;
its remaining terminal terms are \(O(h)\). Thus
\(F_{\rm end}\ge-O(h)\), \(F_{\rm start}=O(1)\), and every record count
in (6) is \(O(h)\). Consequently

\[
                         W\ge(\lambda+\mu-1)T-O(h).          \tag{7}
\]

The actual leaf walk is \(-y_0-y\). Translating it contributes
\(-3y_0T+O(1)\) to \(q_C\), while opposing translations cancel in
the pair charges. Hence

\[
 W=q_C+3y_0T+\lambda(T+E_A)+\mu(T+E_C)+O(1).
\]

Combining this identity with (7) proves (1).

## 4. An optimized nonlinear consequence

For nonnegative normalized pair charges \(e_A,e_C\), optimizing the family
over \(\theta\in[0,1/2]\) gives the homogeneous concave bound

\[
 \boxed{\quad
 Q\le G(e_A,e_C):=
 \frac{4e_A+6e_C+4\sqrt{e_A^2+3e_Ae_C+e_C^2}}5,\quad}       \tag{8}
\]

where \(Q\) is the negative leading leaf deviation from its integer-band
coefficient. If \(e_C>0\), the optimizer solves

\[
 e_C\theta^2+2(e_A+e_C)\theta-e_A=0
\]

and lies in \([0,1/2]\). For \(e_C=0\), take \(\theta=1/2\);
then \(G(e_A,0)=8e_A/5\). For \(e_A=0\), take \(\theta=0\);
then \(G(0,e_C)=2e_C\). Concavity also follows directly because (8) is the
infimum of the displayed linear functions \(\lambda e_A+\mu e_C\).

This improves the old \(Q\le2(e_A+e_C)\) whenever \(e_A>0\).
It is weaker than the currently unproved candidate
\(e_A+e_C+\sqrt{e_C^2+2e_Ae_C}\), which is saturated by the coupled-head
construction. The distinction is material; the stronger candidate is not
used here.

## Exact checker

[`weighted_reverse_envelope_agent47.py`](../sims/weighted_reverse_envelope_agent47.py)
checks every residual identity and finite inequality with rational arithmetic.
It includes nonzero initial envelopes and unbalanced words. The proof above,
rather than finite enumeration, establishes the unrestricted statement.
