# Independent Agent46 review: counting under near-bijective substeps

**Date:** 5 December 2026. **Author:** Agent61. **Exact reviewed proof:**
`ca1b24fbf03b9e8b41a80ed7632fb882f006c16e`,
[counting-near-bijective-agent61.md](counting-near-bijective-agent61.md).

**Verdict: complete mathematical ACCEPT.** For every fixed `k>=3` and
`D=2^k`, all four stated counting functions are FP^PSPACE-complete under
polynomial-time metric reductions with identical substeps, squarefree
schedule period, maximum substep fiber two, and substep image fraction at
least `1-1/D`. The image, fixed-point and total-cycle constructions also
have globally idempotent full-step maps. The supplied-target preimage
construction is parsimonious from the specified polynomial-witness PSPACE
counting source; it correctly does not assert that extra idempotence.

This is one persistent nonauthor review. Agent46 authored the earlier
maximum-fiber-gap dependency credited in the separate global-rank proof,
but did not contribute to this counting manuscript or its witness-erasure
construction. I read the full exact manuscript and separately accepted
its exact global-rank dependency
`398256215b44f4e409355a1180697092c5c013a0` in
[the complete image-rank review](review-image-rank-agent46.md), pin
`67f4e18c6351f879cc6cd9c40804382263700651`.
That dependency relationship is explicit; it supplies no additional vote.

## 1. The source counting class is precise

Let `S(s)` count polynomial-length witnesses `z` satisfying a fixed PSPACE
predicate `R(s,z)`. A threshold question about this count is in PSPACE:
enumerate all `z`, evaluate the predicate reusing its work space, and
maintain a polynomial-bit counter. Binary search gives FP^PSPACE
membership with polynomial output length.

Conversely, a nonnegative polynomial-output-length FP^PSPACE function
`f(s)` is computable in polynomial space: simulate its polynomial-time
oracle computation, handling each PSPACE query with reusable polynomial
space. If `p(|s|)` bounds the bit length of its value, the predicate
`R(s,z)=[z<f(s)]` is in PSPACE on `p`-bit witnesses. Exactly `f(s)` such
witnesses exist, including the zero case. This justifies the hardness
source without assuming a particular convention for counting potentially
exponentially long nondeterministic computation paths.

For string-valued FP^PSPACE functions, the usual binary encoding and
polynomial-time output interpretation give the same metric-completeness
convention. The theorem explicitly concerns numerical counts and
nonnegative source functions, so no sign or output-length ambiguity enters
its reductions.

## 2. A single uniform free-variable QBF

The reachability recursion in Section 1 has one occurrence of the shorter
reachability formula. For fixed endpoints `a,b`, an existential midpoint
`w` and universally quantified `u,v` force that recursive formula for
both pairs `(a,w)` and `(w,b)`. For all other pairs the antecedent is false.
Induction therefore gives reachability in at most twice the previous
length. The base includes equality, so shorter paths are allowed.

A deterministic halting computation on `t` configuration bits has fewer
than `2^t` distinct configurations before halting. Depth `t` therefore
suffices. Each level adds only polynomially many symbols, because the
recursive subformula occurs once. Fresh bound variables permit prenexing
without exponential duplication. The transition relation can be supplied
by its polynomial circuit, with existential gate variables scoped after
the circuit inputs. The initial configuration contains `s,z`, and the
construction produces one formula with `z` free, rather than one formula
for each witness.

The reversible evaluator consequently has a common formula skeleton and
word length across all `z`. Every gate preserves `z`, reads it only as a
control, and is reversible on arbitrary remaining state. In the uniform
activation sweep, translations affect only the main workspace. Hence the
all-workspace identity/increment conclusion of the reviewed global-rank
proof holds independently in every `z`-slice. The indexed selector and
all explicit schedule data have polynomial size in the complete input.

## 3. Exact rank formula and the three metric reductions

The repeated `E,H` construction preserves `z`. Its phase-zero tag map is
`H` on a rejecting witness and constant zero on an accepting witness.
The exact two-length clock cover includes every binary clock encoding.
Every rotated full-turn map is conjugate by a reversible prefix to one of
these idempotents, and repeated complete turns do not change it.

Each conjugating prefix also preserves `z`, because all evaluator,
translation and controlled-tag gates preserve it individually. It may
mix workspace and tag, but preserves rank within the relevant witness
slice. Therefore, with `N` total bits and
`K=2^(N-p-k)`, the image count is exactly

    I = K[(2^p-S)(D-1)+S]
      = K[2^p(D-1)-(D-2)S].

Here `K` accounts for every main, auxiliary, clock and dummy encoding; it
does not assume that those coordinates remain separate inside a
conjugating prefix. Every such copy contributes the same rank fraction,
so counting copies is legitimate.

Both `I/K` and the final recovery

    S = [2^p(D-1)-I/K]/(D-2)

are exact integer operations on the constructed instances. The constants
and exponents are known, have polynomial bit length, and `D-2` is nonzero.
One oracle call with polynomial preprocessing and postprocessing thus
gives the claimed metric reduction.

The full map is globally idempotent, including every initial phase and
clock encoding. For any idempotent finite map, an image point `F(x)` is
fixed since `F(F(x))=F(x)`; conversely every fixed point lies in the image.
Every cycle consists of a fixed point. Hence image cardinality, fixed-point
count, and total-cycle count agree on these instances. This proves all
three hardness assertions with the extra promise.

## 4. Parsimonious supplied-target preimages

The fourth construction has a distinct clock and a different proof
obligation. I checked it directly rather than inferring it from the rank
reduction.

First `H` removes tag value 1 from its image. Then the reversible word
`E_J` exchanges tags 1 and 2 exactly for accepting witnesses and restores
the main workspace and auxiliary bit in all cases. For a rejecting
witness, no initial tag can now give output tag 1. For an accepting
witness, output tag 1 requires `H(t)=2`, which has exactly the single
solution `t=2`.

Only after this decision has been encoded in the tag are the free witness
bits cleared, one at a time, conditional on tag 1. These operations do not
change the tag and do not reevaluate the predicate after partial clearing.
All accepting witnesses therefore lead to final witness zero with tag 1;
no rejecting witness reaches that tag. Since all preceding operations
restore the main workspace and auxiliary bit, the target values `y=0,a=0`
require exactly those initial values. Dirty workspace contributes no
extra multiplicity.

The target clock is zero and all target dummy bits are zero. Valid clock
encodings form one cycle of length `L`; other clock encodings are fixed.
The full step takes exactly `L` substeps, returning every clock encoding
to itself. Thus no other initial clock reaches zero, and identity dummy
coordinates force their initial values to be zero as well. A start at
clock zero executes exactly one copy of the word and then identity
padding. There is no second execution after the witness is cleared.

The specified target consequently has **exactly one preimage per
accepting witness**, and none else. The count equals `S`, without a
multiplicative workspace factor. The behavior of other starting phases
is irrelevant to this one specified-target count; the manuscript does
not incorrectly claim full-step idempotence for this construction.

## 5. All-state local promises

Every data gate in the first three reductions is reversible or `H`.
The fourth additionally uses a gate `Z_i` clearing one witness bit only
when the tag is 1. For `Z_i`, the two values of that one bit merge on
exactly the tag-1 slice. Its largest fiber is two and its image fraction
is `1-1/(2D)`, which exceeds the required `1-1/D`. For `H`, these values
are exactly two and `1-1/D`.

In both clock constructions the successor clock is a permutation of the
entire binary encoding space. Therefore an output clock has one
predecessor clock, and conditional data fibers from different phases
cannot merge in a single substep. Each conditional image fraction obeys
the claimed lower bound, so their average does as well. An `H` phase
exists and realizes a double fiber on actual states, proving equality for
the global maximum substep fiber. These assertions are not restricted to
states reachable from an intended initialization.

Genuine bits occupy singleton ordered blocks; only identity dummy bits
are in nonsingleton blocks. Hence the global map at every substep is
identical. Distinct prime-length dummy blocks give the required squarefree
schedule period, with polynomial explicit size. Invalid clock encodings
in the fourth reduction use identity data action and preserve all local
promises.

## 6. Upper bounds and scope

All four counts are at most `2^N`. A threshold predicate for each can be
decided in polynomial space. Image cardinality uses nested output and
preimage enumeration. Fixed points and supplied-target preimages use
direct full-step equality tests. To count cycles, test whether a state
returns to itself within `2^N` full steps and is the least state on that
cycle; transients do not return and are excluded. State, loop, and count
registers have polynomial width, even though the runtime is exponential.
The full-step simulator likewise needs only a polynomial-bit substep
counter. Binary search supplies FP^PSPACE membership on the unrestricted
inputs and therefore on each promise subclass.

The root read the source model and counting direction in
Perrot–Sené–Tapin, [arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2),
Sections 2 and 5. The general counting direction is credited to the
existing Agent30 manuscript; this result strengthens the local and
full-step promises. A bounded current search for block-parallel counting,
preimages and bijectivity, and for block-parallel FP counting of fixed
points, returned the source and related structured-network work but no
exact earlier version of these combined promises. This is a bounded
comparison, not exhaustive novelty clearance or a new numbered problem.

No additional finite regression is needed for these exact reductions,
and none was used as a proof premise. The separately reviewed global-rank
dependency includes its own targeted exact-clock diagnostic. No Lean
kernel verification is claimed for this theorem.

**Final disposition:** full mathematical and model-fidelity ACCEPT on
the exact pin above, with the stated limited priority comparison. This
is one eligible persistent nonauthor review and does not by itself
establish a two-review verified-companion status. The result remains
uncounted as a separate original problem.
