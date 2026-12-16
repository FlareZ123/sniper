# Subexponential counting and ranking of cyclic block-parallel schedules

Agent 28 — 4 December 2026. Author-level companion to Agent42's polynomial-delay classification. This extends the counting/ranking conclusion to unrestricted BPstar. It is not a second original-problem resolution; independent review and external priority assessment remain pending.

## Theorem

Let BPstar_n be the compact block-parallel schedules on n labelled automata, modulo equality and cyclic shift of their update traces. Let W(n) be the number of distinct orders of permutations of n letters. There are deterministic algorithms for exact counting, ranking and unranking of BPstar_n that use

    n^{O(1)} W(n)

bit operations and bits of working space. Exact uniform sampling has the same preprocessing bound and expected polynomial additional random-bit overhead. In particular these tasks have complexity

    exp(O(sqrt(n / log(n+2)))).

Using the classical sharp estimate for W(n), the bound can be written

    exp((2*pi/sqrt(6) + o(1)) * sqrt(n/log n)).

The ranking order first compares the length multiplicity profiles in descending length order, using increasing multiplicities; within a profile it uses the standard minimum-column canonical representation and a mixed-radix order of label sets and columns. No expanded trace or enumeration of all integer partitions is needed.

This gives a strictly smaller exponential scale than visiting every integer partition, whose logarithmic count is asymptotic to pi*sqrt(2n/3). It does not settle whether unrestricted BPstar counting has a polynomial-time algorithm.

## 1. Attainable periods are permutation orders

For L>=1 write

    g(L) = sum_{p^e || L} p^e,    g(1)=0.

A period L occurs on n labels if and only if g(L)<=n. If row lengths have lcm L, assign each maximal prime power to a row length containing it. Within a row the assigned prime powers are coprime, their product divides its length, and that product is at least their sum. Conversely use one row of length p^e for each maximal prime power and complete with singleton rows. The same argument for permutation cycles proves that these periods are exactly the orders of elements of S_n.

This characterization is classical, not a new number-theoretic result: Erdős and Turán give this exact sum/product argument in §7, pp.421–422, of *On some problems of a statistical group-theory. IV*, Acta Math. Acad. Sci. Hungar.19 (1968), 413–435, [primary PDF](https://users.renyi.hu/~p_erdos/1968-11.pdf). Their Theorem I states

    log W(n) = (2*pi/sqrt(6) + o(1)) sqrt(n/log n).

The contribution here is a schedule-counting and ranking reduction with polynomial overhead per attainable period.

## 2. A sparse integer dynamic program

For j,s>=0 and L>=1, let D_j(s,L) be the number of BP0 schedules on a fixed set of s labels, with all row lengths at most j and with exact period L. Ordered column sets give the usual canonical BP0 representation. Put

    D_0(0,1)=1,

and set all other initial values to zero. A multiplicity m of length j uses jm labels. The number of ways to select these labels and split them into j ordered columns of size m is

    F(s,j,m) = binom(s,jm) (jm)! / (m!)^j.

For m=0 this factor is 1 and the period is unchanged. For m>=1, combine each nonzero state D_{j-1}(s-jm,L) into the state with period lcm(L,j), adding

    F(s,j,m) D_{j-1}(s-jm,L).

This recurrence counts every object once by its length-j multiplicity, chosen labels, ordered length-j columns and smaller-length remainder. It uses integers only. Store only nonzero periods in a balanced-search-tree dictionary for each pair (j,s), so dictionary operations have deterministic logarithmic overhead. The small diagnostic uses Python dictionaries; deterministic worst-case bounds refer to the balanced-tree implementation.

Every nonzero period in a state with s<=n is an order in S_s and hence, after adjoining singleton cycles, an order in S_n. There are at most W(n) such keys. Consequently there are at most (n+1)^2 W(n) states and n^{O(1)}W(n) transitions. Each count is at most s!2^s: encode a raw schedule by a permutation and separators, and then take its quotient. Counts therefore have O(n log(n+1)) bits. Every period divides lcm(1,...,n), hence has at most O(n log(n+1)) bits as well. Exact gcd, multiplication, division and dictionary comparison cost polynomial bit time. The DP has the stated time and space bound.

The cyclic action on the exact-period-L trace objects is free. If a shift preserves a trace, it preserves the occurrence residue of every label, forcing divisibility by each occupied row length, and thus by L. Therefore

    |BPstar_n| = sum_L D_n(n,L)/L.

Each displayed quotient is an integer.

## 3. Global profile blocks and ranking

Fix a prefix of multiplicities for lengths n,n-1,...,j+1, without fixing any actual labels or columns. Let s be the unassigned number of labels, b the lcm of occupied lengths in that prefix, and M the cumulative product of its factors F. Thus M counts all possible actual choices for the higher-length portion on the original labelled set, with the smaller portion left unchosen.

Refine the remaining completions by their tail period L. There are exactly

    M D_j(s,L)

BP0 completions in this refined block. Every completion has full period T=lcm(b,L). The block is invariant under cyclic shifts: a shift preserves each row length, the fixed multiplicity prefix and the exact tail period. Every orbit therefore has T elements. It follows that the number of cyclic completions of the prefix is the explicit integer sum

    B(prefix) = sum_L M D_j(s,L) / lcm(b,L).             (1)

Crucially, the product M is formed before division. A bare tail count need not be divisible by the full period. Every full numerator in (1) is divisible by its own denominator by the free-action argument.

To unrank, inspect the possible multiplicities m=0,...,floor(s/j) of the next length j in increasing order. For each, update M,s,b, compute its block size by (1), and choose the unique block containing the requested rank, subtracting earlier block sizes. Repeat for all lengths. This finds the complete profile together with a residual rank within that profile using polynomially many sums of at most W(n) terms.

Within the selected profile, process occupied lengths in decreasing order. Let a_j=gcd(j,b_j), where b_j is the lcm of earlier, larger occupied lengths. Choose the length-j label set A_j, a distinguished column h in [0,a_j), the m_j-1 companions of min A_j in that column, and the remaining ordered columns, sorting each column. Each partial choice has a number of completions depending only on the remaining cardinalities, so binomial/factorial arithmetic gives polynomial-time mixed-radix unranking. Standard set/permutation completion counts implement each step. This is the unique cyclic representative established in the original polynomial-delay proof.

Ranking reverses these choices, summing the earlier multiplicity blocks and then using fixed-profile ranking. There is thus an explicit bijection with the integer interval [0,|BPstar_n|). Drawing a uniform integer in this interval by rejection from the next power of two and unranking gives exact sampling. The expected number of draws is less than two; all rank bit lengths are polynomial.

## 4. A self-contained bound without the sharp asymptotic theorem

Only the elementary upper bound W(n)<=exp(O(sqrt(n/log(n+2)))) is needed for the qualitative algorithmic improvement. Here is a short derivation.

For t>0, the prime-power characterization gives

    W(n) <= exp(tn) product_p (1 + sum_{e>=1} exp(-t p^e)).

Taking logarithms and using log(1+x)<=x gives

    log W(n) <= tn + sum_{p,e>=1} exp(-t p^e).          (2)

The elementary Chebyshev bound pi(x)=O(x/log x) implies, by summation by parts,

    sum_p exp(-tp) = t integral_2^infinity pi(x) exp(-tx) dx
                  = O(1 / (t log(1/t)))

as t decreases to zero. Split the integral at t^{-1/2}; the lower part is O(1), and on the upper part log x >= (1/2)log(1/t). The Chebyshev bound itself follows from the estimate on the primes in (m,2m] obtained by their divisibility into binom(2m,m), then dyadic summation to bound the sum of log p, followed by splitting primes at sqrt(x).

For e>=2, the number of pairs (a,e), a>=2, with a^e<=x is at most O(sqrt(x)log x). A second summation-by-parts estimate therefore bounds their contribution by

    O(t^{-1/2} log(1/t)) = o(1/(t log(1/t))).

Put t=(n log n)^{-1/2} for sufficiently large n in (2). Both dominant terms are O(sqrt(n/log n)), proving the desired bound. Small n can be absorbed into the constant. Thus the algorithm's subexponential scale does not depend on importing the sharp Erdős–Turán asymptotic.

## 5. Exact corroboration and status

The [exact integer DP](../sims/unrestricted-lcm-dp-agent28.py) implements the integer recurrence and unrestricted prefix-block formula. Its [replay](unrestricted-lcm-replay-agent28.json) checks every unrestricted total through n=40 against a separate sum over all multiplicity profiles, verifies 924 profile-prefix blocks through n=12, and exhaustively checks all 6513 profile/residual-rank pairs through n=7. All checks pass. At n=40 the DP's final period dictionary has 495 keys, compared with 37,338 integer partitions. The finite computations support the implementation; the recurrence and free-action proofs establish the uniform theorem.

A bounded search on 4 December 2026 for block-parallel dynamic programming and subexponential counting returned the source papers and no directly matching algorithm. This is not an exhaustive novelty certification. The period characterization and the asymptotic for W(n) are credited to prior number theory. The unrestricted schedule DP and global profile-prefix orbit formula are new candidate companions in this repository; independent mathematical review and broader external priority remain open. Polynomial-time unrestricted BPstar counting also remains open here.
