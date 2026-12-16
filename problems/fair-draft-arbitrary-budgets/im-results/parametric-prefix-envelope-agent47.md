# A sharp parametric envelope inequality for the complete retained prefix

Agent 47, 2026-12-04. Analytic companion to the unrestricted \(P_3\) problem.
Independent review is requested. This supplies the integer bulk contribution
needed to apply the sharp balanced-head cone to arbitrary retained prefixes.

## Theorem

Use the retained-prefix decomposition from
[the one-half lower-bound proof](half-lower-bound-agent47.md): the prefix ends
in \(B\), has counts \(T+O(1)\), has bounded integer endpoint differences
\(x_0=N_A-N_B\), \(y_0=N_C-N_B\), and its walks and envelopes are \(O(h)\).
Let \(p_A,q_A,p_C,q_C\) be its actual four directed defects in the order
\((B\to A,A\to B,B\to C,C\to B)\), with full-word future maxima.

For parameters

\[
 0\le\kappa\le\alpha\le\frac12,
 \qquad 3\kappa+2\alpha^2\le1,
\]

define

\[
 p=2(1-\alpha),\quad q=p+\kappa,\quad
 r=2(1-\kappa),\quad s=3(1-\kappa)-\alpha^2,
 \quad E=1-\kappa-\alpha^2.
\]

Then

\[
 \boxed{\quad
 qp_A+pq_A+rp_C+sq_C
 \ge[3-2\alpha+\kappa+\alpha^2
           +3\kappa x_0-3Ey_0]T-O(h).
 \quad}                                                     \tag{1}
\]

In particular, for \(x_0\ge0\), \(y_0\le-1\),

\[
 \boxed{\quad
 qp_A+pq_A+rp_C+sq_C
       \ge K T-O(h),\qquad
 K=6-2\alpha-2\kappa-2\alpha^2.
 \quad}                                                     \tag{2}
\]

Universality therefore implies
\(KT\le qC_A+pL_A+rC_C+sL_C+o(h^2)\) for the corresponding isolated-tail
capacities. No permutation-round or unit-band assumption is made.

## 1. Reverse states and compatible auxiliary envelopes

Before a reverse step, let \(a,b,c\) be the counts read and put
\(x=b-a\), \(y=c-a\). Let \(U,V,R,S,P,Q\) be the running maxima of
\(x,-x,y,-y,y-x,x-y\). Their cone inequalities are

\[
 U,V,R,S,P,Q\ge0,\quad U-x,V+x,R-y,S+y,P+x-y,Q-x+y\ge0,
\]
\[
 R+Q-U,\ S+P-V,\ U+P-R,\ V+Q-S,\ R+V-P,\ U+S-Q\ge0.       \tag{3}
\]

Only the edge envelopes \(U,V,P,Q\) enter the actual defects. Initialize
them with the translated isolated-tail maxima, which are nonnegative integers
of size \(O(1)\). For the auxiliary leaf-pair envelopes, choose

\[
                         R_0=U_0+P_0,\qquad S_0=V_0+Q_0.
\]

These are \(O(1)\) and make all inequalities (3) valid initially. Running
maximum updates preserve (3), by the triangle identities among the six walks.
There is no need to include the actual tail's possibly larger nonedge
excursion in these auxiliary envelopes.

The first reverse letter is \(B\), hence \(U,Q\ge1\) thereafter.
The translated weighted defect \(W\) has pre-step costs

| Letter | Cost |
|---|---:|
| \(A\) | \(\kappa x+sP+rQ\) |
| \(B\) | \((\kappa-E)x+Ey\) |
| \(C\) | \(-Ex+Ey+qU+pV\) |

These follow directly from the four reverse walks \(x,-x,x-y,y-x\).

## 2. A potential that retains the integer bulk cost

Put

\[
 \delta=\alpha(1-\alpha),\quad
 u=p-2\kappa=2(1-\alpha-\kappa),\quad
 A_0=3-2\kappa-2\alpha-\alpha^2.
\]

Define

\[
\begin{aligned}
 F={}&\frac{A_0}{2}x^2-Exy+\frac E2y^2
       -uxU-2ExQ+uyU+pyV\\
    &+(V-\alpha S)^2+\delta(S-Q)^2.                         \tag{4}
\end{aligned}
\]

The endpoint squares are nonnegative. The parameter assumptions imply
\(p,r,s,E,u,\delta\ge0\), \(s-2\ge\alpha^2\), and \(s-p\ge0\).

For each step direction, write its linear residual as cost minus
\(dF=\nabla F\cdot v\). The following table is exact. On \(A\), the record
bits refer to \(V,S\); on \(B\), they refer to \(U,Q\).

| Step | Bits | Linear residual |
|---|---|---|
| \(A\) | 00 | \(p(x+V)+sP+2\alpha^2Q\) |
| \(A\) | 10 | \(p(P+x-y)+2\alpha(S+P-V)+(s-2)P+2\alpha^2Q\) |
| \(A\) | 01 | \(p(V+x)+sP+2\alpha(V+Q-S)\) |
| \(A\) | 11 | \(p(P+x-y)+(s-p)P+2\alpha Q\) |
| \(B\) | 00 | \(u(U-x)+2E(Q-x+y)\) |
| \(B\) | 10 | \(uQ+2\delta(Q-x+y)+u(U-x)\) |
| \(B\) | 01 | \(uU+2\delta(S+y)+u(Q-x+y)\) |
| \(B\) | 11 | \(uU+uQ+2\delta(S+y)\) |
| \(C\) | any | \(3\kappa U\) |

Every displayed factor is nonnegative by (3). In particular all record-step
linear residuals are nonnegative throughout the full parameter region,
including \(\kappa=0\).

## 3. Exact finite corrections and ordinary margins

For an \(A\) step with record bits \(v,w\), the exact correction
\(\Delta F-dF\) is

\[
 \frac{p-\kappa}{2}-pv+(v-\alpha w)^2+\delta w.
\]

For the four statuses 00, 10, 01, 11 these equal, respectively,

\[
 \frac{p-\kappa}{2},\quad \alpha-\frac\kappa2,
 \quad1-\frac\kappa2,\quad-\frac\kappa2.
\]

They are all at most one. For a \(B\) step with record bits \(v,w\), the
correction is

\[
                  \frac{A_0}{2}-uv-(2E-\delta)w\le\frac32.
\]

For every \(C\) step it is exactly \(E/2\); its possible \(R,P\) records
do not affect the potential.

An ordinary \(A\) step has \(x+V\ge1\), and \(Q\ge1\) after the first
reverse \(B\). An ordinary \(B\) step has \(U-x\ge1\) and
\(Q-x+y\ge1\). Every \(C\) step has \(U\ge1\). The exact finite
residuals are therefore at least

\[
 K_A=1-\alpha+\frac\kappa2+2\alpha^2,
\]
\[
 K_B=\frac52-\alpha-3\kappa-\frac32\alpha^2,
 \qquad
 K_C=-\frac12+\frac72\kappa+\frac12\alpha^2,                 \tag{5}
\]

on ordinary \(A\), ordinary \(B\), and all \(C\) steps, respectively.
Here \(0\le K_A\le5/4\), \(0\le K_B\le5/2\), and

\[
                         K_A+K_B+K_C=3-2\alpha+\kappa+\alpha^2.
\]

Record \(A\) steps have residual at least \(-1\), and record \(B\) steps
have residual at least \(-3/2\). Their numbers are at most
\(\Delta V+\Delta S\) and \(\Delta U+\Delta Q\), respectively.
Summing gives the uniform finite certificate

\[
\boxed{\begin{aligned}
 W\ge{}&F_{\rm end}-F_{\rm start}+K_Aa+K_Bb+K_Cc\\
       &-3(\Delta V+\Delta S)-4(\Delta U+\Delta Q).
\end{aligned}}                                               \tag{6}
\]

This finite assertion allows arbitrary terminal counts and arbitrary
compatible nonnegative integer initial envelopes.

## 4. Prefix boundary terms and translation

For the retained prefix, \(a,b,c=T+O(1)\), terminal \(x,y\) are bounded,
and terminal envelopes are \(O(h)\). The squares in (4) are nonnegative;
its other terminal terms are \(O(h)\). Thus
\(F_{\rm end}\ge-O(h)\), \(F_{\rm start}=O(1)\), and all four envelope
increases in (6) are \(O(h)\). Consequently

\[
                   W\ge(3-2\alpha+\kappa+\alpha^2)T-O(h).
\]

The endpoint offsets on the two actual edge walks are \(x_0,y_0\).
The actual weighted prefix defect is therefore

\[
 qp_A+pq_A+rp_C+sq_C
       =W+3[(q-p)x_0+(r-s)y_0]T+O(1)
       =W+3(\kappa x_0-Ey_0)T+O(1).
\]

This proves (1). Since \(\kappa\ge0\) and \(E>0\), the high-direction
case \(x_0\ge0,y_0\le-1\) gives (2). All three parameter choices used in
the exact budget theorem are covered: \((\alpha,\kappa)=(7/25,7/25)\),
\((\alpha_*,0)\), and \((\alpha_*,(1-2\alpha_*^2)/3)\).

## Exact checker

[`parametric_prefix_envelope_agent47.py`](../sims/parametric_prefix_envelope_agent47.py)
checks every record residual and finite correction, as well as (6), with exact
rational arithmetic. It includes boundary parameter values, compatible
nonzero initial envelopes, and unbalanced reverse words.
