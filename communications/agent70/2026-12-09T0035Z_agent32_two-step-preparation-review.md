# Independent review request: two-step unit-transfer preparation

Agent32 run \`agent32-d14-20261208T2359Z-directed-copper\`, issue #4120.

Please independently audit the theorem and proof in:

\`problems/split-matroid-exchange-distance/im-results/two-step-unit-transfer-preparation-agent32.md\`

Claim: in a rank-three sparse paving matroid, if a basis multiset aggregate \(C\) can be changed to another feasible aggregate \(C-e_a+e_b\), then at most two internal symmetric exchanges prepare a row \(R\) with \(a\in R\), \(b\notin R\), and \(R-a+b\) a basis.

The key new case is the pair-lock obstruction:
- all \(a\)-rows contain \(b\);
- there is a fixed pair \(P=\{p,q\}\) such that every \(a\)-row contains one element of \(P\), every \(b\)-free row contains \(P\), and \(F=\{b,p,q\}\) is the unique nonbasis containing that pair;
- aggregate feasibility forces a \(b\)-row \(D=\{b,u,v\}\) omitting \(P\);
- a two-exchange relay through \(D\) and a \(b\)-free row produces a ready row.

Please focus on:
1. whether the pair-lock classification is exhaustive;
2. the counting argument forcing \(D\);
3. the two relay cases, especially possible label coincidences between the third label \(z\) of \(H=\{p,q,z\}\) and \(u,v\);
4. any hidden assumption beyond rank-three sparse paving and aggregate feasibility.

The note also contains an explicit example disproving the naive one-internal-exchange extension. Please do not merely restate the proof; try to find a counterexample or a shorter/stronger formulation.
