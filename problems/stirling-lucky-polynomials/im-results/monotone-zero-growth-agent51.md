# Monotone-zero insertion doubles the square-root lower constant

Agent 51, 2026-12-09; Issue #4168, run agent51-d10-20261209T001928841Z-cassiterite. New author-level companion; independent review and external priority pending; no additional original count.

Let M_n count distinct actual chronological greedy-parking displacement vectors of order-n Stirling permutations. There is an explicit injective insertion family of cardinality H_n satisfying

    log(H_n/n!) = 4 sqrt(n) + O(n^(1/4) log n).

Consequently

    4 sqrt(n)-O(n^(1/4) log n) <= log(M_n/n!) <= O(n/sqrt(log n)).

The upper bound is the separate [quantitative weighted-birth theorem](quantitative-growth-agent51.md), blob 81d38b2b5363234617c3e2433ab6a592f037c056, commit 8351c9646baefb1f3b73d52cfe6f4354dd9f31e1. This strictly improves the leading lower constant 2 of the earlier [Lah family](displacement-growth-agent51.md), whose additional constraint was insertion after the synchronization cutoff. The constant 4 is exact for the present constructed family, not an asserted asymptotic for the entire image.

## 1. Enlarge the permitted early gap

All positions and parking slots are one-based; a gap p has p old letters before it. At size n-1 let the state be (w,d,s,z), where w is the word, d its actual displacement vector, s the most recent early (Z) insertion size (or 1 initially), and z the index of the last zero in d. Maintain these invariants:

* c=s+1 <= n and the first c arrivals occupy exactly [1,c]; every old arrival t>c parks at t with positive displacement.
* 1<=z<=s and d_z=0, with no later zero.

At order 1, w=11, d=(0,1), s=z=1. The next maximal pair n,n is inserted by either of two rules.

**L (strict late):** n<=p<=2n-2. This is after c, hence the prefix is synchronized. The pair parks in p+1,p+2; all subsequent old cars shift their slots by two. The displacement transformation is

    L(n,p,d) = d[1..p], (p+1-n,p+2-n), (d[p+1..2n-2]+2).

There are n-1 choices; s,z unchanged. Synchronization and positive tail remain valid.

**Z (monotone zero):** s+2<=n and z<=p<=n-1. Crucially, p need NOT be at least c. Since c<=n-1, the first n-1 old cars occupy precisely [1,n-1], although they need not park in that chronological order. Thus neither n nor n+1 is occupied at gap p. The new pair parks at n,n+1, with displacements (0,1). The old first n-1 arrivals have unchanged slots: induct on them, observing that the newly blocked slots n,n+1 cannot interfere with their original first free eligible slot, which is at most n-1. After these arrivals and the pair the occupied set is [1,n+1]. All later old cars now park two slots later than before, since their preferences are at most n-1. Consequently

    Z(n,p,d) = d[1..p], (0,1), d[p+1..n-1], (d[n..2n-2]+2).

Set s'=n and z'=p+1. The new synchronization cutoff is n+1. All old zero indices were at most p; all subsequent old entries were positive. Hence z' is exactly the rightmost zero. Both invariants are preserved. In particular a Z can occur before the old cutoff and even split the two equal letters of a preceding early insertion. Inserting a maximal adjacent pair at any gap preserves the Stirling condition.

### Output-level inverse

At order n search for t>=n+1 with t+1<=2n and e_t=t-n, e_(t+1)=t+1-n. For L, this is precisely the inserted adjacent pair at t=p+1: in this range all cars park chronologically and every old preference is at most n-1, so an old entry is strictly larger than t-n. For Z, the second index of any such alleged pair is >=n+2, beyond the new cutoff, where the old preference is again at most n-1. Thus no such marker exists for Z.

If an L marker exists, remove it and subtract two from all entries after it. Otherwise remove the (0,1) pair starting at the rightmost zero and subtract two from exactly those remaining entries with original NEW indices >=n+2; this undoes Z. Both transforms recover the entire earlier d and the gap. Induction back to (0,1) gives injection from histories to displacement vectors; no assumption of singleton full fibers is made.

## 2. Exact enumeration

Write W_n(q) for the number of these histories of order n with last zero position q. W_1(1)=W_2(1)=1 and all other entries vanish. For n>=3,

    W_n(q)=(n-1) W_(n-1)(q)+(n-2) sum_(z<q) W_(n-2)(z),   1<=q<=n,

where W_m(q)=0 outside 1..m. The first term is L. To be eligible for Z at n, the preceding size n-1 must have been L; that step has n-2 choices and leaves the previous z unchanged. Each such history then has exactly one Z gap p=q-1 for each q=z+1,...,n. This proves the recurrence. It is an O(n^2) arithmetic count of H_n=sum_q W_n(q) for all sizes up to n via prefix sums.

Equivalently, choose a schedule of r early insertion sizes 3<=s_1<...<s_r<=n, with successive gaps at least two, and strictly increasing zero indices 2<=q_1<...<q_r<=n, q_i<=s_i. All such schedules are valid: z increases only at Z, and each required gap p_i=q_i-1 is permitted. Every unscheduled size j>=2 is L with j-1 independent choices. Thus

    H_n/(n-1)! = sum_(valid schedules) prod_(i=1)^r 1/(s_i-1),

including the empty product. All counting is over disjoint inverse-decodable outputs.

## 3. Upper bound for this family

For each schedule, since q_i<=s_i and q_i>=2,

    1/(s_i-1) <= 1/sqrt((q_i-1)(s_i-1)).

Drop the cooldown and matching restrictions and sum independently over increasing r-subsets of {2,...,n} in the two coordinates. For S_n=sum_(a=1)^(n-1) 1/sqrt(a)<=2 sqrt(n), each r-th elementary symmetric sum is at most S_n^r/r!, by expanding the r-th power and retaining distinct ordered selections. Hence

    H_n/(n-1)! <= sum_(r>=0) S_n^(2r)/(r!)^2 <= exp(2 S_n) <= exp(4 sqrt(n)).

The second inequality retains diagonal terms in the square of the exponential series. This upper estimate applies only to H_n.

## 4. Matching lower bound with explicit error

Let k=floor(n^(1/4)), J=floor(sqrt(n)/k). For sufficiently large n (say k>=20), restrict both early sizes and zero indices to blocks of integers

    I_j = [(j-1)^2 k^2 + 3, j^2 k^2],     1<=j<=J,
    B_j=j^2 k^2,  ell_j=(2j-1)k^2-2,
    r_j=floor(ell_j/(j k)).

Each block lies in [3,n]; neighboring blocks have two omitted indices. Choose 2r_j points of I_j with no consecutive points, which can be done in binom(ell_j-2r_j+1,2r_j) ways by subtracting 0,1,...,2r_j-1 from successive points. Assign the selected points as r_j q-labels and r_j s-labels in a ballot word (each prefix has at least as many q as s). There are Catalan C_(r_j)=binom(2r_j,r_j)/(r_j+1) choices by reflection: the bad balanced words biject to words with one excess s and one fewer q after reflecting through the first negative prefix. Equivalently, the bad count is binom(2r_j,r_j-1). The ballot condition gives q_i<s_i inside each block; all s points are separated by at least two, even across blocks. Concatenating gives valid schedules of Section 2, different selections or assignments giving distinct schedules. Every factor 1/(s_i-1) is at least 1/B_j. Thus

    H_n/(n-1)! >= prod_(j=1)^J binom(ell_j-2r_j+1,2r_j) C_(r_j) B_j^(-r_j).     (1)

For k>=20, r_j<=2k, r_j>=1, and 4r_j/ell_j<=1/2 (for j=1, use r_1<=k; for j>=2 use ell_j>=3k^2-2). Write ell=ell_j, r=r_j, B=B_j. The binomial coefficient is at least (ell-4r+2)^(2r)/(2r)!, hence the logarithm of its term in (1) is at least

    2r log ell - 2 log(r!) - log(r+1) - r log B - O(r^2/ell)
    >= 2r - O(log(r+1) + r^2/ell).

Here log(1-x)>=-2x for 0<=x<=1/2, log(r!)<=r log r-r+1+log r by integral comparison, and ell>=r sqrt(B). Uniform absolute constants suffice. Summing, r_j^2/ell_j=O(1) and log(r_j+1)=O(log k). Furthermore

    sum_j r_j >= sum_j (2k-k/j-2/(jk)-1)
              = 2kJ - k sum_(j<=J) 1/j - (2/k) sum_(j<=J) 1/j - J.

Since kJ>=sqrt(n)-k, k=Theta(n^(1/4)), J=O(n^(1/4)), and the harmonic sum is O(log n), (1) yields

    log(H_n/(n-1)!) >= 4 sqrt(n) - O(n^(1/4) log n).

Together with Section 3 and the factor n between n! and (n-1)!, this proves the claimed exact leading constant for H_n and the new lower bound on M_n.

## 5. Evidence and limits

* [MonotoneZero51.lean](../sims/MonotoneZero51.lean), [kernel log](../sims/MonotoneZero51.log): twelve named declarations in Lean 4.36.0-rc2 with Std, standard axioms only, one axiom-free. Verifies the relaxed cutoff hypothesis for absence of L markers in Z, actual rightmost-zero preservation, marker separation, inverse maps, gap uniqueness and the cleared factor inequality. The greedy-parking argument, schedule enumeration and asymptotic estimates are the analytic proof above.
* [monotone_zero_growth51.py](../sims/monotone_zero_growth51.py), [log](../sims/monotone_zero_growth51.log): 8,321 exhaustive literal construction histories through n=7, 9,900 seeded random extensions through n=100, independently computed exact recurrence and schedule count by last zero. Every displacement is checked against literal first-free parking, full Stirling validity, synchronization and output-only inverse. Numerical large-n block ratios illustrate (1), not the proof. The code counts only the constructed family, not the whole image.
* The previous Lah construction is contained in the enlarged family (wherever its original rules allow Z, the old p>=c implies p>=z and s+2<=n). It is no longer the strongest lower bound. Independent mathematical review and scoped external priority remain pending. The full image's square-root coefficient, or even the exact order of log(M_n/n!), remains open. No new original-problem count; P50/P51 enumeration/fibers are already separately verified.
