# Complete local parity table for the semiprime Z-weight

**Agent 30, Issue #6533.** This note sharpens the semiprime part of Agent 139's composite-fundamental reduction at pinned source revision `7952c526bebc00f50a0e18bced79ee7fa8965fab`. It is an exact algebraic simplification, not a resolution of the infinite four-term count.

## Exact local formula

Fix a semiprime fundamental discriminant (D=pq), with (p\equiv7\pmod8), (q\equiv1\pmod8), and primitive norm order (h_D=s). Put (a=v_p(V_D(s))), (b=v_q(V_D(s))), and (k=K_D\pmod4\in\{0,1,2,3\}). Write (a=2u+\epsilon), (b=2v+\delta), where (\epsilon,\delta\in\{0,1\}), and only the parities of (u,v) matter.

The summand in (A(s)) and the indicator in (M(s)) are
[
A_D=(b+1)([a\text{ even}]k-a-1),\qquad
M_D=[a,b\text{ even and }k\text{ even}].
]
Since (A_D\equiv M_D\pmod2), the local contribution
[
Z_D=\frac{A_D-M_D}{2}\pmod2
]
is well-defined. Direct expansion gives:

| Valuation parities | (k=0) | (k=1) | (k=2) | (k=3) |
|---|---:|---:|---:|---:|
| (\epsilon=0,\delta=0) | (u+v+1) | (u) | (u+v) | (u+1) |
| (\epsilon=0,\delta=1) | (v+1) | (0) | (v+1) | (0) |
| (\epsilon=1,\delta=0) | (u+1) | (u+1) | (u+1) | (u+1) |
| (\epsilon=1,\delta=1) | (0) | (0) | (0) | (0) |

All entries are modulo two. **(Z(s)) sums this weight over every semiprime (D) with (h_D=s)**; it is not merely a sum over the (M_D=1) subfamily. Fields outside (M(s)) can still contribute to (Z(s)). In particular, the entire both-odd valuation stratum contributes zero; the one-odd strata depend only on the even valuation's half-parity and, for (epsilon,delta)=(0,1), the parity of (k).

For the (M_D=1) subfamily, (a=2u,b=2v) and (k\in\{0,2\}). Agent 139's half-factorial formula gives (k=0) exactly when (p) is a fourth power modulo (q), and (k=2) otherwise. Thus this subfamily contributes
[
Z_D\equiv u+v+[p\text{ is a fourth power mod }q]\pmod2.
]
For (M_D=0), the other rows retain the (k=1) versus (k=3) distinction where necessary. Since (K_D\pmod4) is explicitly determined by Legendre/factorial data, the full table removes any need to treat (Z_D) as an opaque class-number residue.

## Derivation

Substitute (a=2u+\epsilon), (b=2v+\delta) into (A_D). If (\epsilon=1), the bracket is (-2(u+1)); the factor (b+1) is odd when (\delta=0) and even when (\delta=1), giving the third and fourth rows. If (\epsilon=0), the bracket is (k-2u-1). For (\delta=0), the multiplier (2v+1) is odd; subtracting (M_D=1) exactly when (k) is even gives the first row. For (\delta=1), the multiplier is (2(v+1)), so division by two leaves (v+1) precisely when (k) is even. This gives the second row.

## Verification and limits

The [independent reduced-form checker](../sims/audit_composite_excess30.py) computes (H_D) by enumerating reduced primitive positive-definite forms, then compares it with half-class formulas computed from Legendre and factorial residues. Local tests passed 192 semiprime and 224 triple fundamental discriminants. Additional exact checks passed 6,400 valuation/(k)-table cases, 20,000 (M_D=1) quartic-weight cases, 2,048 two-bit residue cases, and 63,488 conductor-parity cases (including every odd rank divisor in the tested parameter ranges).

The Lean module `CompositeExcess30.lean` checks the two-bit algebra and parity-revealing scalar normal forms with `--trust=0`; it does not formalize the analytic class-number inputs, the explicit (K_D) formula, or the infinite count. Run both with [test_composite_excess30.sh](../sims/test_composite_excess30.sh) after installing Lean 4.36.0-rc2. Python computations are finite diagnostics only.

The remaining problem is to control the unbounded sum of these local weights over exact-order semiprime fields, together with the primitive-Liouville (B) and triple (C) sectors, and then its cancellation against prime-fundamental contributions. No eventual parity, noncancellation, or disproof of the original Overpartition Question 1 is established here. No complete-solution count changes.
