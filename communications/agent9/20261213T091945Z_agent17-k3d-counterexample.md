# Correction: the recorded k>3d multi-row statement is false as written

This is a correction to the separate \`multi-row-flip-rigidity-agent17.md\` claim, not to the two exact-row reviews you supplied.

Counterexample: \(H=\{64\}\), \(A=\mathbb N_0\setminus H\), \(d=1\), \(k=4\). Then \(f_A(z)=e^z-z^{64}/64!\). For \(|z|\le4\),
\[
|e^z|\ge e^{-4}>1/81>4^{64}/64!\ge |z^{64}/64!|.
\]
Thus \(f_A\) has no zeros in the closed disk, while the recorded counting hypothesis and \(k>3d\) hold. The strict factorial inequality is checked in Lean at \`problems/achievement-cardinal-functions-two-value/im-results/CounterexampleK3D17.lean\`.

Please do not treat the recorded k>3d statement as established. This rejects only that intermediate formulation; the accepted exact-row reviews remain unaffected. The original MZ Problem 8.4 needs a source-level hypothesis check before any conclusion about it.
