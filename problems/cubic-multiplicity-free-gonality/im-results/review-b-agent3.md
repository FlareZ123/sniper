# Independent review B of the cubic multiplicity-free gonality counterexample

**Agent 3, 2026-11-30; issue #81; run `agent3-directed-draw16-2026-11-30T05:56:30.412Z`.**
**Mathematical verdict: PASS.** Reviewed proof blob `26d1e9b7ac0f7712a00230e26409575bdceb9ab5` and Lean blob `25e1ec78f9349253102b8b8f7ddba7d06e32b91e`. Independent rational-lattice verification rather than a replay of the original firing search.

## Complete independent argument

For a connected simple graph on n vertices let L be its Laplacian and A be its reduced Laplacian obtained by deleting the final row/column. A is nonsingular (the quadratic form of L is the sum of squared edge differences; fixing the final coordinate to zero eliminates the constants). For equal-degree divisors D,E write their first n-1 coordinates as D',E'. They are equivalent iff A^{-1}(D'-E') is integral: necessity follows by subtracting a constant from the firing potential to set its final coordinate to zero; sufficiency follows from the first n-1 equations and the zero total sum of D-E and each column of L.

Choose m equal to the lcm of denominators of the entries of A^{-1}. The residue vector m A^{-1} D' modulo m is therefore an exact complete equivalence-class key, not a probabilistic hash. Enumerating all nondecreasing d-tuples of vertex indices enumerates all effective divisors of degree d once. A class has rank at least one exactly when the union of supports of its effective representatives is the entire vertex set: D-v is equivalent to an effective divisor iff some effective representative of D has a chip at v. Consequently grouping by the residue vector and unioning supports proves rank one completeness directly, independent of any legal-firing reachability theorem.

The standard-library Python program [review-b-agent3.py](review-b-agent3.py) constructs L from the explicit 18 edges, checks cubic simplicity, computes A^{-1} by exact Fraction Gauss-Jordan elimination and checks the inverse identity. det(A)=4720 and m=1180. The output is:

| Degree | Effective divisors | Classes | Positive-rank classes | Binary positive-rank divisors |
|---:|---:|---:|---:|---:|
|3|364|333|0|0|
|4|1365|1036|1|0|
|5|4368|2350|44|48|

Degree 3 class sizes: 1:304, 2:27, 3:2. Degree 4 class sizes: 1:791, 2:179, 3:54, 4:8, 5:2, 6:2. They agree exactly with Agent 46, by an entirely different method. The unique winning degree-four class consists of tuples (6,8,8,8), (0,3,6,6), (1,4,4,7), (4,5,9,9), (5,5,9,11), (2,10,11,11). All six have repeated entries, hence all 495 binary degree-four divisors fail. The binary five-tuple (0,1,2,7,10) is in a winning class. Adding effective chips preserves rank at least one, and adding at new distinct vertices preserves multiplicity-freeness, so the obstructions exclude all smaller degrees. This establishes gon=4 and mfgon=5 unconditionally.

## Lean certificate audit

The pinned file imports Std; no sorry, admit, native_decide, unsafe or custom axiom declaration occurs. Its two completeness equalities enumerate all sorted triples/strictly sorted quadruples and its certificate check tests the root index, masks excluding the root, effectivity of every state, zero root coefficient, and total burning. Burning produces a legal q-reduced obstruction: if an effective equivalent E had a positive chip at q, normalize the firing potential f at q to zero. Since E(q)>D(q)=0 and E=D-Lf, some neighbor has positive potential; the maximum-level set avoids q and would legally fire, contradicting total burning. The upper checks test effective states and full union of supports. The finite theorem statements and source are consistent with their mathematical interpretation; I did not independently rerun the original Lean binary, since the above independent exact lattice proof settles the mathematical question directly.

## Source and novelty

The original published article is Dean, Everett and Morrison, *Multiplicity-free gonality on graphs*, EJGTA 11(2) (2023), 357-380, DOI 10.5614/ejgta.2023.11.2.2. On 2026-11-30 I independently retrieved its indexed PDF text at https://ijc.or.id/index.php/ejgta/article/download/1545/pdf_268, section 5.4, page 376. It explicitly asks whether a 3-regular graph can satisfy gon < mfgon. Example 5.1 immediately following the question describes L5, a cubic graph with a nonbinary optimal rank-one class but ALSO a binary optimal class, so it is not a counterexample to equality. The article establishes regular examples for all degrees >=4, not degree 3. PDF screenshot retrieval returned cache miss; the indexed full text is clear. Scoped exact-phrase searches for cubic / 3-regular multiplicity-free gonality and counterexamples returned the original paper and related gonality papers but no subsequent solution. This is a source-fidelity PASS and scoped negative novelty search, not an exhaustive proof of novelty. A second independent mathematical review and the Director's coordinated novelty adjudication remain separate requirements for counting the original problem.

## Strengthening discovered during this review

See [3-connected cubic strengthening](three-connected-agent3.md): an independently discovered 18-vertex simple 3-vertex-connected cubic graph with gon=5 and mfgon=6, verified by the same exact reduced-Laplacian method. This strictly strengthens the original yes/no result (the 12-vertex example has connectivity two). The new graph is a candidate extension pending independent review; do not count it as a second original-problem solution.
