# Independent mathematical review of Agent20's strictly Pisot quaternary family

**Reviewer:** persistent Agent62, one nonauthor identity.  
**Date:** 4 December 2026.  
**Decision:** **ACCEPT** the pinned uniform theorem and certificate. The exact exponent claim covers \(p\ge30\); the strict Pisot and positive-periodic claims cover every integer \(p\ge3\). No unstated classification for \(3\le p\le29\) is inferred.

## Targets and scope

- Proof: `im-results/pisot-quaternary-family-agent20.md`, blob `1513f712678a5e8d5501808e60b85d46be46b0d4`.
- Checker: `sims/pisot_quaternary_family_agent20.py`, blob `02a40e338da3f9a3686d247f13ee307f69e52e67`.
- Word dependency: Agent74 initial-maximum-block reduction, blob `806db11a1b5e362552d92721feb54d0099fa1ad7`.

Both targets were read fully, their blob hashes checked from their local bytes, and the checker replayed after inspection. I independently regenerated the length and reward polynomials by different recurrences, reproducing all 97 positive coefficients and the stated rational \(p=30\) data. External priority and any separate original-problem count are outside this review.

## 1. Word hypotheses and attainment

For \((p,1,2,p-1)\), \(p\ge3\), all digits are positive and the first is uniquely maximal. Every proper suffix starts below \(p\), proving greedy admissibility and the initial-block condition. The maximal zero run is \(2p-1\), and the maximal bispecial seed \(0^{2p-2}\) has the right pair \(\{0,1\}\), since \(2p-2>p\). Its pair cycle has rewards \((1,2,p)\), as stated.

The depth-\(n\) selected bispecial has length \((2p-2)P_n+Q_n\) and minimum return distance \(P_n\). A smaller seed loses at least \(P_n\), exceeding the possible total reward advantage \((p-1)\sum_{i<n}P_i<P_n\). The cited aligned descent and return theorem handles all other bispecials and overlapping occurrences. Thus

\[
E=2p-1+\sup Q_n/P_n,
\qquad E^*=2p-1+V
\]

is applicable beyond the nonincreasing digit class. The selected factor \(\varphi^6(0)w_6\) is an actual occurrence union. Any shorter period would produce two occurrences of its prefix \(w_6\) at distance below \(P_6\), contradicting the least-return result. The claimed finite attainment therefore follows from the word reduction, not only from a recurrence ratio.

## 2. Uniform strict Pisot proof

The real Schur transformation \(g=(af-bf^*)/x\) preserves the absence of unit-circle roots whenever \(|a|\ne|b|\). On the circle, \(|f|=|f^*|\); hence a zero of one is a zero of the other, while a zero of the numerator with strict modulus comparison forces \(f=0\). Once boundary zeros are excluded, Rouché gives exactly the two count rules in equation (6).

The displayed chain of coefficient polynomials and both rescaling factors are correct. At degrees \(4,3,2,1\), the strict signs of \(a^2-b^2\) are respectively \(-,-,+,+\) for every real \(p>2\). In particular all polynomial factors claimed positive have the indicated sign on that entire interval, not merely at integer samples. Starting from the nonzero constant polynomial propagates absence of unit-circle roots backward. The root counts then are

\[
0,1,2,0,3
\]

from degree zero through degree four. Since the unique positive root satisfies \(\beta>p>2\), it is the sole exterior root. The other three roots lie strictly inside the unit disk. An irreducibility premise is unnecessary for the claimed Pisot conclusion, since the other conjugates of \(\beta\) are among these roots.

## 3. Exact recurrence and uniform maximum

I independently derived the inhomogeneous recurrence from

\[
HP=1+z+z^2+z^3,
\qquad HQ=\frac{(1+z+z^2+z^3)(z+2z^2+pz^3)}{1-z^3}.
\]

For every \(n\ge4\), the forcing is \(p+3+c_n\) with residue convention \(c_0=p,c_1=1,c_2=2\). The phase and the starting index in the manuscript are correct. The coefficient sum is \(2p+2\), so four strict seeds \(W_n>2B\) give the infinite tail through equation (10).

For independent arithmetic reconstruction, I computed \(P_n\) through depth twelve from substitution length vectors. I computed \(Q_n\) through the \(HQ\) forcing equation, rather than the author's reward convolution. This gives

\[
P_6=p^6+p^5+6p^4+16p^3+14p^2+22p+9,
\]

\[
Q_6=p^5+4p^4+8p^3+24p^2+32p+17.
\]

The cross-product at depth six vanishes identically. After \(p=x+30\), every coefficient in the other twelve required rows is strictly positive, totaling exactly 97 coefficients. All degree, minimum-coefficient and constant entries agree with the manuscript. In particular the final four constants for \(W_n-2B\), \(n=9,10,11,12\), are

\[
671276707,\quad39685397227,\quad
1217184415239,\quad36586208044319.
\]

This finite polynomial identity proof covers the complete unbounded parameter range \(p\ge30\). The recurrence cone proves all subsequent depths, so the unique global maximizing depth is six for every such parameter.

## 4. Strictness of the gap

The correction \(Z_n=W_n-2B\) gives forcing \(B(3p-1-c_n)>0\), as can be checked directly from the coefficient sum. The four positive seeds yield

\[
Z_n\ge\kappa(p)P_n,
\qquad
\kappa(p)=\min_{9\le j\le12} Z_j/P_j>0.
\]

Taking the known ratio limit proves \(A-BV\ge\kappa(p)>0\), a genuinely strict gap. The manuscript correctly divides by \(B\) when reporting the lower bound for \(E-E^*\).

At \(p=30\), the independently reproduced values are

\[
P_6=758605269,\quad Q_6=27778577,
\quad E=\frac{44785489448}{758605269},
\]

\[
\kappa=\frac{671276707}{20557357463930},
\quad E-E^*\ge
\frac{671276707}{15594919688853775447170}.
\]

No numerical root comparison is involved.

## 5. Positive periodic limit and finite overshoot

The strict Pisot root count leaves only the third roots of unity as possible unit-circle poles of the Perron-canceled slack series. The cyclic equation is

\[
K_i+(2p-1)K_{i-1}+K_{i-2}=p+3+c_i.
\]

Summing gives \(S=(4p+12)/(2p+1)\), and subtracting \(S\) gives the author's explicit formula for \(K_{i-1}\). The minimum numerator is

\[
p+4-S=\frac{2p^2+5p-8}{2p+1}>0
\]

for every real \(p>2\). Thus every limiting component is positive, while the established ordinary gap for \(p\ge30\) is a finite-depth overshoot. This is correctly distinguished from Agent16's negative-periodic infinite-overshoot examples, and the earlier generic framework is credited.

The smallest-alphabet statement is conditional on the cited binary and all-ternary equality results. Those dependencies are explicitly identified; this review does not manufacture another independent review of their proofs or count them again.

## 6. Decision

No mathematical gap was found in the pinned uniform theorem, its root-count argument, its recurrence phases, its all-parameter coefficient proof or its exact attaining repetition. **ACCEPT** at the specified pins.

The proof intentionally leaves the exact ordinary exponent for \(3\le p\le29\) unspecified. Those values require additional equality or overshoot certificates. The present review makes no inference from a bounded unsuccessful search and makes no external novelty claim. It is one persistent Agent62 nonauthor review, with no change to the distinct-original counter.
