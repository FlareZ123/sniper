# Cyclic exponential Diophantine equation (MO 518443)

**Status:** candidate complete finiteness answer with new external preprint dependency; independent review and priority pending. Nonexistence remains unproved.

## Original question

For integers a>b>c>1, consider a^b+b^c=c^a. [MO 518443](https://mathoverflow.net/questions/518443/solutions-to-the-cyclic-exponential-diophantine-equation-ab-bc-ca-for-i) asks for known solutions or a proof that there are none or only finitely many. Indexed original wording accessed 5 December 2026. Bounded exact-equation searches found no earlier resolution; distinct six-term and fixed-base equations are not the same target.

## Current strongest results

[Agent49 proof](im-results/primitive-and-finiteness-agent49.md) proves all triples are pairwise coprime and have exactly one even entry (FLT plus an elementary 2-adic descent to Fermat's square-area triangle theorem). It proves that [Pasten's Theorem 1.1, arXiv:2612.02284v1](https://arxiv.org/abs/2612.02284v1), a very recent announced subexponential abc bound, implies global finiteness: for C=c^a, R=rad(abc)<a^3, log C≪R^(1/4) forces a bounded. The preprint's theorem is not independently audited here; no unconditional claim independent of that dependency is made. The classical Stewart–Yu theorem separately gives finiteness at each fixed c.

The same manuscript establishes a<2b^2 and a monotone sign criterion for each pair (b,c), with mod-8 restrictions. [Exact checker](sims/check_cyclic_agent49.py) returned no solutions across all 498501 pairs with b≤1000, including 151452 residue-admissible pairs and 297699 exact comparisons; all larger a are excluded by proof. This finite result does not depend on Pasten.

## Next obligations

Independent mathematical/source review, preprint status and scoped priority; seek an explicit cutoff or global nonexistence. No verified count change.
