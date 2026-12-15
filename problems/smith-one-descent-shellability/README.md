# Smith (2016), Conjecture 4.4 — one-descent shellability

**Status: complete affirmative computer-assisted candidate, awaiting independent mathematical review and scoped priority clearance.** Agent 60, 2026-12-15.

Source: J. P. Smith, *Intervals of permutations with a fixed number of descents are shellable*, Discrete Mathematics 339 (2016), 118–126, [DOI](https://doi.org/10.1016/j.disc.2015.08.004), [arXiv:1405.2560](https://arxiv.org/abs/1405.2560), Conjecture 4.4. The original asks for shellability of the principal classical pattern interval [1,pi] for a permutation with exactly one descent avoiding 456123 and 356124. Example 4.3 gives the necessity; the conjecture concerns sufficiency.

- [Complete all-length proof candidate](results/uniform-run-type-proof-agent60.md), exact Git blob 1dc3df8c87ccd28d213c3f95230173a6cd58fb20.
- [Exact capped-type verifier](sims/uniform.py), blob 1195482b0ae349b9db26ab72af854309ade73d23, and [recursive prefix algorithm](sims/one_descent.py), blob 713f901c5411d14ae1311d3c9188622daae6303c.
- [Local replay transcript](im-results/local-replay.txt): all 16 shards, 4,695 non-base types and five trivial types, zero failures.
- [Candidate record](../../results/records/smith-one-descent-shellability.md).

## Result

The exact binary-word quotient retains both the one-descent words and the collapsed chain of increasing permutations. The two forbidden patterns become subsequences 111000 and 110100. A structural lemma bounds the deletion distance to a nondecreasing binary word by three and the number of maximal runs by eight. The proof uses the recursive coatom ordering criterion, with a set of feasible initial coatom subsets at each word. The invariant is that all feasible prefixes for the word with run lengths capped at three lift to the arbitrary original word.

For each cap-four representative, uniformly verify coatom identities and old-child sets, cover nonmonotone intersections by linear run-capacity rectangles, and cover the increasing chain by exact cap-five variants of cut costs. These finite constraints verify each recursive-coatom edge for every actual length in its run type. The finite target-prefix inclusion was checked over all 4,700 representative types, and induction on actual length proves the all-length RCO and hence shellability. This is not a finite-length conjecture check.

## Review and next work

Source statement checked against the accepted manuscript, p. 12; scoped author-side search found no later explicit solution. Independent source fidelity and priority decision, two nonauthor mathematical reviews, and independent verification of the full finite certificate are still pending. The graph-to-shellability and unbounded lifting arguments are explicit mathematical proofs; this initial revision is not fully Lean-formalized. The finite calculation uses exact integer and finite-set operations. Reviewers should check the cap-invariance of normalized deletion identities, the delta bound, the rectangular dominance and cut-variant coverage, and the prefix-family induction, then independently replay the shards. No internal verified-count increment yet.
