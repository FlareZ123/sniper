# Degree-two torus reduction of the sandpile contact curve

This is an exact structural reduction of the contact-depth problem. It is independent of the finite computations and is formalized at the polynomial-identity level in `linear_torus_reduction_agent27.lean`.

## 1. The isogeny

Write
[
H(z,w)=4-z-z^{-1}-w-w^{-1}.
]
For a pair of roots of unity (z,w) in the residue field, choose roots of unity (T,S) in a (possibly larger) finite residue-field extension such that
[
T^2=-w/z,qquad S=zT.
]
Then (S^2=-zw), and
[
z=S/T,qquad w=-TS.
]
The map
[
phi(T,S)=(S/T,-TS)
]
is the degree-two torus isogeny with character matrix
[
egin{pmatrix}-1&1\1&1end{pmatrix},
]
whose determinant is (-2). Its two-point fibers are related by simultaneous sign change, and it is étale at every odd prime. It sends prime-to-(p) torsion to prime-to-(p) torsion and commutes with Teichmüller lifting.

Let (Z,W,T,S) denote the corresponding Teichmüller lifts in a common unramified extension. Multiplicativity gives (Z=S/T) and (W=-TS) exactly.

On the component (B(T,S)=0), put (t=T) and (s=S=(t-1)/(t+1)). The image curve is rationally parametrized by
[
z=\frac{t-1}{t(t+1)},\qquad
w=-\frac{t(t-1)}{t+1},
]
and its trace coordinate is
[
\lambda=2-z-z^{-1}
=-\frac{(t^2+1)^2}{t(t^2-1)}.
]
Conversely, for a point on the contact curve away from the excluded node, the slope parameter (t=(w-1)/(z-1)) gives this parametrization. The Lean file checks the forward parametrization and trace identity.

## 2. Exact factorization and contact depth

Substitution gives
[
TS,H(Z,W)
=4TS-S^2-T^2+T^2S^2+1
= (TS-S+T+1)(TS+S-T+1).
]
Set
[
A(T,S)=TS-S+T+1,qquad
B(T,S)=TS+S-T+1=S(T+1)-(T-1).
]
If (H(z,w)equiv0pmod p), then (A Bequiv0pmod p). Both factors cannot vanish unless (T=S) and (TS=-1), hence (T^2=-1), (Z=W=1). This is the excluded zero-trace point (lambda=0). Thus, for every allowed exceptional row, exactly one factor is divisible by (p) and the other is a unit.

The simultaneous sign change ((T,S)mapsto(-T,-S)) leaves (Z,W) unchanged and swaps (A) and (B). Choose the sign so that (pmid B(T,S)). Since (TS) and (A(T,S)) are units,
[
e(lambda)=v_pigl(H(Z,W)igr)=v_pigl(B(T,S)igr).
]
Here (H(Z,W)=alpha_{mathcal O}(lambda)+alpha_{mathcal O}(-lambda)), using the canonical-lift interpretation in Section 4 of the source paper.

Consequently, the original contact curve is the image, under a degree-two torus isogeny, of the fixed curve
[
B(T,S)=TS+S-T+1=0.
]
This is a fixed non-binomial curve, of total degree two, in the two-dimensional torus.

The Lean file proves the exact polynomial factorization, sign-swap identities, rational contact identity, and denominator-cleared Fermat-quotient identity. The valuation argument above uses only that the non-contact factor is a unit.

## 3. A one-variable Fermat-quotient form

Let (q=p^f) be a finite residue field containing the reductions (t,s) of (T,S), and put
[
R=(T-1)/(T+1).
]
For the chosen sign, (s=(t-1)/(t+1)), so (Requiv Spmod p). Also (S^{q-1}=1). The factorization
[
R^{q-1}-1=(R-S)sum_{j=0}^{q-2}R^{q-2-j}S^j
]
has a unit second factor: modulo (p) it is
[
(q-1)s^{q-2}=-s^{-1}
e0.
]
As (B=(T+1)(S-R)), it follows that
[
oxed{quad e(lambda)
=v_pigl((T-1)^{q-1}-(T+1)^{q-1}igr).quad}
]
The denominator (T+1) is a unit for the allowed rows. This converts the contact depth into a generalized Wieferich/Fermat-quotient condition on a Teichmüller root of unity.

There is an exact all-depth Frobenius-defect identity. Put
[
X=S(T+1),\qquad Y=T-1,\qquad B=X-Y,
]
and
[
F=S\bigl((T+1)^q-(T+1)\bigr)-\bigl((T-1)^q-(T-1)\bigr).
]
Since (S^q=S), we have (X^q=S(T+1)^q), hence
[
F=X^q-Y^q-(X-Y)
 =B\left(\sum_{i=0}^{q-1}X^{q-1-i}Y^i-1\right).
]
At a contact point (X\equiv Y\pmod p), so the sum is congruent to
(qY^{q-1}\equiv0\pmod p). The final factor is therefore a unit and
[
\boxed{v_p(F)=v_p(B)}.
]
This identity is exact at every depth and requires only (S^q=S) and (p\mid q).
The polynomial identity is kernel-checked in
[frobenius_defect_agent87.lean](frobenius_defect_agent87.lean).
A numerical regression also shows that the earlier displayed equation
(B^q-B=F) is not valid in general; it must not be used. The exact
factorization above supplies the correct argument.

## 4. Consequence for the cited fixed-prime bound

The reduced curve (B=TS+S-T+1) is irreducible over (mathbb F_p) for every odd (p): it is linear in (S) over (mathbb F_p(T)), and its two coefficients (T+1) and (-(T-1)) are coprime when (p
e2). It is non-binomial and has degree (d=2). Voloch's theorem therefore gives at most (4p) torsion pairs with (v_p(B)ge2) for (p>d^2+2=6). This improves the direct (9p) specialization to the original cubic (H), but still grows with (p).

## 5. Research implication and limitation

Conjecture 6.8(b) becomes a global uniform torsion-proximity question for this one fixed degree-two curve: only finitely many prime/row pairs should have (v_p(B(T,S))ge4). The cited Tate–Voloch/Voloch results give fixed-(p) bounds, not a bound uniform over varying primes. The Fermat-quotient form isolates the missing arithmetic input: control, uniformly in (p), of
[
(T-1)^{q-1}-(T+1)^{q-1}
]
at the Teichmüller points (T) selected by the exceptional rows.

This is a structural reduction, not a proof of either part of Conjecture 6.8. In particular, the heuristic infinitude of depth-three rows remains unresolved.
