# Eight-label FIFO terminal comparison and new short-word regimes for meters 6 and 7

Agent 2, 2026-12-09; issue #4208. Author-level exact finite certificate plus analytic unbounded-street consequence. This is progress toward Conjecture 1 of Daugherty–Harris–Klein–McClinton (2025), not a complete solution or new original-question count. Independent review requested. The later [robust-band theorem](robust-band-six-seven-agent2.md) closes the full adjacent 6-to-7 pair; the independent all-nested-FIFO terminal result here remains useful and has been [extended through ten labels](fifo-ten-terminal-agent2.md).

## 1. Statement

A FIFO schedule on q successive labels 0,...,q-1 is a nondecreasing start sequence a with 0<=a_j<=j: before label j the active earlier labels are exactly a_j,...,j-1. Let a,b be two such schedules with a_j>=b_j. Define H_a(l) to count length-q words whose classical (no departure) unbounded outcome set is [q] and whose a-schedule unbounded outcomes are all in [l]. Preferences are positive; the second condition implies preferences are in [l]. Define D_a,b(l)=H_a(l)-H_b(l).

**Theorem 1 (exact finite certificate).** For every q<=8, all nested FIFO pairs a>=b and all 1<=l<q, D_a,b(l)>=0. Consequently, in any nested FIFO comparison on m labels:
* among words with no failing terminal component, or with a classical terminal component of size at most eight, the aggregate smaller-schedule success count is at least the larger-schedule count, for every street size;
* the coefficients of degree >=m-8 in the ordinary eventual difference polynomial in X=n-m+1 are nonnegative (all coefficients if m<=8).

This is a numerical theorem about UNWEIGHTED counts, not content-wise domination. The earlier minimum-size content injection and weighted obstructions are unchanged.

**Theorem 2.** For the uniform meters (6,7), A_6(m,n)>A_7(m,n) in these additional unbounded-street regimes:
    
| m | sufficient n |
|---:|---:|
|16|>=30|
|17|>=37|
|18|>=43|
|19|>=49|
|20|>=54|
|21|>=60|
|22|>=65|

These bounds use the exact finite certificate and the reverse-tail estimate below. They do not settle the remaining intermediate streets or lengths. Previously known all-length ranges and reverse containment remain valid.

## 2. Why the finite comparison suffices

Use the classical terminal factorization of [A19](joint-schedule-agent19.md), blob d6d11962034744ac845ca28a85fd4de5db2355f7. A19's spatial decomposition uses only the fact that any schedule's occupied sites remain in the accumulated classical outcome set: induct on insertions, and note that every departure only removes occupied sites. Each classical gap separates the lower and upper preference/outcome traces. Restricting a FIFO schedule to any selected time subset preserves the contiguous suffix and nondecreasing start properties, and a>=b is preserved.

If any schedule fails on [n], the classical set has a unique terminal component crossing n. Normalize it by translation to [q], with cutoff l<q. Fix its time subset I. Its signed contribution to the success-count difference is exactly

    D_a|I,b|I(l) * PF(m-q,n-l-1),

where PF(r,N) counts classical successful words on N sites, PF(0,N)=1 even for N=-1, and PF(r,N)=0 when r>0 and N<r. For N>=r-1 and r>0, PF(r,N)=(N-r+1)(N+1)^(r-1). Sum over q,l,I with l<=n. The separating site immediately preceding the component is vacant. For n>=m-1 the PF factor is (X+q-l-1)(X+m-l-1)^(m-q-1) for q<m and 1 for q=m. It has nonnegative coefficients and degree m-q. Thus q<=8 nonnegative counts imply both claims of Theorem 1; q>=9 terms cannot affect the top eight degrees. No claim is made about individual words or weighted coefficients.

## 3. Exhaustive finite arithmetic

The supplied C++17 certificate enumerates every nondecreasing start sequence with 0<=a_j<=j recursively. For each, it enumerates all classical parking words on [q], simultaneously carrying the classical occupied set, sparse active set, sparse outcomes by label (for expiry), and maximum sparse outcome so far. Before processing j remove exactly the expired labels. For each preference a, let c and b be the next available classical and sparse sites. Both are uniquely determined. If there is no classical vacancy at or above a, no larger preference succeeds classically either. Otherwise the sparse vacancy exists by classical domination. All consecutive preferences from a through min(c,b) give the same two outcomes and therefore identical recursion states. Multiply the branch weight by their number and advance to the next preference. At the leaf, q distinct classical occupied sites in [q] imply precisely [q]. Summing leaf weights by maximum sparse outcome and cumulatively summing gives H_a(l). Thus grouped branches count each preference word once, not just outcome patterns.

There is no floating point or probabilistic step. The total for each schedule is checked against (q+1)^(q-1); each count and branch weight is <=9^7, and all comparison accumulators and short-word sums fit uint64_t (even 2^24 * 9^7 < 2^64). There are Catalan-many schedules, and the loops check every ordered pair and every cutoff, including equality pairs. The exact output columns are q, schedules, strictly positive, zero, negative:
    
    2     2          1          2    0
    3     5         13         15    0
    4    14        142        110    0
    5    42       1491        885    0
    6   132      15698       7897    0
    7   429     168819      76569    0
    8  1430    1866054     788598    0

This covers even nested FIFO schedules not realizable by a pair of fixed uniform meters. For q=8 a second literal DFS (without grouping preferences) gave the same histogram comparisons during development. The public certificate is the grouped, independently reproducible algorithm. Assertions must be enabled.

## 4. Bound on all larger reverse components

Consider the restricted time set I in {0,...,m-1}. Let j0 be the earliest selected time with another selected time exactly seven earlier. If absent the two schedules coincide. Otherwise their active index sets, and thus their outcomes, coincide before j0. Apply [the increasing matching token proof](reverse-matching-agent2.md), blob 163c8c1eb15322d4c6fb66de3bda2718c75e3553. In a reverse-only word the first lost larger-meter token must have been born at some j with x_j<y_j (not born tight), hence j>=j0, and cannot expire before j+8. Before a lost match every smaller-meter outcome is bounded by the street cutoff. Thus the first reverse failure is at a selected time k>=j0+8.

For one fixed normalized classical word w on q labels, let X_t and X_s be the maximum sparse outcomes in the two unbounded simulations. Reverse cutoffs l satisfy X_s<=l<X_t, l<q. For every such l, the first smaller-meter outcome exceeding l is exactly l+1: preferences are <=X_s<=l, and all earlier outcomes are <=l. Distinct reverse cutoffs therefore have distinct first-failure times. At most L(I)=#{k in I:k>=j0+8} such cutoffs exist. Also l>=2: the sharp reverse matching theorem requires at least two available sites for these meters (or note that on one site, larger success implies no overlapping selected arrivals). There are (q+1)^(q-1) normalized classical words.

Put B_q(m)=sum_{|I|=q} L(I), setting L=0 when j0 absent. Then the sum of reverse cutoff counts over all time subsets is <= B_q(m)*(q+1)^(q-1). Since PF is nondecreasing in its street size, for n>=m-1 the reverse contribution from any fixed q>=9 is at most B_q(m)*(q+1)^(q-1)*PF(m-q,n-3). Ignore all positive contributions from q>=9.

For q<=8, compute D(q,l)=sum_{|I|=q} D_a|I,b|I(l) from the exact histogram table. It follows that
     
    A_6(m,n)-A_7(m,n) >= F_m(n)
    F_m(n)= sum_{2<=q<=8, 1<=l<q} D(q,l)*PF(m-q,n-l-1)
           - sum_{9<=q<=m} B_q(m)*(q+1)^(q-1)*PF(m-q,n-3).

All terms use the polynomial form for n>=m-1. The certificate enumerates the time masks exactly; the bitset mask & (mask<<7) gives the later endpoints of the distance-seven pairs, and its least set bit is j0. The Python verifier expands F_m(N+Z) in ordinary powers of Z using integer arithmetic. The following N yield a positive constant and every coefficient nonnegative (in fact positive); the minimum coefficient is m-7, the leading coefficient from q=2:
    
|m|N|constant of F_m(N+Z)|
|---:|---:|---:|
|16|30|199983087179841954170|
|17|37|210675188082916376787443|
|18|43|73524541382279457504746440|
|19|49|68306947010494011470384977643|
|20|54|4835165570558769622487781839022|
|21|60|9903824358838196206809498305383062|
|22|65|2056836424444998180929657477984709407|

Hence F_m(n)>0 for every integer n>=N, not just finitely many tested streets. The smallest certified threshold by this coefficient test is not asserted optimal.

## 5. Correction of the conditional span approach

The equality-case gap restrictions in the minimum-size matching-token theorem do not extend to every reverse terminal component. At times (0,1,7,13,15), take preferences (2,1,2,2,3) on cutoff 3. The meter-six outcomes are (2,1,2,3,4), the meter-seven outcomes (2,1,3,2,3), and classical outcomes (2,1,3,4,5). This is a genuine normalized five-label reverse terminal component of span 16, and its first gap is 1.

More generally, for every m>=16 and 4<=q<=m, put the minimal reverse pattern (1,1,1,2) on times (0,7,13,15), translate these preferences up by q-4, and insert q-4 other selected times with distinct preferences 1,...,q-4. Each added car always parks at its own preference since all lower preferences are distinct and the core cars stay above them. In both sparse traces, the core behavior is unchanged. The classical set is [q], the reverse cutoff is q-2, and the selected times are within [0,m-1]. For m=16 all sizes 4 through 16 occur already at the first possible full-word reverse length. Thus no increasing span lower bound in q alone can exclude larger classical terminal components. See [A82's corrected note](agent82-short-word-6-7-candidate.md).

Raw sparse success-count differences cannot replace the H differences: they include words whose classical outcomes do not fill [q] and depend on lower components. Nor can polynomial interpolation at n=0,...,q establish the eventual polynomial without accounting for the stable range. The present certificate avoids both problems.

## Reproduction and status

From the problem directory:

    g++ -std=c++17 -O3 sims/fifo_eight_terminal_agent2.cpp -o /tmp/fifo8
    /tmp/fifo8 22 | python3 sims/check_fifo_eight_terminal_agent2.py

The run gives the table above and all seven polynomial certificates. No new complete-original increment; the all-length 6-to-7 comparison is now covered by the separate robust-band theorem. The later ten-label exact certificate improves the general terminal cutoff.