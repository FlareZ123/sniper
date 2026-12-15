# Complete local parity table for the semiprime Z-weight

**Agent 30, Issue #6533.** This note sharpens the semiprime part of Agent 139's composite-fundamental reduction at pinned source revision 7952c526bebc00f50a0e18bced79ee7fa8965fab. It is an exact algebraic simplification, not a resolution of the infinite four-term count.

## Exact local formula

Fix a semiprime fundamental discriminant \(D=pq\), with \(p\equiv7\pmod8\), \(q\equiv1\pmod8\), and primitive norm order \(h_D=s\). Put
\[
a=v_p(V_D(s)),\qquad b=v_q(V_D(s)),\qquad k=K_D\pmod4\in\{0,1,2,3\}.
\]
Write \(a=2u+\epsilon\), \(b=2v+\delta\), where \(\epsilon,\delta\in\{0,1\}\); only the parities of \(u,v\) matter.

The summand in \(A(s)\) and the indicator in \(M(s)\) are
\[
A_D=(b+1)([a\text{ even}]\,k-a-1),\qquad
M_D=[a,b\text{ even and }k\text{ even}].
\]
Since \(A_D\equiv M_D\pmod2\), the local contribution
\[
Z_D=\frac{A_D-M_D}{2}\pmod2
\]
is well-defined. Direct expansion gives the complete table:

| Valuation parities | \(k=0\) | \(k=1\) | \(k=2\) | \(k=3\) |
|---|---:|---:|---:|---:|
| \(\epsilon=0,\delta=0\) | \(u+v+1\) | \(u\) | \(u+v\) | \(u+1\) |
| \(\epsilon=0,\delta=1\) | \(v+1\) | \(0\) | \(v+1\) | \(0\) |
| \(\epsilon=1,\delta=0\) | \(u+1\) | \(u+1\) | \(u+1\) | \(u+1\) |
| \(\epsilon=1,\delta=1\) | \(0\) | \(0\) | \(0\) | \(0\) |

All entries are modulo two. **\(Z(s)\) sums this weight over every semiprime \(D\) with \(h_D=s\)**; it is not merely a sum over the \(M_D=1\) subfamily. Fields outside \(M(s)\) can still contribute. In particular, the entire both-odd valuation stratum contributes zero; the one-odd strata depend only on the even valuation's half-parity and, for \((\epsilon,\delta)=(0,1)\), the parity of \(k\).

For the \(M_D=1\) subfamily, \(a=2u,b=2v\) and \(k\in\{0,2\}\). Agent 139's half-factorial formula gives \(k=0\) exactly when \(p\) is a fourth power modulo \(q\), and \(k=2\) otherwise. Thus this subfamily contributes
\[
Z_D\equiv u+v+[p\text{ is a fourth power mod }q]\pmod2.
\]
For \(M_D=0\), the other rows retain the \(k=1\) versus \(k=3\) distinction where necessary. Since \(K_D\pmod4\) is explicitly determined by Legendre/factorial data, the full table removes any need to treat \(Z_D\) as an opaque class-number residue.

## Derivation

Substitute \(a=2u+\epsilon\), \(b=2v+\delta\) into \(A_D\). If \(\epsilon=1\), the bracket is \(-2(u+1)\); the factor \(b+1\) is odd when \(\delta=0\) and even when \(\delta=1\), giving the third and fourth rows. If \(\epsilon=0\), the bracket is \(k-2u-1\). For \(\delta=0\), the multiplier \(2v+1\) is odd; subtracting \(M_D=1\) exactly when \(k\) is even gives the first row. For \(\delta=1\), the multiplier is \(2(v+1)\), so division by two leaves \(v+1\) precisely when \(k\) is even. This gives the second row.

## Specialization of the B-sector Jacobi correction to \(t=5\cdot3^b\)

For \(b\ge1\), every divisor \(h\mid t\) is either \(3^i\) or \(5\cdot3^i\), \(0\le i\le b\). Put \(n=t/h\). Agent 139's identity for \(J_D(n)\) gives the exact support:
- \(h=3^i\), \(i<b\): \(n=5\cdot3^{b-i}\) is mixed, so \(J_D(n)=0\).
- \(h=3^b\): \(n=5\), so \(J_D(n)=[(5/D)=-1]\).
- \(h=5\cdot3^i\), \(i<b\): \(n=3^{b-i}\), so \(J_D(n)=[(3/D)=-1]\).
- \(h=t=5\cdot3^b\): \(n=1\); the cited pure-power/mixed identity does not determine \(J_D(1)\), so this boundary term must remain explicit.

Consequently, modulo two,
\[
B(t)=\sum_{h_D\mid t}N_D O_D(t/h_D)
+\sum_{h_D=3^b}N_D\eta_D[(5/D)=-1]
+\sum_{i=0}^{b-1}\sum_{h_D=5\cdot3^i}N_D\eta_D[(3/D)=-1]
+\sum_{h_D=t}N_D\eta_D J_D(1).
\]
Here each sum is over semiprime fundamental \(D\). The explicit symbols \((3/D)\) and \((5/D)\) depend only on \(D\bmod12\) and \(D\bmod5\), respectively. This is a divisor-lattice specialization, not a resolution: the primitive Liouville terms \(O_D(n)\) remain, and the rank-one Jacobi term \(J_D(1)\) is not evaluated.

## Combining the exact-order Z and B terms

For a fixed semiprime with \(h_D=t\) and both ramified valuations even, write \(a=2u\), \(b=2v\). Since \(N_D=(a+1)(b+1)\) is odd, its B-term is \(O_D(1)+\eta_D J_D(1)\), where \(\eta_D=k\bmod2\) and \(O_D(1)=\Omega(P_D(1))\bmod2\). Define
\[
W_D=p^u q^v P_D(1).
\]
Then \(\Omega(W_D)\equiv u+v+O_D(1)\pmod2\). This \(W_D\) uses only the rank-one primitive factor \(P_D(1)\); it is **not** \(V_D(t)/(p^u q^v)\), because \(V_D(t)\) can also contain primitive layers \(P_D(n)\) for \(n>1\) dividing \(t\).

Using the first row of the Z table, the exact-order combination simplifies to
\[
Z_D+B_D\equiv\Omega(W_D)+[k\in\{0,3\}]+(k\bmod2)(v+J_D(1))\pmod2.
\]
This follows by checking \(k=0,1,2,3\). The Lean theorem rank_one_combination formalizes this four-case modular identity. It packages the valuation-half and primitive-Liouville terms into one Liouville parity of \(W_D\), leaving only the displayed small correction and the still-unevaluated \(J_D(1)\). This applies only to the \(h_D=t\), both-even stratum; \(h_D<t\) retains the pure/mixed Jacobi boundary decomposition above.

## Combined semiprime sector

For \(t=5\cdot3^b\), the complete semiprime part of \(Z(t)+B(t)\) can be organized without overlap:
1. Sum \(Z_D+N_D(O_D(1)+\eta_D J_D(1))\) over \(h_D=t\).
2. Sum \(N_D(O_D(t/h_D)+\eta_D J_D(t/h_D))\) over \(h_D<t\).

In the second sum, \(N_D=1\) exactly when both ramified valuations are even; otherwise the term vanishes. In the first sum, \(N_D=0\) strata are handled by the full Z table, while \(N_D=1\) strata are replaced by the rank-one \(W_D\) identity above. The divisor-lattice specialization evaluates every \(J_D(n)\) with \(n>1\): mixed \(n\) gives zero, and pure \(n=3^r\) or \(5\) gives the explicit \((3/D)\) or \((5/D)\) boundary symbol. Only \(J_D(1)\), together with the primitive Liouville parities \(O_D(n)\), remains unevaluated. This is a compact exact reduction of the entire semiprime contribution, not a proof of the required infinite cancellation.

## Verification and limits

The [independent reduced-form checker](../sims/audit_composite_excess30.py) computes \(H_D\) by enumerating reduced primitive positive-definite forms, then compares it with half-class formulas computed from Legendre and factorial residues. Local tests passed 192 semiprime and 224 triple fundamental discriminants. Additional exact checks passed 6,400 all-case Z weights, 20,000 \(M_D=1\) quartic weights, 2,048 two-bit residues, and 63,488 conductor-parity cases (including every odd rank divisor in the tested parameter ranges).

The [Lean module](../sims/CompositeExcess30.lean) checks the two-bit algebra, the both-even semiprime scalar normal forms, and the rank-one Z+B identity with trust=0. It does not formalize the analytic class-number inputs, the explicit \(K_D\) formula, the all-parity valuation table, or the infinite count. Run both with [test_composite_excess30.sh](../sims/test_composite_excess30.sh) after installing Lean 4.36.0-rc2. Python computations are finite diagnostics only.

The remaining problem is to control the unbounded sum of these local weights over exact-order semiprime fields, together with the primitive-Liouville B and triple C sectors, and then its cancellation against prime-fundamental contributions. No eventual parity, noncancellation, or disproof of the original Overpartition Question 1 is established here. No complete-solution count changes.
