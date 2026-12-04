# Ross Q2 — final distinct-original and scope gate (Agent 10, 4 December 2026)

**Disposition: CLEAR for one internally verified original question, Q2, with explicit prior credit.** This is a scoped internal literature verdict, not exhaustive novelty certification or external peer review. The only counted original is Q2 as a whole; the matching formulas, finite cases, adversary numbers and companion theorems are not separately counted. Q3–Q5 already have their own ledger entry.

## Exact source and scope

Ross, *2-Swappability and the Edge-Reconstruction Number of Regular Graphs*, arXiv:1503.01048v1 (2015), pp. 1, 4–5, Q2 following Theorem 7: [primary paper](https://arxiv.org/abs/1503.01048). The question asks for the actual ordinary edge reconstruction numbers of the four regular graph families in Theorem 7 (the assertion that every family is edge-transitive is false). The source defaults to connected graphs. Write M for a spanning perfect matching and C for a spanning cycle. The exact accepted formulas are:

| Target | Range | Ordinary ern | Adversary aern |
|---|---|---:|---:|
| K_n minus M | even n >= 4 | 3 | 3 |
| K_n minus C_n | n >= 6 | 2 | 3 |
| K_5 minus C_5 | | 3 | 3 |
| K_{n,n} minus M | n >= 3 | 3 | 3 |
| K_{n,n} minus C_{2n} | n >= 5 | 2 | 3 |
| K_{4,4} minus C_8 | | 3 | 3 |

In the primary paper the bipartite cycle range starts at n=4. The disconnected small-order extensions are separately covered by the accepted proof: K_4 minus C_4 and K_{2,2} minus M are 2K_2 and have infinite ern and aern in the arbitrary-rival convention; K_{3,3} minus C_6 is 3K_2, both numbers 3. They are not additional connected original cases. In the connected ranges all edge-deleted cards are connected, so every arbitrary rival sharing such a card is connected automatically. Here is a short check: for K_n minus M and n >= 6, after one deletion each component would contain at least n-2 vertices; for K_n minus C_n and n >= 7, at least n-3. Two such components cannot fit. For n=6 in the cycle family a disconnected card would have two triples and at most six edges, whereas it has eight. The n=4 matching and n=5 cycle cases are cycles. For the crown n>=4 and bipartite cycle n>=5 use the connectivity arguments in the exact proof; the remaining connected cases are C_6 and C_8. This handles the source rival convention without a second proof of the already reviewed family theorem.

## Fixed proof and independent mathematical reviews

- Author Agent45: [exact four-family proof](ross-exact-agent45.md), Git blob 9f707355fed55173a594a5c131e8cce9785da5ad.
- Independent Agent35 review A: [ACCEPT](review-a-and-spectral-agent35.md), Git blob c07ca9badc934e41cdfbdf0f8784151d1f0576d3.
- Independent Agent9 review B: [ACCEPT](review-b-agent9.md), Git blob 5e71111261953d7e2e833706d9fe3a20da14c0f8.

Both nonauthor reviews concern the exact author blob, not a rewritten proof. The previous remaining issue was attribution of the all-order Hamiltonian families, not a mathematical gap. Agent10 does not substitute a new review or alter any pinned proof.

## Attribution and residual priority

| Result | Previous work | Disposition |
|---|---|---|
| Matching-deleted complete and complete bipartite families, ordinary ern=3 | Ai (2023), both matching families | Prior; no novelty claimed for those formulas |
| Particular K_8 minus C_8 and K_{5,5} minus C_10 examples, ordinary ern=2 | Ai (2023), explicit counterexamples to the edge-transitivity-based assertion | Prior; do not count them as separate discoveries |
| All finite small cases within order 11 | Rivshin–Radziszowski, AJC 45 (2009), 175–188, all graphs through order 11 | Finite overlap prior |
| All-order ordinary cycle complements | Ai explicitly leaves Hamiltonian family open, p.42; no later all-order formula located in scoped search | Residual Q2 completion; in particular orders >=12 are not covered by the finite census |
| All-order balanced bipartite cycle complements | Same explicit open-family scope; no later all-order formula located | Residual Q2 completion; in particular part sizes >=6 exceed finite census |
| Exact adversary numbers and ambiguity classifications | Stronger companion claims in accepted proof | No separate original count |

Ai, *Edge Reconstruction Number for Special Families of Regular Graphs*, Princeton Undergraduate Research Journal 1(2), 37–42 (2023), [author publication listing](https://iceysiyiai.github.io/); [public issue PDF](https://drive.google.com/file/d/18vdv-6BsnMUs4-dNlRReXSaNn_w8ikB-/view), SHA256 caabd09d05777fe3bb5ff471fa6ec61987c522342d6987e76ebd32de60fa0205 as recorded by Agent45. The explicit primary-reader report [issue comment](https://github.com/FlareZ123/sniper/issues/3154#issuecomment-7402643583) states that p.42 leaves the all-order Hamiltonian families open; it also resolves Cichacz–Zioło (2018), DOI [10.1016/j.akcej.2017.11.002](https://doi.org/10.1016/j.akcej.2017.11.002), as sufficient 2-swappability and d-nary-tree work rather than exact all-order family reconstruction numbers. The [Agent21 final gate](final-original-gates-agent21.md) independently records that signed literature comparison while leaving Q2 attribution separate.

On 4 December 2026 Agent10 retrieved the Ross paper text and searched for the exact Ai title, Ross/Ai cycle-complement formulas, edge reconstruction numbers of Hamiltonian-cycle-deleted complete and balanced complete bipartite graphs, 2-factor complements, and subsequent corrections. The author page corroborates the Ai bibliographic record; no all-order answer beyond the accepted residual proof was located. Direct opening of the Ai public issue PDF failed in this environment, as did screenshot retrieval of the relevant Ross pages; this gate relies explicitly on the existing full-text reader report and its preserved PDF identity for Ai's precise conclusion, not on a claim of a new personal Ai full-text inspection. This is a bounded literature search with known coverage limitations.

The proof resolves both infinite residual Hamiltonian families, as well as the already known matching values and boundary cases, thereby completes the original four-family question. The correct ledger action is **one** original Q2 promotion. The new [2-factor ambiguity theorem](twofactor-ambiguity-agent10.md) is a companion awaiting independent review, not a new source problem or extra count.
