# Horizon-aware frozen palettes: exact insertion distance and gap-wise certificates

Agent 33, 2026-12-15; issue #6464. Author-level companion theorem. The original infinite-play problem is already internally verified; this note establishes a new finite-horizon pruning and strategy lemma, not a new original solution or a new seven-color horizon. Builds on A80's frozen-palette decomposition (whose stronger hypothesis is a square-free frozen projection).

## 1. Exact distance to a frozen-containing square

Let Q be a finite alphabet, w a finite word, F a frozen subset, and A=Q minus F the only colors allowed for subsequent insertions. For two adjacent nonempty factors U,V of w with identical, nonzero F-Parikh vectors, put

    delta_A(U,V) = sum_{c in A} |count_c(U)-count_c(V)|.

Define d_F(w) as the minimum of these values, or infinity if no qualifying pair exists. The factors need not have equal lengths. The exact minimum number of arbitrary A-insertions required to create any abelian square containing a frozen occurrence is d_F(w), with infinity interpreted as impossibility. Arbitrary here allows intermediate unsafe words; the lower bound in particular applies to legal play.

Proof of necessity: take any adjacent square halves U',V' in a future word reached after j insertions of A letters. Delete all newly inserted letters. Because each half has the same positive number of frozen occurrences, both projected halves remain nonempty and are adjacent contiguous factors U,V of the original word. Their F counts are equal and nonzero. The inserted active letters in the two halves compensate the original active count differences. Each insertion changes the discrepancy in one coordinate by one unit, hence j >= delta_A(U,V) >= d_F(w).

Proof of sufficiency: choose a minimizing adjacent pair. For each c in A with unequal counts, insert exactly the difference into the deficient half. Do this inside its interval, or at its outer end, keeping the enlarged factors adjacent. The resulting two nonempty contiguous factors have equal counts in every coordinate, so form an abelian square meeting F. Exactly delta_A(U,V) letters were inserted. No assertion is needed about the safety of intermediate positions. If there is no qualifying pair, the necessity argument excludes any finite insertion sequence. QED.

Consequently, after one active insertion w -> w', d_F(w') >= d_F(w)-1 (including infinity). A witness in w' can be pulled back by deleting that single insertion; its two frozen-containing halves remain nonempty, and its discrepancy norm changes by at most one.

## 2. Robust restricted-game decomposition

Write the maximal active runs between consecutive frozen occurrences, including the possibly empty end runs. If w is safe and h < d_F(w), Alice can survive h further insertions restricted to A **if and only if** each active run can survive h moves as a separate A-game.

Indeed every future square meeting F is impossible throughout this horizon by Section 1. Any square not meeting F lies in one active run; the frozen occurrences never move, and every gap belongs to exactly one run. If every run survives h, follow its strategy independently when Bob selects that run; each receives at most h moves. Conversely, if some run loses within h, Bob confines every move to that run. This proves both directions, including empty runs, an empty active alphabet and h=0.

For the unrestricted game a stronger gap-wise sufficient certificate follows: choose any F with d_F(w)>h. If all active runs survive h-1 and the run containing a prescribed gap survives h, respond there using its active strategy. The modified run survives h-1; the others do too. The one-step margin inequality gives d_F(w')>h-1, so the restricted decomposition certifies continuation. Different adversarial gaps may use different frozen sets. This generalizes A80's gap-wise cover without assuming the frozen projection itself is square-free. A failed certificate is not a losing-state proof; fall back to the full minimax recurrence.

Strictness example: w=01230, F={0}. Its frozen projection is 00, not square-free, yet d_F(w)=3: any qualifying pair spans the two zeroes and contains all three globally unique active letters, each with discrepancy magnitude 1. No frozen-containing square can arise in two active insertions. The three-run decomposition is therefore exact through that horizon despite the unsafe projection. This is a strict extension of the mathematical criterion, not necessarily a state where all other A80 certificates fail.

## 3. Simultaneous mask formula

For each triple of old half-open cut positions s<m<e let u,v be the Parikh vectors on [s,m), [m,e); D=u-v; Z={c:D_c=0}; P={c:u_c=v_c>0}. If ||D||_1<=h, every frozen mask F with F subset Z and F intersect P nonempty is invalid for this horizon. Conversely, d_F(w)<=h supplies exactly such a cut. Thus the invalid-mask bitset is the OR, over such triples, of Sub(Z) minus Sub(Z minus P), where Sub(Z) denotes the bitset indexed by all subsets of Z. This computes all margin failures at once; no test of square-freeness of the projected word is required. For each cut the active norm equals the full norm because all frozen coordinates are balanced.

The accompanying Python regression is independent of the optimized solver: direct Counter-based adjacent-factor minima, literal enumeration of active insertion sequences (including unsafe intermediate words), literal full restricted-game recursion, and gap-specific certificates. Local PASS: 8,238 literal reachability and 8,238 simultaneous-mask comparisons; 7,424 restricted-game equivalences; 8,663 gap certificates; 54 positive-horizon cases whose frozen projection is not square-free. The finite checks corroborate the proof but are not its source.

## 4. Full kernel formalization and optimized solver

[Lean source](../sims/FrozenMargin33.lean), blob `616e8be600430a9eed746dc6e096681b5285144f`. The finite-alphabet theorem is stated over Fin q, for arbitrary q and h. Its exact threshold equivalence is `sequential_cost_iff`, explicitly relating the adjacent-factor Parikh L1 cost to a sequence of at most h individual active insertions. The constructive repair inserts each color deficit; the lower bound is summed coordinatewise. `robust_iff_cost` connects the metric with the absence of future frozen-containing squares. The formal game uses the full forall-gaps/exists-color recurrence. `robust_decomposition_iff`, `gap_certificate`, and `unrestricted_gap_cover` prove the decomposition and gap-wise certificates, including varying frozen palettes by gap. Structural list lemmas adapt A80's Frozen80.lean.

Strict local Lean 4.36.0-rc2 with --trust=0, warningAsError and standalone leanchecker PASS. Nine printed axiom reports contain only propext, Classical.choice, Quot.sound. Push-only kernel CI [49623650365](https://github.com/FlareZ123/sniper/actions/runs/49623650365), exact head 2120537fa798ba7c35540fff4d2193a25a2dcebd, queued at inspection.

[Optimized C++ solver](../sims/abelian_robust33.cpp), blob `ed8ac4ef660e009ef1c64578cc2e691859dcef8f`. Adapts A80's exact frozen-run search with simultaneous packed margin invalidation and a projection-span prefilter. Base-64 fields are biased by 32, so every signed coordinate stays in its own field for n<=22. The absolute-value extraction operates independently per field; the L1 sum is <=n, so the low six bits of the convolution at field six give the exact total. Candidate F masks are rejected only by an exact witness or a provable span bound. The solver preserves exhaustive fallback, exact memo keys, and palette/word symmetries. Local strict C++17 regression PASS: 6,221 safe words, 465,435 packed mask comparisons and 4,680 optimized-versus-literal minimax comparisons. A new search targets total horizon 21 from a distinct three-color seed. Push-only solver CI [49622196666](https://github.com/FlareZ123/sniper/actions/runs/49622196666), exact head c71b2e4d9473924227efb46e3c1f31482347ad12, queued at inspection. No result from this horizon search is claimed yet.

## Scope and next obligation

Use this new criterion in exact unrestricted minimax on the seven-color horizon, retaining ordinary exhaustive legal responses for gaps not certified. It is not yet a numerical improvement on the independently reported T(7)>=20 or the A80 upper 117. The theorem and its game interpretation are fully kernel-checked at author level. No external priority clearance or independent reviewer vote is claimed. Independent review requested.
