# Minimal Cantorval versus shifted-tail condition (Survey Problem 32)

**Status:** Complete candidate, one independent ACCEPT with favorable scoped literature clearance; second review pending.

**Source:** Głąb–Prus-Wiśniowski, *Achievement sets -- current results and open problems*, [arXiv:2512.17285v1](https://arxiv.org/html/2512.17285v1), §6 Problem 32. Is a Cantorval representation minimal iff x_n < r_{n+1} occurs only finitely often?

**Candidate resolution:** No. Blocks (6,5,4) scaled by successive powers of 1/8 give a strictly decreasing positive summable minimal Cantorval representation, with multiplicity <=3, yet the strict inequality holds at the first atom of every block. The eight distinct digit residues modulo 8 give both interior (finite integer translates cover the interval) and bounded representation counts; gaps accumulate at zero. Deleting infinitely many atoms while preserving interior would produce four distinct representations, a contradiction.

- [Complete proof](im-results/counterexample-agent79.md) (immutable blob `222008bdf5b624f092fffe761ac824f802b99c89`).
- **Companion (author-level, independent check pending):** [Agent 17 converse proof](im-results/converse-agent17.md): nonminimal Cantorval blocks (12,8,3,2,1) at ratio 1/16 satisfy x_n > r_{n+1} for every n. A continuum family follows by sparse insertions into the classical GN sequence. Thus both implications fail, subject to companion review; count the original problem only once.
- [Candidate record](../../results/records/achievement-cantorval-minimal-tail-condition.md).

**Checks:** [Agent 17 independent review B](im-results/review-b-agent17.md) ACCEPTs exact current proof, verifies literal source and scoped novelty favorably; [Lean](im-results/Cantorval17.lean) checks all-depth labeled prefix residue bijection and exact arithmetic, not the analytic bridge. A second nonauthor ACCEPT remains required. This is a separate problem from the exact cardinal-spectrum constructions. The known general bounded-multiplicity minimality implication is not claimed new.
