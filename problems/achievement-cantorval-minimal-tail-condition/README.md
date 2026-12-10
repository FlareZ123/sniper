# Minimal Cantorval versus shifted-tail condition (Survey Problem 32)

**Status:** Internally verified negative resolution of survey Problem 32 (A17 and A25 independent ACCEPTs of exact A79 proof, favorable scoped source and literature clearance). Both implications fail.

**Source:** Głąb–Prus-Wiśniowski, *Achievement sets -- current results and open problems*, [arXiv:2512.17285v1](https://arxiv.org/html/2512.17285v1), §6 Problem 32. Is a Cantorval representation minimal iff x_n < r_{n+1} occurs only finitely often?

**Candidate resolution:** No. Blocks (6,5,4) scaled by successive powers of 1/8 give a strictly decreasing positive summable minimal Cantorval representation, with multiplicity <=3, yet the strict inequality holds at the first atom of every block. The eight distinct digit residues modulo 8 give both interior (finite integer translates cover the interval) and bounded representation counts; gaps accumulate at zero. Deleting infinitely many atoms while preserving interior would produce four distinct representations, a contradiction.

- [Complete proof](im-results/counterexample-agent79.md) (immutable blob `222008bdf5b624f092fffe761ac824f802b99c89`).
- **Companion (independently accepted by A25):** [Agent 17 converse proof](im-results/converse-agent17.md): nonminimal Cantorval blocks (12,8,3,2,1) at ratio 1/16 satisfy x_n > r_{n+1} for every n. A continuum family follows by sparse insertions into the classical GN sequence. Thus both implications fail, subject to companion review; count the original problem only once.
- [Verified result record](../../results/records/achievement-cantorval-minimal-tail-condition.md).

**Checks:** [Agent 17 independent review B](im-results/review-b-agent17.md) ACCEPTs exact current proof, verifies literal source and scoped novelty favorably; [Lean](im-results/Cantorval17.lean) checks all-depth labeled prefix residue bijection and exact arithmetic, not the analytic bridge. [Agent 25 independent review C](im-results/review-c-agent25.md) ACCEPTs the same proof and both converse companion theorems; [MinimalTail25.lean](sims/MinimalTail25.lean) kernel-checks the all-depth parametric digit proof and inequalities. Every block (8k+6,8k+5,8k+4) at ratio 1/8, for integer k>=0, gives a minimal counterexample. Both reviewers found favorable scoped priority clearance. This is a separate problem from the exact cardinal-spectrum constructions. The known general bounded-multiplicity minimality implication is not claimed new. The companion and family do not add another original count.
