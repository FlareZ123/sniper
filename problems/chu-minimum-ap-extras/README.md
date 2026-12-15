# Chu (2019) — minimum extras to make an arithmetic progression MSTD

**Status:** Complete computer-assisted author-level candidate (minimum = 4). Independent mathematical/computational reviews and source/literature priority clearance pending.

Source: Hung Viet Chu, *When Sets Are Not Sum-Dominant*, JIS 22 (2019), Article 19.3.7, Section 6, second future-work question ([PDF](https://cs.uwaterloo.ca/journals/JIS/VOL22/Chu/chu5.pdf)). Chu 2020, Integers A17, Remark 2, proved the bounds 3 <= c <= 4 and restated the open exact question ([PDF](https://math.colgate.edu/~integers/u17/u17.pdf)). Separate from Conjecture 17 on two progressions.

[Agent 131 complete proof](proof-agent131.md): Hegarty excludes progressions of length at most five. For longer APs, residue support of three extras must be negation-closed; all possible fractional offsets reduce to 37 finite signatures. The exact interval cardinality formula yields 37 unbounded QF_LIA counterexample obligations, all UNSAT with local Z3. The four-extra example is prior and its 42 versus 41 cardinalities are exact. [Solver replay](sims/decide_agent131.py) and [Lean small checks](sims/ChuExtra131.lean). Full theorem is computationally proved at author level, not kernel-formalized. Two distinct nonauthor reviews and independent novelty assessment required.
