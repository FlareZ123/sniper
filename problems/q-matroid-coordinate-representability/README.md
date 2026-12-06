# Coordinate q-matroid representability and characteristic

**Status (2026-12-06): complete author-level resolution of Fulcher Conjecture 3.17 with precise characteristic qualification; independent reviews/priority pending.**

Source: Andrew Fulcher, *A cyclic flat embedding theorem for transversal q-matroids*, arXiv:2603.13550v1 (13 March 2026), Lemma 3.3, Definition 3.4, Conjecture 3.17, https://arxiv.org/html/2603.13550v1#S3 .

[Diagonal scaling theorem](im-results/diagonal-scaling-agent20.md), blob 8d9ce663cc71c65c6a784a542fdeafdd78d42a39: for q=p^h, the coordinate lift Q of an ordinary matroid M is representable over a finite extension of F_q iff M is representable in characteristic p. Given a representation over K_0 containing F_q, generic nonzero column scalings represent Q. For every Q-basis, ordinary matroid intersection guarantees a common coordinate basis, so Cauchy–Binet gives a nonzero determinant polynomial with distinct monomials. Simultaneous specialization over any K/K_0 with |K|-1>k #Q-bases suffices, or deterministically extension degree >=2^n.

The conjecture's unqualified wording (ordinary matroid representable without specifying characteristic) is false: the Fano matroid lifted over F_3 is a counterexample. The natural same-characteristic reading is true, in fact an equivalence. Proof contains elementary characteristic obstruction and finite-field specialization of any characteristic-p representation. No verified-count increment yet.
