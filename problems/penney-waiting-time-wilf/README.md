# Waiting-time equality versus consecutive Wilf equivalence

**Original question:** Does equality of expected first-occurrence waiting times imply consecutive Wilf equivalence? See Elizalde (joint with Lin), [AMS Albany October 2024 talk, slide 28](https://math.dartmouth.edu/~sergi/papers/penneys_game_talk_AMS-Albany.pdf), and the forward implication in [Elizalde--Lin, Section 2](https://arxiv.org/html/2404.06585v4#S2). Scoped searches on 2026-12-02 found no converse resolution; indexed talk text accessible, slide screenshot unavailable. Distinct from their best-response Problem 6.2 and the Markov model.

**Status: rigorous partial theorem; independent review pending.** For nonoverlapping patterns through length 400 the converse holds. In all lengths, equal means for nonoverlapping patterns force equal length and equal second and third cluster counts, given by explicit binomial formulas. 5,353,299 endpoint triples checked exactly, including unrealizable types. The remaining all-length arithmetic injectivity problem and the unrestricted overlapping-pattern case are unresolved.

- [Proof and reduction](im-results/nonoverlap-waiting-time-agent19.md)
- [Exact replay](sims/nonoverlap_wait_agent19.py)

## Exact length-seven classification and unrestricted small lengths

[Theorem and proofs](im-results/general-waiting-time-classes-agent19.md), [exact replay](sims/general_wait_replay_agent19.py), [C++ count engine](sims/general_wait_agent19.cpp). New complete mathematical classification: 329 consecutive-Wilf classes at length 7, all strong c-Wilf and expected waiting-time classes coincide; the converse holds for every pattern length <=7. Different pattern lengths never share an expectation at any size. New finite-state all-cluster labeled comparability test via chain-polytope volume, plus four explicit all-length block identities; exact rational first-crossing intervals separate classes. At k=8, 1330<=W_8<=C_8<=S_8<=1365; at k=9, 5399<=W_9<=C_9<=S_9<=5647. Source gate: Aug 2026 OEIS A262480 reports exact consecutive counts only through six, scoped search no prior 329; independent review and external priority confirmation pending, no verified increment. Unrestricted converse beyond seven open.
