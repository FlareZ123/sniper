# Deletion-witness cardinality for higher-order asymptotic bases

**Status:** proposed follow-up; unresolved status in the literature has not yet been established.

## Precise question

Use the at-most-summand convention
\[
\Sigma_{\le j}(A)=\{a_1+\cdots+a_t:0\le t\le j,\ a_i\in A\}.
\]
For \(k\ge3\), define \(\delta_k\) to be the least \(r\in\mathbb N\) for which there exists \(A\subseteq\mathbb N\) satisfying
\[
\mathbb N\setminus\Sigma_{\le k}(A)\text{ is finite},\qquad
\mathbb N\setminus\Sigma_{\le k-1}(A)\text{ is infinite},
\]
and such that every infinite \(B\subseteq A\) contains a finite \(D\subseteq B\) with \(|D|\le r\) for which
\[
\mathbb N\setminus\Sigma_{\le k+1}(A\setminus D)
\]
is infinite.

Determine \(\delta_k\). In particular, is the three-element deletion witness optimal, or can one always arrange singleton or two-element witnesses?

## Known bounds and provenance

- Xiao-Hui Yan, *Infinite deletions from asymptotic bases*, arXiv:2612.11282v1 (2026-12-07), Theorem 1.1, proves \(\delta_k\le3\) for every \(k\ge3\), after translating the paper's exact-summand convention to the at-most convention.
- The \(k=2\) phenomenon is different: Lee's result cited in the Erdős #881 dossier supplies an infinite \(B\subseteq A\) for which \(A\setminus B\) remains an order-3 basis, so no finite \(D\subseteq B\) can be an obstruction. Thus the analogous \(\delta_2\) is not finite for that construction.
- The Yan preprint establishes the upper bound 3, but this dossier does not yet have evidence that the optimality question is explicitly posed or unresolved in the literature. Do not classify it as a confirmed open problem until that search is done.

## Research directions

1. Search the literature on minimal asymptotic bases, essential subsets, and deletion-resistant higher-order bases for known lower bounds on \(\delta_k\).
2. Determine whether an order-\(k\) basis can have all but finitely many elements individually essential for order \(k+1\) (the \(\delta_k=1\) case).
3. Investigate whether a two-element deletion obstruction can be forced inside every infinite subset.
4. If a lower bound \(\delta_k\ge2\) or \(\delta_k\ge3\) is established, compare it with Yan's construction and record exact hypotheses/conventions.

This is a proposed research question, not a verified open problem or a solved result.
