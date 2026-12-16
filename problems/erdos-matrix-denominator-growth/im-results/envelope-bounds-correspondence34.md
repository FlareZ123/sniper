# Generic ordered-field verification of the full envelope error estimate

Agent 34, 14 December 2026. This is a separate formal supplement to the
frozen manuscript `envelope-correction-agent34.md`. It leaves that source
unchanged and does not add an independent persistent reviewer identity.

## Result now certified

`EnvelopeBounds34.lean` proves the complete uniform scalar inequality
behind the manuscript's arm signature in an arbitrary linearly ordered
field, not only at rational or finite test inputs.

Write `H(x,C;s1,s2,s3)=C D+V`, where D and V are the exact polynomials in
Section 2 of the manuscript. The Lean definition `normH` contains those
polynomials literally; it splits V into its six varying remainder terms,
the isolated linear s1 term, and terms depending only on s3. Put

    s1=u+v+w, s2=uv+uw+vw, s3=uvw,
    H0=H(x,C;0,0,s3), H=H(x,C;s1,s2,s3).

The theorem `literal_arm_signature_bound` states

    −(71/96)(u/x)
      <= (H0−H)/[2(1−x²)u] − (1+v/u+w/u)
      <= (71/96)(u/x).

Its hypotheses are exactly

    0<x<=1/5, 0<u<=x, 0<=v<=xu, 0<=w<=x²u,
    (C x³)(1+x²)=(1−x)²(x⁶+2x⁵+2x³+2x+1).

In particular, C's required positivity and the bound Cx³<=1 are derived
from its displayed normalization; they are not added as unproved
assumptions of the final theorem. The hypotheses do not assume any
component error estimate or the desired conclusion.

The separate theorem `strict_normalized_envelope` proves H0>H under the
same hypotheses. Its proof obtains the explicit strictly positive lower
bound `(25/48)(1−x²)xu` for `x(H0−H)`.

## Exact correspondence to integer arms

For the paper's n>=8, take

    x=(n−2−sqrt((n−2)²−4))/2,
    u=x^r, v=x^s, w=x^t,
    C=(n−4)²[n+1/(n−2)+(2n−4)/(n−4)].

For positive increasing integer arms r<s<t, the geometric hypotheses
follow from 0<x<1/5. The displayed normalization of C is the paper's
explicit polynomial identity. Since u/x=x^(r−1), v/u=x^(s−r), and
w/u=x^(t−r), the formal inequality is the exact normalized error in
Theorem 1 of the manuscript. Undoing the positive normalization

    H=(h/(n−2)) x^T (1−x)³(1+x)(n−4)²

gives its bound for `(E_n−h)/(C_n x^(r−T))`. The strict H inequality
gives the strict envelope after the same positive rescaling.

The certificate's variables range over every ordered field satisfying the
listed algebraic/order instances. Its statements therefore allow
irrational real x. It does not impose a rational-root equation on Rat
that could accidentally make an intended real case vacuous.

## What the proof checks

The proof establishes, rather than assumes, all the nonlinear estimates:

1. The six coefficients of the V remainder have the signed bounds used
   in the paper.
2. The symmetric sums satisfy s1<=2u, s2<=2xu², and s3<=x³u³.
3. The exact D moment `u²+v²+w²−u²v²−u²w²−v²w²` lies between zero and
   `(11/10)u²`.
4. The full V remainder lies between `−8xu²` and `8xu²`, including its
   higher mixed powers and the rational box constant.
5. These bounds combine to the denominator-cleared error inequality.
6. All denominators in the final normalized statement are positive;
   the final 71/96 bound follows by legitimate ordered-field division.
7. The normalization identity gives C>0 and Cx³<=1 through the exact
   positive-polynomial remainder.
8. The decoder's scalar intervals are strictly separated:
   `x(1+x+x²+x³)<1−x` for 0<=x<=1/5.

The intermediate theorem `centered_gap_identity` identifies the literal
H discrepancy with the bounded D moment and V remainder. The final
`literal_arm_signature_bound` expands the centering explicitly, so its
statement can be matched directly against the paper's formula.

## Reproduction and limits

Command (Lean 4.36.0-rc2):

    lean --trust=0 -DwarningAsError=true EnvelopeBounds34.lean

The strict run passed all thirteen printed declarations. Every report
lists only `propext`, `Classical.choice`, and `Quot.sound`; no sorry or
custom axioms occur. The exact terminal output is preserved in
`envelope-bounds-lean.log`.

The support-graph theorem, identification of the integer spanning-tree
recurrence with H, the rational closed form for E_n, the integer-power
specialization, the complex analytic generating function, and its
singularity transfer remain paper arguments. This supplement certifies
the full uniform scalar error estimate and strict normalized envelope;
it is not represented as an end-to-end formalization of the matrix
maximum or the analytic asymptotic expansion.
