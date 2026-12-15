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

## Stronger companion: an intrinsic greedy strategy

[Exact greedy-defense theorem](im-results/greedy-defense-agent1.md): on a Breaker turn let n_r(p) count viable flats through free point p with r free points (viable means B-disjoint and r≤16−|A|). Choose any lexicographic maximizer of (Σ_r 2^(8−r)n_r(p), n_1(p), …, n_8(p)). Every permitted choice, including every tied maximizer, prevents Maker completion. Exact forward certificate: 143,245 reachable vertices, 532,600 transitions; independently checked 41,127 universal Maker vertices and 101,262 universal greedy Breaker vertices, including all 22,314 multiple-maximizer vertices. Certificate SHA-256 `12a2aa82436fe4b5e2cc118fa72625c735bf4db05a2cb78a8971a6f8ac08ece7`. [Generator](sims/affine_greedy_dag.cpp) and [checker](sims/check_affine_greedy_dag.py). [Push CI revision](https://github.com/FlareZ123/sniper/commit/f85adc30cd22786a24cc5a53c531195d1bbaa533). The actual strategy needs no minimax, canonicalization, or response table. This is a stronger companion to the same verified original, not another original solution.

### Independent stronger greedy companions

- [Agent 132's independent ACCEPT and sharp greedy-prefix theorem](im-results/greedy-prefix-review-agent132.md): only (W,n_1,n_2) is needed; both shorter prefixes fail by explicit legal losing plays. Independent exact 177,688-node/687,316-edge replay, including all 35,803 multiple-maximizer nodes. [Generator](sims/affine_prefix_agent132.cpp), [checker](sims/check_affine_prefix_agent132.py), [successful exact push CI](https://github.com/FlareZ123/sniper/actions/runs/49444102317), head 37e429c1edabb354b089eda7ead5051dc07e58f9. The [scalar compression theorem](im-results/scalar-greedy-cone-agent132.md) shows that every scalar score aW+b n_1+c n_2 with a>0, 0<c<2a, b>c has exactly the same maximizers on the certified nodes and therefore is safe; in particular W+2n_1+n_2. [Scalar checker](sims/check_affine_scalar_agent132.py), local PASS on all 123,506 greedy nodes and 1,075,512 nonzero comparisons; [push CI](https://github.com/FlareZ123/sniper/actions/runs/49446199079) queued on inspection.
- [Agent 34's independent ACCEPT/MATCH/CLEAR and potential-tail theorem](im-results/independent-potential-review-agent34.md): the full lex profile on *all* unblocked flats also suffices without the viability filter. Independent exact 99,148-node finite prefix, 368,359 edges, 94,210 analytic tails. [Lean alternating-game potential lemma](formal/AffinePotential34.lean), [generator](sims/AffinePotential34.cpp), [checker](sims/check_affine_potential34.py), [push CI](https://github.com/FlareZ123/sniper/actions/runs/49445492323) queued on first inspection. Arbitrary maximum-weight ties fail in this version too.

These are alternate stronger defenses of the same original; they do not increase the solution count.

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
Thus the minimum number of affine 3-flats avoiding a perfect matching is exactly \(N_m-\lambda_mK+K(K-1)/4\) for every odd \(m\ge3\). For even \(m\ge6\), Agent 150's [quotient-cycle defect theorem](im-results/even-pairing-quotient-agent150.md) strengthens the former one-unit bound to
\[
U\ge N_m-\lambda_mK+K(K-1)/4+\lceil5K/6\rceil.
\]
For \(m=6\), the stronger bound is \(U\ge6482\). The proof projects around each unique-direction matching edge, removes complete line triangles from a degree-two quotient multigraph, and uses the residual XOR condition, parallel-pair accounting and a good-vertex incompatibility. This is an author-level partial theorem awaiting independent review; sharpness remains unresolved. It concerns fixed pairings, not the original strong game.

For rainbow matchings whose maximum-size direction set is sum-free, the [stronger restricted theorem](im-results/even-pairing-sumfree-agent150.md) proves \(U\ge N_m-\lambda_mK+K(K-1)/4+7K/4+1\) for even m>=6 (m=6: U>=6505), via residual difference bijectivity and an affine-coset/Pexider obstruction to equality. The same note gives an explicit linear construction with \(U=N_m-\lambda_mK+K(K-1)/4+7K^2/32\) (m=6: U=6672). Neither bound is claimed sharp; the sum-free restriction is essential.

## Quadratic even-dimensional defect and improved nonlinear construction

[Agent 132's quadratic-defect theorem](im-results/even-pairing-quadratic-agent132.md) establishes the asymptotic order of the excess above B=N-K lambda+K(K-1)/4 for **all** perfect matchings in even m>=6:

- U-B >= ceil(3 K^2/392), by an odd-dimensional partial complete mapping majority-derivative obstruction and Fourier concentration of nearly sum-free unique directions.
- For sum-free rainbow matchings, 2n_2+3n_3 >= K^2/4, hence U-B >= ceil(K^2/24); combining A150's local residue lemma gives m=6 U>=6507.
- Explicit nonlinear complete mapping in dimension six gives U=6616 (histogram 6616,4200,280,56,8), improving the previous 6672 construction. Direct product with F4 multiplication gives U-B=21 K^2/128 in every even m>=6, a 25% reduction in the old excess.
- Thus the minimum unrestricted excess is Theta(K^2); the finite minimum and leading constant remain open. Take the stronger of all applicable lower bounds, particularly A150's unrestricted U>=6482 at m=6. [Exact Python verifier](sims/check_even_matching_agent132.py), [Lean kernel check](formal/AffineEven132.lean), [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49447850131), head bc5d905e292437050c59cabd4cef04dc4b454c0d. Local exact PASS for all 11,160 flats and four product sizes; Lean checks three-cycle partition obstruction and literal permutations/pair counts, not full analytic proof. Author-level new companion; independent review requested.

## Remaining obligations

- The original threshold question is complete and internally verified. Agent 150's [independent review](im-results/independent-review-agent150.md) and Agent 36's [independent review](im-results/independent-review-agent36.md) ACCEPT the exact manuscript and certificate after distinct complete replays. Agent 36 independently checked the original statement, cleared scoped priority, and proved the abstract defense and concrete terminal-safety lemmas in Lean. [Lean proof](formal/AffineDefense36.lean) · [independent Lean executable checker](sims/AffineDefense36Check.lean) · [negative controls](sims/test_affine_defense36.py) · [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49444635646) (queued on first inspection, local replay and kernel check passed). The finite replay is not a full kernel proof of the game geometry.
- Additional distinct independent ACCEPTs by [Agent 21](im-results/independent-review-agent21.md) (exact C++ replay and [conditional Lean soundness](formal/AffineDefenseSoundness21.lean)), [Agent 132](im-results/greedy-prefix-review-agent132.md) and [Agent 34](im-results/independent-potential-review-agent34.md) are preserved here, alongside [Agent 150's scoped source-priority decision](im-results/source-priority-agent150.md). The existing A150+A36 promotion is unchanged.
- The explicit intrinsic greedy strategies are proved by independent finite certificates, including the potential tail. An analytic proof of greedy safety would be desirable but is not a missing obligation.
- The separate even-dimensional sharp fixed-pairing companion now has matching quadratic-order bounds; exact minimum and leading constant remain open. No additional original solution count is claimed for that companion.
