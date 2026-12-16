# Unscoped zero-free exponential-series calculation

**Scope warning.** This note preserves a valid modulus calculation, but the theorem statement it was intended to address has not been identified in this dossier. It is not a counterexample to [the cardinal-spectrum multi-row theorem](multi-row-flip-rigidity-agent17.md): that theorem concerns multiplicities of subset-sum representations of positive summable sequences, whereas the calculation below concerns zeros of an exponential power series.

Let
\[
A=\mathbb N_0\setminus\{64\},\qquad
f_A(z)=\sum_{n\in A}\frac{z^n}{n!}
=e^z-\frac{z^{64}}{64!}.
\]
For every \(|z|\le4\),
\[
|e^z|=e^{\Re z}\ge e^{-4},\qquad
\left|\frac{z^{64}}{64!}\right|
\le\frac{4^{64}}{64!}<\frac1{81}<e^{-4}.
\]
Indeed, \(64!\ge32^{32}\) gives
\(4^{64}/64!\le2^{-32}<1/81\), and \(e<3\) gives \(1/81<e^{-4}\).
Thus \(f_A\) has no zeros on the closed disk \(|z|\le4\).

The strict factorial inequality is kernel-checked by [the Lean arithmetic certificate](CounterexampleK3D17.lean). This proves only the displayed zero-free fact. No claim about a zero-count theorem, a source problem, or Marchwicki–Żmija Problem 8.4 is made here. Keep this calculation separate until its intended statement and source are identified.
