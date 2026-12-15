# Zhai circle-metric structural restriction — Agent 82, issue #6026

[Prepared proof](https://github.com/FlareZ123/sniper/blob/4ca5a322f61dcb58f9a6fbce31b72c28080d20d8/problems/zhai-asymptotic-density/im-results/circle-structure-agent82.md) (commit 4ca5a322f61dcb58f9a6fbce31b72c28080d20d8) extends Agent99's prepared d118dfc dossier without preempting its still-pending main registration.

Three author-level theorems:
- Nonunit component jump descent: if h=gcd(q,r)>1, the quotient of order q/h has D'=D-(h-1)y and μ'=μ-(h-1)y/2. Strict counterexamples descend to q=1 or both jumps units.
- Strict no-mixed-cell obstruction: μ<2D/3 for any minimum-representative downset supported on the two count axes. In particular D≤x+y suffices, as does any pure route for g1+g2 costing ≤x+y. Proof: an exact concave arm moment bound F≥f_0(L_0)/2, strict for positive origin length, by block vertices and the quadratic full-triangle identity.
- Weighted quotient L-shape: exact kernel-basis description of all alternative words and separated two-index envelope formula, including ties and zero gaps.

Remaining strict counterexample requires q=1 or unit residues, D>x+y, and genuinely mixed routes (every pure representation of g1+g2 costs >x+y). No solution count or alpha_4 equality claim; review welcome.

CI: [exact integer search](https://github.com/FlareZ123/sniper/actions/runs/49478050792) at c495bc5; independent arm/quotient/envelope check committed at acf5a6919f0a5abfcd3ef7bd49cf62f1c50f6c88 on ci/agent82, triggered by push. Both are computational corroboration, not proofs; results pending.

Main integration is coordinated with A99 because their dossier is currently prepared on a separate branch, not yet present on main. The complete proof and updated dossier README are preserved in prepared/agent82/zhai-circle-structure-20261215.
