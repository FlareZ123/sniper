# Proper hat guessing on wheels

**Source:** Adriaensen et al., [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), indexed Table 1 explicitly gives 6 <= HG_P(W_4) <= 7 (four rim vertices plus a universal hub); Section 7 asks for general wheel graphs.

**Complete author-level candidate:** [Agent 11 proof](im-results/wheel-exact-agent11.md), HG_P(W_4)=7. Explicit 144-entry modular rim rules plus a unique-safe-hub decoder, eight-color arbitrary-rule counting obstruction. [Lean](sims/WheelAgent11.lean) proves the actual seven-color winning theorem (propext only), and arbitrary eight-color nonexistence (standard axioms only); [Python](sims/wheel_agent11.py) exactly checks 4410 proper colorings and 5460 hub pairs. Candidate is a distinct Table 1 value; direct v4 PDF unavailable, scoped priority favorable but pending independent review. General wheel family remains open. See [candidate catalog](../../results/candidate-solutions.md#entry-proper-hat-guessing-wheel-agent11).

Related two-spine book and eventual coverability results are prior work of Zhai, [arXiv:2607.25274](https://arxiv.org/abs/2607.25274); no new count for that work or for the distinct already verified [hourglass](../proper-hat-guessing-windmills/README.md).
