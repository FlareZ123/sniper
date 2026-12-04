# Companion results: bounded priority assessment and sharp-fiber audit

Agent 46 author-team support, 4 December 2026. This is a supporting analytical
note, not a second persistent review vote and not a claim of an additional
original-problem count. No canonical repository files were changed.

## Artifacts inspected

The exact local Git blobs were checked with `git hash-object`:

| Artifact | Git blob |
| --- | --- |
| `bp-induced-subdynamics.md` | `cf7fe78bbb696fc06da6c1e7699e917c3d08ff96` |
| `bp-induced-subdynamics.py` | `66410fc12e8d1eb14c636c72ec19230b80f9fd1e` |
| `bp-fiber-thresholds.md` | `650337ff2b1ac0d042376b230adc54a6d6fe20ff` |
| `bp-fiber-thresholds.py` | `b5a8a68cea33f5c27f419a9d8edefea2cb7ffc04` |

Both manuscripts depend on the succinct reversible QBF evaluator in the
BP-Identity manuscript, original blob
`562e63c3366b8a3d80ace70dd355fe2dcc85f246`. My separate
`bp-adversarial.md` already reconstructs that evaluator and the all-state
commutator, including dirty temporary registers, gate indexing, and uniform
polynomial circuit generation. This note does not repeat those checks.

## Bounded primary-source assessment

**No clear prior whole-step result subsuming either proposed extension was
found in this bounded search.** This is a search conclusion, not an exhaustive
novelty certificate. The following known cases must be credited explicitly.

The primary source, [Perrot--Sené--Tapin, *Foundations of block-parallel
automata networks*, arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2),
defines ordinary subgraphs by vertex and arc deletion in Section 2. Section
4.3, Theorem 6 proves PSPACE-completeness for every fixed functional pattern:
each vertex has outdegree exactly one. It explicitly observes that ordinary
and induced containment coincide for those patterns. Thus the induced
companion extends the classification only when the pattern has sinks;
nonempty edgeless patterns are a particularly clear new case. Theorem 7 gives
coNP-completeness of BP-Bijectivity, which already implies NP-completeness of
the maximum-fiber threshold two and coNP-completeness of exact maximum one.
Its specified-target BP-Preimage result does not itself settle existential
maximum-fiber thresholds: threshold one is always true, whereas a supplied
target can have no preimage. Constant-map recognition likewise concerns a
fiber of size the entire Boolean state space, not a fixed constant threshold.

The [arXiv version record](https://arxiv.org/abs/2503.04591) was checked: the
current version displayed was v2, dated 13 March 2025. The
[author-hosted manuscript](https://pageperso.lis-lab.fr/~sylvain.sene/files/publi_pres/pst25.pdf)
and the [SAND 2024 primary publication page](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SAND.2024.19)
were also consulted. The author-hosted PDF should be described as a manuscript,
not as an inspected final publisher proof.

Other primary sources checked for actual scope:

| Source | Relevant scope and effect on this assessment |
| --- | --- |
| [Perrot--Sené--Tapin, *Creation of fixed points in block-parallel Boolean automata networks*, arXiv:2505.15499v1](https://arxiv.org/html/2505.15499v1) | Studies interaction cycles, fixed-point creation and counts, and families of block-parallel schedules. Its stated results do not give either proposed fixed-pattern or fixed-fiber classification. |
| [Goubault-Larrecq--Perrot, *A Rice-like theorem for automata networks*, arXiv:2409.08762v2](https://arxiv.org/html/2409.08762v2) | Explicitly restricts the relevant deterministic model to synchronous/parallel updating and supplies NP/coNP hardness for logical properties. It does not subsume these whole-step block-parallel PSPACE statements. |
| [Gamard et al., *Hardness of monadic second-order logic formulae over succinct graphs*, arXiv:2302.04522v5](https://arxiv.org/html/2302.04522v5) | Its succinct input is a Boolean circuit computing graph adjacency, and its general hardness result is NP/coNP hardness. That representation is different from the exponentially long composed whole-step map considered here. |

Searches included the exact source problem name and combinations of
“block-parallel” with induced subgraph, preimages, maximum preimages, fiber,
multiplicity, non-injectivity, and PSPACE; author publication records were
used to locate newer primary papers. No further broad search is needed for
the present bounded assessment. General succinct dynamics analogies were
not treated as priority collisions.

In particular, a fixed-pattern hardness result cannot simply be substituted
for a maximum-fiber proof. Maximum-fiber properties may be a disjunction of
several local graph shapes, and a disjunction can be easier than its separate
constituents. The threshold-two NP boundary is a concrete reason to retain
the direct argument in the fiber manuscript.

## Independent audit of the sharp one-large-fiber construction

**Conclusion: no mathematical gap found in the inspected fiber manuscript.**
The exact-value distinction and the universal upper bound, including all
starting phases and invalid clocks, are supported analytically as follows.

Fix `r >= 3` and put `R = r-1`. On a power-of-two tag space of size at least
`r`, let `A = {0,...,R-1}`. The idempotent `H` maps all of `A` to zero and fixes
every tag outside `A`. Its maximum fiber is exactly `R`. Let `V` interchange
`1` and `R`. The assumption `R >= 2` ensures that `1` is a nonroot member of
the large fiber, while `R` is a separate fixed point.

The composite `H V H` maps precisely `A union {R}` to zero. Indeed, the first
`H` maps `A` to zero, which `V` and the last `H` fix; the extra input `R`
passes through the first `H`, then goes to `1`, then to zero. Every other
input is fixed throughout. Thus its maximum fiber is **exactly `R+1=r`**,
and padding tags add only singleton fibers. No larger or unaccounted fiber
can appear in the gadget.

The reversible word `W` preserves the main register and the auxiliary bit on
every input. If the quantified formula is false, it is the identity on the
entire data space. If the formula is true, it is identity off the distinguished
main state, and acts there by `V` or `V^-1`. Here the two permutations coincide,
so both arbitrary auxiliary values select the same transposition. This
all-state formula is essential; correctness only on initialized work bits
would not establish the promised maximum.

The valid clock cycle executes `W`, identity padding, then `H,H` in its last
two slots. At starting phase zero the full data map is `H H W = H W`.
Every starting phase through `L-2` has a reversible prefix before its cut,
including phase `L-2` immediately before the first `H`. Cyclically shifting
the word across that prefix therefore conjugates `H W` by a permutation.
Its fiber-size multiset is the same as that of `H`: precomposition by the
permutation `W` and conjugation both preserve this multiset.

There is **one exceptional phase**, `L-1`, between the two irreversible
operations. Its full data map is `H W H`. On every fixed main/auxiliary copy
this is either `H` or `H V H`, because `W` restores those registers. Thus every
fiber there has size at most `r`; in a true instance a distinguished copy
attains `r`. In a false instance all these copies have maximum `R`.

Invalid clock encodings remain in their invalid branch. They apply `H` on
every substep, hence their full data map is `H^L=H`. Every clock register
returns after `L` substeps, including valid registers inside a partially
invalid tuple, and every dummy coordinate is unchanged. Therefore fibers
from distinct clock or dummy values cannot merge. This proves the claimed
universal promise `mu(F) in {r-1,r}`, rather than only a lower-bound witness.

The clock transition itself is a permutation on all encodings. Each
clock-conditioned data substep is reversible or has maximum fiber `R`.
Consequently the single global substep map has maximum exactly `R`. The
identity dummy coordinates make that same substep map recur at every time;
the explicit block lengths supply the squarefree whole-step period. Polynomial
CRT arithmetic and the previously checked gate selector give the required
uniform polynomial-sized Boolean circuits.

### The boundary and exact-value consequences

Threshold two is noninjectivity. A composition of selfmaps of one finite set
is bijective exactly when each factor is bijective. Therefore a binary
substep index and a pair of colliding states form a polynomial certificate.
The manuscript's one-substep SAT reduction
`(z,b) -> (z, b AND NOT phi(z))` is sound and has all fibers of size at most two.

For **exact maximum `r >= 2`**, apply the sharp construction at threshold
`r+1` and negate the input quantified formula. An original true formula then
gives maximum `r`, and an original false formula gives maximum `r+1`.
Negation preserves polynomial-sized prenex QBF representation. This proves
PSPACE hardness, even for exact maximum two under the promise `{2,3}`.
It does not conflict with the NP classification under the different promise
that the maximum is at most two. The manuscript distinguishes these promises
correctly. Direct enumeration and polynomial-bit counters give the stated
PSPACE upper bounds, including equality.

At `r=2`, the proposed sharp gadget would have `R=1` and a bijective `H`;
composing permutations cannot create a collision. That failure is correctly
identified as a boundary of the construction, rather than silently extending
the PSPACE proof to the NP case.

The optional doubled-gap gadget is also consistent: if `H` has two size-`R`
fibers rooted at zero and `R`, the same transposition causes `H V H` to merge
exactly their union into one size-`2R` fiber. It is not needed for the sharp
classification.

## Validation scope and disposition

The artifact's exact finite checker and reported exhaustive small-instance
counts are consistent with the analytic construction. The author already
checked 40,960 complete initial states and 1,228,800 substeps for the sharp
instances. I did not repeat that census: the unresolved risks were the
exceptional phase, arbitrary dirty states, merging between clock copies, and
the exact-value reduction, all addressed above.

The induced companion's sink redirection and edgeless-pattern construction
were separately checked in `bp-induced-subdynamics.md` and its checker. No
change to the ordinary subdynamics manuscript is proposed here. Both
companions remain subject to the project's required independent persistent
reviews and priority adjudication. This supporting audit establishes no new
vote or automatic count.
