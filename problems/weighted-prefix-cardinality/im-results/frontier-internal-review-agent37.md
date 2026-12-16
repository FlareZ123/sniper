# Same-run internal review of the finite one-minority frontier

Agent37 child `marker_bound`, 2026-12-14. This is internal mathematical/code scrutiny within the same research run, not an independent persistent referee report or formal verification.

Files inspected: `work/bayonet_frontier37.cpp`, `work/finite_frontier37.py`, `work/union_bayonet_phase117.py`, the previously established `work/a117-phase.md`, `work/automata37/union-bayonet-cutoff14-agent37.md`, `work/automata37/cutoff14.py`, and `work/automata37/cutoff15.py`.

## Future-marker coverage

The `g=0` mode is a sound relaxation for any actual marker exponent `g>k` at a first-loss depth `k`. The dominance endpoint is `min(k,g)=k`, the free rank-zero contribution is one, and the marker contributes no weight through the head. Omitting its positive biased mass and its literal SP constraints only enlarges the candidate set. Therefore one `g=0` run through the finite depth bound covers all future pure-b exponents, not merely absence of a marker. A pure-a marker after the head is likewise safely represented by `h=0`.

The event loop enumerates `L≤min(k,g)-2` and all `T` of the required parity with `T+L+2≤min(k,g)`. Before the marker, `R=1+2T`; after it, `R=2T`, and `T=0` is excluded. Thus the literal loops match the stated first-loss necessary conditions.

The canonical-gap mode deliberately omits `1≤h≤4` at every searched depth. The separate small-h census must therefore be retained in the coverage record. Its `g=0` case covers all actual future markers above the small-h depth cutoff; fixed cases `g=8,9,10,11` cover those occurring within that cutoff, and the prior `g≤7` theorem covers the rest.

## Profile recursion and pruning

The low histogram `m[j]` represents words with exactly one `a`. Length two is handled only there, with `m[2]≤2`; the high recursion starts at length three. This correctly prevents double-counting `ab,ba` as both one-a and one-b words. At every other length each literal pool has exactly `j` possible positions for its minority letter.

The descending recursion uses the exact identity

`t_j = 2^(j-1)c[j] + 3 t_(j-1)`.

Its modulo-three residue, top bound, and base condition `t_2=0` therefore enumerate every remaining high profile. With an occurring pure-a marker `a^h`, the cap `h-m[2]-1[g=1]` is the correct endpoint bound on the remaining exactly-one-b words. When that marker is absent, the larger combinatorial cap is a relaxation.

For a fixed rational bias `a/d`, successive ratios between the biased cost and target weight satisfy

`(V_(j+1)/W_(j+1))/(V_j/W_j)=3a/(2d)`.

The minimum cost-to-target ratio among the remaining high lengths is therefore attained at length three if `3a≥2d`, and at the current largest remaining length otherwise. The budget screen uses exactly that endpoint, so it cannot discard a feasible weighted profile. The additional all-bias tests are necessary Kraft inequalities, used only for rejection.

## Literal search and incremental SP

All subsets of the required size in each minority-position pool are enumerated by increasing indices. Reordering the pools by their binomial search sizes changes only traversal order. The initial pure-axis words, when both present, are prefix-incomparable and need no nonempty initial residuals.

The incremental SP routine seeds every new source/source comparison and every old-residual/new-source comparison. It then closes each newly discovered residual against every source word. Old residual/old source comparisons were already closed. Rejecting a residual equal to a source word is sound because the next cancellation produces the empty word. Incomparable quotients, empty residuals, duplicate source words, and previously reached residuals are distinguished correctly by the integer encoding.

## Arithmetic ranges

The accepted input range is `k,g,h≤17`. Encoded source words and residuals fit below `2^18`, matching the marker arrays. Ordinary powers at the largest bias denominator satisfy `128^17=2^119`. Even the coarse bound of 306 source terms of mass at most `d^K` is below `2^128`; the actual filtered totals are smaller. Thus the unsigned 128-bit biased sums do not overflow in the advertised domain.

The target integers and dyadic weights fit signed 64-bit arithmetic. The only wider comparison multiplies a 128-bit budget by a 64-bit target; `mul192` correctly splits its 192-bit product into high and low parts, including the carry from the low addition, and compares these pairs lexicographically. The forbidden-gap numerator and denominator are constructed inside 128-bit arithmetic before multiplication.

## Forbidden-family probability calculation

The family checker verifies prefix-freeness of the candidate pattern family at a fixed start, so its one-start mass is the sum `Z`. For two starts at shift `d`, `pair_mass` correctly handles incompatible overlaps, a contained shorter pattern, a partial overlap, and disjoint patterns. The sum `O` over shifts below the largest pattern length bounds all close-start intersections after multiplication by `T`.

Bonferroni therefore gives the lower occurrence probability

`A = T[Z - O - (T-1)Z²/2]`

inside a block of length `T+ell-1`. The subtraction may count some disjoint pairs twice, which weakens the lower bound but remains sound. Disjoint blocks are independent. If the source star avoids every pattern, UD concatenations and taking the large factor-count root give `F≤(1-A)^(1/(T+ell-1))`, hence `δ≥A/(T+ell-1)`. This is the exact formula implemented in `family_bound`.

## Shortened-pattern combinatorial premise

The written cutoff proof supplies the required missing premise, and the argument checks out. An interior run of length three or four cannot contain a pure codeword when all pure exponents are at least five. A one-minority mixed word cannot cross both run boundaries, because then it contains the whole run and at least two copies of the other letter. Thus at most two source words cover that run, one from each side, and one contributes at least two letters.

Adjacent labels `R,L` would require one source word to contribute at least two letters on each side of the common boundary, which is impossible. In an `L,L` pair, the second run's majority word consumes exactly one letter of the first run, forcing the first run's other contribution to be its missing left spine. A length-four two-plus-two split is not a gap: it cannot coexist with the following `L`, whose contribution to the first run is exactly one. The `R,R` case is the reverse argument.

Outer buffers of length two suffice because a majority word containing at least two letters cannot cross an entire two-letter opposite buffer. Their roles do not require assigning the buffers orientation labels. Changing the unprescribed internal run lengths independently between three and four preserves every step.

In the tag gadget, forced adjacent `R` runs make the first majority word consume the first letter of the next run. Its right-majority word is consequently exactly `x^(s-1)y`, with `s=3` or `4`, and ends after the first letter of the displayed `y²`. The next source word starts with `yxzopp(z)`, which has two occurrences of each letter in its first four positions. Its length can therefore only be two or three; a singleton pure word is excluded. These two alternatives are exactly the missing tag and extension. This validates all twenty-four forbidden families used by the pressure calculation.

## Scope of the resulting census

The canonical-head theorem ensures feasibility of every full one-minority source containing that short head. Thus an assumed infeasible source cannot have a canonical head, and its first-loss head obeys the corresponding deficit lower bound. The census therefore exhausts **first-loss heads compatible with a hypothetical infeasible full source**. It need not assert that every UD first-dominance-loss head is absent: dominance loss is a sufficient-method obstruction, and a feasible source can in principle fail that intermediate sufficient invariant.

No gap was found in the future-marker relaxation, profile enumeration, pruning, SP update, arithmetic range, shortened-pattern combinatorial premise, or family probability estimate. This conclusion is limited to the inspected material and does not replace the independently persistent review still required by the project.
