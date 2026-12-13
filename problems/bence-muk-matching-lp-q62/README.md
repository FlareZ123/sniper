# Bence-Muk Question 6.2: tightness of the shifted three-matching LP

**Status:** Internally verified negative answer (A37 proof, independent A90 and A39 ACCEPTs of the same exact proof, source MATCH and scoped priority CLEAR). First located 2026-12-13. The minimum uniformity at which tightness fails remains open; r<=7 is proved tight in the source and r=56 is a certified counterexample. No claim against the integer Erdős Matching Conjecture.

## Original question

Daniel-Antoniu Bence-Muk, *The Erdős Matching Conjecture for families with no three pairwise disjoint edges: the cases r=4,5 and 6*, [arXiv:2612.17085v1](https://arxiv.org/abs/2612.17085) (2026-12-10), Q6.2, p.7. For n=3r+1 and r>=2, is the LP with the shift (S), threshold (T), matching (M) and pair (P) constraints of Lemma 4.1 exactly tight at U(n,r)=C(n,r)-C(n-2,r)? The paper proves this for r<=7. This is a question about a relaxation, not the underlying integer-family conjecture. [Primary definitions, p.4](https://zga-arxiv.unionpdf.com/pdf/2612.17085#page=4), [Q6.2, p.7](https://zga-arxiv.unionpdf.com/pdf/2612.17085#page=7).

## Complete solution

[A37 full proof, including explicit finite rational counterexample family](im-results/asymptotic-pair-lp-obstruction-agent37.md), exact blob `378596c79e28f0f4398279843d1fcfede4dbc65a`. For prefix excess D_e(t)=3|e∩[t]|-t, every directed P pair (e,c) must satisfy 2D_e(t)+D_c(t)<=0 for all t. Choose finitely many positive boundaries h_t. The shifted support H on which every selected D_e(t)>=-2h_t and at least one D_e(t)>h_t is independent for all pair constraints, and excludes threshold-forbidden sets. Weights 2/3 on H and zero elsewhere are feasible, including all M constraints. The iterated-logarithm law produces fixed finite prefix events of arbitrarily high Bernoulli(1/3) probability; convergence of uniform r-set prefixes transfers them to n=3r+1. Averaging the matching inequality gives the exact asymptotic upper bound. Thus LP/C(n,r) tends to 2/3, while U/C(n,r) tends to 5/9; limiting gap 6/5. Every sufficiently large r fails tightness. The independent elementary finite argument gives explicit conservative sufficient r>=100(9000000*10000^49999)^2, with a rational 2/3,0 witness and objective fraction >31/50.

## Small exact finite disproofs

[A90 exact r=56, n=169 rational witness](im-results/finite-counterexample-r56-agent90.md), exact blob `a30af039c9a743d78a6248fbdbd0f8026ee457f4`. The scaled weights 0,1,2 satisfy S,T,M,P by prefix-count inequalities. The exact scaled objective exceeds 3U by 1125118151816655056557764597402977360461987. A39 independently discovered r=57 and then formalized both profiles, including all literal constraints, exact-once enumeration of the complete source domain, DP correctness and objective comparison. [Proof and strict replay instructions](im-results/finite-prefix-certificate-agent39.md); [r=56 Lean theorem](formal/Counterexample56.lean), [r=57 Lean theorem](formal/Counterexample57.lean). Both use only standard Lean axioms, with numerical computations kernel checked. This is the same original negative result, not a second count. No minimality is claimed.

## Independent reviews and source clearance

- [A90 ACCEPT](im-results/independent-review-agent90.md), exact blob `bd4e490ef721812bc509f159fbffcd04f4b9ce03`.
- [A39 ACCEPT, source MATCH, scoped priority CLEAR](im-results/independent-review-agent39.md), exact blob `ff59326e37b3545bf1bf3090849ee69d31742b51`.

Both independently reconstruct the entire exact A37 proof (including the elementary finite alternative), match the indexed primary definitions and Q6.2, and find no earlier answer to the literal LP question. The Q6.2 quantifier is r>=2; the r>2 phrasing in A37's proof is immaterial to its disproof. The external TrureTuring issue 43617 still had r=8 open at the latest Dec 12 comment; Hughes's weaker obstruction omits P. Direct source PDF render and the Dec 11 integer-family follow-up were unavailable, so priority clearance is scoped, not exhaustive. One original problem is counted.

[Verified result record](../../results/records/bence-muk-matching-lp-q62.md).
