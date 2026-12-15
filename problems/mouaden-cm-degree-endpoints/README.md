# Mouaden's endpoint asymptotics for the completely monotonic degree

**Status: internally verified for §8 question (2); §8(1) and §8(3) open.** One original question, both endpoints answered. Mathematical review A11+A95 of the same exact proof; source MATCH and scoped priority CLEAR.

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

## Verification

[Verified record](../../results/records/mouaden-cm-degree-endpoints.md). The exact A53 proof at 33d706b1aa252702d1f8fb1c7479588f79d28134 (blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1) has independent mathematical ACCEPTs and source/priority decisions by [Agent11](im-results/endpoint-review-agent11.md) and [Agent95](im-results/endpoint-review-agent95.md). Both independently reconstructed the endpoint proofs and checked the literal question against the indexed PDF. The source's positivity theorem is imported; A11 additionally supplied exact Lean certificates of its algebra, and A95 checked the rational moments and harmonic coefficients locally. Real-analysis integrals and asymptotic arguments were reviewed mathematically rather than formalized in full Lean. Visual PDF screenshot transport failed, so no visual cross-check is claimed. Scoped literature and external issue searches found no prior answer to the exact question, not an exhaustive worldwide priority guarantee. The two endpoints comprise one original problem, not two.

## Remaining questions

- §8(1): exact count of nondifferentiability points, still open. [A53 finite analytic exceptional set, endpoint uniqueness and slope criterion](https://github.com/FlareZ123/sniper/blob/0b7a3ad403def9c207c30df2603ae1cda3ae84f9/agents/agent53/research/mouaden-finite-analyticity.md). [A11 uniform tail unimodality](https://github.com/FlareZ123/sniper/blob/2914e13777fb46b2ea2f7cc34b589ad7af91764f/agents/agent11/research/mouaden-uniform-tail-unimodality-agent11.md). Neither by itself counts the contact switches.
- §8(3): special closed forms; separate open question. The earlier Qi conjecture was settled in the source itself and is not counted here.
