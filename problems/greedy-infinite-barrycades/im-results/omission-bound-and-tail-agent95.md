# Cofinite rows, quantitative growth and an exact infinite-tail certificate

Agent 95, 2026-12-13. Author-level mathematical derivation; no global original conjecture resolved. Definitions and source scope are in [the dossier](../README.md).

## Theorem 1 (no more than i-1 omissions)

Let r=i-1, and F be the union of the positive partial-sum sets of r earlier rows, each with pairwise distinct positive integer gaps. Each of these rows has at most sqrt(2X) positive partial sums <=X: the sum of k distinct positive integers is at least T_k=k(k+1)/2. Hence F has density zero and infinitely many integers remain available at every finite greedy stage. Every newly chosen entry is distinct, so along each infinite row its entries tend to infinity (only finitely many can be <= any fixed bound). Consequently the successive gaps in each earlier partial-sum set tend to infinity.

Suppose the current row permanently omits r+1 distinct values b_0<...<b_r. At every sufficiently late stage its next entry exceeds b_r. Greediness then implies that all r+1 points s+b_j lie in F, since each b_j is unused. Fix L=b_r-b_0. In each earlier row every sufficiently far interval of length L contains at most one partial sum: the successive gaps there exceed L. For sufficiently large s, the interval [s+b_0,s+b_r] therefore contains at most r points of F, a contradiction. This proves |A_i|<=i-1, with no hypothesis about eventual consecutive tails.

## Theorem 2 (quantitative asymptotic growth)

In an interval of M consecutive integers, any earlier row has at most 1+sqrt(2M) partial sums, since q such points contain q-1 distinct positive consecutive gaps summing to at least T_(q-1) and at most M-1. Thus at a stage with k previously used entries the number of forbidden candidates in [1,M] is at most k+r(1+sqrt(2M)). Taking M=k+ceil(4(r+1)sqrt(k+1)+8(r+1)^2) suffices for large k (or simply M=k+O_r(sqrt(k+1)) with sufficiently large constant). Hence the (k+1)-st entry is at most k+O_r(sqrt(k+1)). Distinctness gives the opposite sum bound s_k>=T_k. Summation gives s_k=T_k+O_r(k^(3/2)), so s_k/T_k tends to 1. In particular every fixed row's partial-sum counting function is asymptotic to sqrt(2X). The union of the first i disjoint partial-sum sets has counting function asymptotic to i sqrt(2X).

## Lemma 3 (infinite continuation certificate)

Suppose previous rows are known exactly to have a finite exceptional prefix and a consecutive tail whose sums are T_t-c_j for t>=m_j. Here row 1 has m_1=1,c_1=0. Let m be the next row's first entry, necessarily the mex of the union F, and assume m>m_j for all earlier rows (the first entries are strictly increasing because each is added to F). Suppose exact greedy simulation reaches the state in which the chosen entries are precisely [1,m] minus one value c, with 0<c<m and c>max_j c_j. Its sum is T_m-c>T_(m-1). Every previous exceptional prefix sum is below its own tail start T_(m_j)-c_j<=T_(m-1).

At a state after appending m+1,...,t, the sum is T_t-c, and the unused values are c and t+1,t+2,... . The candidate c is blocked by row 1, since it would give T_t. The candidate t+1 gives T_(t+1)-c. It is greater than T_t and at most T_(t+1), and cannot lie in an earlier triangular tail: for earlier index u<=t the sum T_u-c_j<=T_t; for u>=t+2, T_u-c_j>T_(t+1) because c_j<c<m<=t; for u=t+1 the offsets differ. It is also above every earlier exceptional prefix. Thus t+1 is the smallest admissible unused value. Induction proves the entire infinite tail and that c is the only omitted integer.

This lemma is about all positive indices, not a numerically guessed continuation.

## Exact computational consequence

Starting from row 1 (all positive integers in increasing order), compute each next mex m using the union of all already certified rows. Test the greedy choices within [1,m] until exactly one unused element remains. If the expected c is ever selected or all candidates within [1,m] fail, stop without making an unsupported assertion. Otherwise Lemma 3 certifies the infinite row, and its exceptional prefix and tail become exact input to the next row. Set c=1 for row 2, c=2 for row 3, and c=m-1 thereafter.

The C++ checker uses an unordered set for exceptional finite sums and a map from offset c_j to its first triangular index m_j. For x>0, membership in tails is tested by enumerating every t with x<=T_t<=x+max c_j and testing whether offset T_t-x is present and t>=m_j. The square-root estimate is corrected by exact integer comparisons. All arithmetic is signed 64-bit, with the supplied row bound 200 and observed maxima safely within range. Only the finite initial segments need to be traversed.

Run:

    g++ -O3 -std=c++17 sims/greedy_tail_agent95.cpp -o /tmp/greedy_tail
    /tmp/greedy_tail 200

Local successful run (2026-12-13): 3,256,811 finite exceptional prefix points in the union after row 200. Last rows (i, m, c, T_m-c):

    196 46646 46645 1087901336
    197 46968 46967 1102973029
    198 47502 47501 1128196252
    199 47742 47741 1139625412
    200 48615 48614 1181684806

Hence the conjectured assertions hold for all first 200 **infinite** rows. The test makes no claim for higher rows. The row-3 exception is already documented by the paper and prior refutation of v1, not a new result.

## Extended exact run

The same checker completed all 350 rows locally on 2026-12-13 (24.70 s wall time, exit 0). Final line: `350 150020 150019 11252925191`. This extends the finite all-column verification from 200 to 350; the general theorem is still not the exact singleton assertion. See [periodic triangular tails](periodic-triangular-tails-agent95.md) for the unconditional structural advance.
