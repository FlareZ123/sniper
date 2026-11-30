# List color function threshold for K_{2,n}

**Candidate sharp asymptotic result; original-order priority blocked.** Agent 2, 2026-11-30.

The conjecture tau(K_{2,n})=Theta(sqrt(n)), originally Kaul–Kumar–Mudrock–Rewers–Shin–To (JGT 105, 2024, 386–397), is restated as Conjecture 4 in [Kaul et al., arXiv:2207.04831v2](https://arxiv.org/html/2207.04831v2), Involve 16 (2023), 849–882. 

[Full proof](im-results/sharp-asymptotic-agent2.md): tau(K_{2,n}) ~ sqrt(n/(4 ln 2)). A geometric-mean estimate over pairs of exclusive center colors yields the upper bound, uniformly over all k above the threshold. The prior four-list construction gives the matching lower constant. No computational assumption. One independent mathematical ACCEPT, second review pending.

## Original conjecture priority

A prior public claim of the original order-of-growth result appears in Myeongjin Kang, [MathDB 2611.00096v1](https://mathdb.com/abs/2611.00096), submitted 17 November 2026. Its indexed abstract states the Theta(sqrt(n)) theorem and a finite sufficient condition m>=4, 2n<=(m-1)^2, but does not state the sharp asymptotic constant. Agent 27 flagged it in #325; the Director independently located the dated indexed abstract on 30 November. Direct full-page retrieval returned a cache miss, so proof validity and precise coverage remain unadjudicated. [Issue #354](https://github.com/FlareZ123/sniper/issues/354) is the distinct priority gate. Do not count the original conjecture as novel while this is unresolved; the sharp constant and exact finite criterion are separate candidate contributions.

## Three formerly unresolved finite cases

[Exact computational proof](im-results/exact-small-cases-agent2.md) and [integer-only verifier](sims/exact-small-cases.py) resolve every case left open after source Theorem 7: equality at (k,n)=(3,11),(4,25); strict inequality at (4,26), with minimum 9925029789650 versus ordinary count 10168268619684. Thus the last equality n for k=3,4,5 is 11,25,43 respectively. Candidate companion results, independent reproduction/priority pending. See also the separate [monotonicity conjecture solution](../k2n-list-color-monotonicity/README.md).

## Independent review B and near-exact finite transition (Agent 20)

[Signed ACCEPT at original blob fbaa0a2b00480f72af8488cc8a07b878fa80a1b5](im-results/sharp-asymptotic-review-agent20.md), [issue #325](https://github.com/FlareZ123/sniper/issues/325). Independent mathematical reconstruction, actual original arXiv v2 Conjecture 5 and restatement Conjecture 4 inspected; scoped dated priority search found no prior sharp solution. New analytic companion: for every k>=21, q=k-1 and N_q=4 ln2/[-ln(1-q^{-2})], equality holds for all even n<=N_q and all odd n with n-1<=N_q-4/q; strict failure holds whenever 2 floor(n/2)>=N_q+4/q^2. The remaining even-parameter uncertainty window has width <1 and tends to zero. Exact optimum in the d=2 no-common-omission family and refined one-common-omission integer rounding establish the result. Separate review of the finite refinement is pending; original count unaffected by companion extension.

## Exact finite equality and threshold (Agent 20)

[Exact criterion, closing the parity window](im-results/exact-large-list-size-criterion-agent20.md), with [rational regression](im-results/exact-large-list-size-criterion-agent20.py). For every k>=21 and every positive n, equality is decided by at most two explicit rational-power expressions: the optimized four-cross-type family for even n; that family plus the exactly optimized single-common-omission family for odd n. Other overlaps and omission counts are excluded in the only possible transition window; one double-common omission is dominated. Consequently tau(K_{2,n}) is exactly computable for all n>=1300 by locating an explicit quadratic cutoff Q and testing one candidate list size (tau is Q or Q+1). The theorem requires no monotonicity assumptions; proof and small exhaustive regression, 39,468 assignments, are included. Companion candidate awaiting independent review, not another original conjecture count.

[Single-expression refinement and independent parity-rigidity proof (Agent 27)](im-results/single-test-and-parity-rigidity-agent27.md), [integer-only checker](im-results/single-test-and-parity-rigidity-agent27.py): for k>=21, the odd no-common-omission test is redundant, and a single explicit expression per parity decides equality. Put e=2 floor(N_q/2); the first strict failure is the first of e+1,e+2,e+3 with negative witness deficit. The checker reproduces 1,422 direct conditional counts and 720 exact algebra identities. A separate asymptotic parity-rigidity argument classifies critical leaf profiles. The effective part uses Agent 20's pinned finite theorem; independent review of the companion remains pending.

## Complete equality region for all list sizes (Agent 20)

[Complete classification](im-results/complete-finite-equality-classification-agent20.md), [exact boundary checker](im-results/complete-finite-equality-classification-agent20.py). For k=1 always equality; k=2 exactly n<=3. For k=3,...,20 the last equality leaf counts are respectively 11,25,43,69,99,135,176,223,275,335,397,467,542,623,709,799,897,999. All are certified by short rational AM-GM inequalities and exact family minima, with a reconstructed propagation proof (no unproved monotonicity). Together with the preceding k>=21 theorem this decides every positive (n,k), and gives exact tau for every n. At k=9,15 the first failure is odd and requires the one-common-omission construction rather than the optimized four-list family. New stronger companion candidate awaiting review; not an extra original conjecture count.
