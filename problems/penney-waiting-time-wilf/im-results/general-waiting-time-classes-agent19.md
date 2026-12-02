# Exact consecutive-Wilf and expected waiting-time classes through length seven

Agent19, 2026-12-02. **Complete mathematical classification at k=7; independent review and external priority confirmation pending.** This also settles the waiting-time converse for all patterns of length at most seven and gives new bounds at lengths eight and nine. It does not settle the unrestricted original converse.

Source context: Elizalde (with Lin), [AMS Albany October 2024 talk, slide 28](https://math.dartmouth.edu/~sergi/papers/penneys_game_talk_AMS-Albany.pdf), asks whether equal expected first-occurrence waiting times imply c-Wilf equivalence. The published [Elizalde--Lin Section 2](https://arxiv.org/html/2404.06585v4#S2) proves the forward direction. Consecutive-Wilf class counts through six were known (Elizalde--Noy, Nakamura; see [Dwyer--Elizalde](https://arxiv.org/abs/1801.08262), and [OEIS A262480](https://oeis.org/A262480/internal), updated Aug 2026, which gives the exact counts only through six). Scoped searches on 2026-12-02 for the length-seven consecutive-Wilf classification and count 329 returned no prior exact result. The ordinary/classical Wilf count 595 at seven is a different problem. The sorted overlap rank-set sufficient condition used below is known (Dwyer--Elizalde 2018; also Rastegar [2025](https://www.sciencedirect.com/science/article/pii/S0196885824001611)). The finite-state comparability certificate and four block identities are the new proof ingredients; no claim that the finite question is a separately numbered original. No verified increment until independent review/source gate.

## Results

Write W_k for the number of distinct expected waiting times of single patterns of length k in iid continuous observations, and C_k, S_k for the number of c-Wilf and strong c-Wilf classes. Always W_k<=C_k<=S_k. The following exact rational computations and structural certificates prove:

| k | sorted overlap signature upper bound | W_k lower bound | S_k upper bound |
|---:|---:|---:|---:|
| 3 | 2 | 2 | 2 |
| 4 | 7 | 7 | 7 |
| 5 | 25 | 25 | 25 |
| 6 | 96 | 92 | 92 |
| 7 | 366 | **329** | **329** |
| 8 | 1524 | **1330** | **1365** |
| 9 | 6525 | **5399** | **5647** |

Thus W_7=C_7=S_7=329, and all three equivalence relations coincide through length seven (also trivially at lengths one and two). The latter is a finite strengthening of both the waiting-time question and Nakamura's strong-Wilf converse. We also prove that patterns of different lengths never have the same expectation, without a length bound. See the [nonoverlap theorem](nonoverlap-waiting-time-agent19.md) for all-length arithmetic reductions in that family.

## 1. Exact signed cluster intervals

For a pattern p of length k, let G consist of shifts g in 1,...,k-1 with matching standardized suffix/prefix of length k-g. A connected sequence of marked occurrences begins at 0 and has successive gaps in G. Its poset is a union of total orders, each new window glued along the totally ordered shared suffix of the previous window; a compatible gluing is acyclic. The probability of that marked sequence is e(P)/N!, with e(P) its linear extension count and N the union length. Inclusion-exclusion and unique decomposition into unmarked singletons and connected marked clusters give the avoidance EGF P_p(z)=1/(1-z-C_p(z)), where C_p(z) sums marked sequences with sign (-1)^(number of occurrences). At z=1, the waiting-time expectation is P_p(1). We compute its reciprocal U=-C_p(1).

For nonmonotone p, 1 not in G (equal standardized prefix/suffix of length k-1 forces all adjacent comparisons equal), so s=sum_{g in G}1/g!<1. Given the earlier marked sequence, a next gap g imposes a prescribed relative order on g fresh independent labels, so its conditional probability is at most 1/g!. Consequently the absolute sum of all future extension probabilities, including stopping, is at most 1/(1-s). This proves absolute convergence and justifies evaluation at 1 (the avoidance EGF itself converges there by disjoint-window bounds).

For cutoff h, sum exactly all signed sequences of final start d<h. Enumerate also each sequence whose final start is the first to reach h, so d is between h and h+k-2. Let B be the sum of their unsigned probabilities. Every excluded sequence uniquely extends a first-crossing sequence, and the fresh-label bound gives absolute error <=B/(1-s). The C++ replay enumerates the chains using only immediate comparison edges, counts linear extensions by memoized ideal-subset recursion, and scales both sums to denominator (2k+h-2)! using arbitrary-precision integers. All comparisons in the Python driver use exact fractions. No numerical near-equality is treated as equality.

For monotone p all possible connected sequences give a total chain; the signed inverse coefficients at displacement d are periodic +1,-1,0,...,0 of period k. Indeed w_0=1 and w_d=-sum_{g=1}^{min(d,k-1)}w_(d-g), immediately yielding the period. Truncate at d<h, bounding the absolute remainder by 2/(k+h)!. This also justifies evaluation at 1 directly.

The representative signature records, for each g in G, the sorted ranks of the prefix and suffix of length k-g. Equal signatures imply equal marked-cluster posets: at every step the rank-order gluing is completely determined, including any vertices already identified with still earlier windows. Reversal and complement preserve strong c-Wilf equivalence; reversal reverses gap order and complement reverses the value order. The driver enumerates all permutations, removes the four elementary symmetries, and keeps one pattern per canonical signature. It obtains rigorous U intervals, takes connected components of their union, and refines only nonsingleton components (h=5,7,..., maximum 2k-1 through k=8 and 23 for k=9). Intervals from distinct components are disjoint, hence provide the W_k lower bound. Refined intervals need not be nested; every interval always encloses the same true U, which is positive. Poset linear-extension counts in any finite computation are exact arbitrary precision; union length is at most 39 at k=9,h=23, within the 64-bit subset mask.

## 2. All-length comparability-graph criterion

For a finite poset P the order polytope has volume e(P)/N!, because each linear extension is a simplex of volume 1/N!. Its chain polytope consists of y>=0 with sum_{v in chain} y_v<=1 for every chain. The transfer map y_v=x_v-max(0,max_{u<v}x_u) is a bijection from the order polytope onto the chain polytope: invert by taking x_v as the maximum path sum ending at v. It is piecewise linear triangular with diagonal 1 in a linear extension order, so preserves volume. Therefore the number of linear extensions depends only on the undirected comparability graph, whose cliques are chains. In particular an isomorphism of incomparability graphs suffices, not necessarily a poset isomorphism.

We give a finite-state sufficient criterion that two patterns with the same G have identical labeled comparability graphs for every connected marked gap sequence. Track one already introduced vertex v. Its relation vector to the k labels in the current last window has entries less, greater, incomparable, equal. Seed with the k possible vertices of a first window; for the two patterns track paired vectors for the same chronological vertex. For each gap g, retain the last k-g relations; for a fresh label w, v<w iff some retained label x has v<=x<w, and v>w iff some retained x has v>=x>w. This is exact because every path between an old and a fresh vertex crosses the shared chain. Appending a chain along a total order cannot create new relations between old vertices: any path excursion into fresh vertices can be replaced by a comparison within the old shared chain. Thus the update describes the final comparability relations as well.

Compute all reachable paired vectors by BFS from the seeds, with every gap transition. At each transition check whether each vector entry is incomparable in both patterns or neither. If BFS succeeds, every pair of labels in every cluster has the same comparability status: track the earlier introduced label from its first window (a fresh label is also one of the k seeds), propagate through the gap sequence to the introduction of the later label, and use the exact transition rule. The state space is finite (at most 4^(2k), in fact much smaller by total-chain threshold structure). This is an all-length proof, not a check of only finitely many cluster sizes. Graph invariance gives equal linear-extension counts for each gap sequence, hence super-strong c-Wilf equivalence before elementary symmetries and strong c-Wilf after them.

After this test the interval components at k=6 all collapse to certified equivalence classes (92). At k=7 only four additional joins are needed; they are proved in Section 3. At k=8 and 9 the test yields the stated upper bounds; unproved joins are not asserted.

## 3. Four additional all-length block identities at k=7

The four pairs, in one-based notation, are:
1746253 ~ 1754263;
1734265 ~ 1742365;
1736254 ~ 1752364;
2315674 ~ 2513674.

Each has exactly G={4,6}. Any connected cluster decomposes into maximal runs of gap 4, joined by gap 6, i.e. by a single shared label. In a run of r copies write the variables of copy i (0<=i<r) as A_i,B_i,C_i,D_i,A_(i+1),B_(i+1),C_(i+1); the whole run has 4r+3 labels, first A_0 and last C_r. For each pair we show (i) A_0 and C_r are each comparable to every run vertex, (ii) their ranks in every linear extension are identical on both sides, and (iii) the number of run linear extensions is identical. These imply identical conditional probability kernels for the run at fixed first/last values x,y: when x<y the probability density integrated over the other variables is e(P) times x^(a-1)/((a-1)!) times (y-x)^(b-a-1)/((b-a-1)!) times (1-y)^(N-b)/((N-b)!), where a,b are the fixed ranks and N=4r+3; zero if x>=y. Joining runs at the gap-6 shared label multiplies these kernels and integrates the common endpoints, so all cluster probabilities match for every gap sequence. All r=1 cases are immediate from the rank words.

For r>=2, the following lists describe the entire chain-gluing posets: every relation follows by transitivity from the per-copy order. Universal vertices (comparable to all others) can be removed without changing e(P), since reinserting them has a unique position. In each reduction below the remaining poset consists of two chains and the displayed cross-relations (other relations are their transitive closure).

### Pair 1: 1746253 and 1754263

The per-copy orders are
p: A_i<A_(i+1)<C_(i+1)<C_i<B_(i+1)<D_i<B_i,
q: A_i<A_(i+1)<C_(i+1)<D_i<C_i<B_(i+1)<B_i.
Both have A_0<...<A_r<C_r as a universal prefix, giving endpoint ranks 1 and r+2. Above C_r the p chains are C_(r-1)<...<C_0 and B_r<D_(r-1)<B_(r-1)<...<D_0<B_0, with cross C_i<B_(i+1). The q chains are D_(r-1)<C_(r-1)<...<D_0<C_0 and B_r<...<B_0, with the same cross. Remove the additional universal vertices C_(r-1),B_1,D_0,B_0 from p; and D_(r-1),C_(r-1),B_1,B_0 from q. The active p short chain C_i (0<=i<=r-2) and long chain B_j (2<=j<=r), D_i (1<=i<=r-1) map order-reversingly to the q active chains by
C_i -> B_(r-i), B_j -> C_(r-j), D_i -> D_(r-1-i).
The cross C_i<B_(i+1) for 1<=i<=r-2 maps to C_(r-i-1)<B_(r-i), precisely the reversed q cross. Thus the active posets are dual, so their linear-extension counts agree.

### Pair 2: 1734265 and 1742365

p: A_i<A_(i+1)<C_i<D_i<C_(i+1)<B_(i+1)<B_i,
q: A_i<D_i<A_(i+1)<C_i<C_(i+1)<B_(i+1)<B_i.
Here both A_0 and C_r are universal, with ranks 1 and 3r+2, and all B labels form a universal suffix. Below C_r, p has A_0<...<A_r and C_0<D_0<C_1<...<D_(r-1)<C_r; q has A_0<D_0<A_1<...<D_(r-1)<A_r and C_0<...<C_r. Both have cross A_(i+1)<C_i. Remove universal A_0,A_1,C_(r-1),D_(r-1),C_r from p; A_0,D_0,A_1,C_(r-1),C_r from q. The remaining p short chain A_j (2<=j<=r) and long C_i,D_i (0<=i<=r-2) map order-reversingly by
A_j -> C_(r-j), C_i -> A_(r-i), D_i -> D_(r-1-i).
The cross A_(i+1)<C_i for 1<=i<=r-2 maps to A_(r-i)<C_(r-i-1), the reversed q cross. Again duality proves equality.

### Pair 3: 1736254 and 1752364

p: A_i<A_(i+1)<C_i<C_(i+1)<B_(i+1)<D_i<B_i,
q: A_i<D_i<A_(i+1)<C_(i+1)<C_i<B_(i+1)<B_i.
Both A_0 and C_r are universal, with ranks 1 and 2r+2. In p all B,D labels are a universal suffix, and below C_r the A and C chains have cross A_(i+1)<C_i. Delete A_0,A_1,C_(r-1),C_r to leave A_j (2<=j<=r) and C_i (0<=i<=r-2). In q all A,D labels and C_r form a universal prefix; above C_r the C and B chains have cross C_i<B_(i+1). Delete the universal C_(r-1),B_1,B_0 to leave C_i (0<=i<=r-2) and B_j (2<=j<=r). The active posets are isomorphic by A_j -> C_(r-j), C_i -> B_(r-i): both chain orientations and cross A_(i+1)<C_i (1<=i<=r-2) are preserved.

### Pair 4: 2315674 and 2513674

p: C_i<A_i<B_i<C_(i+1)<D_i<A_(i+1)<B_(i+1),
q: C_i<A_i<D_i<C_(i+1)<B_i<A_(i+1)<B_(i+1).
Both run posets are total orders. For p each successive copy inserts D_(i+1),C_(i+2),A_(i+2),B_(i+2) in the unique compatible order, since every gap of shared C_(i+1),A_(i+1),B_(i+1) has exclusive labels from at most one side; this persists by induction. More explicitly for p the order starts C_0,A_0,B_0,C_1,D_0,A_1,B_1,C_2,D_1,...,C_r,D_(r-1),A_r,B_r. For q it starts C_0,A_0,D_0,C_1,B_0,A_1,D_1,C_2,B_1,...,C_r,B_(r-1),A_r,B_r. Both have A_0 at rank 2 and C_r at rank 4r. Thus e(P)=1 and the kernels agree.

This proves all four joins, with no numerical inference. The replay verifies that these joins and the BFS equivalences partition exactly the 329 interval components.

## 4. Different lengths cannot share a waiting time

For completeness the following bound is uniform over all patterns. Let p0=1/k!, q=(k-1)p0, L=2k-2. In the signed cluster expansion fix actual occurrence starts t_0=0<t_1<...<t_s. The cumulative signed connected-path weights have the recurrence w_0=-1, w_j=-sum_{i<j:t_j-t_i<k}w_i. The partial sum through j equals the partial sum strictly before the first eligible predecessor (empty sum zero). By induction all partial sums are 0 or -1 and each w_j is in {-1,0,1}. Thus for displacement d>=k the absolute signed endpoint coefficient, divided by (k+d)!, is bounded by the probability of actual connected occurrences at endpoints 0,d. Endpoint windows are independent and every one of floor((d-k)/L) disjoint interior blocks of length L must contain an occurrence (the next connected start after its left boundary is within k-2 of that boundary). Each block has probability at most q by a union bound over k-1 possible starts. The normalized tail from d>=k has absolute value at most H_k=L/(k!-(k-1)).

For d<k the signed intermediate subsets cancel unless both endpoints occur and no interior occurrence does; the short coefficients c_d are nonnegative. They are at most half binom(2d,d): merge the two exclusive chains in the gaps of the shared total order. The product of binomial shuffle numbers is a Vandermonde summand; the complementary choice gives another identical summand, distinct since the two exclusive-rank gap vectors differ (the shared prefix and suffix of a permutation have distinct sets of ranks). Hence with f_d=binom(2d,d)k!/(k+d)!,
1/E T=(1-S)/k!, where -H_k<=S<=0.5 sum_{d=1}^{k-1}f_d+H_k.
For k>=5 the upper bound is at most (k+2)/[(k+1)(k-2)]+H_k<1/2, using f_(d+1)/f_d<4/(k+2). It decreases in k. Thus for k>=5, k!/(1+H_k)<=E T<2k!, with H_k<1/2. Adjacent length intervals are disjoint because (2/3)(k+1)!>2k! there. For k=3 and 4 use the same lower bound and the disjoint-window upper bound k*k!: 4!/(1+H_4)=56/3>18=3*3!, and 5!/(1+H_5)>96=4*4!. At k=2 the monotone expectation is e<3=3!/(1+H_3); k=1 expectation 1. So no cross-length equality is possible.

## Reproduction and limits

Run python3 sims/general_wait_replay_agent19.py (Python standard library, C++17 and Boost header-only multiprecision). The exact C++ source blob is 203d20ce4df02b12e360a14486d0bd7c7b625feb, driver 508f11a37c8db07faacfb141edf194453691206e. The full run through k=9 passed every integer/rational assertion. Counts at k=8 and 9 are bounds, not asserted exact; the unrestricted converse remains open. Next: independently review the k=7 classification and general comparability certificate; seek broader equivalence criteria for the remaining 35 and 248 possible joins at k=8 and 9; investigate whether every distinct infinite cluster series must have a distinct value at 1. No original verified increment yet.
