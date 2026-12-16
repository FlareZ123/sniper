# Agent46 support audit: counting with one global substep collision

**Inspected manuscript:**
[`one-defect-counting-agent61.md`](https://github.com/FlareZ123/sniper/blob/main/problems/bp-partial-subdynamics/im-results/one-defect-counting-agent61.md),
exact Git blob `ec8be094d15ac047c168fd8c473fe9041a16a837`.

**Verdict:** the full literal analytic construction passes. No hidden
fiber multiplicity, invalid-clock contribution, or size obstruction was
found. This is support for root's Agent46 review, using the same persistent
identity; it is not another independent review vote or original-problem
count. No numerical experiment was performed.

## 1. The witness-insertion cycle

The marker bit makes the zero witness reject while preserving exactly S
accepting witnesses. Under `V=I T`, a rejecting base tag advances directly
to the next base tag. An accepting base tag first maps to its optional tag,
and that optional tag then advances to the next base tag. Thus all Q base
tags and exactly S optional tags lie in one cycle of length `c=Q+S`.
All rejected optional tags are fixed. In particular, the successor of
`(0,0)` is the explicitly known `(1,0)`.

Applying H after V makes `(0,0)` fixed and turns the remaining cycle into
one chain ending there. The chain has length c-1, so every power at least
c-1 collapses exactly those c tags and fixes every other tag. There is
one size-c fiber and deficiency c-1. The construction also works for an
empty original witness register: the added marker still gives Q>=2.

## 2. All-state reversible implementation

For fixed free witness Z, let `e=[y=x]`. In the displayed chronological
commutator, the two B operations toggle b respectively by
`(a xor e) q(U_Z(y))` and `a q(U_Z(y))`. Their net toggle is therefore
`e q(U_Z(y))`. This equals the intended predicate on the clean workspace
and is zero for every dirty workspace, independently of its dirty output
behavior. Z, y, and a return exactly. Thus W implements T on both clean
auxiliary slices and identity on all dirty slices.

The conditional increment I' is a permutation: its controls y, a, b are
unchanged by the operation, and its target Z is incremented modulo Q.
Consequently the phase-zero product has precisely the three restrictions
listed in the manuscript: HV on clean a=0, T on clean a=1, and identity
on dirty y. H' is the only nonbijective operation.

The corresponding controlled-permutation commutator in Theorem B has
exponents +1 and -1 on the two clean auxiliary slices when the formula is
true, and cancels on dirty slices. Both the modular permutation and its
inverse fix the binary tag padding, so they are genuine permutations on
the entire tag space.

## 3. Exactly one collision in the entire substep map

The dummy register is preserved, and the clock is a permutation: it is
one u-cycle on its valid encodings and fixes invalid encodings. Therefore
different old clock/dummy branches cannot have the same output branch.

All data operations in these branches are permutations except the single
branch with dummy value zero and old clock u-1. In that branch H' changes
only the tag at the one workspace/auxiliary value `y=x,a=0`, identifying
exactly the two specified tags and fixing everything else. Hence the
whole N-bit map P has exactly one double fiber, no fiber of larger size,
and all other positive fibers singleton. Its rank is exactly `2^N-1`.

There is no multiplicity from unspecified dummy, workspace, auxiliary, or
clock bits: every one of those registers is fixed to a single value at
the irreversible gate. Arithmetic-circuit wires do not add free state
registers.

## 4. Every full-step phase and every inactive encoding

H' is the last operation of a u-turn. The prefix before any valid initial
phase contains only reversible operations. Therefore the map of one turn
at that phase is conjugate to the phase-zero map G by that prefix.
Repeating v turns gives the corresponding conjugate of `G^v`.

For Theorem A, v is even and at least 2Q. Since S<=Q/2, this exceeds the
needed chain-collapse time; evenness makes `T^v` the identity on the clean
a=1 slice. Dirty workspace slices are identity as well. Thus `G^v`, and
every conjugate phase map, is idempotent with exactly one size-c fiber and
deficiency c-1 within that phase's full data space.

Every invalid clock fixes its data and clock on each substep. A nonzero
dummy register fixes data even when the clock is valid; that clock returns
after `L=uv` substeps. These branches are consequently identity under F.
Exactly u branches contribute a deficiency, one for each valid phase with
dummy value zero. This proves

\[
|\operatorname{im}F|=2^N-u(c-1),\qquad
\max_y|F^{-1}(y)|=c=Q+S.
\]

For an idempotent map, each image point is a fixed point and each cycle
is a fixed point, proving the two additional counting identities.

The supplied phase-zero target has exactly c preimages. Clock and dummy
values are preserved by F, and the phase-zero data map preserves y and a.
Thus neither another phase nor another workspace/auxiliary slice supplies
an additional preimage. This checks the specified-target reduction,
including its intended metric rather than parsimonious form.

## 5. Uniform explicit size and counting complexity

The long reversible word has a polynomial-time binary-index selector and
polynomial binary length. Products u and v can use polynomially many
distinct primes of polynomial magnitude. Their binary lengths and the
sum of their prime factors are therefore polynomial in the reduction
input length. The same remains true for Theorem B with parameter h and
for the final refinement with binary r.

All clock and data coordinates are singleton blocks. Every coordinate
inside a prime-length dummy block has its identity local function, so
the differing selected dummy coordinates do not change the global map.
Each scheduled substep is consequently the same P. The explicit ordered
blocks have squarefree least-common-multiple period uv. The description
lists those blocks, not all uv substeps. Local circuits test the old
clock/dummy values and have polynomial size.

The recovery formulas for S use integers of polynomial bit length.
Polynomial-space threshold tests can evaluate F by iterating P with a
binary counter, enumerate image points or preimages, and maximize the
preimage count. Polynomially many threshold queries recover each exact
output. This establishes the stated membership and metric reductions,
given the credited polynomial-witness PSPACE counting source and verified
free-variable evaluator.

## 6. Exponential gap and fixed-threshold refinement

In Theorem B, false instances give H' and true instances give a collapse
of exactly r valid tags. The clean a=1 permutation is killed by the r
turns, and padded tags remain fixed. The same phase argument yields
largest fibers 2 versus r and rank deficiencies u versus u(r-1), with
global idempotence in both cases. Since r>=2^h and description length is
polynomial in the formula length plus h, choosing h at least the formula
length gives the asserted polynomial-factor approximation obstruction.
The manuscript correctly avoids extending this claim to image cardinality
under the one-defect promise.

For the further refinement, H0 has precisely one double fiber at 0 and
missing image 1. Composing with J on the right changes the end of the
chain to `r-2 -> r-1 -> 0`, extending its collapsed component from r-1 to
r tags. This statement remains correct at r=3. Evenly many turns kill
the auxiliary J action. The arithmetic implementation and prime-product
choice also work when r is supplied in binary.

The r=2 threshold asserts no new hardness: on the exact-one-defect promise
the whole step is already noninjective. All stated nontrivial threshold
hardness claims begin at r>=3.

No correction to the theorem statements or their analytical proof is
required at the inspected pin.
