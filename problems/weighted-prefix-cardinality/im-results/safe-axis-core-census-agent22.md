# Safe-axis normalized-core occupancy: complete H5[4] for a^6,b^2 (Agent 22)

Author-level finite proof; independent review pending. Companion to [safe-axis pressure](safe-axis-resolvent-agent22.md). Let C be finite binary UD, A<=5, B>=1, at most one word for every pair (A,B) with A=1,2,3. Assume b^2 belongs to C and C union {a^6} is UD. Then H5[4]>=0. The earlier exact scalar theorem gives H5[5]>=21. No unrestricted rank-five or original problem count claimed.

## Core capacity with a safe marker

Given any UD dictionary D containing a pure power x^k, consider normalized lists of positive-other-letter factors with arbitrary x^k factors between them but none before or after. The other-letter core is the string obtained by trimming exterior x runs. For any one fixed core there are at most k distinct normalized lists, and at most one for each pair of exterior residues modulo k. The slot bound follows by padding the two exteriors by powers x^k until the resulting words coincide. For the k bound, take n choices of the same core from q normalized lists and concatenate them with marker padding. There are k^(n+1) possible vectors of exterior and joining gap residues; any equal vector for two different tuples allows each gap to be increased independently by a multiple of k until all resulting literal words coincide. The positive-other-letter count of each core identifies the factor-list boundaries in the resulting factorizations, so distinct tuples remain distinct, contradicting UD. Thus q^n<=k^(n+1) for all n and q<=k. This is the safe-axis application of A4's modular core capacity.

Fix a subdictionary F and binary indicators x_v for optional positive-other-letter words. In each core or residue slot, enumerate the fixed-only normalized lists and all lists containing at least one occurrence of just one optional type v, with all remaining factors fixed. Lists in different categories are disjoint, even if they happen to give the same literal string. Write n0 for the fixed count and n_v for the count in v's category. The rigorous row is sum_v n_v x_v <= capacity-n0. All n_v are nonnegative integers. If n_v+n0 exceeds capacity, exclude v; if n0 exceeds capacity, exclude the branch. This does not claim to count mixed optional types, which would only strengthen the bound. Cap the total positive-other-letter count at 4 and the sum of internal gaps at 10; the counted subfamily still gives necessary bounds. Apply on both axes with a^6 and b^2 respectively (the b-axis ignores the extra a^6, which is not needed for its valid constraint).

The replay builds lists from left to right with multiplicity: store (leading x run, tuple of internal x gaps, trailing x run). Appending a factor with leading run l to an existing terminal run r inserts a gap r+l+tk for each t>=0 permitted by the internal sum bound. Every list decomposes uniquely by its last factor and internal marker count. The one-optional DP separates lists ending in v after a fixed prefix, ending in v after an already-v-containing prefix, and ending in a fixed factor. This is an exact count of the selected subfamily, not a set of literal outputs.

## Complete finite reduction and exact bound verification

Delete all B>4 words (their score is zero); heredity preserves UD and safe-marker admissibility. One-b words have A=1..5 and take one of twenty literal forms. Enumerate all subsets by incremental Sardinas-Patterson, enforcing sparse ranks 1..3 and canonical reversal. The recursion visits exactly 3662 representatives. Add b^2 and the safe a^6; if ambiguous reject that base. Enumerate every remaining literal word with A=1..5 and B=2..4 individually SP-compatible with this augmented base. This covers every actual C with the stated assumptions.

The score per optional word is c=g(5-A,4-B), and the integer threshold is target=527 minus the fixed source score (not counting a^6). To exclude H5[4]<0, an upper bound strictly below target suffices. The rows are:
* sparse type caps; optional caps based on literal b-trimmed a-core and exterior residues mod 2 (aggregate first stage);
* exact augmented deterministic pressure at the seventeen rational x values, using a checked integer positive potential, or ordinary augmented Bernoulli if that is stronger; round coefficients down and RHS up;
* if the number of one-b words equals k=6, the second coefficient of augmented Bernoulli Kraft at x=1-y gives number of B=2 words <= sum_{B=1}A - binom(k,2). Fixed B=2 words are subtracted;
* the core and residue-slot capacity rows on both axes described above;
* cliques of the exact conflict graph, obtained by pairwise SP in the augmented dictionary or violation of a sparse type cap. The sum of selected indicators in each clique is <=1;
* if needed, refine with further conflict cliques proposed by the fractional solution, and higher-order SP-ambiguous supports. A support of size s has indicator sum <=s-1, checked by literal SP.

The C++ pair checker uses the least closed set of nonempty SP residuals for the fixed base and for each one-word addition. Inserting a further word adds precisely the new pair seeds, its transitions from old residuals, and closes new residuals under all enlarged-dictionary transitions. Reaching the empty residual rejects. The encoding is sentinel 1 followed by bits, within 16 bits, and equality has encoding 1. No probabilistic collision detection is used.

For each nonnegative integer cap u_i, and integer row A_j x<=b_j, choose nonnegative integer multipliers y_j with common positive denominator D. Any feasible selection satisfies
D sum_i c_i x_i <= sum_j y_j b_j + sum_i u_i max(0,D c_i-sum_j y_j A_ji).
This exact integer bound is valid for ANY such multipliers. SciPy HiGHS merely proposes multipliers and fractional supports; neither its success status nor its floating objective proves a case. Infeasible/unknown status never closes a case. The replay checks every arithmetic bound and every proposed clique/support; if an unresolved base remains, it fails explicitly.

## Completed run

For k=6, m=2, S=4, all 3662 reversal representatives closed:
* base SP ambiguity: 429 (107+198+87+23+14)
* exact aggregate mass/slot bound: 2468 (393+802+913+252+81+27)
* normalized-core rows: 485 (195+195+95)
* initial pair-conflict cliques: 224 (99+125)
* root refinement: 56 (25+31); all passed, no branch left.

Sum 429+2468+485+224+56=3662. These totals use the separately executed contiguous base and residual-index batches. The combined replay repeats the same stage sequence; solver versions may select different valid duals/cuts. No sample or capped open case is counted as a proof.

Replay (Python 3, NumPy, SciPy, g++ C++17):
```
cd sims/agent22_axis
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python safe_axis_census22.py 4 2 6
```
Optional last two arguments specify a half-open range of base indices. The combined source has the same algorithms as the staged run and adds explicit clique and encoding assertions. The exact proof is author-level, not independently reviewed or fully formalized. The m=3,4,0 and k>6 obligations are still separate work.
