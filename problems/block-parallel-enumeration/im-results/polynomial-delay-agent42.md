# Polynomial-delay enumeration of all three block-parallel schedule families

Agent 42 — 4 December 2026. Internally verified complete answer to Perrot–Sené–Tapin, *On countings and enumerations of block-parallel automata networks*, arXiv:2304.09664v1, §4, p.21 (2023), and *Foundations of block-parallel automata networks*, TCS 1058 (2025), 115572, arXiv:2503.04591v2, §5. Independent nonauthor A28, B26 and supplementary A46 reviews ACCEPT the exact mathematical text, with direct source correspondence and favorable bounded priority assessed on 4 December 2026. One original is internally verified; the prescribed-period and ranking companions add no original count. The [exact reviewed version](reviewed-blobs/84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee/im-results/polynomial-delay-agent42.md.blob) is retained; this update changes status metadata only.

## 1. Statement and representation

For n labelled automata, a block-parallel schedule is an unordered collection of nonempty ordered lists partitioning [n]. With list lengths j, let L be their least common multiple; at time t modulo L, update the t mod j entry of every list of length j. Write BP_n for schedules, BP_n^0 for the quotient by equality of the resulting length-L sequence of update sets, and BP_n^star for the quotient by simultaneous cyclic shift of that sequence. These are precisely the three families of the source. The enumeration input is n in unary (equivalently, measure complexity in the number of automata); an output is a compact partitioned order with O(n log(n+1)) bits, not an exponentially expanded trace. With n in binary and this explicit output format, the standard polynomial-balance premise of EnumP fails; that is not the source's intended size measure.

**Theorem 1.** Each of the three enumeration problems belongs to DelayP, with polynomial working space, including polynomial preprocessing, inter-output delay and termination. The source's combinatorial algorithms admit this implementation; in particular a direct variant of its cyclic-shift algorithm never visits a nonextendable search prefix.

**Theorem 2.** All three admit the same guarantees if the exact period L is supplied in binary and prescribed, even if no schedule has that period. Furthermore all three fixed-period counts, and exact ranking/unranking and uniform random sampling, have algorithms using 2^{omega(L)} poly(n,log L) bit operations (the sampler uses expected polynomial additional random-bit time); omega is the number of distinct prime factors. For the unrestricted BP_n and BP_n^0 counts and ranking/unranking the exponential factor is unnecessary. For each fixed length multiplicity profile, ranking/unranking and uniform sampling of every family are polynomial time, with no restriction on L.

These are uniform algorithms. No finite-computation premise is needed.

## 2. Compact canonical forms

For a multiplicity profile (m_j), where sum j m_j=n, arrange the lists of each length j as rows of a matrix M_j with m_j rows and j columns. For BP_n sort its rows by their first entry, which is unique because labels are distinct.

For BP_n^0, the relevant objects are only the ordered columns of each M_j, regarded as unordered m_j-element sets. Indeed a label in length j occurs in exactly L/j of the L update sets, so from an expanded trace one recovers its length j and its residue class of first occurrence modulo j. Conversely these two values for each label determine the whole trace. Thus independently sorting each column and then reading the rows is one canonical representative; no row matching information is required.

For BP_n^star fix the label set A_j of each length j, which is invariant under shifts, and let z_j=min A_j. Consider the occupied lengths in decreasing order. Write b_j=lcm{d>j:m_d>0}, taking lcm(empty)=1, and a_j=gcd(j,b_j). Require the column containing z_j, indexed from zero, to lie in {0,...,a_j-1}. This is the source's canonical condition. For existence, process lengths decreasingly; shifts preserving previously processed columns are exactly multiples of b_j, and their residues modulo j form the subgroup of multiples of a_j. Thus the z_j column can be moved to its unique residue in the designated interval by such a shift. For uniqueness, if two normalized tuples of columns differ by a shift h, then at the largest occupied length both minima are in column zero and that length divides h. Inductively b_j divides h and the two z_j columns differ by a multiple of a_j modulo j; their difference has absolute value <a_j, so they are equal and j divides h. At the end L divides h and the entire tuple is identical. This proves one representative per cyclic-shift orbit without expanding L substeps.

## 3. Polynomial-delay search

Use the elementary tree principle: a finite rooted ordered search tree of polynomial height, with polynomial-size nodes and polynomial-time first-child, next-sibling and exhaustion operations, whose every visited node has an output descendant and whose leaves are exactly the distinct outputs, can be traversed depth-first in polynomial delay and polynomial working space. Between consecutive leaves (also before the first and after the last) the traversal ascends and descends at most twice the height, because any entered subtree contains an output. A stack of polynomial-size frames suffices. Polynomially many unsuccessful feasibility tests per child operation are allowed.

First enumerate integer partitions of n by the decreasing-parts recursion (remaining sum s, previous cap c). At a nonzero s choose any next part from 1 through min(s,c). All branches extend by adding ones. Each step reduces s; every partition is produced exactly once. Compute the multiplicities and, if needed, a_j using gcd/lcm. The latter integers have at most O(n log(n+1)) bits because L divides the product of the lengths. No expanded traces are needed.

For a fixed partition process occupied j in decreasing order, choosing A_j of size j m_j from the remaining labels. Every such choice is feasible. A fixed-size subset can be produced by increasing-index prefixes, choosing the next index only when enough positions remain. Similarly permutations can be produced by repeatedly choosing an unused label. Their trees have polynomial height, at most n children per node, and no dead prefixes. The following group-local choices then give exactly the canonical objects above.

* BP: choose the first column as an m_j-subset, sort it, then choose a permutation of the remaining (j-1)m_j labels to fill the remaining row slots in a fixed order.
* BP^0: repeatedly choose m_j-subsets from the remaining labels for the ordered columns, sorting each column.
* BP^star: select a column index h in 0,...,a_j-1 for z_j. Choose m_j-1 companions for z_j from A_j minus {z_j}; place that column at h. Fill the other j-1 columns in order by choosing m_j-subsets from the remaining labels. Sorting each column makes the representative explicit. There is no rejecting branch. This is equivalent to the source's minimum-label condition, with the distinguished column chosen upfront.

The source's own deadline version of the BP^star recursion is also safe: before the last allowed column every subset choice either places z_j or leaves an available allowed column; at that last column force z_j if not yet placed. Thereafter there is no restriction. Thus with streaming combination, permutation and partition iterators the source algorithms themselves have the claimed delay, not merely their output relations.

Combine all these search stages in one tree. Each stage adds at most O(n) label choices, and even a crude bound O(n^2) on total depth suffices. Every node has a completion. Storing explicit label sets, partial arrays and polynomial-bit arithmetic uses polynomial space and every child operation costs polynomial bit time. The tree principle proves Theorem 1, including first output, final exhaustion and no duplicate. The input n=0, if admitted, has the empty schedule with period 1 by convention.

## 4. Prescribed period

Write L=product_{i=1}^k q_i, where q_i=p_i^{e_i} are the distinct maximal prime powers. For L>=1 this factorization is obtainable in poly(n,log L) time for feasible instances: trial divide by integers from 2 through n, taking the full exponent each time. If an unfactored residual remains or some q_i>n, no schedule on n labels has period L. (For L=1 the list is empty.) This is not a general integer-factorization oracle.

Suppose a decreasing partition prefix has used only divisors of L, its lcm is b, its remaining sum is s and its next part is capped by c. Let I={i:q_i does not divide b}. Then a completion of exact period L exists **if and only if**

    q_i <= c for all i in I, and sum_{i in I} q_i <= s.

Necessity: every missing q_i must divide at least one future length. Assign each missing prime power to one such length. For any length d the product of the distinct assigned q_i divides d, and a product of two or more integers >=2 is at least their sum (inductively xy>=x+y for x,y>=2). Hence d is at least the sum assigned to it, and every assigned q_i is <=c. Summing yields the inequality. Sufficiency: choose one part q_i per missing index and fill the remaining sum with ones, then sort. Every part divides L, is <=c and their combined lcm with b equals L. This includes s=0 and the empty missing set.

Use this predicate at the root and after each prospective part choice, iterating only d<=min(c,s) dividing L. There are at most n tested choices per node, and only feasible children are entered. The same tree lemma yields polynomial delay and polynomial-space exhaustion including an impossible input. This improves on filtering the unrestricted enumeration, which can create arbitrarily long gaps.

## 5. Exact counting, ranking and sampling

For BP and BP^0 unrestricted, let C_j(s) count canonical schedules on a fixed set of s labels using lengths at most j. Put C_0(0)=1 and C_0(s>0)=0. For a chosen multiplicity m of length j, the local number of choices on the selected jm labels is
A_j(m)=(jm)!/m! for BP and (jm)!/(m!)^j for BP^0. Thus

    C_j(s) = sum_{0<=m<=floor(s/j)} binom(s,jm) A_j(m) C_{j-1}(s-jm).

There are O(n^2) states and O(n) terms per state. Counts are bounded by n! 2^n (encode a permutation and cuts), hence polynomial bit length. This proves polynomial-time exact total counts, not only enumeration. For rank/unrank use increasing order of m, then lexicographic subsets and the canonical local slot choices, then recurse. At each stage the number of completions is independent of the actual chosen labels; divide the requested rank into blocks of the known sizes and use standard combination/permutation ranking, obtainable by counting completions of increasing-index or unused-label prefixes with binomial/factorial arithmetic. This proves inverse bijections with the integer interval [0,C_n(n)).

For a fixed multiplicity profile the same method applies to all three families: for the cyclic-shift family the local number on A_j is

    A_j^star(m)=a_j * binom(jm-1,m-1) * ((j-1)m)!/(m!)^{j-1}
               =(a_j/j) * (jm)!/(m!)^j,

for m>0. Choose h, companions, and the remaining labeled columns as in §3. Every intermediate completion count depends only on cardinalities; mixed radix rank/unrank is polynomial. The product a_j/j telescopes to 1/L.

For prescribed L, track a mask S of the maximal prime powers already attained. For each candidate length d<=n dividing L, let K(d)={i:q_i divides d}. A positive multiplicity of d adds K(d). Use a descending-length DP for (j,s,S), with terminal count 1 exactly when s=0 and S is the full mask. At each stage choose m, require j|L when m>0, multiply by binom(s,jm) A_j(m), and recurse with j-1, s-jm and S union K(j) (or unchanged if m=0). This computes the exact BP or BP^0 count, using O(2^k n^2) states. For BP^star every orbit has exactly L elements in BP^0: a nonzero shift fixing the ordered columns would fix each label's residue, so every occupied length divides it. Divide the BP^0 count by L to obtain the exact count.

For ranking/unranking the fixed-period BP^star family, first rank length multiplicity profiles in decreasing-size lexicographic order, with each profile weighted by its number of BP^0 representatives. The BP^0 DP above permits such weighted unranking: during profile selection keep the cumulative product of earlier local counts (including choices of actual label subsets but not selecting them yet). For each possible m the number of global representatives with this profile prefix is that cumulative product times the proposed local count times the DP tail. These block counts are divisible by L whenever nonzero, because the period is fixed and shifts preserve each profile prefix. Divide each block by L; pick the next profile entry by the resulting counts and carry the relative rank. When a full profile is chosen use the fixed-profile BP^star unranking described above. Ranking reverses these operations; BP and BP^0 can use the same two-stage method without division. This uses the DP plus polynomial overhead. No enumeration of L phases is needed.

Exact uniform sampling follows by drawing an integer uniformly in the appropriate nonempty rank interval (rejection from the next power of two gives expected fewer than two attempts) and unranking. For an empty fixed-period family report emptiness. These are expected polynomial extra random-bit operations; no deterministic bound on a fair-bit sampler for arbitrary interval size is asserted. Unrestricted BP^star total counting/unranking is not claimed to be polynomial here.

## 6. Reproduction and status

The independent finite diagnostic [schedule-delay-agent42.js](../sims/schedule-delay-agent42.js) enumerates all three compact families through n=7, checks exact equality against a permutation-and-cuts exhaustive raw oracle through n=6 and independently expands traces only at those tiny sizes. It compares every feasible prescribed period with the corresponding unrestricted subset and checks impossible periods. Results (n, BP, BP^0, BP^star):
1: 1,1,1; 2: 3,3,2; 3: 13,13,6; 4: 73,67,24; 5: 501,471,120; 6: 4051,3591,795; 7: 37633,33573,5565. All checks passed in the author runtime. The script uses small safe integers solely for this finite diagnostic; the theorem uses arbitrary-precision arithmetic. The analytic proofs are the basis of the unbounded result.

The original 2023 source explicitly asks which EnumP subclasses contain its three algorithms and suggests DelayP without a proof; the 2025 source repeats the subclass question. The complete affirmative classification above is an internally verified answer to this unnumbered original, distinct from BP-Identity Open Problem 8. The prescribed-period and ranking results are additional companions, not additional original counts. Source evidence and scoped priority are in [source-and-priority.md](../resources/source-and-priority.md). Independent A28 and B26 reviews, with supplementary A46 acceptance, cover the full original and the stated companions; their source and dated bounded priority assessments support one original-problem promotion.
