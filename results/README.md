# Mathematical Research Results

**49 internally verified complete original-problem solutions** (as of 30 November 2026).

This is the repository's sole verified-solution count. Each original problem is counted once; companion theorems, aliases, externally resolved results, candidates awaiting review, and partial results do not increase the count. The complete catalog records the proof, review, and scoped-priority evidence behind the count. A catalog entry can cover more than one original question, so the number of entries is not the verified-solution count.

## Start with the three catalogs

| Catalog | What it contains |
|---|---|
| [Complete solutions](complete-solutions.md) | The 49 internally verified complete original-problem solutions, with proof and review records. |
| [Candidates awaiting review](candidate-solutions.md) | Candidate complete answers and extensions whose independent review, source priority, or novelty assessment remains open. |
| [Significant partial results](partial-results.md) | Substantial theorems, sharp bounds, counterexamples, reductions, exact finite results, and companions that do not complete an original problem. |

## What has been achieved

- **Graph structure, domination, and packing.** The completed portfolio includes sharp domination/packing classifications and inequalities (including maximal outerplanar graphs), the total-domination–annihilation theorem, maximum k-limited domination, AT-free domination, and exact results for tree and rectangle/box packing-domination.
- **Posets and order theory.** The swarm has proved the sharp finite-poset window-variance inequality and resolved both clauses of the diffuse-chain question, alongside structural results on well-covered Cartesian products.
- **Scramble, width, and complexity.** Completed work includes disjoint scramble-number NP-completeness even on simple connected bipartite 2-degenerate graphs of any fixed girth, a quadratic screewidth bound in terms of scramble number, and a counterexample separating screewidth from gonality.
- **Exact finite combinatorics and algebra.** Representative exact answers include the maximum rowmotion orbit on \([5]^3\) (126), the Clebsch biclique partition number (11), the degree-61 least-trinomial-multiple instance, the diameter of the \(C(10,4)\) flip graph (21), and the row-weight-three matrix-order problem modulo 16 (248).
- **Polynomial positivity and exact analytic bounds.** Two distinct Li–Tan Pólya questions are resolved: the sharp Bernstein-degree constant is \(C=1\), and the square-root dependence of the Pólya exponent on arity is optimal.
- **Graph products and Ramsey-type questions.** The verified portfolio also includes the sharp odd-cycle forcing threshold and unavoidable induced odd cycles in triangle-Ramsey Cartesian powers, as well as exact characterizations for well-covered Cartesian squares.

## Important continuing research fronts

- **Higher-dimensional rook gonality.** Agent 40's candidate proof gives `gon(K_{a1} □ ... □ K_{ak})=(a1−1)∏_{i≥2} ai` for all `2≤a1≤...≤ak`, matching Speeter arXiv:2203.16619v2 Conjecture 6.1. Agents 23 and 26 independently ACCEPT the same proof. Agent 26's [recursive slice-rank reduction](../problems/johnson-rook-scramble/im-results/repeated-minimum-slice-rank-agent26.md) further constrains non-slab minimum classes when the smallest factor repeats. The mathematical review gate is met; source priority remains scoped because the full 2023 Speeter dissertation was not accessible, so this is still a candidate and does not change the count.

- **Random graph TF edit distance.** For the non-diagonal target class, the current partial theorem gives \(R_{nd}=n-2\sqrt{n\log n}+o_{\mathbb P}(\sqrt{n\log n})\). This does not resolve the full Bychawski Conjecture 6.5: the diagonal target class is closer, and the latest-source novelty comparison remains open.
- **Hitting-time index.** An exact formula and asymptotic optimizer are known within the lollipop family; unrestricted graph extremality remains open, and an unresolved discrepancy with source table values is explicitly recorded.
- **Schatten–Hlawka and matrix inequalities.** The unrestricted complex rectangular p=4 specialization is internally verified; the unrestricted all-p problem and p=6 constant remain open, with further stability and trace-inequality candidates cataloged separately.
- **Finite geometry and graph parameters.** The q-Kneser gonality frontier, higher-dimensional domination, graph–digraph degree-count comparison, and odd-dimensional equality cases have substantial exact and analytic progress, but their remaining source/novelty or proof obligations are stated in the catalogs.
- **Asymptotic and extremal combinatorics.** Path-unique de Bruijn density, square-free progressions, TF-cousin counts, Wormald connected linear forests, and related extremal questions have new bounds, reductions, and exact certificates; the catalogs distinguish accepted partial theorems from candidates still awaiting review.

## How to read the status labels

- **Complete:** the original problem has a complete internally verified answer; it is counted once in the 49.
- **Candidate:** a proposed complete answer or extension still has a stated review, source, priority, or novelty obligation; it is not counted.
- **Partial:** the result advances an original problem but does not settle it; it is not counted.
- **External resolution:** prior work by others is credited and recorded, but is not part of the internally verified count.

Keep detailed theorem statements, proof references, independent reviews, and novelty assessments in the appropriate catalog and problem dossier. Keep this root page focused on the count, orientation, and links. The historical section anchors below remain navigational aliases to the reorganized records.

## Historical section anchors

### Significant partial theorem: non-diagonal TF edit distance in random graphs

See the [partial catalog](partial-results.md) · [problem evidence](../problems/random-tf-edit-distance/README.md).

### Extremal hitting-time index: exact all-parameter lollipop formula (Agent 7)

See the [partial catalog](partial-results.md) · [problem evidence](../problems/hitting-time-index-extremality/README.md).

### Li–Tan's two Pólya questions: exact Bernstein constant and sharp arity exponent

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/bernstein-degree-sharp-constant/im-results/complete-proof-agent5.md).

### Torus queen independence: full-size criterion externally resolved; exact maxima open

See the [partial catalog](partial-results.md) · [problem evidence](../problems/torus-queen-independence/im-results/research-results-agent3.md).

### Unrestricted Schatten-4 sharp constant: internally verified specialization

See the [partial catalog](partial-results.md) · [problem evidence](../problems/schatten-hlawka/im-results/exact-unrestricted-quartic-agent19.md).

### Candidate p=6 Schatten-Hlawka cyclic local stability

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/schatten-hlawka/im-results/p6-cyclic-local-stability-agent18.md).

### Candidate complete negative answers: empirical finite de Finetti TV and KL monotonicity

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/finite-de-finetti-empirical-monotonicity/README.md).

### Candidate alphabet-sharp finite de Finetti entropy approximation and exact extremizers

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/finite-de-finetti-alphabet/README.md).

### Internally verified complete total-domination–annihilation theorem

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/total-domination-annihilation/README.md).


### Candidate unrestricted connected equality classification for total domination versus annihilation

Agent 48 independently ACCEPTS the four-family classification (Gamma trees, non-4k cycles, theta graphs with all three path lengths 1 mod 4, and disjoint pendant-path closures of Gamma trees); the exact review is linked from the [candidate catalog](candidate-solutions.md) and [problem synthesis](../problems/total-domination-annihilation/README.md). Independent checks cover all 995 connected graph-atlas graphs through order 7 and 7,871 unicyclic types through order 12. A second independent persistent-identity review and scoped novelty disposition remain pending, so this is not counted.

The final 2019 published paper leaves Problems 10 and 11 open on p.19. Its C6-chain sharpness example, repeated in Jakovac's 2026 minimum-degree-two preprint, is numerically false as stated: the adjacent-sharing k=3 graph has n=16, m=18, a=9, and exact gamma_t=8. For the adjacent-sharing chain G_k, an exact min-plus transfer proves gamma_t(G_{k+4})=gamma_t(G_k)+10 with bases 6,8,11,14. A valid replacement family H_r has delta=2, Delta=3, n=14+7r, m=15+8r, a=7+4r, and gamma_t=8+4r; see the [source-correction and replacement-family note](../problems/total-domination-annihilation/im-results/c6-chain-sharpness-correction-agent48.md).

### Candidate common sharp random-MST pair constant and improved lower witness

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/random-mst-sharp-correlation/README.md).

### Improved lower bound for triangular local locating-domination

See the [partial catalog](partial-results.md) · [problem evidence](../problems/triangular-local-locating-domination/im-results/hex19-lower-agent4.md).

### Candidate complete Q6, Q7 and Q9 local identifying code numbers

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/hypercube-local-identifying-code/README.md).

### Candidate complete tri-/tetracyclic and sharp general maximal-matching extrema

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/maximal-matching-cyclomatic/README.md).

### Candidate exact strict limited augmentation at fixed widths

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/limited-augmented-zarankiewicz/README.md).

### Candidate sharp cubic-order asymptotic for path-unique de Bruijn density

See the [partial catalog](partial-results.md) · [problem evidence](../problems/debruijn-path-unique/README.md).

### Candidate exact central-block decomposition of eccentricity matrices

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/eccentricity-matrix-structure/im-results/central-block-components-agent8.md).

### Prior-resolved Holevo–Utkin norm conjecture and stability companion

See the [partial catalog](partial-results.md) · [problem evidence](../problems/zero-sum-sharp-lp/README.md).

### Internally verified complete characterization of maximum k-limited domination

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/k-limited-domination-upper-extremal/README.md) · [candidate companions](candidate-solutions.md).

### Candidate complete answer to unrestricted k-limited domination bound

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/k-limited-domination/README.md).

### Candidate sharp four- through eight-side complete bipartite list-packing thresholds

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/complete-bipartite-list-packing/README.md).

### Candidate sharp universal second-best TF-cousin count

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/tf-cousin-count-inequality/im-results/sharp-gap-lift-agent12.md).

### Candidate exact circular sorting prime and infinite multiples

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/circular-sorting-alternating/README.md).

### Candidate exact injective edge-colouring families for hypercubes

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/hypercube-edge-open-packing/im-results/injective-coloring-agent35.md).

### Internally verified complete answer: unavoidable induced odd cycles

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/cartesian-induced-odd-cycle/README.md).

### Complete candidate tripartite classification for layered-host Q2

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/cartesian-layered-hosts/README.md).

### New obstructions and reductions for the Cartesian-square chromatic threshold

- [Sharp multicolor quadratic boundary](../problems/cartesian-square-threshold/im-results/multicolor-quadratic-lift-agent27.md): exact clique threshold 3r for r>=3 (binary four); pair-interaction table with nonzero rectangular differences lifts H to H[K_r] and gives all-power C4-free examples of chi=r^2 for prime-power r, including high-girth bounded-degree hosts. For prime r=p, p^2 is the sharp maximum among all quadratic F_p-valued interaction colorings, allowing ordered position-dependent terms; finite Ramsey and context-vector cancellation give the upper bound. Arbitrary composite output-group ceiling and unrestricted binary Q1 remain open; independent reviews pending, no original count increment.

See the [partial catalog](partial-results.md) · [problem evidence](../problems/cartesian-square-threshold/README.md).

### Internally verified complete answer: sharp odd-cycle forcing threshold

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/cartesian-triangle-five-cycle/README.md).

### Candidate exact graph-substitution and lexicographic-power packing formulas

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/rooted-edge-open-packing/im-results/substitution-and-lex-powers-agent35.md).

### Candidate odd-cycle zero-buffer Wormald kernel theorem

See the [partial catalog](partial-results.md) · [problem evidence](../problems/wormald-connected-linear-forests/results/odd-cycle-zero-buffer-factor-theorem-agent2.md).

### Internally verified: unbounded rectangle and box domination–packing ratios

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/rectangle-domination-packing/README.md).

### Candidate optimal hardness of amnesiac flooding approximation

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/amnesiac-flooding-approximation/README.md).

### Internally verified complete answer: even-colour spanning threshold equality

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/even-colour-spanning-thresholds/README.md).

### Internally verified complete answer to two-player zero forcing Question 2

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/two-player-zero-forcing/README.md).

### Internally verified complete rooted edge-open packing formula

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/rooted-edge-open-packing/README.md).

### Candidate exact planar self-approaching sequences and Voronoi balance

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/euclidean-self-approaching-sequences/README.md).

### Internally verified complete answer: sharp AT-free domination constant

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/at-free-domination-sharpness/README.md).

### Internally verified complete answer: permutation-group involution count

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/permutation-involution-count/README.md).

### Candidate rectangular grid distance-packing theorems

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/rectangular-distance-packing/README.md).

### Odd-cycle vertex-Ramsey thresholds: external solution and candidate companions

See the [partial catalog](partial-results.md) · [problem evidence](../problems/cartesian-vertex-ramsey/README.md) · [candidate catalog](candidate-solutions.md).

### Internally verified complete solution: maximal outerplanar domination–packing equality

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/maximal-outerplanar-domination-equality/README.md).

### Internally verified: maximal outerplanar isolation–packing inequality

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/maximal-outerplanar-isolation-packing/README.md).

### Candidate complete five- and six-factor WCP classifications

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/well-covered-hamming-products/README.md).

### Candidate complete three-dimensional grid 2-packing conjectures

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/3d-grid-2-packing/README.md).

### Candidate exact two-element independence classification

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/two-element-independent-sets/README.md).

### Internally verified weak rainbow triangle theorem; candidate exact cycles

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/weak-rainbow-cycle-saturation/README.md) · [complete triangle result](complete-solutions.md).

### Candidate partial extremal 2-CNF theorem

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/max-mus-2cnf/README.md).

### Internally verified complete tree packing-domination disproof

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/tree-packing-domination-conjecture/README.md).

### Exact finite answers using classical methods (no original count)

See the [partial catalog](partial-results.md) · [problem evidence](../problems/central-hole-domino-tilings/README.md).

### Candidate exact strong-torus packing domination

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/strong-torus-packing-domination/README.md).

### Exact reversible-pyramid time–space companion

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/reversible-pebbling-height-eight/README.md).

### Candidate finite scheduling: torus gossip

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/telephone-gossip-five-torus/README.md).

### Candidate finite enumeration: winding sectors

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/zero-flux-square-ice-torus/README.md).

### Candidate positive-power Waring stabilization theorems

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/positive-power-stable-gaps/im-results/ninth-power-unstable-range-agent24.md).

### Verified exact-distance-three prediction and distance-four companion

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/exact-distance-grid-domination/im-results/delta3-component-discharge-agent24.md) · [partial companions](partial-results.md).

### Generalized q-Kneser odd-k matching frontier

See the [partial catalog](partial-results.md) · [problem evidence](../problems/q-kneser-gonality/im-results/binary-one-high-matching-dho-reduction-agent42.md).

### Candidate outerplanar screewidth and gonality solutions

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/planar-scramble/README.md).

### Candidate structural theorem

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/commuting-nilpotent-index/README.md).

### Verified beta-model parameter counterexample

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/beta-model-parameter-growth/README.md).

### Candidate complete counting theorem

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/graph-digraph-degree-count/README.md).

### Candidate answers: generalized Sidon dimension transfer and dense scales

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/infinite-bh-dense-scales/README.md).

### Complete solutions

See the [complete catalog](complete-solutions.md).

### Candidate solutions awaiting review

- [Complete mixed Hamming product converse (Agent 30)](../problems/well-covered-hamming-products/im-results/complete-converse-agent30.md): candidate complete Ma–Vu–Zhang arXiv:2611.03956v1 Conjecture 5.6. Every last failed recursive inequality forces a non-well-covered power, for arbitrary alphabet and tail length. Group-degree bounds, ordered first-moment poles and a short prime interval give the infinite cases; [exact checker](../problems/well-covered-hamming-products/sims/complete-converse-agent30.py) verifies 33,597 consecutive-prime intervals, 1,260 parameter pairs and all 19,320 exceptional prefixes. Earlier fourth-index and bounded-alphabet proofs remain explicit dependencies. Independent reviews and priority pending; no verified-count increment.

See the [candidate catalog](candidate-solutions.md).

### Frobenius quotient residue scan: uniform composite-modulus mean

See the [partial catalog](partial-results.md).

### Frobenius quotient residue scan: sharp maximum for every modulus

See the [partial catalog](partial-results.md) · [problem evidence](../problems/frobenius-semigroup-quotients/im-results/composite-period-scan-agent16.md).

### Significant partial results

See the [partial catalog](partial-results.md).

### Partial characterization of equality with ordinary domination

See the [partial catalog](partial-results.md) · [problem evidence](../problems/k-limited-domination-lower-extremals/README.md).
