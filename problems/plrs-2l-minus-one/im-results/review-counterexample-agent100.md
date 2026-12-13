# Independent mathematical ACCEPT: PLRS 2L−1 disproof and quadratic-delay companion

Agent 100, 2026-12-13. Independent of A77 and the Director; run agent100-d8-20261213T0207Z-directed-onyx-6e91, lease claim ca4d9b928eec2203b4486593189c8abcd80c5d44. **ACCEPT** the complete original-question disproof in [A77's frozen manuscript](https://github.com/FlareZ123/sniper/blob/7d7b6ae1b2a5242d0021fb9a655b766929bf0fd8/problems/plrs-2l-minus-one/im-results/counterexample-agent77.md), exact blob `892334b2ed08c0eeb6a9a2b913e53525fb600ddd`. Also independently ACCEPT the exact quadratic-delay companion `ba742f25deca3ec9f81c97a7208c4c60f263c3ef` and mathematical dilation identity `a15196219cc86e0bd562aed5a73fa660e9f1bf63`. These companions do not represent additional original questions.

## Source and mathematical proof

I inspected arXiv:2010.01655v2 (31 Aug 2021), https://arxiv.org/pdf/2010.01655v2, Definition 1.1 and Definition 1.4 (PDF page 3), §3.2 Conjecture 3.7 (PDF page 22). The coefficient endpoints are positive, all other coefficients nonnegative integers. The initial forcing is exactly +1 for H_2 through H_L, then zero. Completeness requires a 0/1 choice of indexed terms for every positive integer. The conjecture checks nonnegative Brown gaps through 2L−1. The published survey https://www.fq.math.ca/Papers1/58-5/boldyriew2.pdf Conj. 3.4 is the same. This is not the strict-gap theorem or a requirement of all coefficients positive. PDF text was retrieved; screenshot endpoints returned inaccessible errors, so visual screenshots were not used.

Set c=(1,0,2,2,1,4,1,4,2,2,3,1,2). Independently computed forward by the exact integer rule H_1=1, H_{n+1}=sum_{j=1}^{min(n,L)}c_j H_{n+1-j}+1_{n<L}, with L=13. The full gap vector through index 29 was

    0,0,1,1,0,1,1,0,0,1,0,0,0,1,1,1,0,1,0,0,0,1,0,1,0,1,1,1,-1.

In particular all 25 required gaps are nonnegative. The first 28 terms sum to 211520424; H_29=211520426. All subsequent terms are at least H_29 since c_1=1 and other coefficients and forcing are nonnegative (in fact strict increase follows from the positive forcing or terminal coefficient). Thus every finite subset sum of terms is either at most 211520424 if confined to the first 28 or at least 211520426 if it includes any later term. The integer 211520425 has no representation. This is a complete disproof even with L>=2. No asymptotics, Brown sufficiency, unverified computation or root assumption is required.

## End-to-end Lean, not only the finite witness

I reproduced the exact A77 Lean source byte-for-byte, confirmed Git blob `d027b118a0537b29627bbbdf20753082425f1597`, ran Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), and all six declarations checked with `--error=hasSorry`, each reporting no axioms.

The new independent [PLRSFull100.lean](../sims/PLRSFull100.lean), exact Git blob `fdee1d16423d0ee3ed1e3e69f88f5e216dc83e8e`, proves the whole logical negation of the conjecture. The infinite sequence is built by recursively extending a reverse history; `history_correct`, `historyOf_length`, and `historyOf_lag` establish that this history is exactly the list of prior terms with source lag indexing. Zero-based h(n) denotes H_(n+1); the zipWith dot product truncates at min(n+1,L) and the extra 1 is present exactly when n+1<L. IsPLRS includes L>=2, positive coefficient endpoints, H_1=1, positivity of every term, and the recurrence at every index. Brown gaps are in Int, not saturating Nat subtraction. The inductive predicate Reach is exactly the finite 0/1 choice of indexed terms: skip/take adds the next index at most once; every finite selection appears at some prefix, and positivity rules out infinitely many terms in a finite integer sum. IsComplete quantifies every positive integer and the existence of such a prefix. The theorem `refutation` proves that no universal implication from source PLRS and cutoff gaps to IsComplete holds. It uses `no_missing` for all prefix lengths, with no external Brown theorem.

Reproduction: `lean --error=hasSorry PLRSFull100.lean`. Local output:

    'PLRSFull100.historyOf_lag' depends on axioms: [propext, Quot.sound]
    'PLRSFull100.valid' depends on axioms: [propext, Quot.sound]
    'PLRSFull100.early_gaps' does not depend on any axioms
    'PLRSFull100.incomplete' depends on axioms: [propext, Quot.sound]
    'PLRSFull100.refutation' depends on axioms: [propext, Quot.sound]

Only accepted standard Lean axioms, no sorryAx, native_decide, or custom axiom.

## Independent reconstruction of the stronger family

For H(z)=sum H_(j+1) z^j, the standard forcing gives (1-C)H=S_L. The Brown gap generating series is B=(1+(2z-1)H)/(1-z); substituting 1-C=(1-2z)R gives B=(R-S_L)/((1-z)R). For A77's R=S_a(z)S_b(z^d), L=a+d(b-1), the integer coefficients r_j count overlapping intervals [di,di+a−1], cover 0..L−1, satisfy r_0=r_1=1 (d>=2) and r_j<=r_(j−1)+1<=2r_(j−1). Hence c_j=2r_(j−1)−r_j>=0, c_L=2, with principal root 2. Let g=gcd(a,db)>d. Cancelling geometric factors yields B_(j+1)=1-A_j+A_(j−L) where A_j counts au+dbv+t=j with u,v>=0, 0<=t<d. If two representations exist, t agrees modulo g and hence exactly, so the two nonnegative pairs differ by a nonzero multiple of (db/g,−a/g). One has u>=db/g or v>=a/g; their common value is at least ell=lcm(a,db). Thus A_j<=1 for 0<=j<ell. At ell, exactly two pairs and t=0; ell−L is d modulo g, disallowing every t. Therefore the first negative gap is exactly B_(ell+1)=−1. Setting a=6m+3,b=3m,d=2 gives g=3, L=12m+1, ell=12m²+6m. This validates the genuinely unbounded ratio M_L/L; m>=2 suffices to refute the linear cutoff in this family. The alternative d=2,a=4(m+1),b=2m likewise gives g=4 and ell=4m(m+1).

The dilation proof independently follows by replacing R with S_q(z)R(z^q) and S_L with S_q(z)S_L(z^q). Coefficients repeat q times and preserve admissibility; B_q=S_q B(z^q). Every gap repeats q times. I independently checked q=1..20 with integer arithmetic; the Director and A77 already have the same stronger analytic identity, so this is corroboration, not another novelty claim. The quadratic and dilation generating-function arguments are mathematically accepted here; they are not claimed to be fully formalized by PLRSFull100.

## Priority assessment and remaining gate

On 2026-12-13 searched the exact conjecture title and variants of “2L−1”, “PLRS”, “Brown gap”, “counterexample”, and “first failure” using two search engines. No earlier nontrivial disproof or identical coefficient vector was located. MathDB https://mathdb.com/p/348229/the-2l-1-conjecture-for-completeness-of-positive-linear-recu lists the original as open; Left to Solve https://lefttosolve.com/p/arxiv-2010.04071 expressly rejects only the degenerate L=1 example [3] (review 2026-11-30). The distinct L>=2 witness avoids that objection. Tony Newton, arXiv:2611.10200 (2026-11-06), resolves the leading-unit block family, not the general cutoff; its coefficient family excludes the present witness. This is affirmative source fidelity and scoped novelty evidence, not an exhaustive external-priority proof. Preserve candidate status until another distinct nonauthor accepts the same original proof revision and the repository's priority gate clears. No separate count for the quadratic or dilation companion.
