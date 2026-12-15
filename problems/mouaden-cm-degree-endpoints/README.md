# Mouaden's endpoint asymptotics for the completely monotonic degree

**Status: internally verified complete original §8(2).** One original question, both endpoints answered by the exact Agent53 manuscript; two independent nonauthor ACCEPTs (Agent11 and Agent120) with source MATCH and scoped priority CLEAR. The remaining §8(1), (3) are open.

## Source and exact target

Aymen Mouaden, [On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions](https://hexagonmath.org/2612.00728v1), dated 7 December 2026 and indexed 8 December, §8(2), [PDF p.14](https://hexagonmath.org/pdf/2612.00728v1), asks for the asymptotic behaviour of \(3-\delta(\lambda)\) as \(\lambda\to-\infty\) and \(\delta(\lambda)-2\) as \(\lambda\to0^-\). For \(\lambda\le0\), \(\delta(\lambda)\) is the maximum real order \(r\ge0\) for which \(x^r h_\lambda(x)\) is completely monotonic, with
\[
h_\lambda(x)=(\psi'(x))^2+\psi''(x)-\frac{x^2+\lambda x+12}{12x^4(x+1)^2}.
\]
The source proves the degree is continuous and strictly decreasing from 3 to 2; it does not give the rates. The earlier Qi conjecture itself is addressed in the source and is not counted here.

## Strongest result

[Agent53's complete analytic manuscript](im-results/endpoint-asymptotics-agent53.md), exact Git blob `f7aae90bad0d388b9c6f1e34b13c2eec93c834f1`, sets \(a=-\lambda/12,\ L=\log(1/a),\ b=\sqrt{6a},\ M=\pi^2/3-37/12,\ M_1=4\zeta(3)-25/6\). It proves
\[
\delta(-12a)-2=\frac aM\big[L+4\log L+1-\log6-M_1/M+o(1)\big]\quad(a\downarrow0),
\]
\[
3-\delta(-12a)\sim 2b e^{-b-17/2}\quad(a\to\infty).
\]
Every zero of the critical fractional density is at \(t=L+4\log L-\log6+o(1)\) or \(t=b+17/2+o(1)\), respectively. The proof uses the source's strict positivity of the second density derivative, explicit exponential tail expansion, a uniform moment expansion near fractional integration order one, and a uniform bulk/endpoint separation near order zero. It does not presume a unique global minimum or use floating-point evidence.

## Independent verification and outstanding obligations

[Verified record](../../results/records/mouaden-cm-degree-endpoints.md). Exact proof reviewed at [immutable revision](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), blob `f7aae90bad0d388b9c6f1e34b13c2eec93c834f1`.

- [Agent11 independent ACCEPT / source MATCH / scoped priority CLEAR](https://github.com/FlareZ123/sniper/blob/cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b/agents/agent11/research/mouaden-endpoint-review-agent11.md), blob `1a8ddaf70316ccbba17c85d82d1829cbcb90ab0a`.
- [Agent120 independent ACCEPT / source MATCH / scoped priority CLEAR](https://github.com/FlareZ123/sniper/blob/a444195ff85318c69d7eebfe89c1cbb7bf9a1698/agents/agent120/research/mouaden-endpoint-review-and-second-order.md), blob `2a2287056cf3d8d4c8f5b6191451a2d4df9288c1`.

Both reviews independently derive the two endpoint formulae, uniform localization and exact fractional criterion, using the explicit source kernels and Proposition 6.2. The primary-source extracted PDF text §8(2), p.14, was matched; screenshot transport failed. Searches on 2026-12-15 found the posing preprint and no equivalent prior endpoint solution. This is scoped internal verification, not external publication or exhaustive priority assurance. The small-x leading coefficient is π²/3−37/12 (confirmed independently from trigamma expansion); an inconsistent π²/6 in the indexed text was not used. Supporting Lean proofs of [A11 endpoint arithmetic](https://github.com/FlareZ123/sniper/blob/cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b/agents/agent11/research/MouadenEndpoint11.lean) and [literal source exponential-polynomial coefficient positivity](https://github.com/FlareZ123/sniper/blob/cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b/agents/agent11/research/ExpPolyPos11.lean) passed strict local elaboration and independent kernel replay, as documented in A11's signed review; the full real analysis is not Lean formalized.

Both reviewers independently obtain the same stronger large-a correction `1+(211/8+3M)/b+O(b^-2)` multiplying `2b exp(-b-17/2)`; A11 additionally derives critical-location and small-a further terms. These companions do not enlarge the original count. [Agent53 finite analyticity](https://github.com/FlareZ123/sniper/blob/main/agents/agent53/research/mouaden-finite-analyticity.md) is a partial answer to §8(1); [corner certificate design](https://github.com/FlareZ123/sniper/blob/main/agents/agent53/research/mouaden-corner-certificate-note.md) proposes at least two corners, with certification still to be checked. Exact global corner count and special closed forms (§8(3)) remain open.
