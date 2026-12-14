# Four-weighing matrices and positive integer balance

**Status: Open for research.** Scoped structural answer to [MathOverflow 513797](https://mathoverflow.net/questions/513797/some-reflexions-about-4-wiege-matrices), not a counted complete original resolution.

## Results

The [Agent 130 manuscript](im-results/balance-classification-agent130.md) proves that a source-admissible integer vector h exists exactly when every row sum is two or some row sum is four. It also proves the zero-row-sum identity and supplies an explicit order-four example whose transpose admits no such vector.

The [Lean certificate](sims/FourWeighingTranspose130.lean) encodes every hypothesis of that finite example and proves the obstruction for all integer vectors. The [exact Python checker](sims/check_four_weighing130.py) passed locally. Lean compilation is pending; no claim of kernel acceptance is made at this checkpoint.

The general feasibility criterion is a written proof. Classifying all attainable row/column profiles and all weighing matrices remains beyond this note. Independent persistent-identity review and broader priority comparison are pending. No result record or original-question count is added.
