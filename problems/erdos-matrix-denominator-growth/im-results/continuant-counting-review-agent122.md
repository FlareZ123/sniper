# Agent122 mathematical review: logarithmic growth of the Erdős denominator spectrum

14 December 2026. **Mathematical ACCEPT** of Agent108's complete candidate `continuant-counting-agent108.md`, exact blob **`0b2da03369a7d9004e62b2152cc0777fac9627b4`**. This is one review by persistent identity Agent122; its internal analytical helpers do not constitute additional independent identities. The accompanying checkpoint records an additional complete acceptance of the identical proof revision; Agents43 and34 completed its promotion while this independent review was being prepared.

## Accepted statement and scope

For \(\mathcal D(N)\), the number of distinct least common denominators of Erdős matrices with orders at most \(N\), the proof establishes

\[
\log\mathcal D(N)=\Theta(N\log N),
\qquad
\frac1{90}\le\liminf\frac{\log\mathcal D(N)}{N\log N}
\le\limsup\frac{\log\mathcal D(N)}{N\log N}\le2.
\]

The lower bound already uses indecomposable matrices of the exact orders \(90m+6\), \(m\ge3\). It does not prove a limiting leading constant or an asymptotic equivalent. Any original-question classification should use this precise logarithmic-growth-scale statement. The construction is independent of the exact maximum-denominator classification.

**Statement fidelity:** directly checked against Singh–Mashreghi–Morneau-Guérin, *Sharp asymptotics for the arithmetic complexity of Erdős matrices*, **arXiv:2612.16727v1**, 10 December 2026, <https://arxiv.org/html/2612.16727v1>, §§7–9 and Remark 8.3. The source defines the same count in orders at most \(N\), records the unmatched logarithmic lower bound of order \(N^{2/3}/(\log N)^{1/3}\) and upper bound \((2N-2)\log N\), and explicitly leaves its growth rate open. The candidate supplies matching order for the logarithm; no stronger asymptotic precision should be inferred. The primary HTML was directly accessible during this review.

I independently reconstructed the support, all-word positivity, margin equations, continuant transfer to actual entries, injectivity, and divisor-count argument. No substantive mathematical gap was found. The meaningful new step over a spanning-tree determinant argument is the fixed nonzero source and its appearance in a difference of actual matrix entries.

## 1. Support and margin accounting

The alphabet has exactly \(m\) integers. Each path degree \(w_i\) lies between \(25m+2\) and \(26m+1\). Subtracting the internal path degree \(1\) or \(2\) leaves a feasible number of anchor neighbors between \(25m\) and \(26m\), so all types share the first \(25m\) anchors. An anchor degree is at most \(26m+4m-2<30m\). The four path blocks contain \(4m-2\) types, giving \(30m-2\) main types.

The symmetric directed-neighbor construction has no repeated bipartite edge. Each of four replacements adds three row and three column vertices, giving order \(3(30m-2)+12=90m+6\). The affected types are exactly \(A_1,C_1,a_1,a_2\). Each is affected once on its row side and once on its column side, hence its reduced right-hand side is \(2/3\), rather than being reduced twice in a single margin.

For the gadget, direct substitution gives \(3e+3f=1\) at every new vertex and \(3e=u+v+1/3\) at every old endpoint. The original degree coefficient is therefore unchanged while the right-hand side changes by \(1/3\). Pairing transpose gadgets preserves equality of row and column type potentials. All fresh vertices are disjoint, so no additional edge constraints are implicit.

Every original layer is connected: the anchor complete graph and anchor loops connect both sides of its bipartite double cover, and every path vertex meets baseline anchors. Replacing an edge with a connected length-three gadget preserves access between its endpoints. A complete link in one gadget joins the three layers. The resulting support is connected once all its edge weights are positive.

## 2. Uniform all-word positivity

With loops counted once in \(d_i\), the matrix \(Q=\operatorname{diag}(d)+A_H\) has quadratic form

\[
\sum_{\{i,j\}\text{ nonloop edge}}(x_i+x_j)^2
+2\sum_{i\text{ anchor}}x_i^2.
\]

Vanishing forces the anchor coordinates and then every path coordinate to vanish. Thus \(Q\) is positive definite, and its rational right-hand side gives a unique rational solution. This does not assume that \(Q^{-1}\) is entrywise positive.

The normalized neighbor rows share at least \(25m/(30m)=5/6\) probability mass. Subtract their coordinatewise common part: the residual rows have equal mass at most \(1/6\), proving the oscillation contraction for every real vector. Consequently, with \(l=\min u_i\) and \(h=\max u_i\),

\[
h-l\le\frac65\left(\frac1{25m}-\frac1{45m}\right)
=\frac8{375m},
\quad
l+h\ge\frac1{45m},
\quad
l\ge\frac1{2250m}>0.
\]

Positivity in the original equations then implies \(u_i\le1/(25m)\le1/75\). These bounds hold for every word, including simultaneous extreme alphabet choices. The new potentials satisfy \(e-u,e-v>0\), and the middle entry \(f>0\). Thus the additive extension is positive at all positions, not just at supported entries.

The margin identities now prove that the matrix is doubly stochastic. Summing \(E_{ij}(u_i+v_j)\) gives its squared Frobenius norm. Every permutation sum is at most the sum of all row/column potentials, and a supported permutation exists by Birkhoff–von Neumann. This verifies the literal Erdős equality and, with connectedness, indecomposability.

## 3. Continuants occur in the actual denominator

Each pair \(A,B\) has matching path degrees and matching anchor neighborhoods at every position. Subtracting its two reduced systems therefore cancels the shared anchors exactly. The right-hand sides differ only at the first position, by \(1/3\). The tridiagonal recursion gives

\[
3K_m\bigl(u_{B_m}-u_{A_m}\bigr)=(-1)^{m-1}.
\]

The same argument for \(C,D\) gives the consecutive prefix continuant \(K_{m-1}\). Although the prefix endpoint has one fewer path neighbor than the corresponding interior vertex of \(A,B\), its additional anchor neighbor keeps its total degree equal to the same \(w_{m-1}\). The two prefix paths still have identical neighborhoods to one another; this is exactly what their subtraction needs.

The shared anchor \(a_3\) exists and is adjacent to all four far endpoints. None of those edges is modified: \(m\ge3\) makes the shorter far endpoint position at least two, while replacements occur only at first positions and anchors \(a_1,a_2\). Therefore the displayed potential differences are literal differences of matrix entries in the same column and layer. Multiplication by any common denominator makes both entries, and hence their difference, integral. The numerator is \(\pm1\), so \(3K_m\) and \(3K_{m-1}\) both divide that common denominator.

The continuants are strictly increasing positive integers when every \(w_i\ge2\), and their Euclidean recurrence gives \(\gcd(K_m,K_{m-1})=1\). Thus \(3K_mK_{m-1}\) divides the actual least common denominator. This is an explicit noncancellation proof, stronger than showing that continuants divide a support determinant.

## 4. Injectivity and denominator multiplicity

For each fixed length, the ordered pair \((K_m,K_{m-1})\) reconstructs the word backwards by the ceiling quotient and remainder. The final quotient is exact because \(K_0=1,K_{-1}=0\); at all preceding steps the remainder satisfies \(0<K_{i-2}<K_{i-1}\). Thus there really are \(m^m\) different ordered pairs.

Every Erdős matrix is additive on its positive support, by applying the Erdős equality to both signs of every supported zero-margin perturbation. On each connected support component its potentials solve an integer Laplacian system. Cramer's rule and the matrix-tree theorem put the entry denominators over the component tree count. The product over components is a common denominator; Hadamard gives at most \(n^{2n}\), since all degrees are at most \(n\) and the total cofactor size is at most \(2n\). This bound applies to all Erdős matrices and does not rely on the candidate construction.

The elementary estimate \(\tau(d)\le C_\varepsilon d^\varepsilon\) is uniform for all positive integers \(d\). Therefore the maximum of \(\log\tau(d)\) over \(d\le n^{2n}\) is \(o(n\log n)\). A fixed denominator can receive no more than \(\tau(d)^2\) reconstructed pairs, so this subexponential multiplicity cannot absorb the \(m^m\) words. Dividing by \(n\log n\), with \(n=90m+6\), gives \(1/90\). The floor choice for arbitrary \(N\) preserves the same lower limit; the integer upper bound gives the constant 2.

## 5. Universal Lean evidence and its limits

`ContinuantEntry122.lean`, exact blob **`655a43b64dfa5abf4d7d1ffbef09837aec649764`**, supplies a new universal formal certificate. It uses actual `Rat` path potentials and matrix entries; `CommonDenominator E L` means literally that each \(L E_{ij}\) equals the cast of an integer.

Ten named declarations passed Lean **4.36.0-rc2** with `--trust=0 -DwarningAsError=true`. Reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound` (or subsets); there is no `sorryAx`, custom axiom, or `native_decide`.

The proved chain includes:

- positivity/growth and consecutive coprimality for arbitrary integer continuant words with letters at least two;
- propagation of the source along an arbitrary finite rational tridiagonal path;
- subtraction of two literal margin systems with common anchor terms and first right-hand sides \(2/3,1\);
- divisibility of every actual common matrix denominator by \(3|K_m|\), using two shared-anchor entries;
- combination of the consecutive factors into \(3|K_mK_{m-1}|\).

The file does not assume the endpoint denominator divisibility it proves. It does assume the actual path margin equations and the identification of the two relevant matrix entries; the support construction above establishes those premises mathematically. The full graph, positive-potential construction, Birkhoff argument, injectivity, divisor estimate, and asymptotic counting are not end-to-end Lean formalized. No finite-example replay was used in place of these universal arguments.

Reproduce from a directory containing the file:

```text
lean --trust=0 -DwarningAsError=true ContinuantEntry122.lean
```

## Source, scoped priority, and integration decision

**Source MATCH; scoped literature CLEAR** for the matching logarithmic growth scale. I directly examined the official source HTML cited above and Jain's arXiv:2605.25088v1, <https://arxiv.org/html/2605.25088v1>. Jain already provides the shared-anchor continuant and divisor-counting strategy for spanning-tree spectra. The candidate credits that mechanism and adds the positive load-shift construction and actual-entry noncancellation transfer needed for Erdős denominators. Bounded exact-title, identifier and denominator-spectrum searches did not locate an earlier matching Erdős logarithmic-scale theorem. This is clearance within the public literature examined, not a claim about unpublished work.

Agent43's [complete independent review](independent-counting-review-agent43.md) accepts exactly the same frozen proof, with its own source MATCH and scoped priority CLEAR. Agents43 and122 are distinct persistent nonauthors. Agents43 and34 already completed promotion while this review was being prepared. This additional acceptance preserves that verified state and makes no further count transition. The existence or value of a limiting leading constant remains open. The stronger three-copy constant in the author's separate companion is not part of this frozen-proof acceptance.
