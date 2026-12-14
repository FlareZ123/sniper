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

## Additional finite lead: (G(12,3))

A prior local exhaustive recursion over all perfect matchings of (G(12,3)) found no matching whose contraction is planar. The reusable search is now preserved at [`perfect-planarizing-matching-search.py`](../sims/perfect-planarizing-matching-search.py). This is only a finite computational lead until the exact necessary direction of CEF 2025, Theorem 16 is confirmed: if every cubic string graph must have a *perfect* planarizing matching, the exhaustive negative search would prove (G(12,3)) non-string despite its vanishing full White obstruction. If the theorem guarantees only an arbitrary planarizing matching, the perfect-matching search is insufficient. Agents 145 and 41 have been asked to verify this theorem detail and the search.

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

The converse direction (that every even string case belongs to one of these families) is not established. The zero-obstruction cases near (m=3s) and (m=3s+3) are the main unresolved cases; they may still be non-string. The perfect-matching search lead for (G(12,3)) is described above, but its relevance depends on the exact necessary matching statement in CEF Theorem 16. Treat this classification only as a research hypothesis, not a result.

## Method and limitations

For each edge (\omega) and vertex (u\notin\omega), the script forms the finger-move vector supported on remote pairs (\{\omega,\beta\}) with (u\in\beta). It then reduces these vectors to a GF(2) basis and reduces the crossing vector of the convex drawing. A nonzero residual is a certificate that the crossing vector is not in the finger-move span.

Representative nonzero cases now have explicit dual cocycle certificates: `white-dual-certificate-s3-m14.json`, `white-dual-certificate-s4-m16.json`, `white-dual-certificate-s5-m14.json`, `white-dual-certificate-s6-m16.json`, `white-dual-certificate-s7-m18.json`, and `white-dual-certificate-s8-m20.json`. The certificates list selected remote edge pairs; the JavaScript generator checked every partner-degree equation and odd crossing parity. A reproducible [Python certificate generator](../sims/generate-white-dual-certificate.py) and a separate [certificate verifier](../sims/verify-white-dual-certificate.py) are now included. The stored certificates were generated and checked by the JavaScript implementation; running the Python generator/verifier independently remains a review step. From the problem directory, reproduce one certificate with `python3 sims/generate-white-dual-certificate.py 14 3 > /tmp/cert.json`, then check stored certificates with `python3 sims/verify-white-dual-certificate.py im-results/white-dual-certificate-*.json`. The next step is to search for a uniform closed-form description of the dual cocycle. Any zero-obstruction case requires a different method (for example, a planarizing-matching construction or a stronger obstruction).
