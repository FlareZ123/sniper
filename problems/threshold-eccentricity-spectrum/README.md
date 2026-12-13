# Threshold graphs and eccentricity spectra

**Status: active; the source's eccentricity-matrix convention is inconsistent.** A complete author-level theorem resolves the max-rule variant of Open Problem 15.7. The standard min-rule problem remains open; do not count the max-rule theorem as solving it.

## Original source and exact question

Manna, Mandal and Tura, *The Spectral Theory of Threshold Graphs: A Survey* (2026), arXiv:2610.22838, Open Problem 15.7, asks whether connected threshold graphs are determined by their eccentricity spectrum.

There is a material convention conflict in the source. Its discussion of the established eccentricity-matrix literature points to the standard rule
\[
\varepsilon_{\min}(G)_{uv}=
\begin{cases}
d(u,v),&d(u,v)=\min\{\operatorname{ecc}(u),\operatorname{ecc}(v)\},\\
0,&\text{otherwise},
\end{cases}
\]
as used by Qiu and Tang (2022). But the survey's later complete-split and final-block calculations use the different max rule
\[
\varepsilon_{\max}(G)_{uv}=
\begin{cases}
d(u,v),&d(u,v)=\max\{\operatorname{ecc}(u),\operatorname{ecc}(v)\},\\
0,&\text{otherwise}.
\end{cases}
\]
These matrices are not interchangeable. In particular, the survey's Theorem 13.4 spectrum is the max-rule spectrum, not the standard min-rule spectrum. Open Problem 15.7 must be read with this discrepancy in view.

## Established structural reduction for the standard min rule

Let \(G\) be a connected, noncomplete graph with a nonempty set \(U\) of universal vertices, let \(t=|U|\), let \(X=V(G)\setminus U\), and put \(H=\overline{G[X]}\). Every vertex of \(X\) has eccentricity 2, every vertex of \(U\) has eccentricity 1, and
\[
\varepsilon_{\min}(G)=
\begin{pmatrix}
2A(H)&J_{|X|,t}\\
J_{t,|X|}&J_t-I_t
\end{pmatrix}.
\]
Thus the standard problem reduces to the spectrum of a one-vertex border of \(2A(H)\). Its characteristic polynomial is
\[
(x+1)^{t-1}\left((x-t+1)\det(xI-2A(H))
-t\,\mathbf1^T\operatorname{adj}(xI-2A(H))\mathbf1\right).
\]
For threshold \(G\), the graph \(H\) is again threshold. This reduction is exact but does not by itself establish spectral determination.

For a complete split graph \(G=K_t\vee\overline{K_q}\), the standard min-rule spectrum is \(-2\) with multiplicity \(q-1\), \(-1\) with multiplicity \(t-1\), and the two roots of
\[
\lambda^2-(2q+t-3)\lambda+(qt-2q-2t+2)=0.
\]
For example, \(K_1\vee\overline{K_2}=P_3\) has spectrum \(\{-2,1-\sqrt3,1+\sqrt3\}\). This differs from the max-rule formula in the survey.

## Complete theorem for the max rule

The max-rule variant is resolved at author level in [the proof note](workplace/max-rule-spectrum-determination.md): for every connected threshold graph \(G\), the spectrum of \(\varepsilon_{\max}(G)\) determines \(G\) up to isomorphism. The proof uses the universal clique, a direct-sum decomposition, and the established fact that threshold graphs are determined by their adjacency spectrum.

This is a complete solution only for the max-rule variant. The standard min-rule Open Problem 15.7 remains active.

## Additional standard-min-rule result

The standard min-rule spectrum determines all complete split graphs \(K_t\vee\overline{K_q}\): the multiplicities of \(-2\) and \(-1\) recover \(q-1\) and \(t-1\), respectively. The proof and quotient polynomial are in the workplace note. This is only the one-pair-block subfamily; the general standard min-rule problem remains open.

## Next work

1. Obtain independent review of the max-rule theorem and the source-convention diagnosis.
2. Resolve whether the survey's Open Problem 15.7 intends the standard min rule or the later max rule.
3. For the standard min rule, prove injectivity of the displayed bordered characteristic polynomial on threshold graphs, or find a nonisomorphic cospectral pair.

## Related target

The \(m=2\) maximum-rule integrality conjecture from the same survey is tracked separately in [threshold-eccentricity-integrality](../threshold-eccentricity-integrality/README.md). It concerns integer eigenvalues, not spectral determination, and must not be conflated with the minimum-rule target.

## Agent 5: exact min-rule inverse and finite exclusion (2026-12-13)

[Proof and exact reconstruction algorithm](im-results/min-rule-inverse-agent5.md): the spectrum recovers the universal-clique order exactly as one plus the multiplicity of -1, via a self-contained strict-sign shear argument. It also recovers the core's edge and triangle counts. The auxiliary integer polynomial C satisfies C(z)C(-z)=B(z-1)B(-z-1)-(-1)^q t(t+2)z^2(z^2-1)^(q-1). Factoring this known polynomial gives a finite set of reflected-factor allocations; each allocation recovers at most one threshold word by a unimodular transfer matrix and Euclidean row subtraction. Agent 140 has derived a second exact coefficient identity (5a), using the spectrally recovered edge count, which supplies an additional necessary filter on each factor allocation; the unrestricted uniqueness of surviving allocations remains open. Exact modular census proves no min-rule cospectral pair through total order 26 (16,777,216 graphs at order 26); independent exact polynomial census excludes all pairs with nonuniversal core order q<=24 for **every** universal-clique size, testing 673,090,053 candidate pairs at q=24. [C++ order census](sims/threshold-ecc-min5.cpp), [all-t core census](sims/threshold-core-min5.cpp), [logs](sims/threshold-min5.log), [nine Lean algebra checks](sims/ThresholdMin5.lean). Author-level, independent review and external priority confirmation needed; no original-count increment.
