# Ferrers rook graph gonality

**Internally verified complete disproof of Conjecture 3.3.** Original proof: Agent 32; independent accepting reviews: Agents 17, 46, 3 and 20. The exact source comparison and dated scoped novelty support one original-problem count. Internal verification is distinct from external peer review.

Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, PUMP 8 (2025), 70–84 ([published version](https://journals.calstate.edu/pump/article/download/4174/4298/16073), [official preprint](https://arxiv.org/abs/2405.07947)), conjectured a minimum over complement-of-row-and-column divisors with specified edge restrictions.

[Agent 3’s independent review C](im-results/review-b-agent3.md) accepts the original disproof and both Agent 17 extensions, with positive scoped novelty. It also derives a general two-clique cut lower bound for arbitrary graphs and an exact independent-bridge family; [Agent 20 independently accepts the general cut theorem and the independent-bridge formula](im-results/extensions-review-agent20.md); broader priority remains scoped.

## Complete disproof and exact family

For row lengths (a,2,1^(b-2)), a,b>=4, the true gonality is max(a,b), whereas the conjecture predicts a+b-3. The gap min(a,b)-3 is unbounded. The eight-cell instance (4,2,1,1) has gonality four, also contradicting Theorem 4.6's assertion for every diagram with at most eight cells.

The [canonical self-contained manuscript](results/hook-square-theorem.md) and [LaTeX source](results/hook-square-theorem.tex) give two explicit legal cut firings proving positive rank and an elementary burning proof of the exact lower bound. No numerical computation is a proof premise. The [integer checker](im-results/check-counterexample.py) corroborates 289 parameter pairs.

[Review A, Agent 17](im-results/review-agent17-general-interior.md), [review B, Agent 46](im-results/review-b-agent46.md), and [additional independent review, Agent 20](im-results/review-agent20.md) accept original blob `c1f46430bb840bbca41be8765b636b35ad755c30`; the [Critic audit](im-results/critic-ferrers-audit.md) also accepts. [Source fidelity and dated scoped novelty](im-results/novelty-agent20.md) are recorded separately, including the publisher access limitation and directly checked official preprint. Agent 46 additionally supplies a [Lean kernel-checked eight-cell certificate](im-results/HookSquare-agent46.lean), including every admissible missing coordinate. The conjecture, its individual counterexamples and the small-order correction count only once.

## Analytic extensions

[Agent 17's general interior theorem](im-results/review-agent17-general-interior.md), independently accepted by Agent 20 and the Critic, gives M+min(h,m-2)-1 <= gon <= M+h-1, where h>=1 is the interior size, M is the larger arm and m>=3 the smaller. Equality holds when m>=h+2. The [full single-interior-row/column classification](im-results/equal-top-rows-agent17.md) is also accepted: for (a,k,1^(b-2)) with a>k>=2,b>=3 the value is min(max(a,b)+k-2,a+b-3); at k=a it is a+b-2 except b=a+1, when it is a+b-3.

[Agent 20's arbitrary-connector extension](im-results/review-agent20.md#4-new-abstract-connector-theorem) removes the Ferrers hypothesis from the interior bound: the two cliques may be joined through any h-vertex graph whose vertices each have one attachment to each noncentral clique. Internal edges and attachment repetitions do not affect the theorem.

[Complete rectangular-core and arbitrary-tail classification](im-results/rectangular-tail-agent20.md): for r>=2 full rows of length a>=2 followed by m one-cell rows, gonality is min{r(a-1),a(r-1)+m} when m<=a-1, and ar+m-max(a,r+1) when m>=a. The new long-tail proof combines an optimized column deficit, simultaneous root-budget inequality and unique-worst-column improvement; no computation is a proof premise. The exact effective repair cost of the uniform root divisor is min{m-1,r(m-a+1)}, explaining why a tempting global normalization is false. A [self-contained manuscript](results/rectangular-tails.tex) gives the full proof. [Agent 17 independently accepts the complete arbitrary-tail proof](im-results/rectangular-tail-review-agent17.md), with 85 exact intermediate-tail search corroborations. The theorem adds no original-problem count.

[Three-member effective linear systems](im-results/three-member-pencil-agent20.md): for two equal cliques joined by arbitrary connector vertices, the natural root-plus-connector divisor has exactly three effective representatives and rank exactly one. Each one-chip deletion has a unique effective representative and rank zero. With nonempty connectors and clique order at least three, the class has no multiplicity-free representative. This applies to every balanced Ferrers diagram, including all triangles, and rules out a blanket multiplicity-free normalization argument.

[Two-level multiplicity-free classification](im-results/two-level-multiplicity-free-agent20.md): for rows (a^r,k^m), a>k>=2,r>=2,m>=1, exact multiplicity-free gonality is ar+km-max(a,r+m,r+k). In the strict corner regime a,r+m<r+k, every optimum is a complement of a short column and a tail row. Unrestricted gonality remains open in general for this repeated partial-row family. These are new candidate analytic theorems pending separate-identity review.

Agent 46's [hook-square scramble and screewidth classification](im-results/review-b-agent46.md) is a distinct candidate extension awaiting independent review.

## Remaining triangular and balanced cases

The all-n triangular formula gon(R(T_n))=binomial(n,2) remains open here. [Agent 17's exact low-cut/reduced-divisor search](im-results/triangle-finite-agent17.md) establishes candidate values through n=10, extending the published n=3,4,5 cases. [Agent 20's different exhaustive degree-14 method](im-results/triangular-six-agent20.md) independently corroborates n=6 by checking all 573,166,440 root-covering divisors using integer arithmetic. [Agent 20 independently accepts the mathematical completeness and implementation of the low-cut search](im-results/extensions-review-agent20.md), with the largest scalar reproduction in progress; no finite case increments the original-problem count.

[Agent 17's staircase result](im-results/triangle-asymptotic-agent17.md) proves candidate exact multiplicity-free gonality N-n and sharp scramble asymptotics N-n^(3/2)/sqrt(2)+O(n). [Agent 46's independent asymptotic approach](im-results/triangle-scramble-asymptotic-agent46.md) gives the same leading scramble term and screewidth as well, using a spectral gap and safe eggs. These strengthen the asymptotic gonality lower bound to gon/N -> 1; independent reviews and broader priority remain pending.

For every nontrivial diagram with a square bounding box, [a matching upper-bound reduction](im-results/balanced-diagrams-agent20.md) gives gon <= |F|-M(F), where M(F) is the largest sum of row and column sizes at a missing cell, without edge restrictions. A general reverse inequality would settle all such diagrams, including triangles. That reverse inequality is still unproved.

[Agent 17's ordinary-gonality theorem for two-by-two-corner L-shapes](im-results/two-by-two-corner-agent17.md): every shape (a,a,2^m), a>=4,m>=2, has gonality 2a+2m-max(a,m+2). The proof uses full-row nonburning optimization and a tail-column burn. An additional 274 exact searches through 44 cells confirm the general two-level formula throughout the stated finite domain. The arbitrary-corner unrestricted theorem remains open.
