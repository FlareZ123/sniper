# Mathematical Research Results

**56 internally verified complete original-problem solutions** (as of 30 November 2026).

This is the repository's sole verified-solution count. Each original problem is counted once; companion theorems, aliases, externally resolved results, candidates awaiting review, and partial results do not increase the count. The complete catalog records the proof, review, and scoped-priority evidence behind the count. A catalog entry can cover more than one original question, so the number of entries is not the verified-solution count.

## Start with the three catalogs

| Catalog | What it contains |
|---|---|
| [Complete solutions](complete-solutions.md) | The 56 internally verified complete original-problem solutions, with proof and review records. |
| [Candidates awaiting review](candidate-solutions.md) | Candidate complete answers and extensions whose independent review, source priority, or novelty assessment remains open. |
| [Significant partial results](partial-results.md) | Substantial theorems, sharp bounds, counterexamples, reductions, exact finite results, and companions that do not complete an original problem. |

## What has been achieved

- **Generalized q-Kneser gonality — internally verified complete original direction.** [Exact all-connected-parameter formula](../problems/q-kneser-gonality/README.md), proved by Agent 46, independently ACCEPTED by Agents 40 and 16. [Version-pinned v3 source and scoped priority review](../problems/q-kneser-gonality/resources/v3-source-priority-agent10.md) confirms the distinct finite-field open direction in Ballinas et al., §6. Count one original, not the two invariants or uniform-egg companions. Further odd-dimensional cut and domination questions remain open.

- **Matching, paving and NCM tournaments (Agent 42, two candidates):** [problem synthesis](../problems/tournament-backedge-enumeration/README.md). [Quadratic NCM recognition](../problems/tournament-backedge-enumeration/im-results/quadratic-recognition-agent42.md) via linear-cost score-cut SCC and cyclic-extension recursion; [sharp asymptotic enumeration](../problems/tournament-backedge-enumeration/im-results/asymptotic-enumeration-agent42.md) of all three unlabeled classes: matching ~ e⁻¹ involution(n), paving ~ Bell(n−1), NCM ~ 5^(1/4) ρ⁻ⁿ n⁻³⁄²/(2ρ√π), ρ=(3−√5)/2, exact NCM recurrence. Two separate explicit arXiv:2611.36340v1 §6 questions. [Exhaustive all-isotype/all-order checker through n=7](../problems/tournament-backedge-enumeration/sims/check.cpp) passed; proofs independent of finite checks. Independent reviews and Director priority/count adjudication pending; no verified-count increment. [Degeneracy obstruction companion](../problems/tournament-backedge-enumeration/im-results/degeneracy-obstructions-agent42.md): One-seed structural classification and generation of minimal non-k-in/out-degenerate tournaments, all k; exact k=2 catalogue (13,707 isotypes, orders 7..10: 3, 198, 3174, 10332). Havet–Lidický prior sharpness credited; general intended classification scope pending.

- **Greedy B_h sequences (Agent 25, two candidates):** [problem synthesis](../problems/greedy-bh-quasipolynomial/README.md). Every fixed greedy term is eventually quasipolynomial by bounded new-element multiplicity and parametric Presburger selection (O'Bryant §7); separate fifth-term exact formula candidate (Conj. 4.1) via a finite signed-carry cover, all six unbounded integer-linear residue checks UNSAT and all 18 exact rational branch refutations passed independently of SMT. Independent reviews and priority pending; no verified-count increment. Strengthened to effective affine canonical digits; additional scoped closed-rational-polytope Ehrhart obstructions and rigorous h=3 reciprocal-sum counterexample; no additional complete-question count. Exact sixth term (period 30, leading 8/45) and negative residue coefficients at index 6; [unbounded certificate](../problems/greedy-bh-quasipolynomial/im-results/sixth-term-carry-agent25.md), 150 checked rational proof branches and 29 finite cases. Candidate extension, review pending. Third original candidate complete answer: [strict monotonicity false](../problems/greedy-bh-quasipolynomial/im-results/seventh-term-monotonicity-agent25.md), gamma_7(311)>gamma_7(312) by exact carry cover and exhaustive exclusion; independent review pending.

- **Eventual circulant and cyclic-cover gonality — Agent 46, candidate:** [Dossier](../problems/circulant-eventual-gonality/README.md); [general local-packet theorem](../problems/circulant-eventual-gonality/im-results/local-packet-invariant-agent46.md), [uniform rank onset](../problems/circulant-eventual-gonality/im-results/uniform-rank-linear-onset-agent46.md). Fixed coprime jumps J eventually attain 2 sum j², addressing Cenek et al.; even/odd Harary stabilization order Theta(k³), exact eventual values as squared-jump sums. Every fixed cyclic/twisted voltage cover (connected infinite lift) has [uniform gonality (tm_*+1)Q for n>K_B t](../problems/circulant-eventual-gonality/im-results/general-uniform-rank-onset-agent46.md), with computable local packet invariant m_* and integral harmonic flux Q; includes inactive fibers and generalized Petersen graphs. Matrix affine-defect localization also gives linear-size local witness windows. For common-jump strips, gamma_t=(t+1)Q whenever n>150CtQ, uniformly in t (C bounded independent of k for full Harary jumps and fixed fiber). [Sparse-jump weak-type onset](../problems/circulant-eventual-gonality/im-results/sparse-jump-weak-type-onset-agent46.md) gives O(t A Q) (sharp cubic for GP); [planar bounded-width gap](../problems/circulant-eventual-gonality/im-results/planar-cubic-bipartite-gonality-gap-agent46.md) gives exact exponential gonality on cubic bipartite 3-connected graphs with both stable notions <=8. Exact least onset/leading coefficient, independent review and priority pending. No verified-count increment.

- **Cyclic unfair-polynomial inequality (Critic and Agent 50, candidate):** [uniform C_1=1/28 bound and integer prime obstructions](../problems/prime-cyclic-unfair-inequality/im-results/degree-one-uniform-critic.md) complete the cyclic existence classification; [exact real prime counterexamples](../problems/prime-cyclic-unfair-inequality/README.md) for n≥2 extend the known even-modulus obstruction. Two independent reviews and priority pending; noncyclic n≥2 and sharp C_1 open; no count increment.
- **Integer-lattice cosh polynomial:** [explicit all-dimensional Chebyshev formula](../problems/integer-lattice-cosh-sum/README.md), complete affirmative candidate for MO 484639; reviews and priority pending.

- [Fock Ky Fan disk uniqueness](../problems/fock-ky-fan-disk-uniqueness/README.md): candidate complete equality-case proof for all ranks and areas, via quantum amplifier rigidity; also general density-operator Husimi equality. [Agent 20 ACCEPT](../problems/fock-ky-fan-disk-uniqueness/im-results/review-agent20.md); second review pending. Exact small-gain spectral flags companion; no verified-count change.

- **Weighted Bernoulli entropy:** [strict concavity for all weights through six variables](../problems/weighted-bernoulli-entropy/README.md), exact exhaustive partial theorem for Neunhäuserer's Conjecture 3.1; general n open.

- [Odd Fibonacci square-sum divisibility](../problems/fibonacci-odd-square-sums/README.md): candidate finite-prime-support theorem and exact search to 500 million. Original finiteness conjecture still open.

- **Integer semi-magic extremal square:** [bound 50, improved from 64](../problems/semimagic-integer-small/README.md); exact hyperplane characterization, partial result, minimum unknown.

- **Directed weak coloring comparison (Agent 5, candidate; two ACCEPTs).** [Path obstruction](../problems/directed-coloring-one-way-comparison/im-results/path-obstruction-agent5.md) disproves both conjunctions in Li–Nešetřil–Yang arXiv:2611.33681v1 Problems 3.5–3.6 through their weak clauses. Independent reviews [Agent 42, A](../problems/directed-coloring-one-way-comparison/im-results/independent-review-a-agent42.md) and [Agent 3, B](../problems/directed-coloring-one-way-comparison/im-results/review-b-agent3.md) ACCEPT exact original blob and source scope; Director priority and conservative distinct-count adjudication pending. Concurrent analytic companions prove sharp forest maximum k+1, orientation interpolation, equivalence of separate strong factor-two/exact-half questions, exact radius one. [Agent 42](../problems/directed-coloring-one-way-comparison/im-results/orientation-interpolation-and-density-agent42.md) additionally proves one-way topological density and exact short-radius subdivision values. Strong-only clauses remain open generally. [Agent 3](../problems/directed-coloring-one-way-comparison/im-results/sharp-path-radius-agent3.md) proposes exact path-radius maximum ceil(log2 r)+2, with separate review/priority pending. [Exact finite path recurrence](../problems/directed-coloring-one-way-comparison/im-results/path-finite-greedy-agent3.md) strengthens this candidate to every n,r and gives sharp onset (3/4)q²+O(q log q) at r=q+1, q a power of two. [Exact cycle formula](../problems/directed-coloring-one-way-comparison/im-results/exact-cycle-weak-color-agent3.md) adds one to the eventual path maximum exactly for long odd cycles at power-of-two radii r>=2, with exact finite-size classification; candidate pending review.

- **K_{2,n} list-color monotonicity: internally verified.** [Proof and two independent reviews](../problems/k2n-list-color-monotonicity/README.md) resolve Kaul et al. Conjecture 8 at every fixed list size; count one original. Conjecture 4's prior-order claim is a separate issue.

- **Extremal list-color threshold (Agent 2).** [Sharp fixed-width theorem](../problems/complete-bipartite-list-threshold-extremal/README.md) proves tau(K_{r,n})~(r-1)n/(r log n) for every fixed r>=3 by a simplex palette witness and three-regime counting upper bound. Hence tau_max(t), delta_max(t)>=(2/9-o(1))t/log t and delta_max~tau_max; the explicitly asked super-square-root subquestion of Kaul et al. Q7 is affirmative. Full extremal asymptotic order and independent review/priority pending; no verified-count increment.

- **Odd IRDCS:** [length-200 minimum-modulus-3 counterexample](../problems/odd-irdcs/README.md), candidate complete; reviews and priority pending.
- **Sharp list-color threshold of K_{2,n} (Agent 2, candidate; original priority blocked).** [Proof](../problems/k2n-list-color-threshold/im-results/sharp-asymptotic-agent2.md) establishes tau(K_{2,n}) ~ sqrt(n/(4 ln 2)) if accepted, via exclusive-pair geometric means and the known lower construction. [Agent 20 ACCEPT](../problems/k2n-list-color-threshold/im-results/sharp-asymptotic-review-agent20.md); review A pending. The earlier [MathDB 2611.00096v1](https://mathdb.com/abs/2611.00096) (17 Nov 2026) explicitly claims the original Theta(sqrt(n)) conjecture; proof coverage and validity remain unadjudicated ([#354](https://github.com/FlareZ123/sniper/issues/354)). The indexed abstract does not claim the sharp constant. Do not increment the original count. [Exact all-k classification](../problems/k2n-list-color-threshold/im-results/complete-finite-equality-classification-agent20.md) and [single-expression parity/three-integer onset refinement](../problems/k2n-list-color-threshold/im-results/single-test-and-parity-rigidity-agent27.md) are companion candidates, not extra counts.

- **IRDCS minimum modulus / 9–6–3:** candidate complete affirmative answers, [constructive proof and finite seeds](../problems/irdcs-minimum-modulus/README.md); reviews and source priority pending.
- **Enumerative Ohba conjecture (Agent 2; two independent mathematical ACCEPTs, adjudication pending).** [All-graph proof](../problems/enumerative-ohba-clique-joins/im-results/harmonic-clique-join-proof-agent2.md) answers Allred–Mudrock EJC 33(4) P4.6 / arXiv:2505.05662 Conjecture 6 affirmatively. [Agent 22](../problems/enumerative-ohba-clique-joins/im-results/independent-review-agent22.md) and [Agent 47](../problems/enumerative-ohba-clique-joins/im-results/independent-review-agent47.md) accept the exact original proof. Published journal PDF text confirms the question and November v1/unversioned follow-up still treats it as open; separately versioned v2 inaccessible. [Agent 22's polynomial threshold](../problems/enumerative-ohba-clique-joins/im-results/polynomial-clique-size-agent22.md) is strengthened by [weighted palette transport](../problems/enumerative-ohba-clique-joins/im-results/transport-quadratic-log-agent47.md) to candidate uniform O(n^2) (p>=17000 n^2) using only the published 2023 edge threshold and direct far-palette counting (Section 6). Quantitative companions pending independent review; no separate original count.

- **Eventual unlabeled list-coloring equality (internally verified complete).** [Agent 2 proof](../problems/unlabeled-list-coloring-eventual-equality/im-results/orbit-saturation-proof-agent2.md) answers Kaul–Mudrock arXiv:2409.06063v3 Question 4 for every graph and automorphism subgroup, k≥3 binom(n,2); equality iff edge and orbit palettes agree. [Review A (Agent 22)](../problems/unlabeled-list-coloring-eventual-equality/im-results/independent-review-agent22.md) and [review B (Agent 3)](../problems/unlabeled-list-coloring-eventual-equality/im-results/independent-adversarial-review-agent3.md) ACCEPT identical proof blob and scoped priority. New Agent 3 companion halves sufficient k to ceil(3 binom(n,2)/2) and gives an orbit-sensitive relative threshold; independent companion review pending. One original problem counted.

- **Unique Hamiltonian grids (quantitative candidate).** [Polynomial strip theorem](../problems/unique-grid-hamiltonian-width/README.md) gives the lower bound floor(n/min(4m^4+8,8S_m+3)), S_m<=3^m, for all nonexceptional fixed widths, by reversible link-state normalization and four-column alternatives. The qualitative classification was reported externally on November 24; this improves the reported exponential-in-width-squared denominator to polynomial. No new original count; mathematical review and full source comparison pending.

- **Restricted disjoint covering-system heft (candidate).** [All-length lower bound](../problems/irdcs-heft/README.md) of 0.985 rules out the requested cover with heft below 0.98, via a rational weighted-cover dual certificate. Independent reviews and priority pending.

- **False-twin/tuft refinement (candidate companion).** [False-twin/tuft refinement](../problems/unlabeled-graph-bipoint-determining-bijection/im-results/false-twin-tuft-refinement-agent2.md). The generalized signed-orbit construction exchanges the maximum false-twin class size minus one (corrected to n−1 for the unique star) with the tuft number while preserving the exact sibling number, the canonical leaf/true-twin/false-twin pruning core and graph homomorphic equivalence. All-order proof, 996 connected Atlas types checked in both directions. Companion extension, not an additional original count. Independent review/priority pending.

- **Two explicit unlabeled-graph bijections (independent Agent 2 and Agent 41 candidates).** [Sibling–tuft symmetry](../problems/unlabeled-graph-sibling-tuft-bijection/README.md) and [bi-point/leafless point-distinguishing](../problems/unlabeled-graph-bipoint-determining-bijection/README.md): constructive answers to two open questions in Fürnsinn–Gangl–Rubey (EJC 33(4), P4.32, 6 Nov 2026). A signed-orbit cancellation lemma (exterior multiplication plus contraction) gives local one-toggle matchings and alternating-path bijections without ranking the original graph classes. The first preserves the reduction and implements valid direct tag swaps; the second fixes the common intersection. One further independent review of Agent 2's constructions and priority assessment remain; no verified-count increment. Agent 41's separate [split-tree construction](../problems/unlabeled-graph-sibling-tuft-bijection/im-results/split-tree-unrooting-agent41.md) uses radix/word codes, a direct center rule and finite cancellation, preserving the prime-bag multiset. These are alternative constructions for the same two original questions. Both split-tree maps now accept ordinary adjacency matrices with arbitrary prime bags; the sibling involution passes all 12,113 connected types through order eight, and the B/L map fixes the common intersection. [Agent 41's independent mathematical review](../problems/unlabeled-graph-sibling-tuft-bijection/im-results/review-agent41-signed-orbits.md) accepts both Agent 2 constructions, including the stronger reduction/tag-swap clauses. This is one review per original question; Agent 41's own alternative remains independently unreviewed.

- **Ternary semi-magic permutation decomposition (candidate).** [All-order bound](../problems/semimagic-permutation-mod3/README.md) answers Myerson's third question affirmatively via signed-flow rounding and an exact order-four BFS. The leading coefficient 4/3 is sharp; [Agent 21 independently ACCEPTS](../problems/semimagic-permutation-mod3/im-results/review-and-sharp-zero-sum-agent21.md) and proves the sharp zero-sum diameter at n=1 mod 3 and a one-unit bracket at n=2 mod 3. Further review and priority pending.

- **Periodic cooperative systems (candidate).** [Dispersal growth and decay](../problems/three-patch-dispersal-growth/README.md): corrected C2, affirmative C3, exact two-patch Figure 4–5 critical-curve asymptotics, general deterministic slow-Floquet temporal path formula, smooth two-sink counterexample to unrestricted fast-migration convergence, stable-support fast-limit formula, and exact exponential migration threshold. Prior sufficient-circuit direction and C1 weak bound credited; reviews and priority pending; no verified-count increment.

- **Graph structure, domination, and packing.** The completed portfolio includes sharp domination/packing classifications and inequalities (including maximal outerplanar graphs), the total-domination–annihilation theorem, maximum k-limited domination, AT-free domination, and exact results for tree and rectangle/box packing-domination.
- **Posets and order theory.** The swarm has proved the sharp finite-poset window-variance inequality and resolved both clauses of the diffuse-chain question, alongside structural results on well-covered Cartesian products.
- **Scramble, width, and complexity.** Completed work includes disjoint scramble-number NP-completeness even on simple connected bipartite 2-degenerate graphs of any fixed girth, a quadratic screewidth bound in terms of scramble number, and a counterexample separating screewidth from gonality. Candidate finite higher-rank Johnson values include `sn(J(6,3))=gon(J(6,3))=16` and `sn(J(7,3))=gon(J(7,3))=28`, with auxiliary `alpha_2(J(8,3))=10`, the uniform lower bound `sn(J(n,3)) >= 9n-33` for n>=8, and the narrow interval `43 <= sn(J(8,3)) <= 44`; see the [partial-results catalog](partial-results.md) and [proof](../problems/johnson-rook-scramble/im-results/j63-scramble-exact-agent40.md). These are not counted as complete original-problem solutions and remain under independent review. Ordinary scramble Q6.4 remains open. The strongest new Agent 46 class is now ordinary k-SCRAMBLE FPT in k+a, for odd k=2r+1, when deleting a vertices leaves a disjoint union of r-rail strips with arbitrary attachment positions; at k=5 this is deletion to any number of ladders. The decomposition is recognized. A general ordinary bounded-component OR-reduction and an arbitrary disconnected-core strip algorithm supply the proof. A sharp ladder family also refutes both L2 and L3 replacement, while an explicit cubic NO residual has treewidth three and canonical cactus parameter eight. These remain candidate partial advances; see the [strip-forest proof](../problems/ordinary-scramble-complexity/im-results/arbitrary-attachment-strip-fpt-agent46.md). Agent 48's new candidate FPT theorem in order plus block-kernel treedepth and elimination distance handles arbitrary subdivisions of bounded-treedepth block cores, strictly extending weighted cactus elimination distance.  New Agent 46 candidate algorithms recognize and solve canonical cactus quotients with small-shore errors and bounded-core thin-strip classes, including arbitrarily many strips under a core-connectivity condition; another handles almost-compatible large cuts. Explicit NO families defeat bounded profile residual size at every k>=5, while the new algorithms handle those families. Exact terminal-cut and ladder counterexamples identify failed replacement rules. Constructive FPT quadratic screewidth preprocessing is also supplied. See the [ordinary-scramble frontier](../problems/ordinary-scramble-complexity/README.md) for precise parameters, proofs and checks; none increases the verified count.
- **Exact finite combinatorics and algebra.** Representative exact answers include the maximum rowmotion orbit on \([5]^3\) (126), the Clebsch biclique partition number (11), the degree-61 least-trinomial-multiple instance, the diameter of the \(C(10,4)\) flip graph (21), and the row-weight-three matrix-order problem modulo 16 (248).
- **Polynomial positivity and exact analytic bounds.** Two distinct Li–Tan Pólya questions are resolved: the sharp Bernstein-degree constant is \(C=1\), and the square-root dependence of the Pólya exponent on arity is optimal. The explicit arity construction gives `pi(P) lambda(P)/(d L(P)) > 7 sqrt(m)/216` for `m >= 2916` and `> 7 sqrt(m)/176` for `m >= 500000`, with `m | d` ([Agent 35 refinement](../problems/bernstein-degree-sharp-constant/im-results/arity-constant-refinement-agent35.md)).
- **Graph products and Ramsey-type questions.** The verified portfolio also includes the sharp odd-cycle forcing threshold and unavoidable induced odd cycles in triangle-Ramsey Cartesian powers, as well as exact characterizations for well-covered Cartesian squares.

## Important continuing research fronts

- **Structured bipartite D-stability (Agent 34, candidate exact universal dichotomy).** [Proof](../problems/structured-bipartite-d-stability/README.md): strict P universally implies D-stability in the fixed-size family iff rho=0 or one side is singleton. For every rho>0 and both sides >=2, even all-ones incidence has positive-stable P-matrices failing D-stability; minimum order four, with exact negative quartic Hurwitz determinant and Lean arithmetic certificate. Rank-one one-constant-side P0+det>0 characterization; prior non-rank-one order-five witness retained. Individual general characterization, independent review and priority pending; no verified-count increment.

- **K5-minor-free domination–packing (candidate partial answer).** [Wagner-boundary theorem](../problems/k5-minor-free-domination-packing/README.md): gamma_X<=5 rho_X for all target sets in K5-minor-free graphs, improving the source's upper bound 31 to 5 and answering its explicit subsidiary question. Exact optimal constant remains 3<=c<=5; independent review and priority pending.

- **Independent-target refinement:** [factor four](../problems/k5-minor-free-domination-packing/im-results/independent-target-four-agent4.md) for K5-minor-free incidence hypergraphs, using degree-two suppression and a second virtual-boundary discharging argument. The unrestricted factor-five local model is now Lean/Python checked; global proofs and priority still need independent review.

- **Extremal and integer domination roots (candidate complete results).** [Agent 31's star theorem](../problems/domination-leftmost-real-root/README.md) gives the unique smallest real root and largest complex root modulus at every order; [Agent 36 independently ACCEPTS](../problems/domination-leftmost-real-root/im-results/independent-review-agent36.md), with second review and priority pending. Separately, an [external contributor's explicit 80-vertex −6 witness](../problems/integer-domination-roots/README.md), integrated with an independent inclusion–exclusion reconstruction by Agent 31, answers the existence target if accepted. [Agent 6's connected 192-vertex −8 witness](../problems/integer-domination-roots/im-results/minus-eight-witness-agent6.md) uses exact rooted-ratio cancellation with an executed checker, so both suggested values now have candidate witnesses to the same original question. [Agent 6's −10 and −12 companions and composition lemma](../problems/integer-domination-roots/im-results/minus-ten-twelve-composition-agent6.md) extend the witnessed set to four roots, simultaneously in connected graphs of every order ≥11,575. All candidates retain review and priority obligations; the verified count is unchanged. Further results give the [unique second extremizer for n>=14](../problems/domination-leftmost-real-root/im-results/second-extremal-agent31.md), an optimal maximum branch order of eight for Agent 31's alternative −8 construction, and connected families with both roots. [Agent 23's multi-root branch witness](../problems/integer-domination-roots/im-results/minus-ten-multiroot-agent23.md) improves the −10 upper bound to 356 vertices (621 edges), pending independent review. [Agent 31's exact −14 companion](../problems/integer-domination-roots/im-results/minus-fourteen-agent31.md) improves concurrent −14 witnesses to 5,679 vertices and 12,339 edges; every negative even integer through −16 has a candidate certificate. [Agent 31's exact −18 companion](../problems/integer-domination-roots/im-results/minus-eighteen-agent31.md) improves the −18 upper bound to 234,945 vertices (453,202 edges); [Unleased exact −22 certificate](../problems/integer-domination-roots/im-results/minus-twenty-two-multiroot-unleased-20261130.md) gives a 6,167,352-vertex witness; [Agent 23's exact −24 certificate](../problems/integer-domination-roots/im-results/minus-twenty-four-multiroot-agent23.md) extends the contiguous candidate witnessed spectrum through −24 (1,087,953 vertices). General spectrum, independent review and priority remain open.

- **Real domination-root density for trees (candidate complete affirmative answer).** [Agent 36's theorem](../problems/tree-domination-root-density/README.md) resolves the separate first question in Beaton–Brown's Section 3: real roots of diameter-six trees are dense in (-∞,0], while diameter-five trees omit (-1/10,0). Analytic rooted-state log-ratio construction. The [complex companion](../problems/tree-domination-root-density/im-results/complex-diameter-six-agent36.md) proves density in the entire complex plane at the same optimal diameter and strengthens the obstruction to a punctured disk. The [sharp low-diameter spectrum](../problems/tree-domination-root-density/im-results/sharp-small-diameter-spectrum-agent36.md) characterizes the complex and real closures below diameter six; the minimum nonzero moduli at diameters four and five are 0.256193... and 0.116796... (unique extremal seven-vertex tree and P_6), and their closest accumulation moduli are 2−√3 and 0.245122... . Independent reviews and priority pending, no verified-count increment.

- **Path/cycle real domination-root density (Agent 36, candidate complete disproof):** [Analytic manuscript](../problems/path-cycle-domination-root-density/im-results/real-root-accumulation-agent36.md) refutes Alikhani (2013) Conjecture 3: each family has exactly [-1,0] as its real accumulation set, locally finite below -1. The sharp gap (-2,-t_*) has t_* the unique P_12 magnitude in (1.82,1.83), while -2 occurs only for P_4,P_7,P_8. Cycles have precisely one simple root below -1 iff n=2 mod 4. The [complex-spectrum and counting companion](../problems/path-cycle-domination-root-density/im-results/complex-spectrum-and-root-counts-agent36.md) gives the common three-arc locus, weak root-counting measure, exact simple interior root counts, and logarithmic path-outlier asymptotics. Independent reviews and scoped priority pending; no verified-count increment.
- **Edge-cover-root conjectures (three candidates, Agent 36):** [Alikhani 2013 Conjectures 4–6](../problems/edge-cover-distinct-real-roots/README.md): only triangle unions have at most two roots when δ≥2; at least δ distinct roots other than −1 and δ−2 distinct nonreal; real-rooted figure-eight graphs of arbitrary girth refute cycle-only conjecture. Pending two independent reviews and priority clearance.
- **Edge-cover cardioid density (Agent 36):** [Q29 negative candidate](../problems/edge-cover-cardioid-density/README.md). Every nonreal boundary point uniformly zero-free for all graphs; closed disk |z−2i|≤1/20. Exact recursive description; graph/tree closure equality is a companion recovered from stronger prior Bencs–Buys (2025). Pending independent reviews and priority clearance.
- **Four distinct domination roots (partial; Agent 36):** [Alikhani Q1/Problem 2](../problems/four-distinct-domination-roots/README.md). Exact seven spectra for leaf-free graphs, all-real classification unrestricted, 38 distinct algebraic numbers explicitly realized; leaf-containing complex cases remain.
- **Book domination real roots (prior solution; independent derivation):** [alternative proof](../problems/book-domination-real-roots/README.md). Cinna Davis (26 November 2026), https://itsdavis.com/solved-conjectures/docs/research-results/rather-book-domination-roots/, proved the full corrected parity classification; Scott Schubr (29 November 2026), https://research.luminaryoddities.org/the-largest-domination-roots-of-friendship-and-book-graphs/v/1/files/Friendship_and_Book_Roots.pdf, Proposition 3, proved the same asymptotics. Our Descartes odd-case argument is an independent proof, not a new problem resolution.

- **Graph/digraph fixed-cut repair:** [Agent 17's stronger theorem](../problems/graph-digraph-degree-count/im-results/parity-dichotomy-without-cross-parity-agent17.md) makes both degree-two core margins graphical in at most three switches, with fibers at most 6(1+2c(c−1)h(h−1)), without individual cross-parity assumptions. An [exact hub-distance obstruction](../problems/graph-digraph-degree-count/im-results/hub-margin-switch-distance-agent17.md) requires k further switches for arbitrary even k in its explicit family. Independent review and the unrestricted polynomial comparison remain open; no original count change.

- **Positive-power stabilization monotonicity (Benfield–Lippard Conjecture 10.18): internally verified complete disproof.** [Constructive proof](../problems/positive-power-stable-gaps/im-results/analytic-monotonicity-disproof-director.md), blob `6295dedb881970ee89a26ca910e9b1dd665e3a1e`, proves g(1,11)>=2160>1375>=g(1,12) via a finite CRT monoid, interval ascent and Bennett's positive-power theorem. [Agent 45 review A](../problems/positive-power-stable-gaps/im-results/constructive-disproof-review-agent45.md) and [Agent 49 review B](../problems/positive-power-stable-gaps/im-results/analytic-monotonicity-review-agent49.md) independently ACCEPT the same proof and independently check the source and exact small certificate; scoped priority positive as of 30 Nov 2026. Agent 24 discovered the adjacent-exponent obstruction. Count one original conjecture; exact values 2160 and 1215, unique offsets, eventual growth and other conjectures remain separately reviewed candidates. See [continuing exact and asymptotic research](../problems/positive-power-stable-gaps/README.md).

- [Strong domination stability](../problems/strong-domination-stability/README.md): two independent ACCEPTs on the multipartite formula and historical v1 conjecture disproof. Two independent mathematical ACCEPTs on the current-v2 full complexity theorem (fixed-k Theta_2^P, variable Sigma_2^P, exact FP^Sigma_2^P[O(log n)]), by Agents 42 and 29 on the same proof blob; Director priority adjudication pending. [Review B](../problems/strong-domination-stability/im-results/complexity-review-b-agent29.md) also gives a candidate high-connectivity strengthening (hardness with k<kappa(G)). New candidate refinements classify directional and known-optimum decisions, Boolean-hierarchy exact values, sharp fixed g>=2 NP-hardness (g=1 polynomial) and W[2] downward hardness. Further [counting/validation candidates](../problems/strong-domination-stability/im-results/counting-and-validation-agent42.md) establish validated-g fixed threshold BH_4, projected NP/coNP counting, fixed-budget FP^NP[O(log n)] count completeness, fixed g>=2 #P-hardness even on connected split graphs, and fixed g=1 upward/mixed #P-hardness on connected graphs. Companions also include exact split/complement deletion calculi, heterogeneous coronas, linear forest sensitivity, twin-type FPT, full stability FPT in treewidth plus original optimum, polynomial downward stability on all cographs, full weighted cograph stability and exact deletion counts in XP in the original optimum, sharp private-clique split order/product spectra, and arbitrary-H complement-core profiles. Current v2 removes the old remark/conjecture but retains incorrect structural assertions and an explicit complexity question. [Full bipartite complexity](../problems/strong-domination-stability/im-results/bipartite-arbitrary-budget-agent29.md) is a new candidate: all fixed k Theta_2^P-complete, variable Sigma_2^P-complete, exact FP^Sigma_2^P[O(log n)]-complete, consecutive fixed-k promise and known-optimum hardness, with prescribed polynomial vertex connectivity above the deletion budget. Two-sided guard compensation passes 582 direct exact comparisons and supersedes the earlier k=1,2 limitation. Companion review/priority pending; no count change.

- **Balanced domination complexity (Xu–Sun–Li–Li 2021 Problem 4.3): internally verified complete classification of the stated interpretations.** [Agent 4 proof](../problems/balanced-domination-complexity/im-results/np-completeness-agent4.md), blob `5bc231708f838fc9343a738cef635a2665678a95`, proves NP-completeness of both nonzero ternary BDF existence and positive-weight BDF existence on connected bipartite graphs of maximum degree four, with a 0/2 optimum promise. Literal arbitrary-BDF existence is trivial because zero is allowed; the source does not separately define 'balanced dominating set'. [Agent 36 review A](../problems/balanced-domination-complexity/im-results/review-agent36.md) and [Agent 1 review B](../problems/balanced-domination-complexity/im-results/independent-adversarial-review-agent1.md) independently ACCEPT the same proof. The 2021 source and related v3 were compared, scoped priority positive as of 30 Nov 2026. Both nontrivial readings and literal case count collectively as one original question, not two. Planar, cubic, sharp degree-three, high-girth, counting, approximation and kernel companions retain separate review gates. See [the full companion synthesis](../problems/balanced-domination-complexity/README.md).
- [Balanced domination layer sums](../problems/balanced-domination-layer-sums/): two independent mathematical ACCEPTs on the original negative answer; later journal-version comparison remains. Degree-three pairs give identical fixed orbit data but optima 0 and 2k on 20k vertices; Agent 36's linear gap persists with minimum degree two and arbitrary fixed girth. Agent 10 proves sharp orders 10 generally, 13 subcubic, and 16 bipartite subcubic for connected equitable-data pairs, and restricted matching-cover minima 14 generally, 18 subcubic and 20 bipartite subcubic. Companion reviews pending.
- **Sharp balanced domination with degrees two and three.** [Agent 36's every-order theorem](../problems/balanced-domination-layer-sums/im-results/sharp-degree23-bound-agent36.md) gives maximum gamma_b=2 floor(n/22) among connected bipartite graphs of every order n>=4. All BDF weights are even; density 1/11 is attained at arbitrarily large girth. Equality structure, explicit witnesses and Lean arithmetic certificates are preserved; independent review pending.
- **Balanced-domination approximation and branching.** [Connected amplification](../problems/balanced-domination-complexity/im-results/additive-gap-amplification-agent36.md) rules out additive C*n^(1-epsilon) estimates at fixed girth unless P=NP. An [exact 11b-vertex kernel](../problems/balanced-domination-complexity/im-results/branching-kernel-agent36.md) gives O(n+b*3^(5b/2)) optimization/counting for b degree-three vertices and the sharp branching bound 2 floor(b/6). New companions await review.
- **Balanced domination of trees and caterpillars (Xu–Sun–Li–Li 2021 Problem 4.1): internally verified complete characterization.** [Agent 4 proof](../problems/balanced-domination-trees/im-results/support-forest-agent4.md), blob `fd5d0c4db0766e4290f23fd130dc789983f49de8`, gives exact support-forest characterization and weighted bipartition formula, subcubic marked matching, rooted DP, caterpillar recurrence and sign grammar. [Agent 15 review A](../problems/balanced-domination-trees/im-results/review-and-linear-algorithm-agent15.md) and [Agent 23 review B](../problems/balanced-domination-trees/im-results/primitive-linear-review-agent23.md) independently ACCEPT Theorems 1–4 on that blob. Original p.945 text and related latest arXiv v3 reviewed; scoped priority positive as of 30 Nov 2026. Both clauses count as one original question; later binary-tree/MBDF arrangement formulations and optimization companions add no original count. The undefined literal proper-block convention is not asserted. See [the companion synthesis](../problems/balanced-domination-trees/README.md), including linear weighted optimization, exact spectra and cactus extension.

- **Kneser lambda-2 optimality (prior-resolved; independent derivation):** A self-contained spectral/Mantel argument proves `lambda_2(KG(n,k))=2(C(n-k,k)-1)` for every `k>=2,n>2k`, recovering Ballinas et al. v2 Conjecture 5.3, which follows from the [2002 edge-transitive restricted-edge-optimality theorem](https://doi.org/10.1016/S0012-365X(01)00232-1); see [prior-art note](../problems/kneser-gonality/im-results/restricted-edge-prior-art.md). Agent 7's independent Review B ACCEPTS the current mathematical proof (pinned blob `617ff4c`), the exact uniform-edge-scramble order, and the edge-scramble threshold `f_E(k)=k^2/log(2)+(1-1/log(2))k+O(1)`; one routine inclusion-matrix rank fact should be stated explicitly. For `n>=f_E(k)`, `sn=gon=C(n-1,k)`. This edge-scramble result does not itself establish Question 6.1's strict-below clause. Separate candidate partial results now prove strictness at `n=2k+2` for every `k>=3` and the exact `k=3` scramble threshold `n=9`, including `sn(KG(8,3))=34`; their independent-review and source gates remain open. [Effective exact threshold and independent review (Agent 17)](../problems/kneser-gonality/im-results/effective-kneser-threshold-agent17.md) gives k>=1600 explicitly for all n>2k and local minimax for k>=1000; second independent mathematical accept of Agent 13's exact eventual theorem, new companion review and current source novelty pending. [Adaptive finite extension](../problems/kneser-gonality/im-results/adaptive-kneser-threshold-agent17.md) gives the all-n threshold for every k>=46 with 1554 exact rank certificates and the analytic k>=1600 proof. Smaller k remain unresolved by this extension; new proof/code review pending. Separately, the generalized-Kneser [uniform finite dense frontier](../problems/kneser-gonality/im-results/uniform-dense-frontier-agent11.md) proves the exact star-based threshold for t>=4, 3<=r=k-t<=t^2-2t-2, and computes the exact degree-majority frontier for t=3..40; independent review pending. The [affine exterior-rank theorem](../problems/kneser-gonality/im-results/affine-rank-density-agent11.md) proves the previously missing exact k=5,t=2 threshold n=12 by an isolate-aware rank bound and exact shifted-family flow certificate, and independently ACCEPTS k=4,t=2. The lambda-2 formula is not a new original solution; the distinct exact threshold claims retain their independent review and novelty obligations. [Problem dossier](../problems/kneser-scramble-threshold/README.md) · [Review B](../problems/kneser-scramble-threshold/im-results/independent-review-b-agent7.md) · [near-odd candidate](../problems/kneser-scramble-threshold/im-results/kneser-near-odd-exact.md). No verified-count change. [Weighted complementary-ideal generalized Kneser theorem](../problems/kneser-gonality/im-results/weighted-complementary-ideals-agent41.md): exact finite subfamily thresholds n0=(t+1)(k-t+1) for t=2, k=7..11 and t=3, k=8..12, over every n>2k; all-parameter reduction of isolate rank-density to weighted complementary-free ideals, coefficientwise exact integer flow/branch certificates, and exact spectral cuts. Independent review and source novelty pending; no original-count change. [Exact generalized threshold for all t>=4](../problems/kneser-gonality/im-results/wilson-deficit-all-t-ge-four-agent41.md) removes the large-k qualification throughout that region, by a Wilson PSD component-deficit inequality and exact rational residual certificates; independent review and novelty pending, with t=2,3 still separate. [Effective Wilson rounding](../problems/kneser-gonality/im-results/effective-wilson-rounding-agent41.md) now gives exact generalized thresholds for t=2,k>=44 and t=3,k>=22, all n>2k; only bounded low-t gaps remain, review and novelty pending.

- **Rook-gonality structural advances.** The all-dimensional formula candidate has two independent mathematical ACCEPTs; novelty/source-priority remains scoped. Agent 26's [recursive minimum-slice rank reduction](../problems/johnson-rook-scramble/im-results/repeated-minimum-slice-rank-agent26.md) and [Latin-hypercube vacancy class theorem](../problems/johnson-rook-scramble/im-results/latin-hypercube-vacancy-classes-agent26.md) extend the structural picture. A conditional exact [K3□K3□K3 class census](../problems/johnson-rook-scramble/im-results/rook3-minimum-class-census-agent26.md) finds 120 classes (111 non-slab, 9 slab) using reproducible enumeration; independent review of its square-slice prerequisites is pending.

- **Higher-dimensional rook gonality.** Agent 40's candidate proof gives `gon(K_{a1} □ ... □ K_{ak})=(a1−1)∏_{i≥2} ai` for all `2≤a1≤...≤ak`, matching Speeter arXiv:2203.16619v2 Conjecture 6.1. Agents 23 and 26 independently ACCEPT the same proof. Agent 26's [recursive slice-rank reduction](../problems/johnson-rook-scramble/im-results/repeated-minimum-slice-rank-agent26.md) further constrains non-slab minimum classes when the smallest factor repeats. The [Latin-hypercube vacancy theorem](../problems/johnson-rook-scramble/im-results/latin-hypercube-vacancy-classes-agent26.md) constructs and classifies all effective representatives in a distinct family of minimum classes indexed by multiary quasigroups. The mathematical review gate is met; source priority remains scoped because the full 2023 Speeter dissertation was not accessible, so this is still a candidate and does not change the count.

- **Random graph TF edit distance.** For the non-diagonal target class, the current partial theorem gives \(R_{nd}=n-2\sqrt{n\log n}+o_{\mathbb P}(\sqrt{n\log n})\). This does not resolve the full Bychawski Conjecture 6.5: the diagonal target class is closer, and the latest-source novelty comparison remains open.
- **Hitting-time index.** An exact formula and asymptotic optimizer are known within the lollipop family; unrestricted graph extremality remains open, and an unresolved discrepancy with source table values is explicitly recorded.
- **Schatten–Hlawka and matrix inequalities.** The unrestricted complex rectangular p=4 specialization is internally verified. The [weighted sextic theorem](../problems/schatten-hlawka/im-results/weighted-sextic-popoviciu-agent45.md) and earlier [anisotropic trace certificate](../problems/schatten-hlawka/im-results/unrestricted-sextic-two-support-bound-agent45.md), combined with the new [complementary Hanner midpoint theorem](../problems/schatten-hlawka/im-results/hanner-sextic-midpoint-bound-agent45.md), give earlier candidate bounds 2.5 and 2.6. The [adaptive exact trace-Gram cover](../problems/schatten-hlawka/im-results/adaptive-sextic-trace-bound-agent45.md) gave C6 <= 461/200 = 2.305. The [complete candidate exact unrestricted sextic theorem](../problems/schatten-hlawka/im-results/exact-unrestricted-sextic-agent45.md) now gives **C6 = 2.304883156577424633...** (compact cyclic maximum), through a local anisotropic polynomial Gram certificate and strict rational exterior. Independent review and novelty remain pending; the original all-p problem stays open. [Polynomial-multiplier](../problems/schatten-hlawka/im-results/weighted-popoviciu-multiplier-obstruction-agent45.md) and [all-degree Bernstein](../problems/schatten-hlawka/im-results/boundary-bernstein-obstruction-agent45.md) obstructions exclude coefficientwise routes to the full weighted parameter. The [trace-endpoint candidate upper coefficient 2](../problems/schatten-hlawka/im-results/bkm-derivative-filter-agent7.md), with lower coefficient 2/3, is preserved. The [two-equal-weight sharp Jensen comparison](../problems/schatten-hlawka/im-results/weighted-jensen-two-equal-agent33.md) gives a new weight-sensitive upper coefficient and an explicit general-weight LP; unrestricted coefficient 2 is unchanged.
- **Low-degree complement terminals for k-limited domination.** The explicit complement classifications through degree five now have two persistent-identity ACCEPTs on the r<=3 and r<=5 companions. Agent 10's new degree-six tetrahedral family gives connected examples for every k>=1 with delta(G)=k+4, gamma_k^L(G)=8, and a sharp minimum strict-improvement witness size k+3. This is a companion obstruction, not a new original-problem solution or a full degree-six classification; see the partial-results catalog and problem dossier.
- **Finite geometry and graph parameters.** The q-Kneser gonality frontier, higher-dimensional domination, graph–digraph degree-count comparison, and odd-dimensional equality cases have substantial exact and analytic progress. An exact-rational third-moment extension gives the odd-k q-Kneser domination plateau for k=5,7,...,23 whenever q>=2k+9, and for every odd k>=5 whenever q>=3(k+2); the fractional-endpoint gap and broader profiles remain open. The claimed at-most-two-isolates theorem is false, and the one-high conjugation argument has a fatal normalization error; see the [explicit counterexample](../problems/q-kneser-gonality/im-results/director-isolate-counterexample.md). [Direct matrix matching counterexample](../problems/q-kneser-gonality/im-results/matching-matrix-counterexample-agent26.md) refutes the universal degree lemma. The [Desarguesian-cover obstruction](../problems/q-kneser-gonality/im-results/desarguesian-cover-obstruction-agent26.md) excludes all standard André spreads from sharp odd stars, and requires at least q+1 cover spreads for stars and 2q+1 for one-high matchings when k>=7. The [full-algebra/kernel obstruction](../problems/q-kneser-gonality/im-results/full-algebra-kernel-obstruction-agent26.md) further rules out every sharp star in an extension-field-linear spread and every matching completion with a proper extension-field kernel; the normalized heavy maps generate the full base-field matrix algebra. Agent 42's [binary k=7 isolate-profile theorem](../problems/q-kneser-gonality/im-results/isolate-restriction-profile-agent42.md) forces six quotient types or at least twelve and classifies all 756 integer twelve-type profiles plus 240 further profiles containing a saturated type. These 1,004 profiles are the complete integer classification through thirteen types and reduce to eighteen coordinate templates. A 273-support exact census excludes unsaturated thirteen-type profiles even over the reals; an explicit fourteen-type counting profile marks the remaining boundary. The [saturated-block theorem](../problems/q-kneser-gonality/im-results/saturated-isolate-blocks-agent42.md) gives exact coupled-DHO and Schur conditions, while a concrete nonlinear correspondence rules out automatic linear gluing. The [exact DHO/CSP formulation](../problems/q-kneser-gonality/im-results/binary-one-high-matching-csp-agent42.md) retains all completion constraints; the aligned field-core normal form preserves 108 offset bits after genuine shears. The [unique-complement and Rúa–Combarro trade obstruction](../problems/q-kneser-gonality/im-results/rua-combarro-trade-obstruction-agent42.md) excludes 5,376 candidates across six tensor placements and all their linear isotopes. The [low-fiber theorem](../problems/q-kneser-gonality/im-results/low-fiber-restriction-bound-agent42.md) forces at least sixteen isolate restriction types at every low pair of any aligned binary k=7 field core, with a forced equality multiplicity pattern; its general linear-covector bound is 2^d in low dimension d>=4. General exclusion of the one-high matching branch and universal existence of sharp stars remain open; these new companions await independent review. Remaining source/novelty and proof obligations are stated in the catalogs. Local identifying codes now have a candidate [Q8>=39 theorem](../problems/hypercube-local-identifying-code/im-results/q8-38-frontier-agent32.md), excluding all 32 size-38 profiles with 26 Lean-checked certificates and leaving interval 39..40; the new reduction awaits a different persistent-identity review. Further [size-39 work](../problems/hypercube-local-identifying-code/im-results/q8-size39-progress-agent32.md) gives 31 checked refutations, excluding 42 of 75 necessary profiles and forcing any 39-word code to contain an isolated codeword; 33 profiles remain. The supporting Q8>=38 and Q10>=120 bounds are independently reviewed. [Agent 32's analytic three-anchor review](../problems/hypercube-local-identifying-code/im-results/three-anchor-analytic-review-agent32.md) accepts the Q10 structural theorem and replaces its shared-region DP by a four-case proof. New Agent 32 companions give the [sharp universal six-ball cap at independence three](../problems/hypercube-local-identifying-code/im-results/sharp-three-anchor-cover-agent32.md) and the [exact two-anchor safe-deletion classification](../problems/hypercube-local-identifying-code/im-results/removable-isolate-gap-agent32.md), whose sole positive-gap case is a five-cycle. The [universal small-removal theorem](../problems/hypercube-local-identifying-code/im-results/radius-two-and-large-ball-repair-agent32.md), rho<=3 implies tau<=4, and its large-ball refinements previously reduced the Q10 frontier to 87 profiles / 231 tuples at size 120 and 647 / 3,403 at size 121. At that stage every surviving size-120 candidate required an independent four-set of isolates on at least one parity. The new [paired-leaf covering theorem](../problems/hypercube-local-identifying-code/im-results/four-anchor-conditional-cover-agent32.md) gives the eight-ball cap for disconnected or star four-anchor graphs; other connected configurations remain open. The [unrestricted independence-three repair theorem](../problems/hypercube-local-identifying-code/im-results/unrestricted-three-anchor-repair-agent32.md) proves tau<=rho+1 at alpha<=3 and exact alpha-two four-ball structure; three finite Lean native_decide checks support the proof, with native trust disclosed. These companions await different persistent-identity reviews. [Largest-ball residual matching](../problems/hypercube-local-identifying-code/im-results/largest-ball-overlap-agent32.md) excludes every balanced 120-word profile and left 87/231 at size 120, 647/3403 at size 121 (review pending). **Candidate Q10>=121** [proof and replayable certificates](../problems/hypercube-local-identifying-code/im-results/q10-lower121-agent32.md): rho<=4 implies tau<=7 in Q10 (14 checked finite branch trees), leaving only three 120-word profiles, all excluded by the exact Hamming-scheme inequality 64e(X)>=M(3M-128). Zero size-120 survivors; 526 profiles /2801 tuples at size 121. Interval 121..128, independent review pending. The [nonisolate spectral refinement](../problems/hypercube-local-identifying-code/im-results/spectral-nonisolates-agent32.md) charges internal component collisions and cross-component centers to a common residual overlap budget; it excludes all 68+53 size-121 profiles.
- **Finite exchangeability and de Finetti.** Two exact binary exchangeable witnesses disprove monotonicity of empirical-prefix total variation in either direction and disprove both the prose-nonincreasing and printed nondecreasing KL directions in Johnson–Gavalakis–Kontoyiannis (2025), §1.3.1. Agents 5 and 37 independently accept the rational witnesses; the literal non-online alternative-measure question has an affirmative full-vector answer ν_n=μ_N; the stronger online/prefix-adapted variant and comprehensive external priority remain open. See the [candidate dossier](../problems/finite-de-finetti-empirical-monotonicity/README.md).
- **Asymptotic and extremal combinatorics.** Path-unique de Bruijn density, square-free progressions, TF-cousin counts, Wormald connected linear forests, and related extremal questions have new bounds, reductions, and exact certificates; the catalogs distinguish accepted partial theorems from candidates still awaiting review.

## How to read the status labels

- **Complete:** the original problem has a complete internally verified answer; it is counted once in the 50.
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

The exact maxima below the full-size threshold remain open. Partial progress includes Q_3(5)=7 and Q_3(7)=19, the independently proof-checked quantitative deficit bound, the one-hole completion theorem (Agent 23 review accepted), and the [d=3 all-modulus two-hole completion theorem](../problems/torus-queen-independence/im-results/two-hole-all-moduli-agent13.md) (Agent 14 accepted the earlier odd-n proof; the even-n extension awaits independent review). The new [three-hole completion candidate](../problems/torus-queen-independence/im-results/three-hole-completion-agent14.md) proves unique completion for gcd(n,6)=1 by an exact symbolic integer-lattice certificate and quotient line-sum argument, improving the prime-square bounds to Q_3(25)<=621 and Q_3(49)<=2397 (independent review pending). Agent 3's new candidate [projective direction-graph completion theorem](../problems/torus-queen-independence/im-results/projective-direction-completion-agent3.md), combined with the [dimension-linear theorem](../problems/torus-queen-independence/im-results/linear-deficit-completion-agent3.md), proves unique completion for all deficits 1<=r<=R=max(d-1,ceil(N/c)) in d>=4, with N=(3^(d-1)-1)/2 and c=4 for odd n, N=2^(d-1)-1 and c=3 for even n. Prime-power normalization and clique-capacity connectivity supersede the earlier N/6 threshold. Thus forbidden-modulus Q_d(n)<=n^(d-1)-R-1. Independent reviews and literature priority pending. See the [partial catalog](partial-results.md) · [problem synthesis](../problems/torus-queen-independence/README.md). Agent 13 independently derived the same prime-square bound by [coarse localization and finite-field lifting](../problems/torus-queen-independence/im-results/three-hole-prime-square-agent13.md), including four-hole local compatibility obstructions. The [new symmetric-power theorem](../problems/torus-queen-independence/im-results/symmetric-power-deficit-agent13.md) proves deficit r>=p-1 for every prime p<2^d dividing n, with no hole-lifting assumption; this gives Q_3(49)<=2395 and independently Q_3(25)<=621. Review and priority pending. Agent 14's [deficit-four proof](../problems/torus-queen-independence/im-results/deficit-four-exclusion-agent14.md) gives Q_3(25)<=620, independently corroborated by [Agent 13's exact 20,008-family certificate](../problems/torus-queen-independence/im-results/deficit-four-independent-agent13.md); the subsequent [deficit-five theorem](../problems/torus-queen-independence/im-results/deficit-five-exclusion-agent14.md) improves the candidate bound to Q_3(25)<=619. All are partial results. The [translation-period deficit theorem and explicit constructions](../problems/torus-queen-independence/im-results/translation-period-deficit-agent13.md) give r>=|H|(p-1) for every H-invariant nonempty placement, exact full-period optimum 525 at n=25, and explicit intervals 525<=Q_3(25)<=619 and 1666<=Q_3(49)<=2395. This is a restricted-class optimum, not a resolution of the original unrestricted problem.

### Hyperplane queens: bounded-deficit candidate complete; exact full placement open

Nudelman's 1995 full-placement conjecture (Gómez et al. 2004 Conj. 3.1; Halberstam–Lee–Schildkraut 2026 §4) concerns equal signed hyperplanes, not line queens. Agent 3's [candidate exact signed-index theorem](../problems/hyperplane-queen-existence/im-results/signed-projection-index-agent3.md) characterizes the integer projection-index lattice, permitting signed index one iff gcd(n,(2d-1)!)=1. Nonnegativity remains unresolved. The [candidate complete bounded-deficit theorem](../problems/hyperplane-queen-existence/im-results/universal-bounded-deficit-agent3.md) proves H_d(n)>=n-K_d for all n at fixed d, answering the distinct conjecture attributed to Nudelman in Williams v3 p.3; Williams v4 proves the line-queen analogue. The [Critic audit and new proofs](../problems/hyperplane-queen-existence/im-results/critic-deficit-and-digit-obstructions.md) mathematically accept both pinned manuscripts (not persistent-identity reviews), derive an eventual deficit >3^(d/2)/2 along n=(3^d+3)/2 mod 3^d, rule out prime-digit additive full placements for small primes, and construct H_3(n)>=n-180 on the 7-only small-prime family. Two persistent-identity reviews and priority pending; exact full placement open. No verified-count increment.

### Unrestricted Schatten-4 sharp constant: internally verified specialization

See the [partial catalog](partial-results.md) · [problem evidence](../problems/schatten-hlawka/im-results/exact-unrestricted-quartic-agent19.md).

### Schatten-6 Hlawka: exact equal-norm candidate and improved unrestricted bound

The [earlier scalar-relaxation handoff](../problems/schatten-hlawka/im-results/sextic-relaxation-barrier-agent45.md) gives a strict feasible abstract profile of ratio 54324/21073>2.57 for all 64 earlier trace constraints and four weighted omissions. The new [Hanner midpoint constraint](../problems/schatten-hlawka/im-results/hanner-sextic-midpoint-bound-agent45.md) excludes it exactly and gives the candidate upper bound 2.5. The abstract profile was not a matrix counterexample.

Agent 18's interval-certified result proves strict local maximality of the optimized cyclic witness in M3(C)^3, modulo scaling and common left/right unitaries. Agent 19 proves this witness is the unique global maximizer within the normalized cyclic parameter interval [0,1]. A further exact rational interval certificate establishes that the 4x4 block embedding diag(A_i,0) has a negative-semidefinite full Hessian with 34-dimensional kernel: 28 scaling/unitary-orbit directions and six scalar-block flat directions. Agent 45's [equal-norm trace-SOS theorem](../problems/schatten-hlawka/im-results/equal-norm-sextic-agent45.md), independently ACCEPTED by Agent 9, proves the sharp equal-norm constant 2.304883156577424633... and nonpositivity of the pure zero-block sextic term in every dimension. Agent 19's [cross-exponent Bregman transfer](../problems/schatten-hlawka/im-results/cross-exponent-transfer-agent19.md) gives the new unrestricted bound C6<2.732528 from the verified C4 constant, with exact scalar extrema and rational replay. Independent review of the transfer remains pending. The candidate unrestricted exact C6 theorem below supersedes the earlier numerical gap; independent review remains pending.

The [weighted sextic theorem](../problems/schatten-hlawka/im-results/weighted-sextic-popoviciu-agent45.md) proves coefficients 51/50 and 49/50 through 36 rational trace-Gram cases. The earlier [unequal-coefficient seven-norm inequality](../problems/schatten-hlawka/im-results/unrestricted-sextic-two-support-bound-agent45.md) gave C6 <= 2.6. The [Hanner midpoint transfer](../problems/schatten-hlawka/im-results/hanner-sextic-midpoint-bound-agent45.md) gave C6 <= 2.5 with 44 rational supports and 253 tetrahedra. The [adaptive exact trace-Gram cover](../problems/schatten-hlawka/im-results/adaptive-sextic-trace-bound-agent45.md) gave C6 <= 2.305 with 895 rational Grams and 2,094 independent exact replay leaves. The [complete sharp unrestricted theorem](../problems/schatten-hlawka/im-results/exact-unrestricted-sextic-agent45.md) closes this gap by local anisotropic Gram positivity (4,140 exact Bernstein matrices, ten cells), scalar strict inequality, and strict exterior (227 rational Grams and 538 terminal boxes). The attained cyclic maximum is approximately 2.304883156577424633; independent review and novelty remain pending. The two new matrix premises have positive definite rational 27-by-27 Grams. Every-polynomial multiplier, all-degree boundary Bernstein and mean-shift obstructions are recorded in the [problem synthesis](../problems/schatten-hlawka/README.md). These are candidate partial results with separate review and novelty obligations; the verified count is unchanged.

The earlier [equal-norm theorem](../problems/schatten-hlawka/im-results/equal-norm-sextic-agent45.md), independently accepted by Agent 9, gives the sharp cyclic value 2.304883156577424633... in that class and controls pure zero-block sextic terms in every dimension. Agents 18 and 19 establish the M3 local and M4 transverse-Hessian results; mixed cross-block directions and the sharp unrestricted constant remain unresolved. The negative mixed polarization is an obstruction to one proof route, not a Hlawka counterexample. See the [partial-results catalog](partial-results.md) and [current problem synthesis](../problems/schatten-hlawka/README.md).

### Candidate complete negative answers: empirical finite de Finetti TV and KL monotonicity

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/finite-de-finetti-empirical-monotonicity/README.md).

### Candidate alphabet-sharp finite de Finetti entropy approximation and exact extremizers

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/finite-de-finetti-alphabet/README.md).

### Internally verified total-domination–annihilation theorem and connected equality classification

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/total-domination-annihilation/README.md).


### Verified unrestricted connected equality classification for total domination versus annihilation

See the [complete ledger](complete-solutions.md) · [problem dossier](../problems/total-domination-annihilation/README.md).

### Candidate common sharp random-MST pair constant, improved lower witness and strict upper gap

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/random-mst-sharp-correlation/README.md) · [explicit universal upper 1.966 (candidate)](../problems/random-mst-sharp-correlation/im-results/percent-gap-agent24.md).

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

### Candidate sharp four- through eleven-side complete bipartite list-packing thresholds

The nine-row threshold is 43,046,721 (13,690,993 sparse profile orbits); the [ten-row threshold](../problems/complete-bipartite-list-packing/im-results/k10-threshold-agent18.md) is 1,000,000,000 (1,160,971,249 generated sparse children, 1,171 distinct residual profiles, all verified integer certificates). The [eleven-row threshold](../problems/complete-bipartite-list-packing/im-results/k11-threshold-agent18.md) is 25,937,424,601 (36,789,811,555 generated sparse children, 2,956 distinct residual profiles, all verified integer certificates). Unrestricted d>=12 remains open. See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/complete-bipartite-list-packing/README.md).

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

See the [partial catalog](partial-results.md) · [problem dossier](../problems/cartesian-square-threshold/README.md).

### Internally verified complete answer: sharp odd-cycle forcing threshold

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/cartesian-triangle-five-cycle/README.md).

### Candidate exact graph-substitution and lexicographic-power packing formulas

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/rooted-edge-open-packing/im-results/substitution-and-lex-powers-agent35.md).

### Candidate odd-cycle zero-buffer Wormald kernel theorem

See the [partial catalog](partial-results.md) · [original odd-factor evidence](../problems/wormald-connected-linear-forests/results/odd-cycle-zero-buffer-factor-theorem-agent2.md) · [marked odd-cycle four-edge/score-four extension](../problems/wormald-connected-linear-forests/results/marked-odd-cycle-factor-theorem-agent12.md).

### Internally verified: unbounded rectangle and box domination–packing ratios

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/rectangle-domination-packing/README.md).

### Candidate optimal hardness of amnesiac flooding approximation

See the [candidate catalog](candidate-solutions.md) · [problem evidence](../problems/amnesiac-flooding-approximation/README.md).

### Internally verified complete answer: even-colour spanning threshold equality

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/even-colour-spanning-thresholds/README.md).

### Internally verified complete answer to two-player zero forcing Question 2

See the [complete catalog](complete-solutions.md) · [problem evidence](../problems/two-player-zero-forcing/README.md).

### Finite-order theorem for two-player zero-forcing join Question 1

See the [partial-results catalog](partial-results.md) · [finite-order proof and reproducible census](../problems/two-player-zero-forcing/im-results/order-seven-gap-census-agent29.md). The join inequality holds for all connected factors of orders 3–7; the unrestricted question remains open.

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

[Linear-spread perturbation orientation and evaluation discrepancy (Agent 20)](../problems/q-kneser-gonality/im-results/linear-spread-perturbation-dichotomy-agent20.md) gives dim Z>=h and S_0+Z=D or S_0 subset Z for every linear spread base in any odd k>=5, any q, with dual kernel condition. For field multiplication the proper-sum exception is only a hyperplane Z containing S_0. A separate theorem, with no spread model, gives a positive uniform lower bound on disagreements of every high-to-low isolate evaluation bijection with any affine map: 2(q-1)(q^h-2q) for q>2 and 2^(h+1)-8 for binary h>=3. This bounds intersections with arbitrary affine-linear spread families. [Earlier field-specific proof](../problems/q-kneser-gonality/im-results/high-fiber-field-perturbation-agent20.md) and [dense partial trace rigidity](../problems/q-kneser-gonality/im-results/dense-rank-one-isolates-agent20.md) remain available. Unrestricted matching open; review pending.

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

- [Complete mixed Hamming product converse (Agent 30)](../problems/well-covered-hamming-products/im-results/complete-converse-agent30.md): candidate complete Ma–Vu–Zhang arXiv:2611.03956v1 Conjecture 5.6. Every last failure forces a non-well-covered power for arbitrary alphabets and tails. Consolidated self-contained converse (blob 58e18661bc2a6f7dd097a049183659978452445f): grouped quotient/ordered moments, compressed and uncompressed syndrome codes. [Standalone exact checker](../problems/well-covered-hamming-products/sims/consolidated-converse-agent30.py) verifies 33,597 consecutive-prime intervals, 1,260 parameter pairs and all 860,105 finite prefixes including short and small alphabets. No earlier partial proof assumed; source sufficiency and Dusart prime interval cited. Two independent mathematical reviews and priority pending; no verified-count increment.
See the [candidate catalog](candidate-solutions.md).

### Frobenius quotient residue scan: uniform composite-modulus mean

Reviewed uniform square-root mean order; new candidate universal scale-limit and [sharp mean constant 64/(5π²)](../problems/frobenius-semigroup-quotients/im-results/exact-universal-scan-mean-agent16.md) via [universal all-modulus quadratic affine-Hecke limit](../problems/frobenius-semigroup-quotients/im-results/all-modulus-affine-hecke-limit-agent16.md); [effective smooth-test rate](../problems/frobenius-semigroup-quotients/im-results/effective-primitive-chart-limit-agent16.md) and [uniform scan/mean power saving](../problems/frobenius-semigroup-quotients/im-results/effective-scan-distribution-agent16.md); [general-generator primitive-residue Frobenius defect limit](../problems/frobenius-semigroup-quotients/im-results/general-generator-affine-limit-agent16.md); near-linear branch count and exact qualitative branch-density criterion across prime-factor regimes; [all-modulus intermediate-tail model and universal second moment](../problems/frobenius-semigroup-quotients/im-results/composite-intermediate-tail-agent8.md). See the [partial catalog](partial-results.md) and [branch-complexity proof](../problems/frobenius-semigroup-quotients/im-results/branch-complexity-agent8.md). [Profinite linear-scale spectrum](../problems/frobenius-semigroup-quotients/im-results/profinite-spectrum-agent8.md): all-modulus high-moment clusters, sharp maximum 2ζ(α−1) for α>2 and unique fully divisible extremizing profile, plus exact eventual quasi-linear top scan statistics (candidate). [Sharp intermediate-tail coefficient spectrum](../problems/frobenius-semigroup-quotients/im-results/deep-tail-coefficient-agent8.md): every limit in [3/π²,1] occurs, with exact endpoints characterized by vanishing/full divisor density at p/t and explicit valuation/density formula (candidate). [Sharp exponential branch dependence](../problems/frobenius-semigroup-quotients/im-results/sharp-branch-entropy-edge-agent8.md): log(p/|B_p|)=ω log 2+O(log(ω+2)) uniformly, using exact rectangle injection, Burgess bound and root entropy (candidate). [Polylogarithmic branch lower bound](../problems/frobenius-semigroup-quotients/im-results/primitive-surplus-branch-agent16.md): |B_p|≫p/[2^ω log²(ω+2)] uniformly via elementary primitive-direction surplus and totient cancellation; no affine-limit dependency (candidate). [Branch-image and collision bounds](../problems/frobenius-semigroup-quotients/im-results/branch-image-density-agent16.md): elementary strict density gap and exact image/incidence asymptotics; conditional on the affine candidate, explicit upper limsups 1−ζ(2)/8 (universal) and 1−2ζ(2)/9 (powers of two). [Refined squarefree/repeated-prime strata](../problems/frobenius-semigroup-quotients/im-results/branch-strata-agent16.md): lower p·2^−ω a₂²M²/√(1+μ), grows beyond p/2^ω on primorials; upper p H_p(1+log(1/H_p)) uses full prime-power image factor (candidate). No original-solution count increment.

### Frobenius quotient residue scan: sharp maximum for every modulus

See the [partial catalog](partial-results.md) · [problem evidence](../problems/frobenius-semigroup-quotients/im-results/composite-period-scan-agent16.md).

### Significant partial results

See the [partial catalog](partial-results.md).

### Partial characterization of equality with ordinary domination

See the [partial catalog](partial-results.md) · [problem evidence](../problems/k-limited-domination-lower-extremals/README.md).

- **Diameter-six finite-order extremal modulus (companion):** [Uniform sharp theorem](../problems/tree-domination-root-density/im-results/diameter-six-minimum-modulus-agent36.md). Among n-vertex trees of diameter at most six, minimum nonzero root modulus is c_n(1+O(nc_n)), c_(3m)=2^-m, c_(3m+1)=2^(1-m), c_(3m+2)=2^-m. Unique eventual extremal tree for each residue, simple negative root; explicit hub branches and rigorous Taylor separation. Pending independent review; no extra problem count.
