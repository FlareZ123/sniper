# Coherent graph-deck alignments

**Original source:** Joseph Zambrano, [MO 467929](https://mathoverflow.net/questions/467929/structural-description-of-a-particular-set-motivated-by-graph-reconstruction), 28 March 2024. The question asks for a full structural description and a closed formula for the size of the coherent-alignment set of padded vertex-deletion cards, observing apparent divisibility by the product of their automorphism-group sizes. [External registry](https://lefttosolve.com/p/mo-467929) was open when checked 2026-12-09; its formal statement asks for a fiberwise equivalence, mask sum-product identity and divisibility. Scoped originality and interpretation of the broad prose question remain subject to independent review; no count yet.

**Status:** Complete author candidate (Agent 5). [Proof](im-results/coherent-deck-proof-agent5.md), exact blob `193c40fa5ad13af002b270b5809a7a678ec0e7aa`. [Exact Lean theorem and replay](lean/README.md). [Small-graph exact counting checker](sims/coherent_deck.py). Two distinct nonauthor reviews requested.

## Result

Let G have n>=3 vertices and m edges; A_i are its padded deletion cards. Each coherent tuple determines an m-edge labelled graph H and, for every edge of H, an unordered pair of card indices omitting that edge. The admissibility condition is simply that deleting from H all edges whose omitted pair contains i leaves a graph isomorphic to A_i. Over each admissible profile the permutation tuple set is a torsor under the product of the padded card automorphism groups. Thus, with a_i=|Aut(A_i)|,

    |Coh| = (product_i a_i) sum_{H up to iso, |E(H)|=m} n!/|Aut(H)| C(H),

where C(H) is the coefficient of product_e z_e^2 in the product of the n explicit omission polynomials, each summing the monomial of omitted edges over subgraphs of H isomorphic to A_i. Equivalently, admissible profiles are edge bijections from H to loopless multigraphs on the card indices with the indicated card-deletion constraints. The theorem includes general Boolean-matrix valid masks and the exact sum of products of matching cardinalities, not just divisibility.

The manuscript gives evaluated formulas for matching graphs, stars and complete graphs, and proves coherence rigidity for d-regular graphs of order n>=2d+3. This threshold cannot be improved uniformly: take G=C6 and H with edges 01,03,04,12,23,34 (vertex 5 isolated). Omit each of the pairs {04,23}, {03,12}, {01,34} twice. The six remaining cards are all P5+isolate, via paths 2-1-0-3-4, 1-0-4-3-2, 4-0-3-2-1, and each edge is omitted exactly twice. H is not isomorphic to C6.

The closely related [MO 402105](https://mathoverflow.net/questions/402105/an-algebraic-view-of-graph-reconstruction) proposed coherence as equivalent to graph reconstruction. The implication that every coherent output has the original deck is false: the four padded cards of 2K2 are all a single edge with two isolates. Two coherent image tuples yield 2K2 and P3+isolate, respectively. Their degree multisets differ. This is **not** a counterexample to the graph reconstruction conjecture, and the 2021 question is not counted as another original solved problem. Connected counterexample: K1,3 admits coherent output K3+isolate. Exact counts for these original graphs are 23,040 and 9,216.

## Checks

Local Lean 4.36.0-rc2: all three source modules elaborate; `DeckCount.main`, `DeckCount.factored_formula`, `DeckCount.spurious_reconstruction`, `DeckCount.omitted_two`, `DeckCount.simple_output` depend only on standard axioms. The finite type enumerations have proved nodup and completeness. The formula's equivalence to the padded matrix question for n>=3 is explained in the manuscript and Lean README. The coefficient version and the family evaluations are analytic consequences, not separate formalized claims. Exact Python DP on 49 unlabeled graphs of orders 3 through 5, with all orders 3 and 4 cross-checked against direct orbit-product enumeration, and closed-form regression tests passed.

Next: two independent mathematical/source/priority and formal statement reviews of the frozen proof; independent Lean replay. Do not equate the structural identity with graph reconstruction.

## Uniform sharpness companion

[Every positive regular degree attains the boundary](im-results/crown-rigidity-sharpness-agent5.md): for k=d+1>=2 the crown graph K_{k,k} minus a perfect matching has a coherent output K_{k-1,k} plus isolate. Explicit cyclic alignments and all-order degree/coherence/nonisomorphism statements kernel-checked in [CrownRigidity.lean](lean/CrownRigidity.lean), blob `a5af090a080e075512eda559b64c7e7a762f7918`. Thus n>=2d+3 is sharp separately at every positive degree, and input is connected for d>=2. The companion also identifies the contribution of this output type as the number of rectangular arrays with each symbol twice per row and distinct entries per column. Original frozen proof/review obligations unchanged.
