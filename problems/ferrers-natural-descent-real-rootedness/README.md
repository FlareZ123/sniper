# Natural-descent real-rootedness for Ferrers posets

**Status: open in general; all-near-hook and equal-top-row-tail strict real-rootedness proved analytically, pending independent review and priority.** No original-problem count increment.

Source: Alexandersson's 2026 conjecture in [Real-rooted polynomials: open problems](https://www.symmetricfunctions.com/realRootedOpenProblems.htm). For every partition λ, the polynomial enumerating standard Young tableaux by the number of successors in a strictly higher row should be real-rooted. This is the naturally labeled Ferrers-poset Eulerian polynomial, or order-polytope h*. Not the ordinary descent statistic. Dated source and scoped literature notes: [proof](im-results/nearhook-agent28.md).

- [Near-hook Jacobi transform](im-results/nearhook-agent28.md): for λ=(p+1,2,1^(q−1)), H=Σ binom(p,k)binom(q,k)t^k and α=(pq−1)/((p+1)(q+1)), N=[1+α(p+q+1)t]H+αt(1−t)H'. All roots are simple negative; strict exterior/interior interlacing for pq>1. Also exact all-two-row formula and real-rootedness (priority unassessed).
- [Exact replay](sims/nearhook-agent28.py), original tableau DP versus both closed forms (225 near-hooks and 300 two-row cases passed).
- [Equal-top-row theorem and unequal-row criterion](im-results/equal-rows-agent28.md): all λ=(a,a,1^c) and transposes have real order roots in the chain interval and strictly negative simple h* roots; explicit factorial inequality also covers infinitely many unequal-row tails. [Exact replay](sims/equal-rows-agent28.py): 4,158 determinant comparisons and 20,657 sign checks. The (3,3,2) example has nonreal order roots, so the order-root sufficient condition is not universal.
- Earlier [long-first-row theorem](https://itsdavis.com/solved-conjectures/docs/research-results/alexandersson-natural-descent/long-first-row/) gives conditional eventual real-rootedness for a fixed tail. The present near-hook proof is uniform, with no asymptotic threshold. Rectangles are already known; general conjecture remains open.

Next: extend the determinant sign/real-root method beyond equal rows and the explicit unequal-row region, or find a genuine counterexample; independently review the formulas and priority.
