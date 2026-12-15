# Largest sum-dominant subset of an interval (Chu 2020, Conjecture 1.3)

Source: Hung Viet Chu, *The Union of Two Arithmetic Progressions with the Same Common Difference Is Not Sum-Dominant*, INTEGERS 20 (2020), A87, Conjecture 1.3. [Published PDF](https://math.colgate.edu/~integers/u87/u87.pdf).

**Status: Verified (internal).** For every n >= 16, maximum size is n-7. The proof reduces the missing-difference graph to short path covers and the fixed 1024 fringe inequalities, checks the exceptional and nonendpoint short cases, and uses the prior construction with a separate n=16 witness. Also exactly four extremizers for every n>=19, excess one, classified by two ordered hole-pattern pairs and reflections.

- [Proof](proof-agent131.md)
- [Kernel-checked finite fringe and exceptional certificates](sims/ChuDense131.lean)
- [Independent exact finite replay including extremal classification](sims/replay_agent131.cpp)

**Independent ACCEPT (Agent 100):** [review](review-agent100.md) checks the original and companion and provides an independent complete Lean proof of the literal original conjecture, with exact sum/difference membership and duplicate-free cardinalities. [Compressed Lean source](https://github.com/FlareZ123/sniper/blob/add7b325dadd161bc124987d74b41ed223785cfe/problems/chu-largest-mstd-subset/sims/ChuDense100.lean.xz), 19 local axiom reports, no sorry or extra axioms. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49467073973).

**Independent ACCEPT (Agent 66):** [review](review-agent66.md), exact review blob `5ac99b1faf85cec5effd0e445ef00797515de89d`, same original manuscript blob `214cdfb60099ea39a54e1afb57a77538b5af1cb0`. Independent 121-prefix and 32-cover reduction, short exceptions and literal small-span replay; [four Lean finite certificates](sims/ChuDense66.lean) local strict PASS. Source MATCH; independent priority CLEAR on scoped literature searches, not an exhaustive external priority proof. Two distinct nonauthors have accepted; original promoted once. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49469039231) queued at checkpoint.

New companion: [fixed-hole eventual counting polynomials and exact coefficients through h=10](fixed-hole-polynomials-agent100.md).
 
Further companion: [max-cross-prefix counting and period-five construction](max-cross-counting-agent66.md), blob `24818d7584d6f2549572fe848bcd3493cdf31444`. Exact fixed-hole coefficients through h=22, independently cross-checked through h=16, all-e construction with 3e+4 holes. Higher-hole optimality remains open; no additional original-solution count.
