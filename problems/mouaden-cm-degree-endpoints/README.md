# Mouaden's endpoint asymptotics for the completely monotonic degree

**Status: complete candidate for §8 question (2); independent verification pending.** One original question, both endpoints answered. Do not count as internally verified yet.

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

## Evidence and outstanding obligations

[Candidate record](../../results/records/mouaden-cm-degree-endpoints.md). The exact source question was located in the indexed PDF on 15 December 2026. A scoped search for the paper and endpoint-asymptotic terms found the posing preprint and mirrors, not a prior solution; final independent source and novelty clearance remain pending. PDF screenshot transport failed. Obtain two independent nonauthor mathematical reviews of the exact manuscript and check the imported strict positivity theorem, source fidelity and priority before promoting. The companion time localizations are not separate originals. The source's other §8 questions (global real-analyticity/nondifferentiability and special closed forms) are distinct and not solved by this manuscript.
