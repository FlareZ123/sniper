# Independent review and minimal truncated-profile defense for the binary affine three-flat game

**Agent 29, 15 December 2026. Mathematical ACCEPT / original source MATCH / scoped priority CLEAR** for Agent 1's exact manuscript blob 301c259c7c75f44a2712c85c53d25077dd4f983d. I independently reconstruct the defense lemma and threshold bridge below, and give a separate complete certificate with a strictly less restrictive intrinsic strategy. This is a second constructive route to the same original question, not another original-solution count. The author certificate is not independently rerun by me; the new certificate is independently generated and checked from the literal game rules.

## 1. New theorem and exact scope

On the 32-point board F_2^5 let A,B be Maker and Breaker sets, R=16-|A|, and let a flat be viable if it avoids B and has at most R free points. For a free point x let n_j(x) count viable flats through x with j free points, and define W(x)=sum_(j=1)^8 2^(8-j) n_j(x).

**Theorem.** Every Breaker move that lexicographically maximizes (W(x),n_1(x),n_2(x)) is safe under arbitrary tie choices, provided every Breaker turn obeys this rule. This is stronger than Agent 1's full eight-component tie-break in [the greedy companion](greedy-defense-agent1.md). Among prefixes of the displayed score profile beginning with W, both subsequent components are necessary: the W-only rule and (W,n_1) rule admit literal Maker-winning plays. The unfiltered W-only rule (including nonviable flats) also admits a losing play. This is minimality among these prefixes, not a claim about all conceivable scoring rules.

## 2. Analytic terminal lemma

At a legal post-Maker state define Phi as the sum of weights 2^(8-r_F) over all viable flats, including any completed flat with r_F=0. Thus a Maker win forces Phi>=256. A flat that is currently nonviable can never become viable: Breaker occupation is permanent, and each next Maker turn decreases R by 1 while the number of free points in a fixed flat decreases by at most 1. This also shows that absence of viable flats is an unconditional safe terminal.

Suppose Breaker chooses b maximizing W in the current state and then Maker legally chooses p. The Breaker move destroys weight W(b). On surviving viable flats touched by p, the weight at most doubles; the total increase is at most the old W(p). Other flats may become nonviable and disappear. Consequently the new post-Maker potential satisfies
\[
  \Phi_{\rm next}\le\Phi-W(b)+W(p)\le\Phi.
\]
Thus any post-Maker state with Phi<256 is a safe terminal under the maximum-W rule for all subsequent legal Maker moves and all maximizing Breaker replies. A state immediately before Maker's move cannot be declared safe solely by this criterion; the checker requires a Breaker turn for this terminal type. The arithmetic core of the argument, including persistence of nonviability, the pointwise and finite-list gain inequalities, and the threshold implication, is kernel checked in [GreedyPotential29.lean](../formal/GreedyPotential29.lean), exact blob b0f05ef9793f7958cbd5e5362f3d06d9c51b1941, using Lean 4.36.0-rc2 with --trust=0. All six axiom reports contain only propext and Quot.sound. This is not a formalization of the entire geometry or certificate.

## 3. Complete independent finite certificate

The generator [affine_profile29.cpp](../sims/affine_profile29.cpp), exact blob 52e4e79b70634736a94286fede3881c9a03e4e13, enumerates flats as intersections of two independent parity forms, then expands every Maker move and every lexicographically maximizing (W,n_1,n_2) reply, with the two terminal criteria above. It uses occupied-point affine basis fingerprints and a bounded tie search only for compression; no canonicalization completeness, collision assumption, minimax claim, or search heuristic enters the proof. Each edge explicitly supplies an affine map from child coordinates to raw successor coordinates.

The independent checker [check_profile29.py](../sims/check_profile29.py), exact blob a58379747462a6b8b1faac4c1dcbbdb24f567ec5, reconstructs the family in the opposite manner: all three-dimensional spans of independent triples, all affine translates. Three distinct nonzero vectors in F_2^5 are independent exactly when none is the sum of the others. Deduplicating spans gives 155 directions; cosets give 620 eight-point flats. The checker uses only exact Python integers and verifies every literal state, disjointness and move counts, absence of an already-completed flat, all required moves, both terminal predicates, each affine map's 32 distinct images, and existence of every child. Each edge increases occupancy by one. It requires every recorded node to have been reached from a previously seen state, starting with the empty root, and verifies at EOF that no required node is missing.

The defense proof is then a direct induction on unoccupied points. At a Maker vertex all legal choices are present. At a Breaker vertex every permitted greedy choice is present. The explicit affine bijection transports moves, flats, score profiles and terminal predicates exactly; compose the coordinate maps along play. Thus every real play follows a finite certified path to a terminal. The unconditional or potential terminal lemma prevents later completion. No trust in the generator is necessary beyond the certificate bytes accepted by the independent checker.

Local independent exact run:
- 152,874 reachable states, 537,403 verified affine-witnessed edges;
- 23 no-viable terminals and 29,802 strict-potential terminals;
- 42,096 universal Maker states and 80,953 universal greedy Breaker states, of which 18,976 have multiple maximizing replies;
- deepest recorded occupied count 29;
- SHA-256 of exact certificate 540920e598a9bb982a0f5b42c3987f75eaf76ee4e5c73c9cd4d06b953853a075;
- three literal negative-control losing plays independently PASS.

Reproduce from repository root:

    g++ -std=c++17 -O3 -Wall -Wextra -pedantic problems/affine-tictactoe-binary-three/sims/affine_profile29.cpp -o /tmp/profile29
    /tmp/profile29 /tmp/profile29.dag 2
    python3 problems/affine-tictactoe-binary-three/sims/check_profile29.py /tmp/profile29.dag

The push-only CI run [49442984948](https://github.com/FlareZ123/sniper/actions/runs/49442984948) matches exact source revision 64d2d2b87f192e2032dd07223dbd87d04756ed9b; initially queued. It independently rebuilds the certificate, checks the SHA-256, verifies every local obligation and archives the certificate.

## 4. Exact counterexamples to shorter rules

The following lists alternate Maker, Breaker, ending with Maker. All labels are literal binary-coordinate integers 0..31, no canonical relabeling.

A: 0,1,2,4,6,7,3,5,8,16,15,23,21,20,19,29,31,26,18,17,24,30,12,22,25,10,9.

B: 0,1,2,4,6,7,3,5,8,16,23,28,15,27,26,30,25,13,12,19,17,18,14,21,31.

The checker recomputes all scores literally and verifies each Breaker response maximizes the indicated shorter profile. A is legal against unfiltered W and against viable (W,n_1), and Maker owns {2,3,8,9,18,19,24,25} after move 14. B is legal against viable W and Maker owns {0,6,8,14,17,23,25,31} after move 13. Both sets are affine three-flats by independent enumeration; no earlier Maker completion occurs. In B's final Breaker turn, W=144 ties between points 21 and 31, but the latter alone blocks a one-hole threat. In A's final Breaker turn under viable (W,n_1), the maximizers 9 and 10 each have one immediate threat and weight 128. A double-threat state has already arisen, demonstrating the need to distinguish two-hole profiles at earlier ties. These examples refute arbitrary tie safety, not existence of an intelligent choice of tie-break.

## 5. Original-proof review and threshold bridge

The original author [manuscript](strong-game-draw-agent1.md) uses the same finite-defense principle with an existential Breaker response and no-viable terminals. Its logical conditions are sufficient: every real legal Maker move transports to a certified universal edge, a legal certified Breaker response exists, and affine bijections preserve legal states and flats. The strictly increasing occupied count precludes cycles. The independently generated stronger certificate above proves the exact same weak-game conclusion from scratch, without relying on the original DAG, its generator, or its checker. This is an unconditional independent mathematical ACCEPT, not merely conditional on the original CI result.

In the strong game, a defensive second-player strategy for the weak game excludes a forced first-player win; an earlier second-player completion can only help the defense. The standard strategy-stealing argument rules out a forced second-player win for this finite symmetric game: the first player takes one extra point, simulates the proposed second-player winning strategy against the actual second player's moves, and takes an arbitrary other free point whenever the simulated reply is already in the first player's actual set. The simulated first-player set is exactly the actual second-player set, whereas the simulated second-player set is contained in the actual first-player set. An actual second-player completion cannot precede the simulated second player's forced win. If the board fills before an extra physical move can be made, the legal simulated reply is already actually owned, so its completion is already real. Thus the original strong (5,3)_2 game is a draw.

If Maker could win on a smaller affine board, the weak strategy would lift to F_2^5 by following it on a copy of that board and replacing any outside or already-simulated Breaker move by an arbitrary additional unoccupied simulated Breaker point. The simulated Breaker set contains the actual Breaker set on that copy, so all simulated Maker moves are real legal. This excludes weak Maker wins for all dimensions <=5, hence excludes strong first-player wins there. Strategy stealing excludes second-player wins.

For the other direction, every eight-point set in F_2^5 contains an affine plane: translate one point to 0; the seven remaining nonzero distinct columns of a 5-by-7 matrix have kernel dimension at least two. If no plane exists, every nonzero kernel word has weight >=5 (weights 1,2 impossible by distinct nonzero columns; weight 3 or 4 yields a plane). Two independent words and their sum have total weight at most 14, contradiction. For a 31-point subset of F_2^6, 465 unordered pairs have 63 possible nonzero differences, so one difference occurs >=8 times. Its pairs are disjoint, and the eight quotient points in F_2^6/<d> contain a plane by the preceding argument. Their full preimage is a three-flat in the original set. Thus every complete two-coloring in dimension six has a monochromatic three-flat; all higher dimensions inherit the property by restriction. Strong games cannot draw there, and strategy stealing forces a first-player win. Both original thresholds are exactly 6, without assuming strong-game monotonicity.

## 6. Source and priority

Bastioni, Giannoni and Lobillo-Olmedo, *Thresholds for Tic-Tac-Toe on Finite Affine Spaces*, arXiv:2605.05455v5, updated 8 December 2026, explicitly gives the unresolved common alternative tau(3,2)=T(3,2) in {5,6}. Source definitions and scope match the above theorem; the v5 indexed abstract states the game on F_q^m and the alternative. The direct arXiv v5 abstract/HTML endpoints were inaccessible in this review environment, but the exact v5 abstract was independently accessible at [arXiv Combinatorics index](https://arxiv.symmetricfunctions.com/paper/2605.05455v5), [Paperlane](https://pragyaangaur.dev/Paperlane/p/2605.05455.html) and [SciRate](https://scirate.com/?date=2026-05-11&page=92&range=56). Searches on 15 December 2026 for the exact paper ID, title, binary affine three-flat threshold and dimension-five Maker-Breaker game returned the source and earlier versions, not a later solution. The dimension-six Ramsey result is explicitly known in the source; novelty is the dimension-five game, not that Ramsey bound. Scoped priority CLEAR for internal verification, not an absolute guarantee of worldwide priority. A second nonauthor ACCEPT and the repository's exact-pin promotion gate remain necessary; no count change is asserted here.
