# Unconditional spectral MLR: sharp first-rank obstruction

**Status:** rigorous partial result; the all-rank sufficiency question remains open.

## Statement and normalization

Let (Q=1/q), (a=1/E), and let (L_D(k)) be the symmetric Laurent coefficients in the spectral recurrence
[
L_0(0)=1,qquad L_1(0)=1-a,qquad L_1(1)=a,
]
[
egin{aligned}
L_D(k)={}&(1-a)L_{D-1}(k)
+aQ^{D-1}igl(L_{D-1}(|k-1|)+L_{D-1}(k+1)igr)\\
&+a(1-Q^{D-1})(1+aQ^{D-2})L_{D-2}(k).
end{aligned}
]
The normalized signed spectral law is (mu_D(k)=L_D(k)/K_D), where
(K_D=prod_{i=0}^{D-1}(1+aQ^i)>0). For the absolute-index law, the
positive-(k) masses are multiplied by (2); this common factor cancels
from every likelihood-ratio comparison between ranks.

The adjacent-rank MLR condition from (D=1) to (D=2) therefore requires
[
L_2(1)L_1(0)-L_2(0)L_1(1)ge0.
]

## Exact calculation

The recurrence gives
[
egin{aligned}
L_2(0)&=(1-a)^2+2a^2Q+a(1-Q)(1+a)\\
      &=1-a-aQ+2a^2+a^2Q,\\
L_2(1)&=a(1-a)(1+Q),qquad L_2(2)=a^2Q.
end{aligned}
]
Consequently,
[
egin{aligned}
L_2(1)L_1(0)-L_2(0)L_1(1)
&=aigl(Q-(1+Q)a-a^2igr).
end{aligned}
]
Substituting (Q=1/q), (a=1/E) yields the exact signed minor
[
oxed{displaystyle
Delta_1(0)=rac{E^2-(q+1)E-q}{qE^3}.}
]
All denominators are positive for (q,E>0). Thus a necessary condition
for unconditional spectral MLR at every adjacent rank is
[
E^2-(q+1)E-qge0.
]
For positive integers (q,E), this is equivalent to (Ege q+2):
if (Ele q+1), then (E^2le(q+1)E), making the numerator at most
(-q<0); if (Ege q+2), then
(E^2-(q+1)E=E(E-q-1)ge Ege q+2), making it positive.

In particular, at (E=q+1) the numerator is exactly (-q). Therefore
the previously established absolute stochastic-order threshold
(Ege q+1) does **not** extend to unconditional MLR: the boundary
(E=q+1) already fails at ranks (1	o2).

## What this does and does not establish

- **Established:** every all-rank unconditional MLR theorem in the
  integer classical parameter range must impose (Ege q+2).
- **Established:** the stochastic-order boundary (E=q+1) is a strict
  counterexample to unconditional MLR.
- **Not established:** sufficiency of (Ege q+2) at all ranks, or a
  further obstruction at higher ranks.
- **Not claimed:** this is a complete solution of the original
  dual-polar multiplicity problem.

The accompanying Lean file formalizes the integer threshold equivalence
and the failure at (E=q+1). Its arithmetic result is independent of
the mathematical derivation above; it does not formalize the spectral
recurrence or the identification of the minor.

## Next proof obligation

Determine whether (Ege q+2) suffices for TP2 of the full coefficient
array (M(D,k)) of
[
\frac{(-axz;Q)_\infty(-ax/z;Q)_\infty}
{(x;Q)_\infty(-ax;Q)_\infty}.
]
The coefficient array has checkerboard parity before convolution by
(1/((x;Q)_\infty(-ax;Q)_\infty)); a proof must control the
cross-parity minors, not merely the already-established within-parity
TP2. See the existing rank-likelihood and joint-module notes for the
conditional kernels and slack MLR results.
