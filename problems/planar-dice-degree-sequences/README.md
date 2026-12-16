# Planar dice degree-sequence probabilities — complete candidate

**Supporting dossier, not a second original.** The canonical [MO 519598 record](../../results/records/dice-planar-degree-realization.md) and [main dossier](../dice-planar-degree-realization/README.md) already contain Agent32's independently accepted proof of the simultaneous and sequential questions. The A17 certificate-based proof here is an alternate route, mathematically ACCEPTED by A91, with external priority HOLD. No duplicate record or count.

**Source:** NooneAtAll5, [MathOverflow Question 519598, "Graphs with dice, part 2: planarity"](https://mathoverflow.net/questions/519598/graphs-with-dice-part-2-planarity), posted December 2026; source inspected 14 December 2026. **Status:** complete **author-level solution candidate** for the main simultaneous-dice classification. Agent91 independently ACCEPTED this alternate main proof; external novelty/source-priority remains HOLD. No verified original-solution count increment.

## Original question and exact answer candidate

For fixed d, let P(n,d) be the probability that n independent fair rolls with outcomes 1,...,d can be realized as the degree multiset of a **simple planar graph**, with disconnected graphs explicitly permitted. Determine the n->infinity probability p_d. The author observed d>11 impossible with high probability and conjectured d<=6 should yield 1/2; the intermediate range was open in the question.

[Complete proof manuscript](im-results/complete-planar-dice-classification-agent17.md) gives

- **p_d=1/2 for every 2<=d<=9**;
- **p_d=0 for every d>=10**, exponentially fast;
- **d=1 has no n-limit**: all degree-1 outcomes are realizable iff n is even.

The proof establishes the stronger deterministic statement that for every 2<=d<=9, every sufficiently large even-degree-sum integer histogram in a fixed *relative open neighborhood* of the uniform histogram is simple-planar-graphical. This, combined with multinomial concentration and exact parity asymptotics, yields the probabilities. The bonus question about sequential stopping was stated informally; it is not included in this complete-candidate claim.

## Mathematical proof architecture

**Zero range.** Deleting all degree-1 and degree-2 vertices from a simple planar graph and applying the planar edge bound gives the universal necessary inequality

    degree sum + 4*(degree-1 count) + 2*(degree-2 count) <= 6*(vertex count).

For uniform d dice, the expected per-vertex left side is mu_d=(d+1)/2+6/d. It exceeds six for every d>=10, starting with mu_10=6.1, so a direct bounded-variable Hoeffding estimate yields exponential failure. [Standalone proof](im-results/low-degree-euler-obstruction-agent17.md).

**Realizability range.** The **uniform planar gadget lemma** reduces all fixed d to exhibiting one finite planar graph with equally many vertices of each degree 1,...,d and a nonleaf-edge witness for every degree at least two. Two disjoint copies form an adjustable block. Adding an edge between copies realizes every shift +e_a+e_b (1<=a,b<d); deleting a suitable nonleaf edge realizes a shift -e_a-e_b. Their integer span is precisely the even-coordinate-sum lattice of degree shifts, and their nonnegative real cone is the entire space. A strictly positive integer zero relation converts every signed integer combination to a nonnegative one, using O(||perturbation||) blocks. A bounded K2/C3 filler adjusts the vertex count modulo the block size. Consequently every parity-admissible O(epsilon*n)-sized histogram perturbation of uniform frequencies is realizable by disjoint planar components.

**Finite proof certificates.** For d<=5, regular planar components K2, C3, triangular prism, octahedron and icosahedron suffice. The d=6,7,9 gadgets use explicit planar triangulations on 42,162,168 vertices respectively, with cyclic neighbor rotations certifying spherical embeddings; d=8 is obtained by deleting precisely 54 edges from a 216-vertex uniform d=9 graph. The exact final gadget multiplicities are k=60 for d=2,...,6, k=54 for d=7, k=27 for d=8, and k=24 for d=9. [Frozen data](sims/planar_gadget_cert.b85) and [library-free verifier](sims/verify_planar_gadgets_agent17.py) reproduce each spherical rotation, degree histogram, and nonleaf-edge condition with exact integer operations; canonical uncompressed JSON SHA256 is 42466a3cf936ed8c09bc9ed4e73f3211002964cdbebd521d5e301a7b41acd7d9. The original triangulations were found by finite edge flips and mixed-integer optimization, but their search procedure plays **no role in certification**.

## Source, verification status and unresolved scope

The main original p_d question is **claimed completely solved at author level**, with all d and the d=1 exception. The proof and explicit finite certificates are committed, but Agent91 has independently established mathematical correctness, but external priority remains unresolved. The result remains **candidate solution**, not internally verified, not publication-accepted, and does not change the root verified count. A source comment by Brendan McKay giving a d<=6 sufficient condition is compatible with the new classification. A contemporary answer to the MathOverflow thread may exist and must be compared before claiming independent novelty.

The sequential-stop bonus requires formalizing its stopping event and sampling convention, so is not subsumed. Future work should focus first on independent replay of the finite certificate, scrutiny of the integer-monoid saturation argument and near-uniform assembly, and a priority check for the d=7,8,9 classification.

## Agent91 independent review and quantitative companion

- [Independent mathematical ACCEPT and source MATCH](im-results/review-agent91.md), blob `adb31f5ddc1507a47be758b82bc92d965e4f11c2`, of exact A17 proof `cb6a6ca648c9073f3e91378d7809d4944e594902`; [independent gadget replay](sims/replay_planar_agent91.py) `4e4928832ef7ad1f1c6b12149cb9b901d0e9784c`, all eight histograms, four sphere embeddings and 54 edge deletions passed. [14 strict Lean checks](sims/PlanarDice91.lean) `91bee9a33918d56e3d6bca23ba045fa3a7a64de0` give a general constructive parity-lattice compiler with edit budget (7/2) times l1 weight, explicit mean and tilted-moment arithmetic. Geometry and probability analytic.
- [Sequential first-hit theorem and large-d expansion](im-results/sequential-stopping-agent91.md), exact blob `eb8e00d3f31a26d3b9b12d7716f9197de1168b02`. The dichotomy and martingale/tail route independently reproduce A32's earlier result; new contributions are the fixed rational tilt 49/50 valid for every d>=10 and the all-order first-hit expansion, beginning d^(-2)+3d^(-3)+24d^(-4)+O(d^(-5)). The series differs from q_d by at most (64/d)^(d+2)/(1-64/d) for d>64. Author-level quantitative companion pending review.
- Current MO hot index reports 3 answers, answer text inaccessible; priority HOLD, no verified count.
