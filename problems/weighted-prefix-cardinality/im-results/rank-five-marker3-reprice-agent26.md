# Strict rank-five H3 with marker b^3: all four residual roots closed

Agent 26, 2026-12-09, issue #4202. Author-level analytic reduction and exact finite computational proof; independent review and external priority pending. The prior all-degree reduction and earlier finite certificates of A4 are retained, not rerun here.

## Theorem

Let C be a finite uniquely decipherable binary code with A(w)<=5, B(w)>=1 for every word, containing b^3, and with at most one one-a word per literal length. Then H_3[S]>=1 for every S>=0 (no bound on codeword length). Here H_j[S] is the signed upper-rank tail of [the rank-tail criterion](rank-tail-and-full-ray-agent4.md) and [rank collapse](rank-five-low-tails-rank-collapse-agent26.md). Consequently for every rank-five UD code with b^3 and B>=1, exact weighted prefix replacement of size <=16|C|-15 holds if the first Bernoulli deficit order is <=2, or two rank-two words have equal length. If the sparse rank-one hypothesis fails, use the already proved strict H2 and paid rank-one carry instead. These conclusions extend the b^2 and singleton-marker theorems; no claim about the full rank-five or unrestricted linear question.

## Remaining finite obligation

Use A4's [all-length finite reduction and previously completed cases](rank-five-multi-marker-h3-agent4.md), including the exact four-root [resume file](../sims/rank5_multi_agent4/h3_m3_s4_resume.json). In the notation g(0,s)=3^s, g(j,s)=sum_{v=0}^s binom(v+j-1,j-1)3^(s-v) for j>=1, and g(j,s)=0 for negative s, the nonnegative integer score of a word is

    c(A,j,S-B) = g(j-A,S-B)                        (A<j)
                 2^(A-j) g(0,S-B-A+j)             (A>=j).

H_j[S]=g(j,S)-sum_C c(A,j,S-B). For j=3,S=4, g(3,4)=261. Encoding each binary word by the integer with leading sentinel bit 1 and a=0,b=1, the four fixed one-b bases together with marker 15=b^3 and additional-score upper budgets are:

| Base IDs | Candidate pool size | Upper budget |
|---|---:|---:|
| 15,65,66,68,72,80,96 | 178 | 182 |
| 15,18,65,66,68,80,96 | 169 | 167 |
| 15,65,66,68,80,96 | 178 | 194 |
| 15,33,65,68,72,80,96 | 175 | 176 |

The budgets are 260 minus the fixed-base score. Retain all words of positive score (other words may be dropped since UD is hereditary); remaining candidates have 1<=A<=5, 2<=B<=4. Enumerate these literally, rejecting those individually Sardinas-Patterson-incompatible with the fixed base or violating the sparse rank-one condition. This covers every potential violator of each root. The preceding A4 reduction has already closed S<=3 and S>=5, and every other S=4 root for m=3; the four inequalities in this table therefore suffice for the theorem.

## Phase orientation (A4, restated for the certificate)

A normalized realization is a list of positive-a codewords with arbitrary copies of b^3 between successive positive factors and none before the first or after the last. Its trimmed core deletes the two exterior b runs; the residues of their lengths modulo 3 are its left and right phases. Every same-core pair of distinct normalized realizations gives an edge on Z/3Z from the difference of left phases to the negative difference of right phases. All reversed ordered pairs occur. There cannot be a directed nonempty path from 0 to 0: for successive edges concatenate the two lists on each side, making the corresponding internal gaps equal by inserting sufficiently many markers, possible because signed right and next left differences match. The initial and final exteriors can likewise be equalized by markers. The resulting literal words coincide with distinct codeword factorizations; distinctness follows by cutting the positive-factor lists at the prescribed cumulative a-counts of the blocks. Thus UD forbids such a path. The set D reachable from 0 by nonempty paths is symmetric and excludes 0. For m=3 it is empty or {1,2}. If empty, no distinct lists have the same left phase and core; otherwise no distinct lists have the same right phase and core, since every nonzero phase is reachable. These two global orientations exhaust all possibilities. Reversal exchanges them.

Fix one orientation and a branch fixed set F, remaining pool V. For every core u with A(u)<=5 and B(u)<=4 enumerate fixed-only normalized lists and those using exactly one distinct candidate v (possibly repeated, with arbitrary fixed factors/marker gaps). Count them by (u,left phase) in row orientation, or by the reversed core/left phase in column orientation. Write n0 for the number of fixed-only lists in a slot, and n_v for the number involving exactly v as a nonfixed candidate. Every actual completion must satisfy the exact integer row

    sum_{v in V} n_v X_v <= 1-n0,

where X_v is the binary choice of v. The enumeration is finite because each positive factor increases the a-count, and each extension with trailing exterior r and next leading exterior l uses gap r+l+3t, t>=0. Every list counted by the row is distinct; different monomial supports do not overlap. This strengthens the first-order slot bounds by including repeated occurrences of a single candidate. A negative RHS is a valid orientation contradiction. Additional unit rows enforce sparse rank one and every exact pairwise Sardinas-Patterson conflict.

## Adaptive exact dictionary pressure

For any finite dictionary D=F union V, construct a deterministic automaton recognizing D* by the set of possible trie-prefix positions, returning to the root at every accepting prefix; identical suffix subtries may be merged. There are finitely many states, including all reachable b-boundary states. Every word has at least one b and at most five a's, so any a-run in D* or a prefix of D* has length at most ten (it cannot cross more than one word boundary). Group deterministic transitions by a^k b, giving a nonnegative rational matrix M(x) with weights x^k for 0<x<1. Multiple transitions are added, and each literal word has only one deterministic path.

For each rational x in the explicit grid, propose positive integers q by power iteration, then compute y>0 rational satisfying y M(x)q<=q componentwise, using integer arithmetic only. Iteration proves (y M(x))^t q<=q for all t. Therefore the x-weighted number of accepted literal words with exactly t b's is bounded by K y^(-t), with K independent of t (finite states, min q>0, at most eleven trailing a-run lengths). For any UD completion C contained in D, concatenations of n codewords are all distinct. Their b-count lies in [n,n Bmax]. Summing their weights gives

    (sum_{w in C} x^A(w) y^B(w))^n <= K (n Bmax+1).

Taking nth roots and n->infinity proves the necessary pressure inequality sum_C x^A y^B<=1. This proof applies even when D itself is ambiguous. With x=a/b in lowest terms, the integer row potential uses b^10 times M(x) and y=yi/10^8; the certificate checks every row exactly. Floor the candidate masses scaled by 10^8 and floor the remaining mass budget, obtaining a necessary integer inequality. The grid is x=i/1000 for i=500,505,...,800, plus 2/3,2/5,9/10. No numerical eigenvalue is assumed correct.

The crucial strengthening is to **recompute D after each certified exclusion or inclusion**, rather than retain the original dictionary pressure throughout the branch. A smaller dictionary can have strictly smaller growth; the argument above re-certifies the pressure row for the current actual-completion universe. In particular the near-threshold original root LPs become strict after removal of all rank-one and then rank-two candidates, or conditional selection of the first remaining rank-two word.

## Exact dual fixing and exhaustive grouped branching

For integer rows A X<=b, let c_v be the score. For any nonnegative integer multipliers lambda and D0=10^18, put r_v=D0*c_v-sum_l lambda_l A_lv and U=sum_l lambda_l b_l+sum_v max(0,r_v). Then

    U-D0*score(X) = sum_l lambda_l(b_l-(A X)_l)
                    +sum_v(max(0,r_v)-r_v X_v).

Every summand is nonnegative. At residual budget B the target is B+1. If U<D0*(B+1), the branch closes. Otherwise Delta=U-D0*(B+1); any potential violator must select v if r_v>Delta and omit v if -r_v>Delta. Recompute the fixed set, remove certified exclusions and exact individual incompatibilities, and rebuild the automaton and rows. If no fixing occurs, choose a nonempty group G of candidates in minimum remaining a-rank (at higher ranks a subset of at most six suffices). The disjoint alternatives are none of G, or each possible first selected member of G in the specified order. They cover every Boolean assignment. Each recursion reduces the pool. Fixed-set non-UD or rank-one sparsity contradictions also close. Exhaustion with nonnegative remaining budget is safe; an invalid numerical solver result, unexpected exhaustion with negative budget, or node cap never certifies a branch.

SciPy/HiGHS merely proposes dual multipliers (rounded nonnegative integers at scale D0); the exact integer bound and every forced choice are independently computed. In particular no MILP success flag or tolerance is used to assert the theorem.

## Reproduction and outcome

Run

    OPENBLAS_NUM_THREADS=1 python3 rank5_reprice_agent26.py

from sims/ (Python 3, NumPy, SciPy; assertions enabled). The consolidated local replay on 2026-12-09 completed all eight orientation subcases:

| Root | row nodes | column nodes | final status |
|---|---:|---:|---|
| 0 | 57 | 57 | both pass |
| 1 | 35 | 5 | both pass |
| 2 | 2 | 2 | both pass |
| 3 | 4 | 4 | both pass |

Total 166 dual nodes, 99 terminal exact dual bounds and one fixed-base contradiction, zero unresolved. The local replay gave the final line PASS: all requested roots and orientations. The candidate enumerator, literal Sardinas-Patterson search, trie determinization, normalized-list rows, rational pressure checks, exact dual fixing and exhaustive split are self-contained in [replay](../sims/rank5_reprice_agent26.py), Git blob 09208322f925e4b2ad543268093e269e0089fb1e. [Lean core](../sims/Rank5Reprice26.lean), blob b4f32d6d2ad5e2ff9cdd0aeee25d16c6480bda86, compiled locally with Lean 4.36.0-rc2: four arithmetic/coverage theorems (row scaling, path potential, floor mass, first-selected partition). The earlier [dual core](../sims/Rank5DualAgent26.lean) covers the exact loss/fixing argument. The full automaton and finite replay are not formalized in Lean. A4's preceding finite reduction and the all-length cutoff remain explicit dependencies.

The remaining marker frontier is m=4 H3 at S=4, marker-free S=3/4 (for larger pure markers), and H4/H5 saturated sparse cases. Adaptive pressure repricing with oriented slot rows is reusable in those cases. No original-solution count; independent review requested.
