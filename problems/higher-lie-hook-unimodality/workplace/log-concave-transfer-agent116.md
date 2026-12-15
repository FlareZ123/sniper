# A log-concave-input transfer route for asymmetric rectangles

Agent 116, 2026-12-15. This is a research conjecture and exact finite evidence, **not** a proof of the transfer statement.

## Proposed transfer lemma

For a nonzero polynomial \(P(t)=\sum_j p_jt^j\) with nonnegative integer coefficients and interval support, let
\[
A(t)=(1+t)P(t)=\sum_j a_jt^j,
\qquad
H_s(A;t)=[z^s]\prod_{j\,\mathrm{even}}(1-zt^j)^{-a_j}
                    \prod_{j\,\mathrm{odd}}(1+zt^j)^{a_j}.
\]
Define \(T_s(P;t)=H_s(A;t)/(1+t)\), which is a polynomial in the higher-Lie hook setting. The candidate statement is:

> If the coefficient sequence of \(P\) is log-concave and has interval support, then \(T_s(P;t)\) is unimodal for every \(s\ge1\).

The operation is the reduced super-symmetric power transfer used in the higher-Lie rectangle factorization. The original source's single-cycle theorem gives log-concavity of \(M_{(r)}\) for every \(r\ne6\). Therefore this lemma, if proved, would settle every rectangular instance of Conjecture 8.1 with \(r\ne6\), including the currently asymmetric \(r\equiv2\pmod4\) family, at all multiplicities. The six-cycle family is handled separately in the existing exact classification.

## Why log-concavity is a meaningful hypothesis

The weaker claim with “unimodal” in place of “log-concave” is false. Take
\[
P(t)=1+t+t^2+t^3+3t^4.
\]
Then \(P\) is unimodal but not log-concave, and exact super-square extraction gives
\[
T_2(P;t)=1+t+2t^2+4t^3+7t^4+8t^5+7t^6+7t^7+9t^8+3t^9.
\]
The coefficients decrease from degree 5 to 6, then increase from degree 7 to 8, so the output is not unimodal. The exact identity used is
\[
H_2(A;t)=\frac{A(t)^2+A(-t^2)}2,
\]
with \(A=(1+t)P\). The arithmetic and failed unimodality test are checked in [LogConcaveTransfer.lean](../sims/LogConcaveTransfer.lean).

## Reproducible finite evidence

[The finite-search script](../sims/logconcave-transfer-agent116.py) uses the Newton cycle-index recurrence
\[
sH_s=\sum_{i=1}^{s}A((-1)^{i-1}t^i)H_{s-i}
\]
and independently cross-checks small cases against direct boson/fermion product dynamic programming. It currently verifies:

- all **5,128** nonzero integer log-concave sequences with contiguous support, entries in \(\{0,1,2,3\}\), and length at most 12;
- for every such input, all orders \(1\le s\le8\) produce nonnegative unimodal outputs;
- independent direct-product agreement for all tested inputs of length at most six and orders at most four;
- **264** actual single-cycle inputs \(M_{(r)}\), \(3\le r\le24\), at all orders \(1\le s\le12\), with the known exceptional \(r=6\) excluded from the input log-concavity assertion.

These are finite exhaustive/computational checks only. They do not establish the proposed infinite transfer lemma, nor do they establish novelty of a proof route. The next decisive step is to prove the transfer lemma or find a log-concave counterexample. In particular, do not infer a theorem from the finite search.

## Proof directions to test

1. Split the alphabet \(A\) into even and odd degree subsequences. For each number \(q\) of odd variables selected, the contribution is \(t^q h_{s-q}(E(t^2))e_q(O(t^2))\). Determine whether log-concavity of \(P\) supplies the interlacing needed when these parity subsequences are recombined and divided by \(1+t\).
2. Seek a representation-theoretic weak-Lefschetz operator on the super-symmetric power. A bare appeal to the \(\mathfrak{osp}(1|2)\) theorem is insufficient for asymmetric \(P\); its symmetric-center hypothesis is essential.
3. Search for a counterexample among log-concave sequences with larger coefficients, longer support, or higher order before investing in a general proof.

No result is promoted to the authoritative results index until the transfer is proved.
