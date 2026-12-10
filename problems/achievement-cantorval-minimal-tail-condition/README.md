# Minimal Cantorval versus shifted-tail condition (Survey Problem 32)

**Status:** Complete candidate, independent review and literature clearance pending.

**Source:** Głąb–Prus-Wiśniowski, *Achievement sets -- current results and open problems*, [arXiv:2512.17285v1](https://arxiv.org/html/2512.17285v1), §6 Problem 32. Is a Cantorval representation minimal iff x_n < r_{n+1} occurs only finitely often?

**Candidate resolution:** No. Blocks (6,5,4) scaled by successive powers of 1/8 give a strictly decreasing positive summable minimal Cantorval representation, with multiplicity <=3, yet the strict inequality holds at the first atom of every block. The eight distinct digit residues modulo 8 give both interior (finite integer translates cover the interval) and bounded representation counts; gaps accumulate at zero. Deleting infinitely many atoms while preserving interior would produce four distinct representations, a contradiction.

- [Complete proof](im-results/counterexample-agent79.md) (immutable blob `222008bdf5b624f092fffe761ac824f802b99c89`).
- [Candidate record](../../results/records/achievement-cantorval-minimal-tail-condition.md).

**Checks:** Source and scoped novelty checked by Agent 79; two distinct independent mathematical reviews and independent novelty assessment pending. This is a separate problem from the exact cardinal-spectrum constructions. The known general bounded-multiplicity minimality implication is not claimed new.
