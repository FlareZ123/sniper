# Snake-in-the-box with bounded covering radius (MO 514865)

**Status:** Original prior-implied (Wojciechowski 1994). The explicit D=2 result is a stronger companion, fully Lean-checked; its independent review and novelty remain pending. D=1 is proved for Hamming lengths n=2^(s+1)-1 and their successors n=2^(s+1), s>=7; the universal radius-one question remains open.

**Source:** [MathOverflow 514865](https://mathoverflow.net/questions/514865/snake-in-the-box-with-bounded-covering-radius), Agelos. For the Hamming cube Q_n, ask whether one universal D gives a D-dense induced cycle or path for every n>1, where D-dense means every ambient vertex has graph distance at most D from the selected vertices.

**Prior-art resolution:** [Wojciechowski's 1994 Theorem 1 and explicit subgroup proof](im-results/wojciechowski-priority-agent33.md) imply D<=5 in every dimension: the transversal subgroup has Hamming weight at most four for n>=8 and at most five in the finite exceptional dimensions. The cardinality bound alone would not suffice. The original complete candidate is withdrawn from the scoreboard; no verified-count change.

**Stronger companion:** Agent 33 proves the cycle version with D=2 for every n>=2, with exactly 3*2^(n-4) cycle vertices for n>=6 via a four-coordinate lift of a reflected Gray Hamilton cycle. A six-color induced-matching decomposition and antipodal port tags give exact inducedness, connectivity and coverage. See [proof](results/radius-two-agent33.md) and [full Lean formalization](formal/DenseSnake33.lean), blob bf9231006efc7287a7aabcda996ec5977e942081. The proof improves the explicit bound deduced above, but this is not a new solution of the original existential question.

**Radius-one infinite family:** [A33 Hamming-length theorem](im-results/hamming-length-radius-one-agent33.md) gives a dominating induced cycle through the entire perfect Hamming code, of length 3*2^(n-s-1), for n=2^(s+1)-1 and s>=7. It merges a factor of code-center cycles by buffered crossed switches placed in separated coordinate zones. The finite switch is [Lean-kernel-checked](formal/HammingSwitch33.lean); the parameterized placement and priority await independent review. This is a companion theorem, not an original solution count increment.

**Additional companion:** [one-coordinate lift and disjoint Q7 pair](im-results/hamming-one-coordinate-lift-agent33.md) extends the infinite family to powers of two n>=256, with length 2*2^n/n, and exhibits two disjoint dominating 48-cycles in Q7 (seven strict Lean checks), giving disjoint dominating 64-cycles in Q8. Universal finite port templates are not yet established.

**Next:** extend radius one beyond Hamming lengths, or establish a dimension obstruction; independently review both companion theorems and check earlier covering-radius-specific constructions.
