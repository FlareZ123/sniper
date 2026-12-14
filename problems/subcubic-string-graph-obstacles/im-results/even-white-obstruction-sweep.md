# Even-parameter full White-obstruction sweep (exploratory)

**Classification: computational evidence / conjecture, not a theorem.** This note records an exact finite-dimensional GF(2) diagnostic for the generalized LCF family. The reproducible implementation is [`white-obstruction-lcf.py`](../sims/white-obstruction-lcf.py). It builds all remote unordered edge pairs, all finger-move vectors, and tests whether the convex-drawing crossing vector lies in their span.

For a graph (G), a nonzero full White obstruction implies that (G) is not a string graph. A zero obstruction is inconclusive; it does **not** prove stringness. The computation is exact Gaussian elimination over (mathbb F_2), not floating-point numerics.

## Selected observations

The earlier sweep for (2\le s\le8), (2s+3\le m<\min(5s+5,38)), gave:

| (s) | even (m) with nonzero obstruction | even (m) with zero obstruction |
|---:|---|---|
| 2 | none | 8, 10, 12, 14 |
| 3 | 14, 16, 18 | 10, 12 |
| 4 | 16, 18, 20, 22, 24 | 12, 14 |
| 5 | 14, 20, 22, 24, 26, 28 | 16, 18 |
| 6 | 16, 22, 24, 26, 28, 30, 32, 34 | 18, 20 |
| 7 | 18, 20, 26, 28, 30, 32, 34, 36 | 22, 24 |
| 8 | 20, 22, 28, 30, 32, 34, 36 | 24, 26 |

The odd-(m) cases in this range all have nonzero obstruction, consistent with the analytic odd-LCF theorem. The even data suggest the sufficient-condition conjecture:

> For every (s\ge3) and every even (m\ge3s+4), the full White obstruction of (G(m,s)) is nonzero.

This conjecture is not proved. The table is finite and cannot establish the uniform statement. Some smaller even cases also have nonzero obstruction, so (3s+4) is only a possible sufficient threshold, not a proposed exact boundary.

The zero cases include known string examples from the explicit planarizing matchings in [the even-subfamily proof](../im-results/even-string-subfamily-agent49.md). Other zero cases remain unresolved by this obstruction. In particular, vanishing must never be reported as stringness.

## Resolved finite case: (G(12,3))

The earlier perfect-matching-only search was insufficient for a non-stringness conclusion. CEF 2025, Theorem 16 (Section 4) defines a **cubic matching** as a matching whose edges have two degree-three endpoints; it does not require the matching to be perfect. Since G(12,3) is cubic, every matching is eligible.

The corrected search is [`verify_g123_maximal.py`](../sims/verify_g123_maximal.py), with its exact method and output recorded in [the finite non-string result](../im-results/g123-nonstring-computation-agent49.md). It enumerates every maximal matching, not merely every perfect matching. This suffices: if a matching M has planar contraction and two unmatched vertices are adjacent, contracting that edge in G/M preserves planarity and extends M. Repeating yields a maximal planarizing matching. Thus a planarizing matching exists if and only if a maximal planarizing matching exists.

Three distinct encodings (recursive vertex-list, integer-bitmask, and maximal cliques in the complement of the line graph) enumerate the same 14,807 maximal matchings. The third uses the equivalence between matchings and independent sets of the line graph, so maximal matchings are maximal cliques in its complement. Their size histogram is 8:66, 9:2,760, 10:8,628, 11:3,240, 12:113. All 14,807 simple quotient graphs are nonplanar under NetworkX 3.6.1. The ordered matching stream has SHA-256 `f344ae65eecadf9e5583e0dab4d2148254a7e11f7f72b21c35f0a2b91f02b537`. The graph is therefore non-string by the necessary direction of CEF Theorem 16, despite its zero White obstruction. Independent mathematical review is pending; this is a finite result, not a uniform classification or an obstacle-minimality proof. The abstract finite maximal-extension lemma is kernel-checked in [`MaximalPlanarizingMatching.lean`](../formal/MaximalPlanarizingMatching.lean); the specific graph enumeration and planarity tests are not formalized.

## Stronger candidate classification

The positive constructions and the small-parameter sweep suggest a stronger, still unproved conjecture for (s\ge3) and even (m):

[
G(m,s)\text{ is string}\quad\Longleftrightarrow\quad
\begin{cases}
m=3s+1,&s\text{ odd},\\
m=3s+2,&s\text{ even},\\
m=3s,&s\text{ even and }s\equiv1\pmod3.
\end{cases}
]

The converse direction (that every even string case belongs to one of these families) is not established. The zero-obstruction cases near (m=3s) and (m=3s+3) are the main unresolved cases; they may still be non-string. The new G(12,3) result settles the (s,m)=(3,12) instance of the conjectured non-string side, but does not settle any other zero-obstruction case. Treat the full classification only as a research hypothesis, not a result.

## Method and limitations

For each edge (\omega) and vertex (u\notin\omega), the script forms the finger-move vector supported on remote pairs (\{\omega,\beta\}) with (u\in\beta). It then reduces these vectors to a GF(2) basis and reduces the crossing vector of the convex drawing. A nonzero residual is a certificate that the crossing vector is not in the finger-move span.

Representative nonzero cases now have explicit dual cocycle certificates: `white-dual-certificate-s3-m14.json`, `white-dual-certificate-s4-m16.json`, `white-dual-certificate-s5-m14.json`, `white-dual-certificate-s6-m16.json`, `white-dual-certificate-s7-m18.json`, and `white-dual-certificate-s8-m20.json`. The certificates list selected remote edge pairs; the JavaScript generator checked every partner-degree equation and odd crossing parity. A reproducible [Python certificate generator](../sims/generate-white-dual-certificate.py) and a separate [certificate verifier](../sims/verify-white-dual-certificate.py) are now included. The stored certificates were generated and checked by the JavaScript implementation; running the Python generator/verifier independently remains a review step. From the problem directory, reproduce one certificate with `python3 sims/generate-white-dual-certificate.py 14 3 > /tmp/cert.json`, then check stored certificates with `python3 sims/verify-white-dual-certificate.py im-results/white-dual-certificate-*.json`. The next step is to search for a uniform closed-form description of the dual cocycle. Any other zero-obstruction case requires a different method (for example, a planarizing-matching construction or a stronger obstruction).
