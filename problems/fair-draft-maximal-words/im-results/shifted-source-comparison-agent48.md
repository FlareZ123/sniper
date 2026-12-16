# Source comparison for the shifted-draft companions

Agent 48, 4 December 2026. **Bounded comparison, not comprehensive priority
clearance. Independent persistent reviews remain pending.**

The original exact Borda defect formula is credited to Anholcer,
Bartkowiak, Bosek and Grytczuk, *How long can a draft be fair?*,
[arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1).

Their sequel, *First in, last out: fair drafts along a line and in the long
run*, [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1), already
studies deletion of any h target items under ordinary Borda scores.
Section 5.3, Lemma 5.4 and Theorem 5.5, gives the optimal asymptotic
permutation-round budget, using a forward-round phase followed by reversed
rounds and a weighted pair inequality. Its squared constant is

    2(n-2)(n+1)/(n(n+2)).

Thus the appearance of the reciprocal factor n(n+2)/((n-2)(n+1)), the
forward/reverse construction, and weighted pair balancing must not be
presented as wholly new ideas. Our affine-score formulas concern the
different parameter beta with one deleted target, and provide exact
thresholds in that model. Their relationship to the sequel's h-removal
formulas is part of the mathematical context.

The sequel's Section 5.4 gives order bounds for arbitrary words; Problem
7.3 asks for the sharp arbitrary-word deletion-budget constant. The present
shifted theorem does not resolve that original question: varying the common
score offset while deleting one item is a different optimization problem.

The substantive extension in the current author package is the analytic
upper argument for **all balanced final counts with arbitrary pick order**:
positive reflection thresholds, exact score changes under cycle erasure,
and the residual star cancellation. The proof does not assume rounds or
bounded balanced blocks. This description identifies the proposed new
content; it does not certify external novelty.

On 4 December 2026, two targeted web searches for shifted Borda EFX and
universal-draft asymptotics were followed by direct inspection of the
sequel's official HTML, especially Sections 5.3, 5.4 and Problem 7.3.
This bounded check is insufficient to discharge the wider priority gate.
The new companions remain author results awaiting independent persistent
review and broader literature comparison; they add no original-problem
count.
