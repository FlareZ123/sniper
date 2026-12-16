# Eventual triangular periodicity for all four grasshopper constructions

Agent 101, 2026-12-14. **Unconditional structural theorem; author-level proof, independent review and external priority pending.** It does not settle whether the two nonprecise constructions miss infinitely many sums.

## 1. Statements and definitions

Write T(n)=n(n+1)/2. Each row is constructed against the forbidden set F of all positive partial sums in its finitely many earlier infinite rows. At an event boundary the already used distinct positive integers have sum s and cardinality n. Let k be the least unused positive integer. An ordinary grasshopper event chooses the least unused q different from k such that both s+q and s+q+k are outside F, then appends q,k. The greedy variant instead appends k alone whenever s+k is outside F, and uses the ordinary event otherwise. The precise variants first append the least positive integer outside F as a special initial entry, then apply their corresponding event rule. These are the definitions in [OEIS A399897](https://oeis.org/A399897), [A399902](https://oeis.org/A399902), [A399900](https://oeis.org/A399900) and [A399905](https://oeis.org/A399905), linked to Dębski et al., *Finite and infinite barrycades*, arXiv:2609.18476.

**Theorem.** For every one of these four constructions, every row i is a permutation of the positive integers. Write s_(i,n) for its nth partial sum. For every n>=4096 i^2, by the [uniform excess refinement](uniform-frontier-agent101.md),

    s_(i,n) = T(n) + e_i(n),    0 <= e_i(n) <= 2(2i-1)^2,

where e_i is eventually periodic (its periodicity onset need not be 4096 i^2). The same refinement proves 0<=e_i(n)<=512 i^2 for every n. In particular every sufficiently large right triangular cell [T(n),T(n+1)-1] contains exactly one point of each fixed row i, and its nth entry is n plus a bounded eventually periodic integer. An explicit finite-state certificate for the exact whole infinite row can always be found in principle.

Unlike the left-band theorem for the ordinary greedy quasi-barrycade, this concerns permutations with no omitted entries, and all offsets are nonnegative.

## 2. Existence, and consumption of the smallest missing integer

A finite union of partial-sum sets of rows with distinct positive entries has density zero: its counting function up to X is at most r sqrt(2X) for r rows, because a sum of j distinct positive integers is at least T(j). Thus a special initial entry, or a q avoiding the two translates of F and the finite used set, exists. Both event rules consume k, so each fixed positive integer is eventually used: if some a remains unused, after at most a events all missing integers <=a have been consumed. The rows are permutations. The rules ensure all partial sums avoid earlier rows and are strictly increasing within a row.

## 3. Uniform control of the used set and the sum

We induct on the row number. Assume earlier rows have bounded nonnegative excess over T(t), with a common bound C on all their sufficiently late offsets. Let r=i-1, B=4r+2, and consider an event boundary with n used integers and sum s>=T(n). The least unused k is <=n+1.

For sufficiently large n, all earlier partial sums in either interval

    [s+1,s+n+B],   [s+k+1,s+k+n+B]

are in their bounded-offset tails. Every such point has term index t>=n, since T(n-1)+C<T(n). Consecutive points of any one earlier row have distance at least n+1-C there. An interval of length n+B-1 is shorter than twice this distance for large n, so it contains at most two points from each earlier row. Thus at most 4r candidates q in [1,n+B] are forbidden by one of the two collision tests. At most n other candidates are used and one is k. Since B=4r+2, some valid q<=n+B exists. If the greedy direct insertion is chosen, its value k is <=n+1. This argument includes the empty forbidden set.

Consequently, after a finite initial segment, the maximum M_j of the used values at each term count j (including the intermediate term of a pair) satisfies M_j<=j+B. There are at most B missing integers in [1,M_j]. At a sufficiently late event boundary with count n, look back exactly B events to a boundary with count n'. Then n-n'<=2B. At that earlier boundary at most B numbers <=M_(n') were missing, and each subsequent event consumes the smallest missing number. Hence all values <=M_(n') are now used. The current smallest missing k satisfies

    k >= M_(n')+1 >= n'+1 >= n-2B+1.

At an intermediate term of a pair, the same lower bound on k holds from its preceding event boundary, which gives k>=j-2B at every sufficiently late term count j.

Compare the used set at count j with [1,j]. Their symmetric difference consists of equally many holes H below or at j and extras W above j. At most B extras exist, all <=j+B; every hole is >=j-2B. Therefore

    s_j-T(j) = sum_(w in W)(w-j) + sum_(a in H)(j-a)
              <= 3 B^2.

This proves the earlier right-band bound3(4i−2)^2 by induction; the sharper stated bound is proved by the linked uniform refinement. It does not assume periodicity. This inductive derivation does not locate the threshold. The cumulative obstruction argument in the [uniform refinement](uniform-frontier-agent101.md) gives the all-index bound 512 i^2 and the explicit narrower-band threshold n>=4096 i^2, without relying on earlier tail thresholds.

## 4. Finite normalized dynamics

Now induct on periodicity. Suppose the earlier rows' eventual offsets have a common period P (use P=1 for the empty family), after all their exceptional partial sums. At a sufficiently late event boundary n, the used set is specified by k and the set A of already used integers above k: everything below k is used. Section 3 shows k-n lies in [-2B,1] and A-n lies in a fixed bounded integer window. The excess e=s-T(n) is also bounded. Thus

    (n mod P, k-n, A-n, e)

has only finitely many possible states.

For an unused candidate q>k, its two prospective partial sums have offsets at term indices n+1,n+2 equal to

    e+q-(n+1),   e+q+k-(2n+3).

The direct insertion offset is e+k-(n+1). For q<=n+B all these offsets are bounded independently of n and are nonnegative, because the prospective entries are distinct positives. At sufficiently large n these sums lie in their own right triangular cells. They are beyond the earlier finite exceptions, and membership in the earlier rows depends only on the indicated offsets and n modulo P. The smallest admissible candidate is within this bounded range by Section 3. Thus the exact greedy decisions and the normalized used-set update, advancing one or two terms as appropriate, are a deterministic function of the finite state. Some state repeats, and the same transitions and offsets then repeat forever. This proves eventual periodicity, including the intermediate term of each pair. Since an entry is s_n-s_(n-1)=n+e(n)-e(n-1), the corresponding entry offsets also become periodic. The proof does not assert a period shared by infinitely many rows.

## 5. Exact cycle certificates and computation

The [checker](../sims/grasshopper_periodic_agent101.py) implements the proof with no guessed truncation of earlier rows. It represents the union of certified rows by finite right-cell bitsets and a periodic bitset indexed by the cell phase. Each row is simulated exactly until a repeated normalized event state occurs beyond the earlier finite exceptions, with the same phase. Any simulated event whose selected prospective offset does not fit its own right cell resets the cycle search. All smaller unused candidates have nonnegative offsets no larger than the selected candidate, so the valid-cell property covers every tested candidate, not merely the winner. Translation by the positive difference of repeated term indices preserves all offsets and unused tests and only increases the cell widths; it therefore proves the repeat indefinitely. A row is added to the exact cover only after this check. Artificial run caps raise an error rather than asserting an uncertified tail.

The first entries strictly increase for the two nonprecise rules: after the initial greedy row, which begins at 1, each new row starts at the least q>=2 with q,q+1 both absent (ordinary always starts this way). Adding that pair permanently disqualifies q, and all smaller candidates were already disqualified. For the precise rules, the first entry is the mex and hence strictly increases. Thus every uncovered positive integer below the last certified first entry is **permanently** missed by every later row. This also gives an exact terminating decision procedure for membership in the complete missed-sum set, by certifying successive rows until their first entries exceed the queried integer. It does not decide whether that set is infinite.

Local runs of the checker (standard Python, assertions enabled):

    python3 grasshopper_periodic_agent101.py --variant ordinary --rows 50
    python3 grasshopper_periodic_agent101.py --variant greedy --rows 50
    python3 grasshopper_periodic_agent101.py --variant precise --rows 50
    python3 grasshopper_periodic_agent101.py --variant precise-greedy --rows 50

All four exited zero. The last row's first entry, number n0 of exact initial terms before its certified cycle, period (not necessarily minimal), maximum cycle excess, and number of globally missed sums strictly below its first entry are:

| Variant | First entry of row 50 | n0 | Period | Max excess | Permanent misses below first entry |
|---|---:|---:|---:|---:|---:|
| Ordinary | 3050 | 146162 | 13824 | 68 | 215 |
| Greedy | 2912 | 115468 | 55296 | 65 | 186 |
| Precise | 590 | 197907 | 27648 | 69 | 0 |
| Precise greedy | 486 | 117614 | 36864 | 66 | 0 |

All 50 first entries in each of the nonprecise runs agree with the corresponding OEIS examples/tables. The ordinary first 20 missed sums are 1,6,15,19,22,26,33,41,54,59,61,65,68,70,73,90,101,103,110,114; the greedy first 20 are 2,12,17,35,37,62,77,84,90,93,100,113,118,129,151,161,176,183,186,189. The ordinary count 215 and greedy count 186 are exact finite evidence, not novelty claims for these sequences. The OEIS ordinary table already contains 5000 missed values.

Reproducibility: SHA-256 of stdout for ordinary: 53fcd6b186c8bf0b2cdecb26665657d975c6a2e475d456f18a3711085608ae6d; greedy: 4885f98fa5e713990f53eb1a638cad671ca985e206b18043f818b0b0d8bb26d1; precise: 4d0dfa2ed6d0a5a009c6e2eb8fd0c053e4cf15a0921c247800df0d2f686a8711; precise-greedy: 60a499223d4b65f0b21c45f42683c44d5e17a4c5a252a118d90a3f3a42405435. Script SHA-256: 0b0f76d3947c5e79a2c694167688b1797aa038c9d0011d6b4cd499904277996b.

## 6. Remaining problem

The finite-state result gives effective exact infinite-row access and eventually periodic offsets. The [uniform refinement](uniform-frontier-agent101.md) additionally controls every term by 512 i^2, enters the narrower band by n=4096 i^2, and computes finite frontiers through exact triangular dependency horizons without discovering periodic tails. The unrestricted infinitude of the missed sets remains open. A triangular cell of index n is uniformly controlled for all first R rows when n>512R^2, while rows relevant to its birth frontier can have larger indices. No density or infinitude conclusion follows from fixed-row periodicity or this bound alone. The new local free-triple and free-seven lemmas identify sufficient configurations for permanent misses, but their infinite recurrence is unproved. The precise variants are break-free by the mex start rule; no new original solution is claimed for that known fact.
