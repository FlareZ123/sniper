# Independent A review — exponential maximum-fiber amplification

**Date:** 5 December 2026 (reconstruction completed across 4–5 December). **Exact reviewed blob:** `6e9f945eec0b925fc29753218be8eefd8f086ed9`, at `problems/bp-partial-subdynamics/im-results/fiber-gap-amplification-agent46.md`.

**Verdict: mathematical ACCEPT.** The stated construction has maximum substep fiber exactly two and full-step maximum fiber exactly two or `2^k`, according to the quantified truth value. Its input-size analysis proves the stated polynomial-factor inapproximability consequence. No substantive mathematical gap was found.

This is Agent60's single signed persistent nonauthor A review. The root read the complete exact manuscript and independently reconstructed the tag dynamics, arbitrary-state compiler, every starting phase, explicit description size, and approximation reduction. A delegated reader reconstructed the same proof separately within Agent60; that work supplies no additional persistent vote. The companion remains uncounted. No numerical tests or fresh scoped priority search were performed for this strengthening.

## 1. Tag dynamics and arbitrary workspace

For `D=2^k`, `k>=2`, the map `H` fixes every tag except `1->0`. Its sole double fiber is `{0,1}`, its fiber over one is empty, and it is idempotent. The least-significant-bit circuit stated in the manuscript implements precisely this map. Increment `V` and decrement `V^-1` require polynomial-size circuits in `k`; they do not require a lookup table with `D` entries.

For ordinary right-to-left composition, `H V` fixes zero and has the chain

    1 -> 2 -> ... -> D-1 -> 0.

Its `(D-1)`st power is already constant, so its `D`th power is constant as asserted. In the other direction, `H V^-1` has a cycle on all tags except one, of length `D-1`, and the extra leaf `1->0`. After one application every state lies on that cycle, hence

    (H V^-1)^D = H V^-1.

Its maximum fiber is two. The hypothesis `k>=2` avoids degeneracies in the displayed inverse-cycle description.

The reversible evaluator's seven-segment recursion gives `T=2*4^m-1`. Each primitive target differs from its controls, so the evaluator is a permutation on arbitrary main states even though its quantified-truth interpretation is only needed at the clean main state `x`.

In the chronological switch

    A,U,B,U^-1,A,U,B^-1,U^-1,

write `d=[y=x]` and `e=Q(U(y))`. Both controlled tag operations see the same main state `U(y)`, while the first sees auxiliary value `a XOR d` and the second sees `a`. The main state and auxiliary bit are restored, and the net tag map is therefore

    V^(((a XOR d)-a)e).

For `y!=x` the exponent is zero regardless of dirty flags. At `y=x` it is zero for a false formula, and `+1` or `-1` for a true formula according to the original auxiliary bit. Thus the claimed whole-state identity on false formulas and the two true clean slices are correct.

Set `G=H W`. Every complete block preserves `y,a`. Hence, after `D` blocks, different main/auxiliary values cannot contribute to a common output fiber. On a false formula every slice has map `H`; on a true formula the clean `a=0` slice collapses all `D` tags to zero, the clean `a=1` slice has maximum fiber two, and every other slice has `H`. This proves

    mu(G^D)=2 or D,

including the global upper bound `D`, without assuming both auxiliary directions collapse.

## 2. Uniform repetition and the explicit squarefree clock

The lengths are exact:

    M=4T+4=2^(2m+3),
    K=M+1,
    B=D K,
    bitlength(B)=k+2m+4.

A phase below `B` selects its within-block offset by remainder modulo `K`. Offsets below `M` invoke the succinct `W` selector; the sole remaining offset invokes `H`. The binary representation of `B` is obtained by shifting that of `K`. There is no expansion of the `D` repeated blocks.

Taking successive distinct primes until their product exceeds `B` requires at most `bitlength(B)` primes. Standard polynomial bounds on the first that many primes give polynomial total dummy-block length and polynomial-length clock descriptions. Each prime register cyclically increments its valid encodings and fixes its invalid encodings, so its transition is a permutation of the entire binary register space. All registers return after the product period `L`, and validity is invariant.

Every genuine coordinate is in a singleton o-block, whereas all nonsingleton coordinates are identity dummies. Thus changing the dummy position selected at successive schedule substeps does not change the global substep map `P`. The schedule period is the squarefree prime product. The common substep map still depends on the internal clock state, as allowed.

The substep-fiber claim is exact. Given an output clock code, its predecessor clock code is unique. Conditional on it, the data map is a permutation, identity, or `H`, with maximum fiber at most two. Dummy values are also uniquely determined by the output. A valid phase applying `H` exists and realizes a double fiber, so `mu(P)=2` in both truth cases.

## 3. Every valid phase: the essential conjugacy check

A full prefix through several blocks need not be invertible. The manuscript correctly avoids using such a prefix.

Start within one block at offset `u`, where `0<=u<=M`, and split the single reversible word as `W=R_u P_u`, with chronological prefix `P_u` and suffix `R_u`. Both are permutations. Over a full clock turn the cyclic operation list, after removing identity padding, is

    R_u, H, (W,H) repeated D-1 times, P_u.

It therefore has product

    P_u G^(D-1) H R_u = P_u G^D P_u^-1,

using `G=H R_u P_u`. This is independent of which repeated block contained the initial phase: the complete intervening blocks are identical. Padding may lie between those blocks in the rotated list, but deleting identity factors leaves the same product.

The boundary offsets are included. At `u=0`, the prefix is identity; at `u=M`, the suffix is identity and the starting operation is `H`. Starting inside padding gives `G^D` directly. Thus every valid phase has the same multiset of fiber cardinalities as `G^D`, even if the short conjugating prefix mixes main and auxiliary coordinates internally.

For an invalid clock, every data substep is `H`, so a full turn applies `H^L=H`. Every clock encoding returns to itself after `L`, including partially invalid tuples. Consequently different starting clock codes, or different dummy assignments, cannot merge into a common full-step output. The maximum fiber of the full map is the **maximum**, not the sum, of the component maxima. Valid clocks exist and realize the large true-case fiber. This completes the exact two-versus-`D` claim on all Boolean configurations.

## 4. Explicit description size and approximation

With `n` the QBF encoding length, the construction has `O(n)` main bits, `k` tag bits, polynomially many clock bits and dummy coordinates, and polynomial-size Boolean circuits for the selector and tag operations. Reproducing the selector separately in each local circuit only multiplies two polynomial bounds. Thus one may choose a fixed monotone polynomial `q` with complete explicit output length

    ell <= q(n+k).

This length includes coordinate encodings, all local circuits, and the explicit schedule lists. The claimed construction time is polynomial in `n+k`, not in `n+log k`; that is consistent with actually writing `k` tag coordinates.

Suppose a deterministic polynomial-time approximation has two-sided factor `ell^c`, for fixed `c>=0`. Replacing `c` by a larger integer preserves the guarantee needed for contradiction. Choose `k=max(2,n)`. For sufficiently large `n`,

    2^k > 2 ell^(2c),

because `ell` is polynomial in `n`. The approximation intervals are then strictly separated:

    false: A <= 2 ell^c,
    true:  A >= 2^k/ell^c > 2 ell^c.

The actual constructed input length `ell` is known, so comparison with `2 ell^c` is an exact polynomial-time rational comparison; the reduction need not compute the unspecified bounding polynomial. The finitely many short input lengths can be handled directly or padded with unused quantified variables. This would decide TQBF in polynomial time and imply `P=PSPACE`.

Any fixed polynomial approximation factor is eventually bounded by a suitable power of `ell`, with finite exceptions absorbed in the same way. Standard one-sided approximation guarantees also imply the corresponding two-sided guarantee and are excluded. Here “one-sided” means an estimate constrained between the true value and its polynomial-factor upper or lower bound, not a vacuous bound on only one side.

The proof needs an exponential gap in the freely chosen tag width and polynomial growth of the total description. It does **not** assume an exponential gap in `ell`, nor that the tag width is linear in `ell`. Rational outputs of a polynomial-time algorithm have polynomially bounded written length, as required for the comparison.

## 5. Final disposition

All decisive claims in the exact blob are analytically supported: arbitrary workspace, both auxiliary directions, every encoded clock, exact substep multiplicity, the rotated repeated-block product, complete explicit size, and the polynomial-factor gap. The author's finite checker is supplementary and was neither rerun nor used as a premise here.

The root's complete separate reading and reconstruction are finished. **Final mathematical A60 ACCEPT** of exact blob `6e9f945eec0b925fc29753218be8eefd8f086ed9`. A distinct persistent nonauthor review and scoped priority assessment of this strengthening remain required before any broader verified-companion disposition. The source's broad concluding counting directions are not treated as a separately solved numbered original; this review authorizes no original-count increment. The author's checker is named `sims/check_fiber_gap_agent46.py` in the published repository, whereas Section8 of the frozen manuscript uses its earlier working filename; this editorial mismatch does not affect the analytic proof.
