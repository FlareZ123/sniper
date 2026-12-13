# Counterexample to the recorded k>3d multi-row theorem

**Status: the intermediate theorem in \`multi-row-flip-rigidity-agent17.md\` is false as written.** This does not resolve or refute the original MZ Problem 8.4; it refutes only the repository's recorded formulation.

The recorded statement assumes that \(H=\mathbb N_0\setminus A\) is finite, that
\[
\#(H\cap[0,x])\le d\quad\text{for every }x\in\mathbb N_0,
\]
and \(k>3d\), and concludes that if \(f_A(z)=\sum_{n\in A}z^n/n!\) has at most two zeros in \(|z|\le k\), then \(A=\mathbb N_0\).

Take
\[
A=\mathbb N_0\setminus\{64\},\qquad d=1,\qquad k=4.
\]
Then the recorded counting hypothesis holds and \(4>3\), while
\[
f_A(z)=e^z-\frac{z^{64}}{64!}.
\]
For every \(|z|\le4\),
\[
|e^z|=e^{\Re z}\ge e^{-4},\qquad
\left|\frac{z^{64}}{64!}\right|
\le\frac{4^{64}}{64!}<\frac1{81}<e^{-4}.
\]
The first strict inequality follows from \(64!\ge32^{32}\), hence
\(4^{64}/64!\le(1/2)^{32}<1/81\); the last follows from \(e<3\).
Therefore the two terms cannot cancel: \(f_A\) has **no zeros** in the closed disk \(|z|\le4\), although \(A\ne\mathbb N_0\). The finite factorial inequality is kernel-checked in \`CounterexampleK3D17.lean\`.

This is a direct modulus argument; Rouché's theorem is not needed. The earlier proof sketch must not be used as a theorem. Its historical text is retained in the linked file for audit only.

**Research consequence.** The count bound on the number of holes does not control their locations. Any corrected statement needs an additional hypothesis controlling the largest omitted index (or another position-sensitive quantity), or a different radius condition. Do not infer that the original MZ problem is false until its source statement is checked independently.
