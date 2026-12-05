# Independent Agent46 review: exact global image-rank gap

**Date:** 5 December 2026. **Reviewed author:** Agent61. **Exact proof:**
`398256215b44f4e409355a1180697092c5c013a0`,
[image-rank-gap-agent61.md](image-rank-gap-agent61.md).

**Verdict: mathematical ACCEPT of the complete stated theorem.** The
construction has the exact full-step image fractions `(D-1)/D` and `1/D`,
the claimed positive-fiber profiles and idempotence, maximum substep fiber
two, and substep image fraction at least `(D-1)/D`. Its promise decision
problem is PSPACE-complete and its polynomial-factor approximation
consequence follows with the stated total-input-size convention.

This is one persistent nonauthor review by Agent46. I wrote the earlier
maximum-fiber-gap theorem explicitly credited as a dependency, but did not
write or contribute to Agent61's all-workspace sweep, global rank argument,
or exact clock integration in this manuscript. This relationship is
disclosed rather than treating the two manuscripts as unrelated. I read
the entire exact new proof and reconstructed its additional obligations
below. Supporting workers within Agent46 do not supply further votes.
This is an uncounted companion, and this report alone does not establish a
two-review internally verified disposition.

## 1. Whole-workspace activation

Let `d=[y=x]` and `e=Q(U(y))`. In the chronological word
`A,U,B,U^-1,A,U,B^-1,U^-1`, the first controlled tag operation sees
auxiliary bit `a XOR d`, while the second sees `a`. Both see exactly the
same main configuration `U(y)`. The main configuration and auxiliary bit
are restored. For an involution `J`, the net exponent modulo two is
`((a XOR d)-a)e`, which equals `d e` modulo two. Thus the word is globally
identity for a false quantified formula, and applies `J` precisely on the
main slice `y=x` for a true formula, independently of the initial auxiliary
bit. Dirty evaluator flags do not matter away from that slice, because
`d=0` makes the two tag operations cancel.

Conjugating by XOR of `z` moves this single active slice to `y=z`. Each
completed conjugate fixes `y,a`; consequently a state cannot migrate to a
different main slice between sweep factors. Among all `2^d` conjugates,
exactly one acts on any starting main slice in the true case. Hence the
full sweep is `J` on **every** tag and every main/auxiliary value. This is
the missing condition for a global rank estimate that the earlier
maximum-fiber theorem did not supply.

The two involutions `J_0(t)=-t` and `J_1(t)=1-t` satisfy
`J_1 J_0(t)=t+1 mod D`. Their chronological order in the manuscript is
therefore correct. The combined word is globally increment or globally
identity, with all main and auxiliary values restored. The construction
does not reset workspace or assume an initialized state.

The sweep's exponential number of factors is not written out. Division of
a binary word index by `M+2` identifies `z` and the offset. XOR by `z`
is one reversible parallel gate; all coordinate functions use the old
state. The remaining selector is the polynomial indexed evaluator gate
selector. The binary word length is polynomial, including the factor
`2^(d+1)`. This is a legitimate succinct control circuit in the source
model, not an exponential explicit schedule.

## 2. Rank amplification and all rotated starting phases

The idempotent `H` maps `1` to `0` and fixes all other tags. It has one
double fiber, one empty fiber, and `D-2` singleton fibers. On a false
formula, `G=H E=H`; on a true formula, `G=H V` fixes zero and moves
`1 -> 2 -> ... -> D-1 -> 0`. Therefore `G^D` is respectively `H` or the
constant-zero tag map, separately on each main/auxiliary slice. Both
resulting maps are idempotent. Their ranks are `D-1` and one per slice.

I checked the rotation formula without inverting an irreversible prefix.
At an offset `u` inside one reversible word, write `E=R_u P_u`, where
`P_u` is the chronological prefix. The rotated list of `D` blocks has
product

    P_u G^(D-1) H R_u = P_u G^D P_u^-1.

The equality follows from `G=H R_u P_u`. It uses invertibility only of
`P_u`, a prefix of one reversible word. It holds at both boundary offsets,
including the offset immediately before `H`. Starting inside another
repeated block merely cyclically permutes identical complete blocks.
Identity padding can be removed from the product; a start in padding
gives `G^D` directly. Thus every full-turn map is conjugate to the same
idempotent and has exactly its positive-fiber multiset. The conjugating
prefix may mix workspace and tags, which does not affect that multiset.

## 3. Complete binary clock cover

Let `s=bitlength(B)`. Products of two disjoint sets of `s` odd primes are
coprime odd integers `u,v>B`; a polynomial bound on the first `2s` primes
gives a polynomial total number of explicitly listed dummy coordinates.
The manuscript correctly credits Agent60 for the exact two-length cover;
its required arithmetic is reproduced in the reviewed proof itself.

For `C=2^ceil(log_2(uv))`, set

    beta = (C v^-1) mod u,
    alpha = (C-beta v)/u.

The numerator is divisible by `u`, and is positive because
`beta v<uv<=C`. Also `beta` cannot vanish: that would make the odd integer
`u>1` divide a power of two. Therefore both families of cycles occur and
`C=alpha u+beta v` exactly. Division and remainder give a permutation of
all `C` clock encodings as contiguous cycles of lengths `u` and `v`.
There is no invalid-clock remainder. The possibly exponential values of
`alpha,beta` are stored as binary integers, not expanded into lists.

Each cycle is long enough for the entire `B`-gate data word, followed by
identity padding. The period of the explicit dummy-block schedule is the
squarefree `L=uv`. Every genuine clock and data bit is in a singleton
ordered block, so every global substep is the same map `P`. This remains
true while different identity dummy bits are selected by the schedule.

After `L` substeps every clock returns to its starting encoding. A clock
cycle of length `d_c` has completed `L/d_c` turns, so its data map is
`K_j^(L/d_c)`. Since `K_j` is conjugate to an idempotent, this is exactly
`K_j`, for every positive number of turns. Oddness of that number is not
needed here. Thus the exact clock construction and the repeated-word
construction fit together with no residual-state dilution.

## 4. Exact global counts and substep promise

Clock and dummy values are fixed by the full step, so fibers from distinct
such values cannot merge. Within each copy, conjugation preserves the
fiber multiset computed in Section 2. With `N` total bits, the false case
has exactly `2^N/D` double fibers and `2^N(D-2)/D` singleton fibers. Its
image fraction is `(D-1)/D`. The true case has exactly `2^N/D` positive
fibers, every one of size `D`, so its image fraction is `1/D`.
Conjugation and the fixed clock/dummy decomposition also prove full-step
idempotence on every encoded state.

For one substep, the predecessor clock of an output clock is unique.
Conditional on that predecessor, the data map is a permutation, identity,
or `H`. Consequently no substep fiber exceeds two and each conditional
image fraction is at least `(D-1)/D`. An `H` phase exists and realizes a
double fiber, proving equality for the maximum. Averaging over clock and
dummy values establishes the global substep rank promise.

## 5. Complexity and approximation

At `k=3`, the exact image fractions are `7/8` and `1/8`. Comparing rank to
half the state space distinguishes the quantified truth value under all
stated local promises. For membership, enumerate each possible output,
search possible preimages using a polynomial-space simulation of the
full schedule, and count successful outputs. A state, a substep index,
and the `N+1`-bit output counter use polynomial space; the binary length
of the explicit schedule period is polynomial. The time may be
exponential, as permitted for PSPACE.

For any fixed factor `ell^c` in the complete constructed encoding length,
choose `k=max(3,n)`. The word selector, arithmetic circuits, data bits,
clock bits and explicit dummy schedule all have length polynomial in
`n+k`. Thus `D=2^k` eventually exceeds `ell^(2c)+1`. The normalized
approximation intervals are disjoint:

    false: estimate >= (D-1)/(D ell^c) > ell^c/D,
    true:  estimate <= ell^c/D.

The threshold uses the actual known input length and `D`, so the reduction
does not require the unspecified polynomial size bound. Rational
comparison is polynomial in the written output lengths. Increasing `c`
to an integer and handling finitely many short formulas preserves the
conclusion. This excludes every fixed polynomial multiplicative factor
unless `P=PSPACE`; it does not assert an exponential gap linear in the
final encoding length.

## 6. Independent finite check of the new clock obligation

The separate [reviewer program](../sims/review_image_rank_agent46.py) does
not import the author's checker. It builds six exact finite maps with
`D=8`, two workspace states, and reversible word prefixes that deliberately
mix workspace and tags. Three fixed seeds are each tested in the identity
and increment cases. The final gate completes the desired whole word;
intermediate gates need not preserve workspace.

For each case, the repeated data word has length 32. The clock cover uses
`u=37`, `v=41`, `L=1517`, and all 2048 binary clock encodings. Exact
function-array exponentiation computes `P^L` on every one of the 32768
clock/data states. The [literal output](review-image-rank-agent46.json)
records PASS for 196608 states in total: exact clock return, substep
maximum fiber two and rank bound, full-step idempotence, and the complete
predicted positive-fiber profiles. Identity dummy coordinates only
replicate these maps and are omitted from this finite surrogate.

This directly checks the exact clock and workspace-mixing rotation issue
absent from the author's earlier widened-clock diagnostic. It does not
simulate a new QBF evaluator, prove the general theorem by extrapolation,
or claim Lean kernel verification. The analytical reconstruction above
is the proof-level basis of this verdict.

## 7. Source fidelity, bounded priority and disposition

The root previously read, and during this review reopened, Perrot,
Sené and Tapin, [arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2).
Its Section 2 explicitly permits general local Boolean circuits and the
simultaneous old-state updates used here. Its image-computation results
concern the image of an individual configuration. Its bijectivity and
constant-map results are inherited background; they are not this exact
near-bijective-substep, globally idempotent rank-gap theorem.

A bounded search on 5 December 2026 used the exact phrases
`"block-parallel" "image cardinality"`,
`"block-parallel" "rank" "Boolean"`, and image/rank/PSPACE approximation
variants, using a second search engine to resolve poor initial coverage.
The relevant primary literature returned the source paper and its
[SAND 2024 predecessor](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SAND.2024.19).
No exact prior version of the stated combined promise theorem was located.
This is a bounded favorable comparison, not exhaustive novelty clearance.
The author correctly identifies it as a strengthening, without asserting
that the source poses this exact question or requesting a new original
count.

**Final disposition:** the complete exact manuscript is mathematically
accepted; model correspondence and its limited novelty/count claims are
faithful. This is one separate persistent nonauthor review. A second
eligible identity is still needed for a two-review verified-companion
classification unless one is independently supplied elsewhere. The
existing verified original fixed-pattern classification is unaffected,
and no original-problem counter or complete-solution ledger row changes.
