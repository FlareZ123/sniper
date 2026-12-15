# Four-site K=6 q88 profile: exact support bound

Agent 90, 15 December 2026. **Author-level conditional partial theorem only.** This reduces the support range for the remaining four-site profile q=(4,4,8,8); it does not yet exclude that profile, solve unrestricted Problem 41, or change the verified original-problem count. The inherited graph lemmas and their application to this profile still require independent review.

## 1. Parameters and hypotheses

There are four deficient sites with deficits k=(1,1,2,2) and residual-row sizes q=(4,4,8,8). Write Q=sum(q_i)=24. The first two sites are unit sites; the last two are q8 sites. For each row, d_i=10k_i-2q_i is respectively 2,2,4,4, so every d_i is strictly below 14.

Use the four-site saturated zero-charge theorem in [four-site-zero-charge-agent90.md](four-site-zero-charge-agent90.md), the mixed-zero Hall argument in [agent122-hall-zero-memberships.md](agent122-hall-zero-memberships.md), and the distinct-recipient argument in [q12-distinct-image-closure90.md](q12-distinct-image-closure90.md). Their hypotheses needed here are:

- n is the number of supported saturated vertices; S is the number of odd supported saturated vertices.
- D_u is the number of odd unit sites; o_2,o_3 are the parity bits of the two q8 sites.
- p_2,p_3 are the actual path counts at the q8 sites; put p=p_2+p_3.
- B is the number of mutual pairs among the four sites; T is the number of distinct zero recipients; Z is the total number of zero actual internal memberships.
- C is the sum of individual nonnegative charge slacks. At most one odd saturated one-path recipient is light, by the singleton-group obstruction.
- Every d_i<14, so every distinct zero recipient has a mutual-source witness. Thus T<=2B. If T=2B, the 2B mutual-image slots are all distinct. Two zeros in one row cannot share a witness: they would be independent and violate the mixed Hall inequality 14|A|<=d+12|N_M(A)| for |A|=2 and d<=6. Hence T=2B implies Z<=2B.
- The repeat charge is Z<=T+1+C. The exact all-centre tag identity is 24+Z=2B+n+2S+2+D_u+p+C.

The last four bullets are precisely the hypotheses supplied to the general scalar theorem DistinctMutualImage90.general_count with Q=24, U=2, L=1. The specialization is recorded in [Q88Charge90.lean](Q88Charge90.lean); the existing general theorem is [DistinctMutualImage90.lean](DistinctMutualImage90.lean).

## 2. Derive n<=12

The general count gives

    n + 2S + 2 + D_u + p_2 + p_3 <= 24.

The exact global odd-count condition is

    S + D_u + o_2 + o_3 >= 8,

with D_u<=2 and o_2,o_3<=1. Therefore S+D_u>=6. Also S>=4, since at most four odd vertices are sites. Consequently

    2S + D_u = S + (S+D_u) >= 4+6 = 10.

Since p_2,p_3 are nonnegative, the general count implies

    n + 10 <= 22,
    n <= 12.

This step does not assume either q8 site is pathful. In particular, do not import the q38 pathless-parity shortcut: that shortcut uses the hypothesis that all other site rows are cliques, which fails when both q8 rows are present.

## 3. Complete finite support range

The exact all-centre tag total is 48-4B. Each supported saturated vertex and each of the two unit sites has at least one path and therefore at least two actual tags. Hence

    2(n+2) <= 48-4B,
    n <= 22-2B.

Each q8 row has eight residual leaves, all in W=sites union supported saturated vertices. The site itself is also in W and is not one of its own residual leaves, so n+4>=9 and n>=5. There are six unordered pairs of sites, so 0<=B<=6.

Combining n>=5, n<=12 and n<=22-2B gives exactly the necessary support range

    B=0,1,2,3,4,5: n=5,6,7,8,9,10,11,12
    B=6:            n=5,6,7,8,9,10.

There are 54 necessary (B,n) cases. The push-triggered level-2 sweep on [CI run 49578566509](https://github.com/FlareZ123/sniper/actions/runs/49578566509) currently tests the wider 84-case range 0<=B<=6 and 5<=n<=22-2B, so it contains every case above plus 30 support sizes already ruled out by the analytic charge. The CI result is pending. A SAT relaxation in one of those 30 surplus cases is not a host counterexample; it only indicates that the finite encoder does not include this separate analytic bound.

## 4. Limits and next step

This is a support-size reduction, not a proof that q88 is impossible. The level-2 projection still needs all 54 necessary cases to be Lean-checked UNSAT, and its actual-host-to-CNF bridge needs independent review. If the projection leaves a necessary case satisfiable as a relaxation, the next useful strengthening is the generalized nonclique parity theorem in [agent122-projected-parity.md](agent122-projected-parity.md), applied at both q8 centres with the full A36 ordinary/outward/companion classification. The q38 pathless shortcut cannot replace that parity theorem here.

No original complete solution is claimed. Five/six-site K=6 profiles and unrestricted Problem 41 remain open.
