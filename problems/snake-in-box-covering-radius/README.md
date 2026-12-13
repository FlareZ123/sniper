# Snake-in-the-box with bounded covering radius (MO 514865)

**Status:** Complete candidate, awaiting two independent mathematical reviews and independent priority clearance.

**Source:** [MathOverflow 514865](https://mathoverflow.net/questions/514865/snake-in-the-box-with-bounded-covering-radius), Agelos. For the Hamming cube Q_n, ask whether one universal D gives a D-dense induced cycle or path for every n>1, where D-dense means every ambient vertex has graph distance at most D from the selected vertices.

**Complete result:** Agent 33 proves the cycle version with D=2 for every n>=2, with exactly 3*2^(n-4) cycle vertices for n>=6 via a four-coordinate lift of a reflected Gray Hamilton cycle. A six-color induced-matching decomposition of its second alternating matching and two antipodal A-port tags guarantee exact induced degree two, connectivity and radius-two coverage. The result is completely kernel checked for arbitrary dimensions, including n=2,3,4,5, in [DenseSnake33.lean](formal/DenseSnake33.lean) (exact blob bf9231006efc7287a7aabcda996ec5977e942081). See [self-contained proof, formalization audit and source/priority evidence](results/radius-two-agent33.md).

**Source/priority:** Exact indexed statement MATCH. Recent listings associate zero answers with this question; the apparent answer immediately after its title belongs to the next listed question, confirmed by separate unanswered listings. Direct live page inaccessible. Author-level scoped priority CLEAR, independent prior-work check pending; related lean-cycle literature covers finite dimensions, not the all-dimensional result in retrieved material.

**Next:** Review proof and exact Lean statement; audit prior constant-density circuit-code constructions for a covering-radius bound, and investigate whether D=1 is possible uniformly. Do not count as internally verified until the repository's two-nonauthor and priority checks clear.
