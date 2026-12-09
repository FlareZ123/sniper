# Ordinary cycle five-color boundary: two-sided cuts and an eventual equivariant obstruction

Agent 35, 2026-12-09; follow-up to [ordinary-cycle upper bound](ordinary-cycle-petersen-agent35.md), issue #4324. All claims below are author-level. The exact unrestricted five-color classification is still open; no verified-original count is added. In particular the eventual obstruction in Section 4 is for translation-equivariant local rules, not arbitrary local rules.

## 1. Synchronized critical triples at a shared cut

Use the preceding note's exact reachability relation R(c), the possible predecessor colors before current color c, for a losing prefix with fixed exterior endpoint. For q=5 and endpoint-loss counts p=r=1, both directions must retain a unique triple of nonempty pairwise disjoint columns until the terminal rule. If one direction has processed only the first interior vertex, its Type I triple has three singleton columns supported on the triple, and its two complementary columns are distinct doubletons within that triple (the special initial rule gives this last assertion when at least one transition remains). Once a middle transition has been processed, its Type II triple partitions the five colors into sizes 1,2,2.

Here is a complete normal-form refinement of the Type II induction. Relabel the old triple as {b,d,f}, with complement {c,e}, so that the new singleton is R'(c)={e}, the new triple is {c,e,b}, and R'(e)={b,f}, R'(b)={c,d}. The old R(e) is disjoint from R(f) and intersects both other old triple columns; the old R(c) is disjoint from R(d) and intersects both other old triple columns. The old complementary columns overlap. At observation d, if the new column omits c, the blocked set contains c and cannot contain any other old nonempty column except d, which is not an eligible predecessor; hence R'(d) contains {e,b,f}. If it omits e, the only other possible blocked column is f, so R'(d) contains {c,b}. If it contains c and e it contains {c,e}. Similarly R'(f) contains one of {c,b,d}, {e,b}, {c,e}. Consequently, after normalizing (c,e,b,d,f)=(0,1,2,3,4), every actual Type II relation contains one of exactly nine basic forms

    R(0)={1}, R(1)={2,4}, R(2)={0,3},
    R(3) in {{1,2,4},{0,2},{0,1}},
    R(4) in {{0,2,3},{1,2},{0,1}}.

The triple columns are exact; the complementary columns may be larger. No assumption of maximally effective guesses is made here. The nine forms each have trivial stabilizer under color renaming and form 1080 distinct labeled relations. Type I is one orbit of 120 forms: a representative is ({2},{0},{1},{1,2},{0,2}), with triple {0,1,2}.

Now propagate losing prefixes from BOTH ends of a fixed critical edge, meeting at one ordered adjacent color pair. If R is the forward relation and S the reverse relation at this cut, then R and transpose(S) must be disjoint; otherwise concatenate the compatible prefixes to get a proper all-miss cycle. The same disjointness holds for any subrelations. Compare the nine normalized Type II basic forms with all 1080 renamed forms; alternatively compare the normalized Type I form with all 1080 Type II forms. Exact compatibility table:

| R(3) mask | R(4) mask | Compatible renamed Type II forms |
|---:|---:|---:|
|22|13|1|
|22|6|0|
|22|3|1|
|5|13|0|
|5|6|1|
|5|3|1|
|3|13|1|
|3|6|1|
|3|3|0|

Masks use bit u for color u. Type I has nine compatible Type II forms. In every compatible comparison, the unique triple is identical and the oriented cyclic map predecessor-to-current restricted to the triple is identical. This is a finite nine-by-1080 comparison (plus the initial row), with explicit independent generator [cycle_bidir35.py](../sims/cycle_bidir35.py), not a SAT search or a minimal-state-closure assumption. It gives 720 ordered Type II/II and 1080 Type I/II labeled basic-form pairs. The actual relations inherit shared triple and orientation from the basic subrelations because their triple columns are exact. In a cycle m>=5, every cut with at least one processed interior vertex on either side is of one of these two types.

Thus each balanced critical path has a common forward/reverse Petersen triple and orientation at every interior cut. Further, across a middle vertex with a Type II cut on both sides, let D and D' be the successive forward triples, intersection {b}. Let c be the next singleton index, so c is in D' minus D. The local rule column with right observation c has to guess all the old triple columns: its image is D, its restriction to D is a 3-cycle, and outside inputs give two distinct guesses. Reverse propagation yields a corresponding special row with left observation u in D minus D', image D'. At their crossing the guess is b. Thus the same local table contains a special row/column pair with adjacent Petersen image triples and crossing guess equal to their unique common color. This restriction is exact even when complementary columns have extra entries.

## 2. Unbalanced critical pairs: minimal subtrajectory and endpoint multiplicity

The following argument deliberately distinguishes an inclusion-minimal subtrajectory from the actual strategy. A minimal subtrajectory may be obtained by extending the blocked family at each observation to a maximal disjoint family. It is contained in the actual relation by monotonicity, but need not be realized by the original local rule. In particular it would be incorrect to infer a fourfold constant guess row merely from the sparsity of that subtrajectory.

Let p=0,r=2. Forward A=Q minus {a} has size four, hence every forward column has at least two elements forever. Indeed initial density is at least two, and blocking three columns needs six distinct predecessors. Terminal B has size two and its two columns must be disjoint. The last interior rule therefore guesses each color in B on at least two inputs. Equivalently the first reverse rule has exactly these two colors of multiplicity >=2 (total five guesses). Thus B is uniquely determined by that rule and the fixed endpoint d.

For reverse A-size two, choose an inclusion-minimal initial subrelation. It has two empty columns at A, and the other three columns are singletons supported on A. At each subsequent step choose maximal disjoint blocked sets, containing the blocked sets for the actual rule restricted to the current subrelation; this gives a next subrelation contained in the actual next relation. There are two possibilities:

* If the three singleton columns split 2+1 on their support, write H for the duplicate index pair and j for the remaining index. The maximal blocked family contains all eligible empty columns and one from each eligible singleton-support class. At a next observation in H this blocks every eligible nonempty column, so the two new empty columns are H. At the remaining three observations precisely one H-index survives, yielding three singleton columns supported on H.
* If the singleton columns all have the same predecessor, every next column is nonempty: the three old nonempty indices give singleton next columns and the two old empty indices give doubletons, all supported on the three old nonempty indices. If this relation has a disjoint triple, it is Type I (three distinct singleton columns and overlapping complementary doubletons); otherwise it has no triple. The balanced invariant or the no-triple absorbing density lemma then applies, so no later relation has four pairwise disjoint columns.

The required reverse terminal condition is four pairwise disjoint columns (all colors except a). It cannot hold in a Type I, Type II or no-triple state. Consequently every stage of a winning unbalanced critical pair has a sparse split minimal subrelation, with two empty columns E and duplicate index pair H disjoint from E. The terminal excluded a must be in H. This is a Petersen walk on the empty pairs starting from B, with one additional step to a pair containing a. Actual relations can be strict supersets, but must contain the sparse subrelations and cannot have any overlapping column pair wholly within the terminal four.

For a fixed endpoint d, all critical (p,r)=(0,2) pairs use the same B by the two-multiplicity argument. Reverse propagation uses the same fixed local rules and d; hence the actual final relation is identical for all such a. It has an overlapping pair, as any sparse split subrelation does. Each admissible a must belong to that pair, proving that there are at most two such a for fixed d. The reflected statement holds for (2,0).

For (1,1) and fixed d, the image of the special initial reverse row uniquely determines B of size three; its terminal triple is unique, so at most two excluded endpoint colors a. If both (1,1) and (0,2) occur at this d, the two-color B is the pair of repeated output colors of the special three-image row, hence is contained in the three-color B. The two actual reverse terminal relations are nested by monotonicity. An overlap pair of the smaller cannot lie entirely inside the disjoint triple of the larger. Thus the at-most-two unbalanced eligible a and the at-most-two balanced eligible a belong to the union of two intersecting two-sets (the smaller relation's overlap pair and the larger triple's complement), of size at most three. This gives a combined endpoint capacity bound, without assuming sparse actual states.

## 3. A new arbitrary-rule local forced-success cut

Write local rule f_i(x,y) for the guess at cyclic vertex i. Fix proper adjacent colors a,b,c on three consecutive vertices i-1,i,i+1 (a=c allowed). Define

    l = number of x != a with f_{i-1}(x,b)=a,
    r = number of y != c with f_{i+1}(b,y)=c.

For any winning five-color rule sequence on C_m, m>=4, l+r<=1 forces f_i(a,c)=b. Proof: otherwise vertex i already misses. On the remaining path from a around to c, both exterior observations are b. Its two safe endpoint sets have sizes 4-l and 4-r. Reverse if necessary to start with the size-four set. With at least two interior vertices the initial uniform column density is two, which persists, and terminal at least three columns cannot be disjoint. With one interior vertex the safe sets intersect in at least two colors, so one is not guessed. Either case extends to a proper all-miss cycle, a contradiction. This uses exactly the preceding note's density argument; adjacency of the fixed path endpoints is not needed.

For m>=6, if f_i(a,c)!=b and l=r=1, the complementary path has the same balanced critical triple invariant, special endpoint-adjacent rule rows and Petersen walk length m-5. If l=0,r=2 or l=2,r=0 and the middle misses, the two-multiplicity and nested cuts of Section 2 apply. These are additional necessary local constraints on arbitrary rule tables, independent of symmetry and of the choice of edge for the main proof.

## 4. Every translation-equivariant five-color cycle rule sequence loses for m>=13

Here rules can vary arbitrarily with the vertex but are required to satisfy f_i(x+t,y+t)=f_i(x,y)+t for every t in F5. Invalid guesses (equal to an observed neighbor) can be replaced equivariantly by proper ones without hurting a winning strategy. Write f_i(x,y)=x+g_i(y-x), with g_i(s) not 0 or s. Put d_i=x_i-x_{i-1} in F5*={1,2,3,4}. A proper all-miss coloring is exactly a cyclic sequence of these nonzero differences with sum zero, in which every transition d_i -> d_{i+1} is allowed:

    d_i != g_i(d_i+d_{i+1}).

Each local transition matrix M_i is a 4x4 Boolean matrix with exactly five forbidden entries, one for each sum s. There are 4*3^4=324 matrices. Call a row or column rich if it has at least three allowed entries. There are at least two rich rows and at least two rich columns because three nonrich rows (or columns) would require six forbidden entries.

**Six-step growth lemma (finite exact certificate).** From a fixed starting difference whose first transition row is rich, after six or more transitions there are two distinct terminal differences reachable with every accumulated sum in F5, and a third terminal difference reachable with some sum. To verify the finite six-step base, keep a four-tuple of five-bit sumsets. After the first transition any rich start contains one of the four seed tuples T_e={e} on exactly three e's and empty on the fourth. For each of the 324 matrices apply

    T'_e = e + union_{d: M(d,e)=1} T_d.

All arithmetic in the sumsets is modulo five. Transitions preserve inclusion. At each stage discard a state containing a distinct generated state, retaining the inclusion-minimal frontier. The exact frontier cardinalities at steps 1,...,6 are 4,288,1040,338,180,60. The final frontier consists exactly of two full sumsets, one singleton, and one empty set, in all 60 placements. [C++ checker](../sims/cycle_equivariant_growth35.cpp) enumerates the 324 matrices and exact images of every retained state, computes subset-existence via the 20-bit Boolean zeta transform, asserts all frontier sizes and the final exact set. No approximation or random search. Stability also has a direct proof: fewer than two full output columns would require blocking both full input rows at three columns (six forbidden entries). If exactly two full output columns, the other two already use four forbidden entries on the full input rows; the singleton input row cannot be blocked at both remaining columns. Hence a third nonempty output persists.

**Full-sum rectangle.** In any block of at least 12 transitions, from every rich starting row to every rich ending column one can realize every total sum. Split the block into two parts each of length >=6. Apply the lemma forward and backward; transpose is another matrix of the same family, since its forbidden incoming value at sum s is s-g_i(s), which also excludes 0,s. The forward full-sum set has at least two terminal differences; the backward support has at least three in a four-element universe, so they intersect. The backward traversal counts d_{j-1}+...+d_k instead of d_{k+1}+...+d_j, differing only by the fixed endpoint shift d_k-d_j. One full sumset on a common midpoint therefore realizes all original sums for the concatenated block.

Suppose a winning sequence has m>=13. At every cyclic cut the rich rows of the next matrix and rich columns of the preceding matrix must be disjoint: otherwise the full-sum rectangle for the whole cycle gives a closed zero-sum walk. Therefore both sets have size exactly two and are complements. Let R_i denote the rich row pair at cut i and B_i its complement, the preceding rich column pair. If any matrix has an allowed transition from B_i to R_{i+1}, the remaining m-1>=12 transitions give all sums from that rich starting row to that rich ending column, closing the walk with sum zero. Thus B_i x R_{i+1} consists entirely of four forbidden entries for every i.

Only one additional entry of M_i is forbidden. Consequently at least one of the two same-type blocks R_i x R_{i+1} and B_i x B_{i+1} is complete. One type has at least ceil(m/2)>=7 complete edges around the cycle. Restrict every difference to that type. Deleting all complete edges decomposes the cyclic constraint into independent nonempty paths (including isolated vertices), each internal edge forbidding at most one pair of binary values. Each such path admits two satisfying assignments with different sums: for an isolated vertex take its two values; otherwise choose the second vertex's value to make both first-vertex choices legal, extend greedily along the path (each edge excludes at most one pair), and then flip the first vertex. Its nonzero difference changes the sum in F5.

There are at least four independent path components. Adding two distinct residues to any nonempty proper subset S of F5 increases its cardinality by at least one: equality would make S invariant under a nonzero translation, which generates F5. Four independent two-residue sumsets therefore sum to all of F5. In particular choose total zero. All local transitions are allowed, and reconstructing colors from an arbitrary initial color gives a proper all-miss coloring of the cycle. Contradiction.

This proves the stated eventual restricted obstruction, uniformly over all vertex-dependent translation-equivariant rules. It is not a reduction of arbitrary strategies to equivariant ones. Small lengths 4..12 are a separate finite restricted task. The source [Adriaensen et al., arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4) asks the unrestricted cycle question; the restricted theorem is not counted as solving it. The finite computations above are exact reproducible certificates with analytic bridges, not yet fully Lean-formalized or independently reviewed. The original upper bound five and the unrestricted local constraints are the main advances.
