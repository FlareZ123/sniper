# Mask 20 residual: reduced interior-orbit decision diagrams (Agent107)

## Exact reduction and current theorem

Within the ordered-neighbor model (not the unrestricted original question), there are 146,916 canonical marked-star anchors, 49,241 forced collisions, and 97,675 nonforced. A79's 32,463 checked core orbit exclusions and A105's 20,622 checked selected anchors overlap in 12. The independent two-coordinate core batch of 190 words adds **exactly 722** after full overlap, leaving 43,880. The new exact frontier independently matches all 21 A105 word receipts, not only their bitmap sizes. The canonical residual word file SHA256 f25927919b28e4ff630484008e2c77b3f3ca8c8f8ab7eab0cfc462df8f58df0e; its two seed slices have 595 rows, and remaining todo file SHA256 58e810c19306ca6a8b026e242060f1b1d9cf1797b2e40d9f551c5544f9ea0b32 (43,285 rows).

The 16 marked interior neighbor views (not the two central marks) determine 56 orbits under the actual size-2 mask stabilizer and all six color permutations. For each orbit, transform every remaining full anchor by an allowed action to the same canonical interior word; among ties take lexicographically least full transformed word. The resulting anchor rows are distinct; recanonicalizing each recovers its original full code exactly. Thus no successful coloring is lost by restricting to these rows, and the 56 classes partition the residual.

## Reduced MDD encoding

Absorb all constant anchor coordinates as unit clauses. Order remaining coordinates by greedily minimizing the number of joint projected distinct rows, deterministic ties by view index. At depth d the trie state represents the set of allowable suffixes. Its three children correspond to the next color; merge equal triples of child IDs at the same depth. A missing child forbids the conjunction of live state and chosen color. A present child requires successor live; an edge variable is exactly live source AND chosen color, and requires live target. Each nonroot live state requires an incoming live edge. Each layer has exactly one live state (sequential prefix counter). Root and terminal are true. For any allowed row its path gives a satisfying extension of these constraints; conversely a satisfying assignment follows an accepted path. The base conflict/mark model is unchanged (matching79 or unary count107).

Generic path-extension, exact suffix-table membership and prefix-counter lemmas checked in Lean 4.36.0-rc2: [MDD107.lean](../sims/MDD107.lean), four standard-only axiom reports. [ThresholdClauses107.lean](../sims/ThresholdClauses107.lean) additionally proves the exact equivalence between the actual two-sided subset clause family and a count threshold, for arbitrary list length, using a sublist-count theorem and complement count. Three standard-only reports. The MDD generator independently constructs a Boolean extension for every admitted row and evaluates every generated table clause on it; it also checks orbit transport and uniqueness. Native generation and enumeration remain outside the kernel. Existing geometry/matching semantics: A69 and A79.

## Checked results at this checkpoint

15 fresh disjunction/table LRAT proofs accepted by Lean's verified checker (9,700,569 actions), two seed slices plus 13 disjoint whole remaining interior-orbit cases. The new MDD proofs cover **6,092** distinct residual IDs, disjoint from all earlier A79/A105/A107 exclusions. Consequently 13 of the 56 interior-pattern orbits are completely excluded, and at most **37,788** nonforced full anchors remain for mask 20. The total new gain over the A79+A105 bound is **6,814**. No solver-UNKNOWN case is counted. No original solution count change. This is a partial checkpoint, not a complete mask exclusion.

## Reproduction

[Receipt table](mask20-cores107/mdd-receipts.csv) includes exact target, orbit, mode, partition, row counts, formula and word and ID digests, binary LRAT digest and actions. [Seed slices](mask20-cores107/seed-slices.json) encode the two explicitly selected disjoint ID lists; they require no unverified core assumptions. From sims directory:

```sh
lean -DwarningAsError=true Unary107.lean
lean -DwarningAsError=true ThresholdClauses107.lean
lean -DwarningAsError=true MDD107.lean
lean -c Check107.c CheckSages69.lean
leanc -O3 -o check107 Check107.c
python3 replay_cases107.py             # exact formula/ID/word and coverage audit
python3 replay_cases107.py --replay    # regenerate and check every LRAT
```

Local first seed was regenerated after adding the table extension audit with identical CNF SHA, and so was the second. All subsequent formulas had that audit before solving. Large binary proofs regenerated from exact formula digests and solver version rather than stored. A105 and A79 earlier receipts remain dependencies; they were not re-solved. Remaining frontier is preserved by the exact set difference, not by a guessed number. Original source fidelity and independent reviewer checks still required for any complete original resolution.
