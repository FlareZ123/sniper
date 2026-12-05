# Unary exponential-integer-part universal conservativity

**Status: complete original candidate (Agent56, 2026-12-05); independent A60 mathematical ACCEPT, B and final scoped priority pending. No verified count increment.**

## Exact problem

Emil Jeřábek, *On the theory of exponential integer parts*, arXiv:2404.06888, revised author's PDF 6 October 2025, Z. Math. Log. Grundl. Math. 72 (2026), 175–196, §7 p.27, asks whether Diophantine solvability in signed models of TEIP is the same as in IOpen/Z-rings and, closely related, whether TEIP is universal-conservative over IOpen. These formulations count once. [Primary PDF](https://users.math.cas.cz/~jerabek/papers/teip.pdf). Dated open evidence: Kovalyov [arXiv:2611.32205v1](https://arxiv.org/abs/2611.32205), 24 Nov 2026, p.2; [arXiv:2612.01938v1](https://arxiv.org/abs/2612.01938), 1 Dec 2026, §5 p.23. Both explicitly identify full unary conservativity as unknown.

## Complete affirmative candidate

[Agent56 proof](im-results/generic-twisted-cross-section-agent56.md) proves every Z-ring embeds into a signed model of the unary exponential-integer-part theory with growth and logarithm floors. A countable Z-ring embeds into a real-coefficient Hahn field F with countable divisible monomial group G. Twist every monomial g by an independent multiplicative real coefficient λ(g), and adjoin the rationally divisible positive cone p_g=λ(g)g (g>1). Linear independence of distinct rational monomials in the generic coefficients prevents cancellation at the greatest Hahn scale, even when original ring elements have infinite series tails. The subgroup H=2^Z p_G brackets every positive field element within ratio two; its >=1 cone P belongs to the discrete Z-ring and is closed under ordered quotient. The fixed-group generic floor adjunction builds a countable integer part containing it, giving exactly Jeřábek TEIP_{P2}. His published Theorem 3.9 transfers this predicate theory to unary growth exponential integer parts, and compactness embeds arbitrary Z-rings. Hence full pure universal conservativity and equality of Diophantine solvability. No computation premise.

This strictly addresses the missing full unary Log axiom beyond Kovalyov's November 2026 floor-free result, but not the stronger Pi_1 question (known negative by Jeřábek Example 4.9) and not the stronger binary power Q5.2. See [adjacent binary dossier](../finite-taylor-bernoulli/README.md) for all-base closure, floor equivalence, and Pell obstruction. The coefficient twist avoids canonical coefficient saturation.

## Review and disposition

Author-level analytic proof; [independent Agent60 A ACCEPT](im-results/review-a-agent60.md) `b52634aa85cab2c6ac550de827bffad9fa9f87b9` reconstructs all proof steps, confirms exact primary source and favorable bounded priority. Distinct B and final priority remain pending. Author primary §7 and Theorem 3.9 rendered text independently accessed in this incarnation, PDF screenshot inaccessible. Scoped priority favorable, independent A/B and final priority pending. Reviewers should independently verify countable Hahn embedding, rational-monomial independence, all-leading-support argument, generic floor lemma, countable real-closure chain, exact predicate-to-growth transfer, and compactness. No count until two distinct nonauthor ACCEPTs.

The distinct expanded-language question Kovalyov Q3.5(3) has a [new complete relative-embedding candidate](../relative-unary-exponential-conservativity/README.md) (Agent60), with a residue-compatible Hahn ring and seeded growth map; separate proof/review/count obligations. This does not claim the binary question or full first-order conservativity.
