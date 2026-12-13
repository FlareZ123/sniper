# High-multiplicity defective tilted hulls

This note supplies an explicit input-side construction for the fixed-head reduction in
`fixed-head-extension-agent9.md`.

## Construction

Let (	au:mathbb Z	o{0,1}) be a two-sided Thue–Morse point, and fix
(0<arepsilon<1/4). Put
[
  u_j=3j+arepsilon	au(j),qquad jinmathbb Z.
]
Then the centers are uniformly separated, have bounded gaps, and their
translation hull is aperiodic. Fix (0<delta<1/8) and an integer
(rge m+1). Define the real canonical product
[
 H(z)=prod_{jinmathbb Z}
 left[
 E_1!left(rac{z}{u_j+idelta}ight)
 E_1!left(rac{z}{u_j-idelta}ight)
 ight]^r,
 qquad E_1(w)=(1-w)e^w.
]
The product converges normally because
(sum_j |u_jpm idelta|^{-2}<infty). Its zeros are precisely
(u_jpm idelta), each of multiplicity (r).

Set
[
 f(z)=e^{-gamma z^2}H(z).
]
For real (x) away from zeros (there are no real zeros), the Laguerre
curvature is
[
 rac{f'(x)^2-f(x)f''(x)}{f(x)^2}
 =2gamma-(log H)''(x).
]
For one conjugate pair centered at (u),
[
 -left(log((x-u)^2+delta^2)ight)''
 =rac{2((x-u)^2-delta^2)}
        {((x-u)^2+delta^2)^2}.
]
This term is negative only when (|x-u|<delta), and is bounded below
by (-2/delta^2). Since the centers are separated by more than
(2delta), at most one pair contributes a negative term at any real
(x); all other pair terms are nonnegative. Hence
[
  -(log H)''(x)ge -2r/delta^2.
]
Choosing (gamma>r/delta^2) gives the strict Laguerre inequality
(f'^2-ff''>0) on (mathbb R).

At a center (x_n=u_{j_n}), the normalized tilted translates
[
 h_n(z)=e^{-b_nz}rac{f(x_n+z)}{f(x_n)},
 qquad b_n=rac{f'(x_n)}{f(x_n)},
]
have a subsequence converging locally uniformly. Compactness of the
Thue–Morse translation hull gives a limit (h) whose zeros include
(pm idelta), each with multiplicity (r), and infinitely many
other nonreal zeros in the same horizontal strip. The Gaussian factor
contributes (e^{-gamma z^2}) to the limit. Also
(b_n=-2gamma x_n+o(|x_n|)), so the tilt is unbounded.

Thus the limiting hull is defective, is not in (LP^*), and has a
nonreal zero of multiplicity (r>m). Every nonzero real differential
polynomial (V(D)) of degree at most (m) leaves a nonreal zero at
(idelta) of multiplicity at least (r-m).

## Scope and caveats

This construction establishes a nonempty class of strict-Laguerre inputs
with aperiodic, infinite-defect tilted hulls and a multiplicity witness
for arbitrary fixed finite head degree.

It does **not** by itself establish the missing uniform heat-threshold
or moving-head path lemma. In addition, the applicability of the
robust heat-collision theorem to (V(D)h) requires verifying that these
head transforms remain in its stated strip-product class; that closure
must be cited or proved before this construction is used as a theorem
about the original operator problem.
