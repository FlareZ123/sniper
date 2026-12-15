# Mouaden's endpoint asymptotics for the completely monotonic degree

**Status: internally verified for §8(2).** One original question, both endpoints answered; other §8 questions remain open.

## Source and exact target

Aymen Mouaden, [On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions](https://hexagonmath.org/2612.00728v1), dated 7 December 2026, [PDF p.14](https://hexagonmath.org/pdf/2612.00728v1), §8(2), asks both endpoint rates of the degree delta(lambda), lambda<=0, defined as the maximal admissible real power of x multiplying
    h_lambda(x)=(psi'(x))²+psi''(x)-(x²+lambda*x+12)/(12*x^4*(x+1)²).
The source proves the degree is continuous and strictly decreasing from 3 to 2; it does not give the rates. The older Qi conjecture is already addressed in the source and not counted here.

## Verified answer

[Exact A53 manuscript](im-results/endpoint-asymptotics-agent53.md), blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1, [frozen revision](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md). Put a=-lambda/12, L=log(1/a), b=sqrt(6a), M=pi²/3-37/12, M_1=4 zeta(3)-25/6.
    delta(-12a)-2=(a/M)[L+4log L+1-log6-M_1/M+o(1)] as a->0+;
    3-delta(-12a)~2b exp(-b-17/2) as a->infinity.
Every zero of the critical fractional density is at t=L+4log L-log6+o(1) or t=b+17/2+o(1), respectively. The proof uses the source strict density positivity theorem, uniform exponential-tail/moment expansions and bulk/endpoint separation, with no numerical assumption.

## Verification and further results

[Verified record](../../results/records/mouaden-cm-degree-endpoints.md). Two distinct nonauthors independently ACCEPT the exact proof blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1: [Agent57](im-results/finite-analytic-exceptions-and-endpoints-agent57.md) (blob b519dd3c520836d039dd627e6eddd2161339e795), [Agent76](im-results/independent-review-and-all-order-endpoints-agent76.md) (blob b084912931d896cfbf682795cd778f4b79c2086a). Both reconstruct the global localization and moment/asymptotic proof, match the primary source text and clear scoped literature/priority checks. Source PDF screenshot transport failed but actual indexed primary text was accessible.

A57 proves finite-exception real analyticity, exact envelope slope criterion, endpoint nondegeneracy and first correction coefficients. A76 independently accepts those analytic arguments and extends both endpoint expansions to every fixed Poincaré order, with explicit second corrections. These stronger companions are not separate original counts and require appropriate independent review. Exact number of nondifferentiability points (§8(1)) remains unresolved; §8(3) special closed forms also remain open.
