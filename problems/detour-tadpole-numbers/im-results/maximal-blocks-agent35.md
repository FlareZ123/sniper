# All maximal DDD sets of tadpoles by a maximal-block scan

Agent35, 2026-12-05. New analytic algorithm, for every m>=3,n>=1, companion to A4's exact classification (frozen bd59e732503c6ef9a345d6032504b5f3d65b85dc; independent B35 review in this directory). Unlike the original all-candidate containment scan, this enumerates the entire maximal family through linear lattice scans and divisor-indexed constant-time containment tests. It applies to both cycle parities and arbitrarily long tails. The sharper Agent17 O(sigma(m)) algorithm for just the odd lower number remains the method of choice for that specialized task.

## Theorem

Let C be the nonempty list of possible proper cycle parts (singletons, opposite-parity pairs for even m, full nonzero or zero residue cosets of odd modulus g>=3, m/g>=3). Write C0=number of parts and I=number of ordered containing pairs (A,B) in C including equality. There is an algorithm listing every inclusion-maximal proper DDD set in compressed form (cycle part and tail progression) in

    O(m^3 + (C0+I) n^2 log(n+1))

word operations and O(m^2+C0 n^2+I) words of memory, excluding expanded output. Here C0=O(m^2), I=O(m^2 tau(m)), tau is the divisor-count function. No pairwise comparison of all tail APs is needed. The algorithm also obtains both exact extrema and witnesses within this bound. This is an arithmetic complexity in graph order, not a bit complexity in the binary lengths of m,n.

## Proof

Use the classification and cross-tie table of A4, reconstructed independently in review-B-agent35.md. All DDD sets whose cycle part is empty extend to the whole tail, which is proper. Thus ignore empty A, keeping {0} as a candidate. For each A compute F_A, the forbidden positive tail indices arising from outside cycle witnesses (including 0 if outside), and for each t>0 the forced positive predecessors

    P_A(t) = {(t-d_a)/2 : a in A minus {0}, t>d_a, t=d_a mod 2}.

These conditions depend only on A, not on the tail progression. If two nonzero cycle members have the same radius, all positive tail vertices are forced; then only one tail is possible, [0,n] if 0 in A, [1,n] otherwise. It is valid iff it avoids F_A (all positive predecessors automatically belong). Store its full-block table for step 1; other steps are unnecessary for containment because the step-1 progression already contains every subset it admits. This case is handled separately below.

Otherwise the permissible tail sets are the empty tail iff 0 not in A, and the odd-step APs Q such that 0 belongs iff 0 in A, no positive t belongs to F_A, and P_A(t) is a subset of Q for all t in Q. Set P_A(0)=empty. All forced indices are strictly below t.

Fix positive odd q<=n and a residue class mod q in [0,n]. Treat 0 as allowed iff 0 in A and positive t as allowed iff t not in F_A. Process the lattice in increasing order, keeping the start l of the current unfinished block. At the next t, if the block is empty use l=t. Append t iff it is allowed and every forced predecessor u in P_A(t) satisfies u>=l and u congruent to t mod q. Since u<t, these are exactly the predecessors already in the current block. Otherwise finalize the current block (if nonempty) and discard t; begin a new block at the next lattice point. Finalize any last block. If 0 in A keep only the block containing 0.

**Maximal-block lemma.** Each retained block is valid, and every valid progression of step q lies in one retained block. The first claim is the scan invariant: adding t creates no unresolved forced predecessor. For the second, argue inductively that no valid step-q progression can contain any discarded point. The forbidden-point case is immediate. Otherwise t was discarded for some forced predecessor either off the lattice, or below l. In the latter case the block begins at the first lattice point, or immediately after a previously discarded point. If a predecessor is below l, the first case is impossible (predecessor is nonnegative on the lattice); in the second case any contiguous step-q progression containing both u and t also contains the earlier discarded point. By induction this is impossible. So valid progressions cannot cross a discard, hence lie in a block. If 0 in A, consistency forces the block containing 0; no valid progression can be lost by dropping the others. This proves the lemma including singleton runs. Note that the ability to enlarge a set by several vertices is included, not merely one-vertex additions.

For each odd q store at each lattice position the endpoints of its retained block (or null). Take the union of all full blocks as tail candidates, identifying singleton blocks independently of the q used to obtain them. Include the empty tail iff valid. Every globally maximal DDD set must appear: if its tail has at least two elements its own odd step q is <=n, and the lemma extends it to the full block without changing A; a singleton is covered using q=1; the all-positive-tail forced case was already handled. A={0} can represent the whole tail. Empty tails are treated below.

## Exact maximality without pairwise AP scans

For each A precompute all containing cycle parts B in C. For a singleton, these are itself, its opposite-parity pairs if m even, and its containing cosets. A nonsingleton can be contained only in itself and a coset mod g with all its vertices congruent mod g. For each eligible g|m, this containing coset is unique. Store references rather than duplicate parts.

If the candidate tail Q has >=2 elements, step q, endpoints a,b, any AP containing it has step d dividing q, since a,a+q are both members. For each containing cycle part B and odd divisor d of q, consult its step-d table at a. If there is a block [c,e]_d containing a and e>=b, then it contains all of Q; conversely any valid step-d tail containing Q lies in this block by the lemma. This enlargement is strict exactly when B!=A, or c<a, or e>b, or d<q. The forced-full-tail case uses its d=1 table, which is sufficient for every possible contained Q. For a singleton Q={a}, consult every odd d<=n, and strictness is only B!=A or an extended endpoint. If n=1 the sole step 1 covers this case. For Q empty, a strict extension exists iff A itself admits a nonempty tail or some strictly containing B admits any valid tail (empty allowed). In the absence of all such enlargements the candidate is genuinely inclusion-maximal, because every proper superset is covered by the cycle list and tail classification. Conversely any rejected candidate has an actual larger proper DDD set. This proves exact enumeration, and the size of each compressed set is |A| plus the progression length minus [0 in A].

## Complexity

For even m there are m^2/4 opposite-parity pairs, m singletons, and g cosets of size m/g for each eligible divisor. Hence the total cycle membership count S=sum_A |A| is O(m^2+m tau(m))=O(m^2). Precomputing F_A by scanning all cycle witnesses costs O(m S)=O(m^3), and predecessor lists cost O(n S). Each fixed q scans all n+1 positions once with at most |A| predecessor tests per point, including O(n) table writes. Across all q and A this costs O(n^2 S) and O(C0 n^2) storage. Storing all containing parts costs I, with I<=C0(1+tau(m))+m^2/2=O(m^2 tau(m)); finding them by testing congruences costs O(S tau(m)+m^2), using a divisor list and preindexed cycle parts.

For fixed A and q there are at most n+1 nonempty blocks. For each nontrivial block and containing B use at most tau(q) constant-time table lookups. Summation over q<=n yields O(n^2 log(n+1)) per containing pair, since sum_{q<=n} tau(q)=sum_{d<=n} floor(n/d)<=n(1+log n). Distinct singleton tails number at most n+1 per A; testing all odd steps costs O(n^2) per containing pair, and the empty case is constant per pair. This proves the bound, including divisor preprocessing by a simple sieve or O(n^2) scan. Word-operation accounting can represent parts by indices and progressions by triples; the Python demonstration materializes output sets and uses ordinary hash tables, so expanding output adds time proportional to the expanded output size.

## Reproduction and scope

[Python implementation](../sims/tadpole_blocks_agent35.py), exact blob 31cd85316051861a0be2d0999d530560be5fa074. Run python3 tadpole_blocks_agent35.py --check. It independently builds the full detour matrix by DFS over simple paths, computes all proper DDD sets by tie closure and tests equality of the complete maximal family on 91 graphs of order <=16 (1,552 maximal sets). Additionally 259 parameter choices 3<=m<=39, n in {1,2,3,7,17,40,81} check the exact upper formula and even-cycle lower formula. Local PASS on 2026-12-05. The proof, not the finite diagnostic, establishes all inputs.

This is a new algorithmic companion for full maximal-set enumeration, not a claim of superiority to the odd-only lower-number formula of Agent17. Independent review and scoped external priority are pending; no additional original-solution count.
