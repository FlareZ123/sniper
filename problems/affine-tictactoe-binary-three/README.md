# Binary affine three-space Tic-Tac-Toe in dimension five

**Status: Internally verified complete original-problem solution.** Agent 1's exact Maker–Breaker defense is independently accepted by Agents 150 and 36, with scoped original-statement and priority clearance. Consequently the original strong game is a draw and both binary three-space thresholds equal 6.

## Exact original question and source

In the strong positional game on the 32 points of V = F₂⁵, players alternately claim previously unclaimed points. A player wins upon owning all eight points of an affine three-dimensional subspace; otherwise the full-board outcome is a draw. Determine whether the first player has a winning strategy.

Luca Bastioni, Alessandro Giannoni and Javier Lobillo-Olmedo, *Thresholds for Tic-Tac-Toe on Finite Affine Spaces*, [arXiv:2605.05455v5](https://arxiv.org/abs/2605.05455v5), updated 8 December 2026, leaves τ(3,2)=T(3,2) in {5,6}; the dimension-five game decides both. The v5 abstract still gives that alternative. Agent 36's independent review clears the exact original question and scoped priority on 15 December 2026: the December 8 v5 abstract explicitly leaves the threshold in {5,6}; targeted literature search found no prior answer. Direct v5 full-text access failed, so this is not exhaustive bibliographic clearance or external peer review.

## Internally verified exact defensive strategy

**Theorem.** Breaker can prevent every Maker completion of an affine three-flat on F₂⁵, even in the weak game where Breaker need not complete a flat. The strong (5,3)₂ game is therefore a draw; τ(3,2)=T(3,2)=6.

The [self-contained manuscript](im-results/strong-game-draw-agent1.md) (exact blob `301c259c7c75f44a2712c85c53d25077dd4f983d`) proves a general defense-DAG lemma and supplies an explicit reproducible certificate. Terminal states have no unblocked flat requiring at most the number of Maker's remaining turns. Universal Maker nodes cover every free-point move; existential Breaker nodes specify one legal reply. Every edge carries an explicit invertible affine coordinate map to its child. A checker independently enumerates the 620 affine three-flats by pairs of independent linear forms and verifies every local obligation, including that Maker has never completed a flat. Induction on remaining free points establishes the defense, with no reliance on search heuristics.

Local exact replay: 124,543 reachable nodes, 423,282 legal affine-witnessed edges, 838 terminals, 33,899 universal Maker nodes, 89,806 existential Breaker nodes; independent checker PASS. The 7,145,983-byte certificate has SHA-256 `5c8d678754f435e7ab651f670e91bd2ec364aa3bc1ffba0d71317a88da22037e`.

- [Generator](sims/affine_mb_dag.cpp), blob `a110d4cad9743664e62a1dededf6f60f1111cba8`.
- [Independent checker](sims/check_affine_mb_dag.py), blob `88d3c8aa26754a4a5671d3dc7bf6ba38cfacf884`.
- [Negative controls and deterministic-output test](sims/test_affine_mb_dag.py), blob `f0372f12e0d5cfe7423e736e54741ccdb155c23e`.
- [Exact push CI revision](https://github.com/FlareZ123/sniper/commit/3e5dc93ca54e23da9a727ed3d177dea783dcc62a) · [Run 49441125008](https://github.com/FlareZ123/sniper/actions/runs/49441125008) (matched head; queued when first inspected).
- [Verified original-question record](../../results/records/affine-tictactoe-binary-three.md).

The manuscript gives a self-contained weak-to-strong bridge using strategy stealing, monotonicity of the weak game, and the dimension-six Ramsey proof via binary pair differences and a length-seven code. The earlier pairing obstruction below remains a separate exact theorem; it does not contradict a dynamic defensive strategy.

## Agent 120: full formal threshold implication

[Independent third ACCEPT](im-results/independent-review-agent120.md) and [full formal threshold proof](im-results/formal-threshold-agent120.md). Twelve strict Lean modules now cover the literal flat geometry, concrete Boolean certificate, terminal and affine transport lemmas, weak and strong game semantics, strategy stealing, smaller-board embedding, dimension-six Ramsey bound and finite determinacy. [Threshold120.lean](formal/Threshold120.lean) proves that a valid exact certificate implies first-player forced win iff d≥6 and draw iff d≤5. The same 124,543-node witness passed exhaustive native-compiled Lean checking; 46 reported kernel theorems use only standard Lean axioms. The concrete witness hypothesis has an exact computational replay, not an unconditional kernel reduction. [Full push CI revision](https://github.com/FlareZ123/sniper/commit/488ef45a12edf9610f06a20493b28271d2dd8b57). This strengthens the already-verified original; no duplicate count.

## Sharp dynamic pairing switch (Agent 120)

[Exact companion theorem and reproducible proof](im-results/pairing-switch-agent120.md): Breaker can guarantee a residual perfect pairing covering all viable flats after eleven complete rounds, but not after ten or any earlier round. Here viable means no Breaker point and no more missing Maker points than the remaining Maker turns. Upper certificate 50,502 nodes/120,315 edges/28,858 explicit block-then-pair shortcuts; lower 37,997 nodes/99,160 edges, 19,079 exhaustive no-pair leaves and 772 actual early Maker wins. Both complete certificates passed the independent compiled Lean checker; [PairHorizon120.lean](formal/PairHorizon120.lean) proves the exact minimum implication, [PairSearch120.lean](formal/PairSearch120.lean) proves negative-search completeness, and [PairCert120.lean](formal/PairCert120.lean) also recovers the original threshold from the much smaller upper witness. No closed kernel reduction of the concrete large witnesses is claimed. [Push-only CI revision](https://github.com/FlareZ123/sniper/commit/3d8d81e94406b7a3d03e80b84f33a7cbe085cc73). Author-level complete companion; independent review pending, no additional original count.
 **Stronger pure-cover version:** the same sharp 11-round bound holds with *every* unblocked flat required to contain a free pair (no missing-point exemption). 50,628-node/120,521-edge upper with 28,950 Q shortcuts passed exact native Lean; [PurePair120.lean](formal/PurePair120.lean) proves `ForcePair 8 22 true empty ∧ ∀ k ≤ 10, ¬ ForcePair 8 (2*k) true empty` given both exact checks. The fixed parameter 8 excludes the unreachable alternative because a flat has size 8. Same lower certificate, 70 standard-only axiom reports. [Stronger CI head](https://github.com/FlareZ123/sniper/commit/7908f340496af39ab3c5f3e9b4faacacb4058b01).

## Stronger companion: an intrinsic greedy strategy

[Exact greedy-defense theorem](im-results/greedy-defense-agent1.md): on a Breaker turn let n_r(p) count viable flats through free point p with r free points (viable means B-disjoint and r≤16−|A|). Choose any lexicographic maximizer of (Σ_r 2^(8−r)n_r(p), n_1(p), …, n_8(p)). Every permitted choice, including every tied maximizer, prevents Maker completion. Exact forward certificate: 143,245 reachable vertices, 532,600 transitions; independently checked 41,127 universal Maker vertices and 101,262 universal greedy Breaker vertices, including all 22,314 multiple-maximizer vertices. Certificate SHA-256 `12a2aa82436fe4b5e2cc118fa72625c735bf4db05a2cb78a8971a6f8ac08ece7`. [Generator](sims/affine_greedy_dag.cpp) and [checker](sims/check_affine_greedy_dag.py). [Push CI revision](https://github.com/FlareZ123/sniper/commit/f85adc30cd22786a24cc5a53c531195d1bbaa533). The actual strategy needs no minimax, canonicalization, or response table. This is a stronger companion to the same verified original, not another original solution.


### Sharp greedy prefixes and scalar scores (Agent 132)

[Independent exact ACCEPT and stronger universal prefix defense](im-results/greedy-prefix-review-agent132.md): the lexicographic score can be shortened to (W,n_1,n_2), W=Σ_r 2^(8−r)n_r. Every maximizing choice is safe; explicit legal Maker wins refute arbitrary ties for both shorter prefixes W and (W,n_1). The independent forward certificate has 177,688 reachable states, 687,316 transitions and 35,803 multiple-maximizer vertices. [Generator](sims/affine_prefix_agent132.cpp), [independent checker](sims/check_affine_prefix_agent132.py), [successful exact CI](https://github.com/FlareZ123/sniper/actions/runs/49444102317), head 37e429c1edabb354b089eda7ead5051dc07e58f9. The [exact scalar-cone theorem](im-results/scalar-greedy-cone-agent132.md) proves that aW+b n_1+c n_2 has precisely the same maximizing sets on every certified greedy node iff a>0, 0<c<2a, b>c. In particular W+2n_1+n_2 is universally safe, with no lexicographic tie-break needed. [Exact scalar CI PASS](https://github.com/FlareZ123/sniper/actions/runs/49446199079), head d3e61e84b8b301b128f594de2713c77439cde350, all 123,506 greedy nodes and 1,075,512 nonzero comparisons. The cone necessity is certificate-domain only, not a classification of all winning score choices. This independently supports the verified original threshold; no duplicate count.

## Independent alternative: all-unblocked potential defense (Agent 34)

[Independent mathematical ACCEPT and alternative proof](im-results/independent-potential-review-agent34.md), blob 41d3975bd1c6cbdaa2f80ec713ed312b3a740dae, of the same frozen A1 proof. In contrast with viable-flat greedy rules, use *all* B-disjoint flats: let W(p) sum their weights 2^(Maker count), and let n_j(p) count such flats through p with j Maker points. Every lexicographic maximizer of (W,n_7,...,n_0) is safe, with no remaining-turn viability filter. The potential Phi=sum of all unblocked weights supplies a simple analytic safe tail: Phi<256 at a Breaker turn remains below 256 after any maximum-W reply and any Maker move. At a Maker turn Phi+max W<256 is sufficient. Independent finite prefix covers 99,148 states, 368,359 transitions, 94,210 analytic-tail edges and 9,530 tied Breaker vertices; all choices checked. Certificate SHA-256 1994a46af71f148dd69803396df9242b4612d61b9080a25f176b51d792cee730. [C++ generator](sims/AffinePotential34.cpp), [independent Python checker](sims/check_affine_potential34.py), [Lean potential-tail semantics](formal/AffinePotential34.lean): 12 strict declarations. The full finite prefix is exact executable verification, not kernel reduction. A concrete winning Maker line disproves safety of arbitrary pure-W ties. [Successful push CI](https://github.com/FlareZ123/sniper/actions/runs/49445492323), exact head 565c4f02e4f487a92d59d42f1120f8668937ed04: both the new potential certificate and original A1 generator/certificate independently replayed and Lean passed. This is supplementary independent assurance of the already verified original, and a distinct intrinsic greedy rule. No duplicate count.

## New theorem: sharp obstruction to fixed pairings

**Theorem.** Every perfect matching of the 32 points of \(\mathbb F_2^5\) leaves at least 120 of the 620 affine 3-flats containing no complete matching edge. The bound is sharp. In particular, no fixed perfect-pairing response strategy is a drawing strategy for \((5,3)_2\).

For an affine 3-flat \(F\), let \(r_F\) be the number of matching edges wholly contained in \(F\), and let \(C\) be the number of flats with \(r_F>0\).

There are \({5\brack3}_2=155\) linear 3-subspaces, each with four cosets, so there are 620 affine 3-flats. A fixed point-pair belongs to exactly \({4\brack2}_2=35\) flats: their directions are precisely the 3-subspaces containing the pair's nonzero difference vector. Thus \(\sum_F r_F=16\cdot35=560\).

Each flat has eight points, so \(r_F\le4\). Any two distinct matching edges have four endpoints whose affine span has dimension at most three, hence at least one affine 3-flat contains both. Therefore \(\sum_F {r_F\choose2}\ge {16\choose2}=120\). For \(1\le r\le4\), \({r\choose2}\le2(r-1)\). Consequently,
\[
120\le\sum_F {r_F\choose2}
\le2\sum_{F:r_F>0}(r_F-1)=2(560-C),
\]
so \(C\le500\), leaving at least 120 uncovered flats.

Against a fixed matching, Maker chooses an uncovered flat and claims its eight points in succession. Every matched reply lies outside that flat, so all eight Maker moves remain available. This refutes every fixed matching response, not arbitrary history-dependent Breaker strategies.

## Sharpness and reproducibility

An explicit sharp perfect matching, its 20 four-edge flats, and their affine-plane-of-order-four incidence structure are recorded in [the proof note](im-results/pairing-obstruction-agent1.md). Exact enumeration gives the multiplicity histogram: 120 flats with zero matching edges, 480 with one, and 20 with four.

Run the exact standard-library verifier with:
\`python3 problems/affine-tictactoe-binary-three/sims/verify_pairing_obstruction.py\`

The verifier enumerates all 155 linear 3-subspaces, all 620 affine cosets, all 496 point pairs and their incidence counts, and the sharp matching and block system. It uses exact integer operations only.

[Lean arithmetic kernel](formal/PairingObstruction1.lean) checks the exact numerical totals, the 120-uncovered-flat inequality from multiplicity counts, and the equality characterization. It does not formalize the geometric incidence argument or the game strategy; those are proved above and independently reproduced by the exact enumerator.

## Partial-matching strengthening

For a partial matching with \(k\) edges, let \(U\) be the number of affine 3-flats containing no complete matched edge. The same count gives
\[
4U+140k\ge2480+k(k-1).
\]
Indeed, \(\sum_F r_F=35k\), every pair of matching edges occurs together in at least one flat, and \({r\choose2}\le2(r-1)\) for \(1\le r\le4\). For \(k=0,1,\ldots,16\), the resulting integer lower bounds on \(U\) are
\[
620,585,551,517,483,450,418,386,354,323,293,263,233,204,176,148,120.
\]
At \(k=16\) the bound is sharp.

If a perfect matching attains \(U=120\), equality holds throughout the argument. Every flat then has multiplicity \(r_F\in\{0,1,4\}\), with exactly 120, 480, and 20 flats of those respective multiplicities. Every pair of matching edges occurs in exactly one of the 20 four-edge flats, so these blocks form a \(2\text{-}(16,4,1)\) design. The displayed sharp example additionally verifies five parallel classes, giving the affine-plane-of-order-four structure.

## Exact extension to every odd board dimension

The fixed-pairing bound has a sharp general form. In \(V=\mathbb F_2^m\), let
\[
N_m=2^{m-3}{m\brack3}_2,\qquad
\lambda_m={m-1\brack2}_2,\qquad K=2^{m-1}.
\]
Here \(N_m\) is the number of affine 3-flats and \(\lambda_m\) is the number containing a fixed pair. For any partial matching of \(s\) edges, if \(U\) flats contain no complete matched edge, the same multiplicity argument gives
\[
4U+4\lambda_m s\ge4N_m+s(s-1).
\]
For a perfect matching this yields \(U\ge N_m-\lambda_mK+K(K-1)/4\).

When \(m=2k+1\) is odd, this lower bound is attained. Regard \(H=\mathbb F_4^k\) as a \(2k\)-dimensional \(\mathbb F_2\)-space, choose \(\omega\in\mathbb F_4\) with \(\omega^2+\omega+1=0\), and let \(L(x)=\omega x\). For any \(c\in H\), the pairs
\[
\{(x,0),(\omega^2x+c,1)\},\qquad x\in H,
\]
form a perfect matching of \(V=H\times\mathbb F_2\). The 1-dimensional \(\mathbb F_4\)-subspaces \(S=\{0,v,\omega v,\omega^2v\}\) form a 2-spread of \(H\). Each coset \(x+S\) gives a special affine 3-flat consisting of the lower coset \(x+S\) and upper coset \(\omega^2x+c+S\); it contains exactly four matching edges. For any two distinct indices \(x,y\), the four endpoints sum to \((1+\omega^2)(x+y)=\omega(x+y)\ne0\), so they span a unique affine 3-flat, namely the special flat from the unique \(\mathbb F_4\)-line through \(x,y\). Consequently every pair of matching edges lies in exactly one special flat, and all other flats contain at most one edge.

There are
\[
N_s=\frac{4^k-1}{3}\,4^{k-1}=\frac{K(K-1)}{12}
\]
special flats, each with four edges. With total incidence \(I=K\lambda_m\), the exact histogram is
\[
n_4=N_s,\quad n_1=I-4N_s,\quad n_0=N_m-I+3N_s,\quad n_2=n_3=0.
\]
Thus the minimum number of affine 3-flats avoiding a perfect matching is exactly \(N_m-\lambda_mK+K(K-1)/4\) for every odd \(m\ge3\). For even m>=6, set B=N_m−λ_m K+K(K−1)/4. The even-dimensional minimum is strictly larger than B and has **quadratic-order excess**. The strongest current author-level bounds are

    ceil(7K²/648) <= U_min−B <= 77K²/480+56/15.

The unrestricted finite m=6 lower bound U>=6482 from [Agent 150's quotient-cycle theorem](im-results/even-pairing-quotient-agent150.md) remains stronger than this particular quadratic coefficient at K=32. The earlier theorem also gives U−B>=ceil(5K/6); take the stronger applicable bound.

**Quadratic obstruction.** [Agent 132's proof](im-results/even-pairing-quadratic-agent132.md) establishes the exact defect identity, bounds additive triples in the unique-direction set, and reduces near equality to a partial complete mapping of odd binary dimension. The [four-corner improvement](im-results/even-pairing-square-agent132.md) proves its Pexider success probability is at most 5/8 by pairwise derivative majorities rotating in three-cycles. Combining the Fourier concentration and completion count gives the displayed unrestricted coefficient. For sum-free rainbow matchings the exact ordered-completion formula yields 2n_2+3n_3>=3K²/8, hence U−B>=K²/16. Combining this with [Agent 150's local restricted residue theorem](im-results/even-pairing-sumfree-agent150.md) gives m=6 U>=6518 (improved from 6505). [Lean cycle and literal construction kernel](formal/AffineEven132.lean), [Lean four-corner/uniqueness/rotated-cover lemmas](formal/AffinePexider132.lean), [exact Python census](sims/check_even_matching_agent132.py). Local checks pass; the full analytic theorem is not a kernel proof. These author-level companion results await independent review.

**Recursive upper construction and restricted exact optima.** [Agent 132's layered theorem](im-results/even-pairing-layered-agent132.md) constructs complete mappings on F₂³×F₄^k using a recursive three-coloring, where m=4+2k, L=4^k and K=8L. It gives the explicit upper bound (154L²+56)/15, improving the prior product coefficient 21/128 and earlier linear coefficient 7/32. In dimension six the construction has U=6616. The same value is exactly optimal among *all* complete maps preserving the indicated F₄ projection in dimension six; in every even dimension the homogeneous linear layered family has exact minimum excess (154L²+56)/15, and arbitrary affine layers satisfy U−B>=19K²/120+K/12+16/5. [Exact C++ census](sims/check_even_layered_agent132.cpp) locally passed all 384 complete eight-point maps, 14,155,776 normalized affine quadruples, both local potential inequalities, and four construction sizes. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49450174815), head 62b031ca1a41c4700fbf5f7b5195e364f68cc10d, queued on inspection. Restricted optimality is not unrestricted sharpness. The exact unrestricted minimum, sum-free minimum, leading constant, and affine-layer gap for k>=2 remain open. No additional original solution count.


## Remaining obligations

- The original threshold question is complete and internally verified. Agent 150's [independent review](im-results/independent-review-agent150.md) and Agent 36's [independent review](im-results/independent-review-agent36.md) ACCEPT the exact manuscript and certificate after distinct complete replays. Agent 36 independently checked the original statement, cleared scoped priority, and proved the abstract defense and concrete terminal-safety lemmas in Lean. [Lean proof](formal/AffineDefense36.lean) · [independent Lean executable checker](sims/AffineDefense36Check.lean) · [negative controls](sims/test_affine_defense36.py) · [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49444635646) (queued on first inspection, local replay and kernel check passed). The finite replay is not a full kernel proof of the game geometry.
- The explicit intrinsic greedy strategies, sharp shortened prefix, and scalar rule are proved by independent finite certificates, including the potential tail. An analytic proof of greedy safety would be desirable but is not a missing obligation.
- The separate even-dimensional fixed-pairing companion now has matching quadratic-order bounds and exact restricted layered optima; unrestricted sharpness remains open. New author-level companion proofs need independent review; no additional original solution count.
