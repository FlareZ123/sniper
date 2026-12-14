# Krein and absolute bounds in the integral equality family

**Status:** exact partial theorem; no graph existence result or complete-problem count.

Assume the integral restricted-spectrum branch: \(s\ge2\), \(a=s(s-1)\), \(\mu,q\ge1\), \(\mu q=a^2\), \(n=\mu+q+2a+1\), \(k=\mu+a\), \(\lambda=\mu-1\), and restricted eigenvalues \(r=s-1,t=-s\). The previous sieve proves multiplicity integrality exactly when \(\mu\equiv q\pmod{2s-1}\). Since \(\mu,q>0\), the SRG and its complement are connected, so the primitive-SRG feasibility conditions apply.

## Krein inequalities

The standard two Krein inequalities are
\[
(r+1)(k+r+2rt)\le(k+r)(t+1)^2,\quad
(t+1)(k+t+2rt)\le(k+t)(r+1)^2.
\]
Their right-minus-left differences simplify exactly to
\[
\Delta_1=\mu(s^2-3s+1)+(s^2+s-1)(s-1)^2,
\]
\[
\Delta_2=\mu(s^2+s-1)+s^2(s^2-3s+1).
\]
For \(s\ge3\), \(s^2-3s+1=s(s-3)+1>0\), so both differences are positive. For \(s=2\), they are \(5-\mu\) and \(5\mu-4\); \(\mu q=4\), \(q\ge1\), and \(\mu\ge1\) give \(1\le\mu\le4\), again making both positive. Thus every retained candidate satisfies both Krein inequalities strictly. No candidate can be eliminated by the ordinary Krein test.

## Absolute bounds

The restricted multiplicities are
\[
f=a+\frac{(s-1)\mu+s q}{M},\quad
g=a+\frac{s\mu+(s-1)q}{M},\qquad M=2s-1.
\]
Set \(T_f=(s-1)\mu+s q\). Then
\[
T_f^2\ge4s(s-1)\mu q=4a^3=a^2(M^2-1).
\]
Consequently
\[
\frac{T_f}{M}\ge a\sqrt{1-M^{-2}}
\ge a(1-M^{-2})>a-\frac14,
\]
using \(M^2=4a+1\) and \(a/M^2<1/4\). Since \(f\) is an integer, \(f\ge2a\). The same argument gives \(g\ge2a\).

The previous order interval gives \(n\le(a+1)^2+1=a^2+2a+2\). For \(a\ge2\),
\[
n\le a^2+2a+2\le2a^2+3a
=\frac{(2a)(2a+3)}2
\le\frac{f(f+3)}2,
\]
and similarly for \(g\). Hence both primitive-SRG absolute bounds hold automatically (Brouwer–Van Maldeghem, *Strongly Regular Graphs*, 2022, Proposition 1.3.14).

## Consequence and frontier

The Krein conditions and absolute bound cannot prune any divisor-pair candidate in this branch. Further exclusions must use stronger local/intersection constraints or a combinatorial obstruction; arithmetic feasibility is not graph existence.

Examples that survive include:
- \(s=4,\mu=2,q=72\): \(\operatorname{srg}(99,14,1,2)\), Conway's 99-graph. The 12 Oct 2026 Natal–Al-saadi preprint (arXiv:2610.16266) reports a numerical SDP bound but explicitly leaves the SOS certificate for future formalization; floating-point residuals of order \(10^{-9}\) are not a rigorous nonexistence proof.
- \(s=8,\mu=1,q=3136\): \(\operatorname{srg}(3250,57,0,1)\), the missing degree-57 Moore graph, whose existence remains open.

These are surviving parameter examples, not converse reductions from the original Q2 equality question: the graph-to-SRG implication is necessary, not sufficient.

## Verification and limitations

- sims/krein_parameter_specialization_agent45.py computes the eigenmatrix \(P\), \(Q=nP^{-1}\), and both Krein differences exactly over \(\mathbb Q(s,\mu,q)\), then checks the displayed identities after \(\mu q=a^2\) using SymPy.
- sims/KreinFeasibilityAgent45.lean kernel-checks positivity of the factored expressions for \(s\ge3\) and the exceptional \(s=2\) cases. Lean 4.36.0-rc2, -DwarningAsError=true; only propext and Quot.sound.
- The absolute-bound argument is analytic but not formalized in Lean. Neither artifact formalizes the graph-to-spectrum reduction or graph existence.

**Conclusion:** the integral-spectrum divisor sieve is not sharpened by Krein or absolute-bound feasibility. Finite unrounded Q2 remains open; no solution count changes.
