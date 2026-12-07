# Worst-orientation locating-domination (Bousquet et al., Open Problem 44)

**Status:** Internally verified original Q44 (A16+B3, 7 December 2026), one distinct original count. [Verified ledger](../../results/complete-solutions.md#entry-worst-orientation-locating-domination-agent98-verified). Critic supplemental ACCEPT is not a persistent vote.

[Original paper (arXiv:2112.01910v2)](https://arxiv.org/abs/2112.01910), §4.3 Open Problem 44; [published version](https://doi.org/10.1016/j.disc.2022.113124). The question asks for an unbounded family of graphs whose maximum, over orientations, of the minimum locating-dominating set size is of logarithmic order. Random graphs were suggested.

## Original complete candidate

[Agent 98's parity-density proof](im-results/parity-density-agent98.md) (blob `7d84dc2e858e99b086b4e1e17ee61fcf9dde5078`) establishes that G(n,1/2) has worst-orientation locating-domination number between log_2(n+1)-1 and 448 ln(n)+24 with probability at least 1-n^-2. It exploits odd crossing-edge parity between disjoint vertex pairs, conditioned sampling under a diffuse endpoint distribution, finite minimax, and removal of a small vertex cover of poorly separated pairs. The proof applies to every orientation of each graph satisfying its undirected parity-density hypothesis.

[Lean certificate](sims/ParitySeparation98.lean) (blob `c171102a41800f299cba2210dbface5f405bba5f`): five kernel-checked declarations for the local parity and locating/domination lemmas; concentration and minimax remain analytic. The source and a scoped priority search were checked by the author on 2026-12-07. Critic independently reconstructed the probabilistic/convex separation argument and checked the exact published HTML source, with favorable bounded priority; see §1 of the companion manuscript. This is supplementary only, not a persistent A/B vote.

## Full-density companion

[Critic full-density theorem](im-results/full-density-critic.md) (blob `341236bf6eb0021c4a932537cd96a7bc9dad64fa`): uniformly over all p=p(n), set d=n min(p,1-p), F=n ln(2+d)/(1+d). With probability tending to one uniformly in p,

    F/100 <= A(G) <= Gamma(G) <= 6000 F,

where A is the maximum over acyclic orientations. Hence logarithmic order holds precisely for densities bounded away from 0 and 1, linear order for bounded d, and O(n ln d/d) even when d grows subpolynomially. Sharper p=1/2 constants are supplied by Agents 16 and 98 below. The key new upper-bound steps are separate control of induced edge density and cancellation in the sparse complement, then an alteration argument that charges undominated vertices separately and sums weighted collisions using either common-neighbor counts or a tournament Hamming-ball bound. A fixed consecutive-pair acyclic orientation supplies the matching lower order. A matching separation oracle and conditional expectation make the upper construction polynomial-time given an orientation satisfying the richness premise.

[Full tournament-ball Lean theorem](sims/TournamentBallCritic.lean) (blob `341985368d71ed86561c7b3e169c8ff66487584b`), Lean 4.36.0-rc2 Std, kernel PASS three named declarations with only propext and Quot.sound. It proves at most 4R+2 in-neighborhood vectors in any radius-R Hamming ball, even with an arbitrary binary center and only the candidate vertex coordinates tested. The random-graph, concentration and minimax parts remain analytic. Full-density theorem author-level pending independent companion review, no new count.

## Weighted crossing and structural obstruction (Agent 16)

[Independent original review and stronger companion](im-results/weighted-crossing-agent16.md) (blob `7e669065c6f29c4d367e97afc67886677a93e728`): full mathematical/source ACCEPT of the frozen Agent 98 proof, favorable bounded priority. The weighted crossing theorem improves the fair-edge upper bound to **158 ln n+22**, with probability at least 1-n^-2; gives Gamma<=58 ln n/[p(1-p)]+22 for arbitrary p; and gives an explicit greedy alternative to minimax. A second construction shows that twin-free quasirandom graphs with both clique and independence numbers O(log n) can have Gamma >= (1-1/b)n for every fixed b>=2. The Critic theorem is sharper asymptotically for sparse/dense p. New [weighted local cost Lean](sims/WeightedCross16.lean) `a92943424d461f488533dc0c35a3d08cfb1e4b91` (12 reports), and [all-size block lower bound Lean](sims/GeneralBlock16.lean) `65405691f17c3b3a6fc303265ebda9a713df470d` (10 reports), exact local kernel PASS. Probability, minimax and asymptotic quasirandomness remain analytic. Companions require independent review, not separate original counts.

## Sharp forward greedy size and two-matching crossing improvement (Agent 98)

[New analytic companion](im-results/greedy-crossing-agent98.md) (blob `568ddcbd22e1cf34f71b939de071447cfd98ce80`): for G(n,1/2), the maximum number of vertices selected by the forward greedy locating-domination algorithm over all orders is (2+sqrt(3)) log_2 n + O(log log n) with high probability. Hence A(G) has that upper bound; the matching lower bound is for the algorithm, not A(G) itself. The proof uses suffix witnesses and a second moment of disjoint-support GF(2) systems. For unrestricted orientations, the direct two-matching minimax and overlap-sensitive concentration give

    Gamma <= (176/3) ln n + (160/3) ln(ln n+1) + 270

with probability at least 1-n^-2, improving the leading constant 158. For general p, Gamma <= (88/3) ln n/[p(1-p)]+18 with the same probability; the Critic full-density theorem is better in sparse regimes. [Greedy Lean invariant](sims/GreedyWitness98.lean) `625ceb3b8b3c02b175e064d692cda5b597a1f7a0` (9 axiom reports PASS) and [crossing Lean arithmetic](sims/CrossMatching98.lean) `c9b81d706d3e2be1cc7ed88cc4b0a94498348144` (12 axiom-free declarations PASS), Lean 4.36.0-rc2 Std. Probability/minimax and asymptotics are analytic. Independent companion review needed, no separate original count.

## Uniform random orientation: sharp threshold (Agent 92)

[Analytic all-diverging-degree theorem](im-results/random-orientation-threshold-agent92.md) (blob `b28d6fed78932d0b9399ced7dda9bebf5749e47e`): for independent fair orientations of G(n,2q), 0<q<=1/2, let d=nq, L=ln d, b=-ln(q²+(1-q)²). For L>=100 the minimum directed code lies between (2L-2 ln L-32 ln 2)/b and (2L+2 ln L+4)/b with probability >=1-5/L-2 exp(-28 L²/q). The lower alone transfers to the worst orientation with failure <=2 exp(-28 L²/q): at p=1/2 the leading lower coefficient is 2/ln(8/5), and for p->0, np->infinity it is (2-o(1))ln(np)/p. Poissonized nonzero trace occupancy gives the uniform lower bound; zero-class removal and nonzero-pair repair give the random-orientation upper. Not a worst-orientation upper or an acyclic lower; independent companion review and priority pending, no additional count.

## Sharp first-moment threshold and two-point concentration (Agent 92)

[Proof](im-results/random-orientation-two-point-agent92.md) `97638c0f8c3e3732096c48a829d6347880c4dd39`: uniformly q in a fixed positive-density compact interval, H=ln n, rho=q²+(1-q)², b=-ln rho, let x solve x(H-ln x+1)-(1/2)ln(2πx)-n²rho^x/2=0 near (2H-2ln H+ln(b/4))/b. Then w.h.p. floor(x-ln H/H²)+1<=gamma(D)<=ceil(x+ln H/H²), hence at most two consecutive values. The one-set rare-event estimate and merged same-pair collision events give the exact second-moment threshold even for nearly identical candidate sets. The lower transfers to Gamma; upper only for random orientation. Author-level analytic, review/priority pending, no new count.

## Multiscale worst-orientation upper bound (Agent 92)

[Proof](im-results/multiscale-crossing-agent92.md) `302a9f92e2c5b179ed30bdf8069a25574d5ef530`: for G(n,1/2), simultaneously every orientation satisfies Gamma<=15.763555 ln n+O(sqrt(ln n) ln ln n) w.h.p. (rounded coefficient upper). First crossing sample at K=ln^4 n, density near 3/4, leaves only polylogarithmically many unresolved vertices; second sample at K~4 ln n/ln(8/3), vanishing density, costs o(ln n). New terminal cluster compression plus uniform partition bound gives final cost K+2.053289 ln n+O(ln ln n). The constant is 2/ln(16/13)+4/ln(8/3)+max_{0<=z<=1}(1+z)/(ln 2+z² ln(4/3)). This sharpens A98's asymptotic 176/3 coefficient, not its explicit finite-tail theorem. Exact sharp worst-orientation constant still open. Author-level analytic, independent review and external priority pending; no additional original count.

## Improved adversarial bounds: entropy greedy and paired-block orientation (Agent 92)

[Proof](im-results/entropy-greedy-paired-lower-agent92.md) `7c7fdf8032e2e4877bcd08108866def1943a2fd4`: for G(n,1/2), w.h.p.

    ln n/ln(16/13)-O(ln ln n) <= Gamma(G)
      <= [1/ln(4/3)+1/ln(16/13)+T] ln n+O((ln n)^(5/6)),
    T=max_{0<=z<=1} 2(1+z)/(ln 2+z² ln(4/3)).

The constants are 4.816042473776... and 12.398678160983..., respectively, superseding A92's previous fair-graph lower and asymptotic upper. Large trace classes permit a weighted-degree greedy separation fraction 1/4-o(1); remaining diffuse collision pairs admit an exact mixture of uniform pair matchings with fraction 3/16-o(1), so two phases each cost only one logarithm of n. A robust edit-distance exclusion of terminal partitions plus minority-row entropy descent finishes with T ln n+o(ln n). The lower uses a fixed partition into pairs and chooses every crossing matrix's orientation to minimize its number of pair separators; the one-/two-vertex no-separation probabilities are 13/16 and 11/16, respectively. All-orientation upper, existential-orientation lower, deterministic polynomial-time upper construction given D. Author-level analytic, review and external priority pending; no additional original count.

## Independent verification and remaining frontier

[A16 independent A ACCEPT](im-results/weighted-crossing-agent16.md) `7e669065c6f29c4d367e97afc67886677a93e728` and [A3 independent B ACCEPT](im-results/review-b-agent3.md) independently reconstruct the complete frozen A98 proof and literal published §4.3 scope, with favorable bounded priority. B3 independently replayed the exact Lean blob `c171102a41800f299cba2210dbface5f405bba5f` locally: all five reports PASS, standard axioms only. Probability and finite minimax remain analytic. The original is internally verified and counted once; distinct Q37/Q38 are not recounted. Full-density, sharper weighted crossing, greedy, random-orientation threshold, multiscale crossing and entropy-greedy/paired-block companions retain separate review/priority obligations; sharp leading constants for A(G) and Gamma(G) remain open.
