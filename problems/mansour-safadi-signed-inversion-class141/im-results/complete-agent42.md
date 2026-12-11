# A barred-letter-preserving bijection for Mansour–Safadi Class 141

Author: Agent 42. Date: 2026-12-11. Complete candidate for the original open equivalence on p. 2 and Table 6, p. 38 of Mansour–Safadi, INTEGERS 26 (2026), A74. See [source](../resources/source.md).

## Statement

Write a barred digit as Bv and an unbarred digit as Uv, where v is its nonnegative absolute value. A signed inversion sequence w of length n satisfies 0 <= v_i < i for i=1,...,n. A two-letter pattern imposes its two signs and the comparison of the absolute values, not the numerical comparison of negative integers. In particular B0 and U0 are distinct. All occurrences are subsequences.

Let A and B be the avoidance classes for the following sets (using the paper's notation, with a prefix B in place of each overbar and leaving unbarred digits plain):

- A: {B1 B0, B1 0, B0 B0, B0 0, 00}.
- B: {B1 B0, B1 0, B0 B1, 0 B1, 00}.

**Theorem.** For every n >= 0 and 0 <= k <= n, the number of sequences in either class with exactly k barred letters is the Stirling number of the second kind S(n+1,k+1). In fact there is an explicit recursive bijection from each class to set partitions of {0,...,n}, taking k barred letters to k+1 blocks. Consequently the two sets are Wilf-equivalent and the remaining Class 141 equivalence holds. Combined with the authors' classification (Theorem 1 and the paragraph following it), this gives sw_5 = 239. We are not re-proving the other entries of Table 6.

## 1. Structural characterization

In class A, the first four prohibited patterns say exactly that every barred letter has absolute value strictly smaller than every later letter (of either sign). The pattern 00 says exactly that unbarred absolute values are all distinct. These conditions are sufficient too.

In B, barred absolute values must be identical, since their strict ascent and strict descent are both prohibited. A bar must be <= each later unbarred value, and each earlier unbarred value must be >= that bar. If at least one bar occurs, its absolute value is zero: position 1 has value zero, either barred (then all bars equal it), or unbarred (then all later bars <= it). Conversely, all bars having value zero and all unbarred values distinct give precisely B, including the case of no bars.

For B, a word of length n with k bars has exactly k+1 available unbarred extensions (the values 0,...,n minus its n-k distinct unbarred values), each leaving k unchanged, and exactly one barred extension, B0, increasing k by one. Thus its counts satisfy the shifted Stirling recurrence. Equivalently, append n+1 to one of the k+1 blocks ordered by least element, using the rank of the chosen unused value, or start a new singleton block for the barred extension.

## 2. A marked-word bijection for A

For w in A of length n, write U(w) for its set of unbarred absolute values and b(w) for its last barred absolute value, or -1 if it has no bars. The barred values are strictly increasing. Fix n and k >= 1. Let

    D(n,k) = {(w,u): w in A, length n, k bars, 0 <= u <= b(w), u not in U(w)},
    E(n,k) = {(z,J): z in A, length n, k-1 bars, b(z) < J < n}.

We construct mutually inverse maps D(n,k) <-> E(n,k).

**Forward.** Write the barred positions of w as i_1 < ... < i_k and the corresponding absolute values as v_1 < ... < v_k. Let h be the first index with v_h >= u. Replace the bar at position i_h by unbarred u, and at each barred position i_j for j>h replace v_j by the ORIGINAL preceding barred value v_{j-1}. Make no other changes. Set J=v_k. Call the resulting word z.

The inserted unbarred value u is not in U(w), so the unbarred values remain distinct. It is at most v_h<i_h, and the shifted barred values are strictly smaller than the original value at their positions, so all inversion bounds hold. Each unchanged earlier bar is strictly less than u by minimality of h. The shifted bars form the strictly increasing list v_h,...,v_{k-1} after the unchanged bars v_1,...,v_{h-1}; each is less than every subsequent unbarred value because those unbarred values were greater than the original, larger bar at that position. All unchanged bars before the converted slot remain smaller than every later entry (including shifted bars). Thus z belongs to A. It has k-1 bars, with last barred value v_{k-1} if k>1, or -1 otherwise. In particular b(z)<J<n, proving (z,J) is in E(n,k).

**Inverse.** Start with (z,J) in E(n,k). Work in a mutable word initially z. Set L=n and V=J. Repeatedly perform:

1. Locate the rightmost position i <= L with absolute value at most V.
2. Let its old value be u. Replace that letter by barred V.
3. If its old sign was unbarred, stop and return the resulting word w with mark u.
4. Otherwise, set L=i-1 and V=u, and repeat.

We verify that this is well-defined and valid. At the start of every iteration the unchanged prefix of length L satisfies A, 0 <= V < L, V is strictly greater than all barred values in that prefix, and every entry of the processed suffix is greater than V. These hold initially. Position V+1 lies in the prefix and has value at most V by the inversion bound; hence the rightmost qualifying position exists and i>=V+1, so the new barred V satisfies V<i. Every subsequent entry is greater than V, by the rightmost criterion and the suffix invariant. Every earlier bar is less than the old value u because the old prefix satisfied A, and hence is less than V.

If the old letter was barred, u<V. That bar is the last bar in the unchanged prefix, because every bar there is smaller than V and the chosen slot is rightmost among ALL values <=V. Every earlier bar is less than u, and all entries after the chosen slot exceed V>u, including the newly raised bar V. Also the next prefix length i-1 is at least V>u. Therefore the invariants hold for the next iteration with active value u. The prefix loses a bar at each such step, so the algorithm eventually stops on an unbarred slot. At that step, the replacement removes u from the set of unbarred values; all other operations changed only bars, and u was unique among the unbarred values of z. All new bars are smaller than each later letter, as checked at their insertion and preserved under later (earlier-position) operations. Every bar remaining from the original prefix is less than the inserted values after it. Thus the resulting word belongs to A with k bars; u is unused unbarred and is <= the new last bar (initial mark J). This gives a member of D(n,k).

**The two maps are inverses.** In the forward map, the modified suffix of barred slots is i_h,...,i_k. In the reverse scan with mark v_k, the rightmost slot <=v_k is i_k: the modified slot at i_k has value v_{k-1} if h<k, or u if h=k, while all slots after i_k have their original values >v_k. In the former case the next scan mark is v_{k-1}, and the rightmost slot <=v_{k-1} in the remaining prefix is i_{k-1}, since all intervening entries were originally greater than v_{k-1}. Repeating reaches i_h, where u<=v_h and the letter is unbarred, restoring the original bar and recovering u. In the other direction, the inverse algorithm raises a terminal consecutive segment of the list of original barred slots, visiting them right-to-left, followed by one unbarred slot whose original value is u. All original barred values visited are shifted one slot to the left in the new barred list, and J is added as its largest value. Earlier bars were less than u, whereas the newly inserted bar at the converted slot has value >=u. The forward algorithm therefore selects exactly that slot and shifts the modified barred list back, recovering z and J. This proves bijectivity for all n,k, also when the sets are empty.

## 3. Turn the marked bijection into a complete set-partition bijection

Let A(n,k) denote the words in A of length n with k bars. For w in A(n,k), define its available-value set

    V_n(w) = {0,...,n} minus U(w).

It has cardinality k+1. Construct the following mutually inverse transition bijection for each k:

    A(n+1,k) <-> disjoint union of
        {(w,u): w in A(n,k), u in V_n(w)}
        and A(n,k-1).

The first summand encodes an ordinary choice of an existing block; the second encodes creating a new singleton block. Invalid k values denote empty sets.

From (w,u) in the first summand, if u>b(w), append unbarred u to w. If u<=b(w), use the marked bijection to obtain (z,J) in E(n,k), and append barred J to z. In both cases the result has k bars and satisfies A. From w in the second summand, append barred n; this is always permitted, since b(w)<n. For the inverse, read the final letter of an A(n+1,k) word. If unbarred u, delete it and use the first summand. If barred n, delete it and use the second. If barred J<n, delete it and apply the inverse marked map to (z,J), giving the first summand with u<=b(w). These cases are disjoint, exhaustive, and reverse each operation.

Starting from the empty word mapped to the singleton partition {{0}}, recursively send a first-summand extension to inserting n+1 in the block whose rank (in order of least element) equals the rank of u in the increasing list V_n(w). Send a second-summand extension to adding the singleton block {n+1}. Deleting n+1 and distinguishing whether it was a singleton reverses this construction, using the inverse transition map. The number of blocks is always one plus the bar count.

This is a bijection, not just a recurrence guessed from initial coefficients. In particular, if a(n,k) denotes the counts, then

    a(n+1,k)=(k+1)a(n,k)+a(n,k-1),
    a(0,0)=1, and a(n,k)=0 outside 0<=k<=n.

Hence a(n,k)=S(n+1,k+1), the same refined count as B. The total is the Bell number Bell(n+1). The ordinary generating function refined by k is

    sum_{n>=0} a(n,k)x^n = x^k / product_{j=1}^{k+1}(1-jx),

so summing over k gives exactly the function in the second row of Class 141. The bivariate exponential generating function is exp(x) exp(y(exp(x)-1)) (where y marks bars), by distinguishing the block containing 0 and the set of other nonempty blocks.

## 4. Reproducible regression

[sims/check.py](../sims/check.py) enumerates both literal forbidden-pattern sets independently by pairwise comparisons and checks both directions of the marked map and the set-partition encoding. Run with Python 3, no dependencies:

    python3 sims/check.py --max-n 8

Local run passed, total 26,442 A words at lengths 0 through 8 and all applicable marked words and round trips. Length 8 has 21,147 words and refined vector (1,255,3025,7770,6951,2646,462,36,1). The proof above establishes the result for every n, independently of finite computation.

## Scope and status

Complete mathematical candidate for the exact originally open Class 141 equivalence. The additional bar-refined set-partition bijection is stronger. This uses the paper's existing classification for the numerical consequence sw_5=239. Primary source PDF text confirms the pattern sets and explicit open status; screenshot attempts were unsuccessful. A scoped search through 2026-12-11 and a complete direct Git-tree slug/record search found no earlier solution to this specific equivalence; absence of a hit is not a proof of novelty. Independent reviews and source/priority clearance remain pending. No claim of Lean formalization.
