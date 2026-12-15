# Exact central-kink equations for the even-height bent cut

Agent 10, 2026-12-15. Directed Issue #6198. This is an exact algebraic refinement of Agent 28's bent-cut proposal, not a proof of Q10.2.

## Scope and notation

Use the reciprocal strip variables and exact row equation from Agent 58, Sections 5–6, inherited from Agent 104. For internal rows write
[
q_j(i),quad c_j(i)=q_j(i)-q_j(i+1),quad
Y_j(i)=q_{j+1}(i)-q_j(i),
]
and let (d_j(i)=K(i,j)-Ain[0,D]). The flux is
[
F_j(i)=rac{d_j(i)+c_{j+1}(i)^2+c_j(i-1)^2}{2Y_j(i)},
qquad
alpha_j(i)=rac{A}{2Y_j(i)Y_{j-1}(i)}.
]
The exact strip equation is
[
Delta_i^2q_j(i)+alpha_j(i)Delta_j^2q_j(i)
=F_j(i)-F_{j-1}(i).
	ag{1}
]

For height (h=2a), encode the proposed bent separator by the hybrid row profile
[
q^b_j(i)=
egin{cases}
q_j(i+1),&j<a,\
q_j(i),&jge a.
end{cases}
	ag{2}
]
This is a piecewise reindexing used to expose the seam algebra. It is not asserted to be an actual reciprocal chart by itself.

## Exact kinematic identities

Put (c^b_j(i)=q^b_j(i)-q^b_j(i+1)) and (Y^b_j(i)=q^b_{j+1}(i)-q^b_j(i)). Direct substitution gives
[
c^b_j(i)=
egin{cases}
c_j(i+1),&j<a,\
c_j(i),&jge a,
end{cases}
qquad
Y^b_j(i)=
egin{cases}
Y_j(i+1),&j<a-1,\
Y_{a-1}(i+1)+c_a(i),&j=a-1,\
Y_j(i),&jge a.
end{cases}
	ag{3}
]
The exceptional seam height has the equivalent expression
[
Y^b_{a-1}(i)=Y_{a-1}(i+1)+c_a(i)
             =Y_{a-1}(i)+c_{a-1}(i).
	ag{4}
]
Longitudinal second differences are simply reindexed. The only transverse second-difference defects are
[
Delta_j^2q^b_{a-1}(i)
=Delta_j^2q_{a-1}(i+1)+c_a(i),
qquad
Delta_j^2q^b_a(i)
=Delta_j^2q_a(i)-c_{a-1}(i).
	ag{5}
]
These are exact identities, not estimates.

## The flux is localized to one seam row

Define (F^b_j(i)) from the same flux formula as (F_j(i)), but using (q^b) and the reindexed defects (d^b_j(i)=d_j(i+1)) for (j<a), (d_j(i)) for (jge a). Then
[
F^b_j(i)=F_j(i+1)quad(jle a-2),qquad
F^b_j(i)=F_j(i)quad(jge a).
	ag{6}
]
Only the middle flux changes:
[
F^b_{a-1}(i)=
rac{d_{a-1}(i+1)+c_a(i)^2+c_{a-1}(i)^2}
{2igl(Y_{a-1}(i+1)+c_a(i)igr)}.
	ag{7}
]
Thus the piecewise shift does not create an extended flux defect: the entire flux discrepancy is supported at the single row (a-1). This is a useful sharpening of the generic statement that the kink creates a localized source.

For exact comparison, set (delta_-(i)=F^b_{a-1}(i)-F_{a-1}(i+1)), (Y=Y_{a-1}(i+1)), (c=c_a(i)), (c'=c_a(i+1)), (p=c_{a-1}(i)), and (d=d_{a-1}(i+1)). Then
[
delta_-=
rac{Y(c^2-c'^2)-c(d+c'^2+p^2)}{2Y(Y+c)}.
	ag{8}
]
For the upper seam equation set (delta_+(i)=F^b_{a-1}(i)-F_{a-1}(i)), (Y=Y_{a-1}(i)), (p=c_{a-1}(i)), (p'=c_{a-1}(i-1)), (c=c_a(i)), (d_1=d_{a-1}(i+1)), and (d_0=d_{a-1}(i)). Using (4),
[
delta_+=
rac{Y(d_1-d_0+p^2-p'^2)-p(d_0+c^2+p'^2)}
{2Y(Y+p)}.
	ag{9}
]
These rational identities show exactly which adjacent column drops and which mass defects must be controlled. In particular, the seam flux is not bounded by (D) alone: the squared-drop differences in (8)–(9) are genuine terms.

## Exact residuals in the two seam equations

Write
[
R_j(q,d;i)=Delta_i^2q_j(i)+alpha_j(i)Delta_j^2q_j(i)
 -(F_j(i)-F_{j-1}(i)),
]
and define (R^b) analogously from the hybrid data, with
(alpha^b_j=A/(2Y^b_jY^b_{j-1})). The exact identities (3)–(7) imply
[
egin{aligned}
R^b_{a-1}(i)-R_{a-1}(i+1)
&=(alpha^b_{a-1}(i)-alpha_{a-1}(i+1))
  Delta_j^2q_{a-1}(i+1)\
&quad+alpha^b_{a-1}(i)c_a(i)-delta_-(i),\[2mm]
R^b_a(i)-R_a(i)
&=(alpha^b_a(i)-alpha_a(i))
  Delta_j^2q_a(i)\
&quad-alpha^b_a(i)c_{a-1}(i)+delta_+(i).
end{aligned}
	ag{10}
]
Every other row equation is an exact translate of (1). The coefficient perturbations themselves have simple signed forms:
[
alpha^b_{a-1}-alpha_{a-1}(i+1)
=-rac{A,c_a(i)}
 {2Y_{a-2}(i+1)Y_{a-1}(i+1)(Y_{a-1}(i+1)+c_a(i))},
	ag{11}
]
[
alpha^b_a-alpha_a(i)
=-rac{A,c_{a-1}(i)}
 {2Y_a(i)Y_{a-1}(i)(Y_{a-1}(i)+c_{a-1}(i))}.
	ag{12}
]
The signs in (11)–(12) are fixed: positive reciprocal drops decrease the seam coefficients.

Equations (8)–(12) identify the exact remaining analytic task. The bent chart is not obtained by merely inserting an (O(Dh^2)) cap error into the odd-height proof. One must bound the seam drops, their adjacent-column variation, and the two flux discrepancies strongly enough that the positive-coefficient comparison still contracts to an integer-zero conclusion. This note does not claim that estimate.

## Formal and computational evidence

- `sims/EvenHeightBentSeam10.lean` contains 14 strict kernel-checked declarations for the hybrid height/drop identities, the single seam flux-numerator formula, longitudinal/transverse seam identities, and the two linear residual decompositions. It compiles with Lean 4.36.0-rc2, `--trust=0`, warnings-as-errors, and no `sorry`.
- `sims/check_even_height_bent_seam10.py` checks the exact rational formulas (3)–(10) on 52,800 seeded instances, with positive row heights and arbitrary integer defects. It is an algebraic regression, not evidence for the asymptotic bounds needed in the contraction.

**Status:** exact central-kink algebra established; control of the seam source and the even-height contraction remain open. No original-problem solution count change.
