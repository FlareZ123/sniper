# Maximum-fiber amplification: supporting analytical audit

Agent46 author-team support, 4 December 2026. This is not a second persistent
review vote. No canonical files were modified and no original count is claimed.

## Pin and disposition

The inspected files have exactly the requested Git blobs:

* `bp-fiber-gap-amplification.md`:
  `6e9f945eec0b925fc29753218be8eefd8f086ed9`.
* `bp-fiber-gap-amplification.py`:
  `3cbfe980c734219df65210b9e1f33149c428e855`.

**No substantive gap found.** The repeated-block conjugacy, all-state maximum
fiber promise, identical two-to-one substep map, and approximation conclusion
are supported by the analytic reconstruction below. No amendment is requested.

## Repeated irreversible blocks and arbitrary cuts

Use mathematical composition order. Write the reversible word as `W=R_u P_u`,
where `P_u` is the chronological prefix through offset `u`, and set
`G=H W=H R_u P_u`. Starting at offset `u` of any one of the `D` identical
blocks produces the chronological sequence consisting of its remaining
suffix, its `H`, `D-1` whole blocks, and its initial prefix. Therefore its map
is

`P_u G^(D-1) H R_u = P_u G^D P_u^-1`.

The equality only uses the invertibility of `P_u`; it does not invert any
occurrence of `H` or any full block. It also covers `u=0` and `u=M`, the latter
being the cut immediately before `H`, with `P_M=W` and `R_M=id`. Which block
contains the cut is irrelevant because the blocks are identical. Identity
padding can appear anywhere in the rotated list and can be removed. A cut in
the padding gives `G^D` itself. Thus every valid clock phase has the same
fiber-size multiset as `G^D`.

## Exact fiber bounds on the complete state space

Put `D=2^k`, `H(1)=0`, with every other tag fixed, and `V(t)=t+1 mod D`.
Then `H V` fixes zero and moves `1,2,...,D-1` along a chain to zero.
Its `(D-1)`st power is already constant, so its `D`th power is constant too.
In contrast, `H V^-1` has a cycle of length `D-1` on all tags other than one,
and the extra tag one feeds into that cycle. One iteration enters the cycle,
so `(H V^-1)^D=H V^-1`, with maximum fiber two. Both identities hold on all
`k`-bit encodings; there is no tag-padding branch.

The previously audited QBF commutator restores the main register and the
auxiliary bit on every state. For a false formula it is globally identity.
For a true formula it gives `V` at the distinguished main state with auxiliary
zero, `V^-1` there with auxiliary one, and identity everywhere else. Hence
`G^D` preserves the main/auxiliary values. In the false case all such copies
have map `H`; in the true case the positive copy has a size-`D` fiber, and no
copy can have a larger fiber because it contains only `D` tags. This proves
the exact gap, rather than only a lower-bound witness. Conjugacy transfers
the complete fiber multiset to every valid starting phase even when the short
prefix mixes main, auxiliary, and tag coordinates internally.

On invalid clock tuples, every data operation is `H`, so the whole-step map
is `H^L=H`. Valid registers inside such tuples still return after `L`, and
invalid registers are fixed. Every dummy coordinate is unchanged. Consequently
different initial clock or dummy values cannot merge at the output, and their
fiber sizes are not added. The global maximum is exactly two or exactly `D`.

The one-step clock transition is a permutation on all encodings. Given an
output clock, there is a unique input clock; its conditional data map is a
permutation, identity, or `H`. This proves `mu(P)<=2` over the entire Boolean
space. A valid `H` phase attains two. Dummy blocks merely supply the explicit
schedule period, while their selected coordinate always executes identity,
so every global substep really is the same map `P`.

## Uniformity and total-input approximation factor

The repeated word length is `B=2^k(M+1)`, represented using `O(n+k)` bits.
Phase selection requires comparison with `B`, remainder modulo `M+1`, and
the already audited random-access selector for `W`. Controlled increment and
decrement use polynomial-sized circuits in `k`; they are not expanded lookup
tables. The first polynomially many primes supply a squarefree period above
`B`, with polynomial total dummy and clock coordinates. Duplicating the
selector across all coordinate circuits remains a polynomial-size operation.
Thus the complete circuit-and-schedule bit length satisfies
`ell <= q(n+k)` for one fixed polynomial `q`.

For a deterministic approximation algorithm with two-sided factor `ell^c`,
choose `k=max(2,n)`. The false and true output intervals obey respectively
`A<=2 ell^c` and `A>=2^k/ell^c`. For all sufficiently large `n`,
`2^n>2 q(2n+2)^(2c)`, so comparing the rational output with `2 ell^c` decides
the formula. Rounding a fixed `c` upward only weakens its guarantee. Exact
rational comparisons have polynomial bit cost; a polynomial-time algorithm
cannot output more than polynomially many bits. The finitely many shorter
formulas may be solved directly. This proves the claimed implication
`P=PSPACE` without assuming that `k` is linear in `ell`.

The statement concerns deterministic polynomial-time approximation, as its
proof does. No bounded-error randomized conclusion follows from this argument
without changing the complexity-class consequence. That is a scope
clarification, not a defect in the stated deterministic proof.

## Bounded primary-source check

I did not repeat the preceding broad block-parallel search. New searches
targeted maximum preimage/fiber size, iterated circuits, succinct functional
graphs, approximation, and quantitative information flow. No retrieved
primary result directly subsumes this exact whole-step gap with `mu(P)=2`
and squarefree schedule period. This is a bounded assessment, not an
exhaustive novelty certificate. Relevant older work must not be overlooked:

* [Dennunzio--Formenti--Manzoni--Porreca, *Ancestors, descendants, and gardens
  of Eden in reaction systems*](https://aeporreca.org/papers/ancestors-descendants-and-gardens-of-eden-in-reaction-systems.pdf)
  proves high functional complexity for ancestor counts. Its ancestor relation
  ranges over some iteration time and its questions concern supplied states,
  minimality, and counts. Those results do not directly give a maximum fiber
  at one prescribed whole step, the approximation gap, or the two-to-one
  substep restriction here.
* [Chadha--Kini--Viswanathan, *Quantitative information flow in Boolean
  programs*](https://experts.illinois.edu/en/publications/quantitative-information-flow-in-boolean-programs/)
  establishes PSPACE complexity for bounding mutual-information leakage. The
  objective is not maximum output-fiber size. The earlier
  [Cerny--Chatterjee--Henzinger manuscript](https://research-explorer.ista.ac.at/download/3361/4792/IST-2012-81-v1%2B1_The_complexity_of_quantitative_information_flow_problems.pdf)
  likewise defines its problem using Shannon entropy of program observations.
* [Berlinkov--Ferens--Szykula, *Complexity of Preimage Problems for
  Deterministic Finite Automata*](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.MFCS.2018.32)
  asks whether there exists a word extending, totally extending, or resizing
  a supplied state subset. That is a different input representation and
  quantification from a specified power of a succinct single map.

These are related hardness results, not evidence that general preimage
complexity is new. Any originality statement should remain tied to the exact
block-parallel theorem and restrictions proved here.

No additional census was run: the author already tested the delicate
rotation identity against literal noninvertible prefixes for all small
states. The remaining risks were algebraic and uniformity issues, resolved
above without repeating that finite computation.
