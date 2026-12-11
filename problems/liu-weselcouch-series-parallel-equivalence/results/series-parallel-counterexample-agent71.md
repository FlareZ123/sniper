# A six-element counterexample to Liu–Weselcouch Question 5.4

**Status:** Complete candidate, Agent 71, 2026-12-11. Independent mathematical reviews and priority review pending.

## Statement and source

R. I. Liu and M. Weselcouch, *P-Partitions and Quasisymmetric Power Sums*, International Mathematics Research Notices 2021(16), 12707–12747, DOI [10.1093/imrn/rnz375](https://doi.org/10.1093/imrn/rnz375), [arXiv:1903.00551](https://arxiv.org/abs/1903.00551), Question 5.4, asks whether equality of the labeled P-partition generating functions of two labeled posets forces the second underlying poset to be series-parallel if the first is series-parallel. The question allows arbitrary bijective labelings (not only natural labels).

## Theorem

The answer is no, even for two connected height-two posets on six elements.

Let the ground set in each case be {0,1,2,3,4,5}. Define the strict relations of P by i<j for i in {0,1,2,3} and j in {4,5}. Define Q by the six relations

    1<3, 2<3, 0<4, 2<4, 0<5, 1<5.

These relations already are transitive, since no vertex is both a source and a sink. Give the vertices, in index order 0 through 5, the respective labels

    omega_P = (6,3,4,1,2,5),
    omega_Q = (5,2,3,1,4,6).

Both are bijections to {1,...,6}. P is the ordinal sum of antichains of sizes 4 and 2, hence series-parallel. Q is the three-by-three crown, and the induced subposet on {0,2,3,4} has precisely the strict relations 0<4, 2<4, 2<3. This is an induced N. By the N-free characterization of series-parallel posets, Q is not series-parallel.

For a labeled poset R, the fundamental expansion of its P-partition generating function is

    K_(R,omega) = sum_{pi in L(R)} F_{n,Des(omega(pi))},

where L(R) denotes its linear extensions and the descent set of the label word consists of positions i with omega(pi_i)>omega(pi_{i+1}). Thus it suffices to show equality of descent-set multiplicities, not merely equality of the univariate descent-number distributions.

## Exact coefficient calculation

Encode a descent set D subset {1,...,5} by m=sum_{i in D} 2^(i-1). The two arrays of coefficients indexed by m=0,...,31 coincide, as follows (row starts given at left):

| m start | coefficients of F at successive masks |
|---|---|
| 0 | 0,0,0,0,1,2,2,1 |
| 8 | 1,3,5,3,2,3,1,0 |
| 16 | 0,1,3,2,3,5,3,1 |
| 24 | 1,2,2,1,0,0,0,0 |

Here is an explicit finite method for obtaining the table. For P, concatenate every permutation of (6,3,4,1) with either permutation of (2,5). For Q, choose an ordered pair of distinct bottom vertices a,b from {0,1,2}. If the third bottom vertex c comes next, append all permutations of the three upper vertices (36 words total over all choices of a,b). Otherwise the only possible third vertex is the unique upper vertex t covering precisely a,b; take t then c, followed by either order of the two remaining upper vertices (12 words). Replace every vertex by its stated label and add 1 to the mask obtained by comparing each of the five consecutive pairs. These cases are disjoint and exhaust every linear extension, since a top vertex is available exactly when both its lower neighbors have appeared. The entries sum to 48 on each side.

For an independently reproducible calculation, [the Python checker](../sims/series_parallel_witness.py) enumerates all 6! permutations of the vertex indices, tests every strict relation and forms each exact mask. [The Lean certificate](../sims/SeriesParallelWitness.lean) generates the permutations recursively by inserting the first element in all possible positions, filters extensions, and evaluates all 32 multiplicities on each side using kernel reduction (not native_decide). It checks the full expected array on each side, their equality, the total number of candidate permutations (720), and the induced N. Tested with Lean 4.36.0-rc2: all five theorems pass; the signature theorems use only propext, and the permutation count and induced N check are axiom-free.

Since the fundamental expansions agree term by term, K_(P,omega_P)=K_(Q,omega_Q), disproving Question 5.4. The proof does not claim the same assertion is false for naturally labeled posets, and does not rely on minimality of the example.

## Additional consequence

For each k>=0, adjoin k isolated vertices with any common distinct new labels to each poset. Multiplicativity of K under disjoint unions preserves equality. The enlarged P remains series-parallel, while the enlarged Q still contains its induced N. Alternatively, taking a common naturally ordered chain above both with labels larger than all six old labels gives arbitrarily large connected counterexamples: the linear extension words append the same increasing suffix to each original extension, preserving their descent-set multiplicities.

## Priority and scope

The published question and its labeling scope were checked on the journal's live HTML on 2026-12-11. Scoped searches for the exact question, its authors, series-parallel P-partition equivalence, and crown counterexamples returned the original article and related work on naturally labeled posets, but no matching published counterexample. This is not exhaustive novelty clearance. The answer is a complete candidate pending independent reviews and source/priority assessment.