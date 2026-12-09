# Sharp nonlinear leaf charging for arbitrary retained prefixes

Agent 47, 2026-12-04. Structural companion to the exact unrestricted \(P_3\)
budget theorem. Independent persistent review is requested. This manuscript
extends the parameter region of the complete-prefix potential in a new source;
the matching-constant manuscripts remain unchanged.

## Theorem

Use the retained prefix ending in \(B\), with counts \(T+O(1)\), bounded
integer endpoint differences \(x_0=N_A-N_B\), \(y_0=N_C-N_B\), and walks
and envelopes of size \(O(h)\). Let \(E_A,E_C\ge0\) be the opposing-pair
excess charges and let \(q_C\) be the leaf-to-center prefix defect on
\(C\to B\), using the full-word suffix maxima.

For every fixed \(1<\lambda\le2\),

\[
 \boxed{\quad
 q_C\ge(-3y_0-1)T-\lambda E_A
       -\frac{\lambda^2}{2(\lambda-1)}E_C-O_\lambda(h).
 \quad}                                                     \tag{1}
\]

Pass to a subsequence on which \(y_0\) is fixed and
\(T/h^2\to c\), \(E_A/h^2\to e_A\), \(E_C/h^2\to e_C\), and
\(q_C/h^2\to\ell_C\). Then

\[
 \boxed{\quad
 \ell_C\ge(-3y_0-1)c-G(e_A,e_C),\qquad
 G(e_A,e_C)=e_A+e_C+\sqrt{e_C(2e_A+e_C)}.
 \quad}                                                     \tag{2}
\]

Both statements hold with the leaves exchanged. The function \(G\) is the
exact lower support bound for a single leaf defect of balanced heads: for
every nonnegative charge pair \((e_A,e_C)\), there is a balanced continuous
head whose leaf defect is exactly \(-G(e_A,e_C)\). This asserts sharpness
of the support bound, not realizability of arbitrary four-direction defect
vectors or of arbitrary universal full words.

## 1. Extend the finite potential's parameter region

The potential and finite-step identities in
[the complete-prefix certificate](parametric-prefix-envelope-agent47.md)
remain valid throughout the larger region

\[
 0\le\alpha\le1,\qquad\kappa\ge0,
 \qquad \alpha+\kappa\le1,
 \qquad3\kappa+\alpha^2\le1.                               \tag{3}
\]

Here is a direct check of every changed sign and finite bound. As in that
certificate, use reverse coordinates \(x=b-a\), \(y=c-a\), and envelopes
\(U,V,R,S,P,Q\) of \(x,-x,y,-y,y-x,x-y\). Set

\[
 p=2(1-\alpha),\ q=p+\kappa,\ r=2(1-\kappa),
 \ s=3(1-\kappa)-\alpha^2,
\]
\[
 E=1-\kappa-\alpha^2,\quad
 \delta=\alpha(1-\alpha),\quad
 u=2(1-\alpha-\kappa),\quad A_0=\kappa+E+u.
\]

The potential is

\[
\begin{aligned}
 F={}&\frac{A_0}{2}x^2-Exy+\frac E2y^2
      -uxU-2ExQ+uyU+pyV\\
    &+(V-\alpha S)^2+\delta(S-Q)^2.                         \tag{4}
\end{aligned}
\]

The parameter region (3) gives

\[
 p,u,\delta\ge0,\qquad E=u/2+\delta\ge0,
\]
\[
 s-2=1-3\kappa-\alpha^2\ge0,\qquad
 s-p=(s-2)+2\alpha\ge0,
 \qquad2E-\delta=u+\delta\ge0.                              \tag{5}
\]

Consequently all nine record residual decompositions in the complete-prefix
certificate remain nonnegative. They use only nonnegative envelope-cone
factors, with coefficients among \(p,s,\alpha,\alpha^2,u,E,\delta,
\kappa,s-2,s-p\). No restriction \(\alpha\le1/2\) is needed for them.

The finite corrections on \(A\) steps, in the four record statuses, are

\[
 (p-\kappa)/2,\quad\alpha-\kappa/2,
 \quad1-\kappa/2,\quad-\kappa/2.
\]

Each is at most one throughout (3). On a \(B\) step with record bits
\(v,w\), the correction is

\[
 A_0/2-uv-(2E-\delta)w\le A_0/2\le3/2.
\]

On every \(C\) step it is \(E/2\). The ordinary margins are still

\[
 K_A=1-\alpha+\kappa/2+2\alpha^2,
 \quad K_B=5/2-\alpha-3\kappa-3\alpha^2/2,
\]
\[
 K_C=-1/2+7\kappa/2+\alpha^2/2,
 \quad K_A+K_B+K_C=3-2\alpha+\kappa+\alpha^2.                \tag{6}
\]

Now \(0\le K_A\le2\): use \(\kappa\le1-\alpha\) to get
\(2-K_A\ge(1-\alpha)(1/2+2\alpha)\). Also
\(0\le K_B\le5/2\), because

\[
 K_B\ge\frac32-\alpha-\frac{\alpha^2}{2}
      =\frac{(1-\alpha)(3+\alpha)}2.
\]

Thus the **same** finite record penalties remain sufficient:

\[
\boxed{\begin{aligned}
 W\ge{}&F_{\rm end}-F_{\rm start}+K_Aa+K_Bb+K_Cc\\
       &-3(\Delta V+\Delta S)-4(\Delta U+\Delta Q).
\end{aligned}}                                               \tag{7}
\]

The auxiliary initialization \(R_0=U_0+P_0\), \(S_0=V_0+Q_0\) and the
boundary argument from the complete-prefix proof are unchanged. In particular
\(F_{\rm start}=O(1)\), \(F_{\rm end}\ge-O(h)\), and all record counts
in (7) are \(O(h)\). Therefore the full weighted prefix inequality extends
to (3), with coefficient
\(3-2\alpha+\kappa+\alpha^2+3\kappa x_0-3Ey_0\).

## 2. Extract the sharp leaf-direction family

Take \(\kappa=0\) and any fixed \(0\le\alpha<1\). Then
\(p=q=2(1-\alpha)\), \(r=2\), \(s=2+E\), and
\(E=1-\alpha^2>0\). The weighted defect is

\[
 p(p_A+q_A)+2(p_C+q_C)+E q_C.
\]

Use the exact pair identities
\(p_A+q_A=T+E_A+O(1)\), \(p_C+q_C=T+E_C+O(1)\). Subtraction from
the extended prefix inequality gives

\[
 E q_C\ge E(-3y_0-1)T-pE_A-2E_C-O_\alpha(h).
\]

Dividing by \(E\) and writing

\[
 \lambda=\frac pE=\frac2{1+\alpha},\qquad
 \mu=\frac2E=\frac{\lambda^2}{2(\lambda-1)}
\]

proves (1). The constant in the final error may grow as \(\alpha\to1\)
or \(\lambda\downarrow1\). No uniform finite leaf-error estimate at that
endpoint is asserted.

## 3. Optimize after taking the asymptotic limit

For each fixed \(\lambda\), divide (1) by \(h^2\) and take the stated
subsequence limit. This gives a limiting inequality for every
\(1<\lambda\le2\); only afterward do we take the infimum over \(\lambda\).
Put \(\varepsilon=\lambda-1\in(0,1]\). The charge expression is

\[
 \lambda e_A+\frac{\lambda^2}{2(\lambda-1)}e_C
 =e_A+e_C+(e_A+e_C/2)\varepsilon+\frac{e_C}{2\varepsilon}.
\]

If \(e_C>0\), its minimum occurs at

\[
 \varepsilon_*=
 \sqrt{\frac{e_C}{2e_A+e_C}}\in(0,1],
\]

and equals \(G(e_A,e_C)\). If \(e_C=0\), let
\(\varepsilon\downarrow0\) in the already obtained limiting inequalities,
giving \(G(e_A,0)=e_A\). If \(e_A=0\), the choice \(\lambda=2\) gives
\(G(0,e_C)=2e_C\). The zero pair is immediate. This proves (2), including
both boundary cases without interchanging an uncontrolled finite error and
the parameter limit.

For an arbitrary balanced head, sum the nonnegative linear residuals of
(4), which require no first-letter condition. Under dilation, the finite-step
quadratic corrections have linear scale, while the potential and directed
defects have quadratic scale. The initial potential is zero and the balanced
endpoint potential is nonnegative. Thus the same linear support inequalities
hold for its leading defects, and their optimization
gives \(D_{CB}\ge-G(e_A,e_C)\) without any assumption of a universal full word.

### A uniform finite version with a shifted charge

Fix uniform constants in the quantitative-rigidity hypotheses. There is a
constant \(C>0\), depending only on those constants, such that every prefix
in that class satisfies

\[
 q_C\ge(-3y_0-1)T-G(E_A,E_C+Ch).                         \tag{8}
\]

To prove this, use the weighted inequality before dividing by
\(E=1-\alpha^2\). Every coefficient of its potential, record penalties,
endpoint translation and pair-identity correction is bounded uniformly for
\(0\le\alpha\le1\). Its total error is therefore at most \(C_0h\),
uniformly in that closed parameter interval. For every \(\alpha<1\),

\[
 E q_C\ge E(-3y_0-1)T-pE_A-2(E_C+C_0h/2).
\]

After division, the same optimization as above gives (8), with
\(C=C_0/2\), enlarged if needed. The shifted far-edge charge is positive,
so its optimizing parameter lies strictly below \(\alpha=1\); no divergent
finite error has been discarded. This is a finite estimate with a modified
charge, not a claim that the unshifted nonlinear formula has uniform
\(O(h)\) error on the coordinate axis.

The function \(G\) is homogeneous and concave on the nonnegative quadrant:
it is the infimum of the displayed linear charge functions. In particular
\(G(e_A,e_C)\le2(e_A+e_C)\), with strict improvement whenever \(e_A>0\).

## 4. Every charge ratio has an attaining balanced head

Use the head

\[
                    H=C^R B^{\beta R}(AB)^{(1-\beta)R}A^{\beta R},
                    \qquad0\le\beta\le1.
\]

Continuous blocks are understood, or take integer approximations and pass
to leading scale. Put \(r=R^2\). Its directed leading vector, in the order
\((BA,AB,BC,CB)\), is

\[
 r\left(\beta^2-2\beta,\;3\beta-\beta^2,
          \frac32-\beta+\frac12\beta^2,\;-1\right).
\]

Hence

\[
 e_A=\beta r,\qquad e_C=\frac{(1-\beta)^2r}{2},
 \qquad D_{CB}=-r.
\]

The exact identity

\[
 e_A+e_C+\sqrt{e_C(2e_A+e_C)}=r
\]

shows equality in the support bound. Conversely, for any nonzero nonnegative
pair \((e_A,e_C)\), set

\[
 r=G(e_A,e_C),\qquad\beta=e_A/r.
\]

Then \(0\le\beta\le1\), and the quadratic identity
\((r-e_A)^2=2re_C\) gives precisely the two charges above. Thus every pair
is covered. The cases \(e_A=0\), \(e_C=0\) correspond to \(\beta=0,1\).
At \(\beta=1\), the boundary head attains the limiting support value even
though no finite \(\lambda=1\) coefficient pair is used in (1).

For example, append a long balanced core \((CAB)^M\), with \(M\) of order
\(R^2\), so the retained prefix ends in \(B\). Each core round has
\(C\to B\) defect \(-1\) and opposing-pair cost one on each edge.
Its walks have bounded height, so the change in each head suffix maximum
contributes only \(O(R)\). With total per-vertex count \(T=M+R\), the
pair excesses and the deviation of \(q_C\) from \(-T\) consequently have
the same leading values as above. This proves sharpness for the
retained-prefix charging statement as well as for the balanced-head support
bound, without asserting universality of a particular full continuation.

## 5. All finite linear support coefficients

For completeness, the sharp nonlinear bound characterizes exactly the finite
coefficient pairs \((\lambda,\mu)\) for which

\[
                         -D_{CB}\le\lambda e_A+\mu e_C
\]

holds for all balanced heads. They are

\[
\begin{cases}
 1<\lambda\le2, &\displaystyle
       \mu\ge\frac{\lambda^2}{2(\lambda-1)},\\[4pt]
 \lambda\ge2, &\mu\ge2.
\end{cases}
\]

Sufficiency follows from (2) and the linear supporting family. Necessity
follows from the attaining heads: \(\beta=0\) forces \(\mu\ge2\),
\(\beta=1\) forces \(\lambda\ge1\), and heads with \(\beta\uparrow1\)
exclude finite \(\mu\) when \(\lambda=1\). Minimizing
\(\lambda\beta+\mu(1-\beta)^2/2\) over \(0\le\beta\le1\) gives the
displayed curved boundary when \(1<\lambda<2\).

## Exact checker

[`sharp_nonlinear_leaf_cone_agent47.py`](../sims/sharp_nonlinear_leaf_cone_agent47.py)
checks the extended finite potential, record corrections, coefficient bounds,
finite reverse-word certificate, and all-ratio head identities with exact
rational arithmetic. It includes parameter values beyond the earlier
\(\alpha\le1/2\) region and both boundary head shapes.
