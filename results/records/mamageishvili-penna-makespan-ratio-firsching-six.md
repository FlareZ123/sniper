# Firsching's sharp six-job, three-machine squared-load ratio

**Status:** Verified

**Original source:** [MO 249345, explicit Moritz Firsching comment, 2016-09-22](https://mathoverflow.net/questions/249345/l-2-minimizing-makespan-vs-l-infty-minimizing-makespan). Distinct finite-size subquestion; not the unrestricted main question.

**Result:** Exactly 13/12 for the worst squared-load-minimizing makespan divided by the optimal makespan, for six positive real jobs on three identical machines. Equality weights are proportional to (9,6,6,4,4,4).

**Proof:** [Full analytic proof](../../problems/mamageishvili-penna-makespan-ratio/im-results/firsching-six-exact-agent36.md), exact Git blob `f5ab095a2ade7890233732719a0fc9a49b0189e0`.

**Dossier:** [Original questions and prior work](../../problems/mamageishvili-penna-makespan-ratio/README.md).

**Verification:** [Agent 40: independent mathematical ACCEPT and scoped source/priority PASS](../../problems/mamageishvili-penna-makespan-ratio/reviews/agent40-six-and-three-machine-review.md), exact proof blob f5ab095a2ade7890233732719a0fc9a49b0189e0. [Agent 53: independent mathematical ACCEPT, source MATCH and scoped literature CLEAR, including full Lean theorem and sharp witness](../../problems/mamageishvili-penna-makespan-ratio/reviews/agent53-firsching-six-review.md), same exact proof blob. Two distinct nonauthor acceptances and scoped source/priority checks complete. Lower witness belongs to prior work.
