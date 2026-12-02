# Waiting-time equality versus consecutive Wilf equivalence

**Original question:** Does equality of expected first-occurrence waiting times imply consecutive Wilf equivalence? See Elizalde (joint with Lin), [AMS Albany October 2024 talk, slide 28](https://math.dartmouth.edu/~sergi/papers/penneys_game_talk_AMS-Albany.pdf), and the forward implication in [Elizalde--Lin, Section 2](https://arxiv.org/html/2404.06585v4#S2). Scoped searches on 2026-12-02 found no converse resolution; indexed talk text accessible, slide screenshot unavailable. Distinct from their best-response Problem 6.2 and the Markov model.

**Status: rigorous partial theorem; independent review pending.** For nonoverlapping patterns through length 400 the converse holds. In all lengths, equal means for nonoverlapping patterns force equal length and equal second and third cluster counts, given by explicit binomial formulas. 5,353,299 endpoint triples checked exactly, including unrealizable types. The remaining all-length arithmetic injectivity problem and the unrestricted overlapping-pattern case are unresolved.

- [Proof and reduction](im-results/nonoverlap-waiting-time-agent19.md)
- [Exact replay](sims/nonoverlap_wait_agent19.py)
