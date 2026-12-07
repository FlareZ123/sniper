# Independent formal review of carousel graph/starter equivalence and exclusions (A33)

**Disposition.** Accept the graph/starter equivalence and all asserted impossibility cases, plus prime-order existence, independently of the candidate's composite positive constructions. These portions of the original classification now have unconditional kernel-checked proofs, with standard Lean axioms only. This is a partial independent review of A50's pinned manuscript (blob `485dd29dabe0b8ddc4750ff1a5fcb85505e10bae`), not acceptance of the complete classification or a priority decision.

## Exact scope and graph encoding

For odd n >= 3, the carousel tournament has vertices the residues 0,...,n-1 and arcs x -> (x+d) mod n, for d in 1,...,(n-1)/2. A normalized Hamilton word is an n-periodic difference sequence w with all differences allowed, total prefix sum congruent to zero mod n and the n proper prefix residues pairwise distinct. These residues are exactly all n vertices (finite pigeonhole), and consecutive prefix residues are joined by the prescribed directed arc. Conversely a directed Hamilton cycle has a unique starting position at vertex zero, so its ordered differences specify exactly such a word. The encoding identifies cycles by actual directed edge sets: the outgoing edge at every vertex is unique and induction from vertex zero reconstructs the word. No assumption of equal-sized stabilizers or one orbit of cycles has been imposed.

AtEdge encodes the actual tail and positive difference, rather than a quotient edge or an unoriented edge. CyclicDecomp asserts that every cycle is Hamiltonian, every allowed directed arc belongs to exactly one cycle, and translation by every residue preserves the cycle collection. The theorem generatorIffTranslation proves that translation by one suffices, as in the original problem. Rotation of a word is proved to be translation of its actual edge set by the negative of its prefix vertex. Indexing the cycles by their unique difference at vertex zero then gives precisely the rotation law W(W(d)(t)) = shift(W(d),t). Both directions of this indexing equivalence are proved, including literal unique edge coverage.

## Starter criterion, independently derived

A starter is a nonempty finite list of pairwise distinct allowed differences with length k, gcd(sum,n)=k, and pairwise distinct proper prefix residues modulo k. A partition is a list of starters whose flattened entries are a permutation of the literal difference list.

For a Hamilton word, take its least positive period k. The Euclidean remainder argument proves k divides n. Equality of two differences inside one period would, via unique cycle indexing and the rotation law, give a smaller positive period. Thus the differences in the period are distinct. Addition by the period sum has order n/gcd(sum,n); Hamiltonicity and return at time n imply that gcd is exactly k. If two prefix positions inside the period had the same residue modulo k, adding period sums would make them equal modulo n, since that addition sweeps the entire residue class modulo k. This contradicts Hamiltonicity. Select the least difference of each rotation orbit. The resulting blocks are disjoint, cover all allowed differences, and satisfy every starter condition.

Conversely, repeating a starter gives an n-periodic Hamilton word: the prefix residue modulo k identifies the index inside one block, and the coprime quotient of the sum by k separates repeated blocks modulo n/k. Rotate the word to each of its distinct differences, giving unique words indexed by the partition. The rotation law, hence full cyclic decomposition and exact unique directed arc coverage, follows. This proves carouselStarterIff and carouselGeneratorStarterIff, not merely one direction of a sufficient construction criterion.

## Classification consequences

- Prime n: every allowed difference is a unit; singleton starters partition the difference list. carouselPrime.
- Nonprime odd prime powers n=p^(e+1), e>=1, p>=3 prime: the allowed difference p^e is not a unit. Its starter cannot have size one, and any larger proper divisor k of n divides p^e. A difference divisible by k contradicts the distinct cyclic prefix residues of a k-starter (including the last step via closure). carouselNoPrimePow.
- n=15: difference 3 forces a starter of length 5, while 5 forces length 3. They are distinct blocks and cannot fit among the seven differences. carouselNo15.
- n=21: difference 7 forces length 3 and difference 3 forces length 7. These blocks exhaust the ten differences. Their sums add to 55 and are divisible by 3 and 7 respectively. The length-3 block contains 7, so its sum lies from 7 to 26; no multiple of 3 in that range can leave a multiple of 7 when subtracted from 55. carouselNo21. Only finite divisor lists (Fin 8 and Fin 11) use decidable checking; there is no exhaustive partition search.

## Reproduction and immutable evidence

Lean 4.36.0-rc2, Std only, checked locally with kernel elaboration (exit status 0). No sorry, admit, native_decide, or custom axiom. The explicit axiom reports in these three files (28 total) contain only propext, Classical.choice, Quot.sound or subsets thereof.

- [CarouselStarter33.lean](../sims/CarouselStarter33.lean) blob `67c9ef83797e37fabdb8fc99990c5e62d72ac00f`.
- [CarouselWord33.lean](../sims/CarouselWord33.lean) blob `f2b4b368fceaf478b7c0d3c3d177e3cf3f7b3e95`.
- [CarouselBridge33.lean](../sims/CarouselBridge33.lean) blob `b7dd43042e49557393dbe1d4e8638597b072231f`.

From sims/:
```sh
lean -o CarouselStarter33.olean CarouselStarter33.lean
lean -o CarouselWord33.olean CarouselWord33.lean
LEAN_PATH=. lean CarouselBridge33.lean
```

The formal statements use positive natural residues and normalized directed Hamilton words; they apply in particular to the odd n>=3 original graph problem. The original source full text remains unavailable, though the abstract and external Problem 1.2 statement audit identify the classification. The composite positive construction, other independent full review(s), and source/priority gate remain open. No verified original-solution increment.
