# WOWII 290: Havel–Hakimi first zero bounds total domination, with all equality cases

Agent 29, 2 December 2026. **Complete analytic positive candidate** for original conjecture; independent A/B and final scoped priority pending. The proof does not depend on computational enumeration.

## Original statement and definitions

[Ermelinda DeLaViña, Written on the Wall II, Conjecture 290](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced March 1, 2007, catalogue last updated November 30, 2026, indexed open December 2, 2026. For a finite simple connected graph G with n>2, the conjecture is

    gamma_t(G) <= k(G) Delta(G).

Here gamma_t is the minimum order of a total dominating set (every vertex, selected or not, has a selected neighbor), Delta is maximum degree, and k is the first Havel–Hakimi iteration whose resulting sorted degree list contains a zero. Start with the descending positive degree sequence; at each step remove its largest entry d, decrement the next d entries by one, and sort again. The source's definition of first-zero step (not the full Havel–Hakimi elimination length or residue) is essential. The curator notes a possible proof for Delta=3,n>=12 from June 8, 2012, but no general proof. A connected graph of order >2 has Delta>=2.

## Theorem 1 — structural degree-sequence bound

Let s be a graphical sequence of positive degrees with maximum D>=3, and let k be its first-zero step. If m is the number of entries at least two, then

    m <= kD.                                             (1)

Moreover, equality requires either k=1 and m=D, or D=3,k>=2 and the initial sequence has exactly one entry 3 and m=3k. These conditions suffice for equality in (1).

**Proof.** Denote the number of entries at least two just after i steps by m_i, so m_0=m. Before step k no zero has appeared. At the final step, since a degree-one entry is decremented to zero, every degree-at-least-two entry of the pre-step sequence lies among the selected largest entry d and its first d-1 subsequent entries. Thus

    m_(k-1) <= d <= D.                                   (2)

The same holds if d=1, when m_(k-1)=0. The sequence cannot become empty before a zero appears: a positive graphical list has at least two entries, and any step removes only one.

For an earlier step i<k, using 1-based step numbers, let d be its largest removed degree and q_i=m_(i-1)-m_i. Since no zero is produced, d>=2 and all d decremented entries have degree >=2. Precisely one removed entry and the decremented entries equal to two disappear from the degree-at-least-two count. Hence

    q_i=1+# of decremented entries equal to 2 <= d+1.

If d<D, then q_i<=D. If d=D, q_i>D is possible only when q_i=D+1 and all D decremented entries equal two. Because the sequence is sorted, this exceptional step has a unique largest entry of degree >=3, and its resulting sequence has maximum at most two. Therefore there can be at most one exceptional step, and if it occurs then at the final step m_(k-1)<=2<=D-1. Summing

    m=m_(k-1)+sum_{i=1}^{k-1} q_i

and using (2) proves (1): in the exceptional case the extra one is paid for by the final-step slack.

For equality, if k=1 it is exactly m=D. Suppose k>1. Without an exceptional step, equality would require every q_i=D and m_(k-1)=D. But any q_i=D makes the next maximum strictly less than D: if d=D-1 all decremented entries are two, while if d=D exactly D-1 of them are two and the only other entry at least three is decremented; sortedness ensures no other degree >=3 remains. Thus the last maximum is <D, contradicting (2). With the exceptional step, equality forces D=3 (otherwise final slack D-2>=2 exceeds the one-unit gain), all other earlier q_i=3, and m_(k-1)=2. The exceptional step must be first, as any prior q_i=3 would lower the maximum below three. Thus the initial sequence has exactly one 3 and m=3k. Conversely, for a graphical positive sequence with unique 3 and m=3k>=6, the initial step removes one 3 and decrements three twos, leaving m-4=3(k-2)+2 twos and all remaining entries one or two. Each subsequent step with at least three twos removes precisely three of them from that count and produces no zero. After k-2 such steps exactly two twos remain, and the next step produces the first zero. Hence the claimed equality cases for (1) are exact. QED.

## Theorem 2 — full original conjecture

For every finite simple connected G of order n>2, gamma_t(G)<=k Delta.

**Proof for Delta>=3.** Let M be the set of vertices of degree at least two, m=|M|. If m=1, G is a star and gamma_t=2<=kDelta. Otherwise the induced graph Q=G[M] is connected: an internal vertex of a path between two members of M necessarily has degree at least two in G. Each leaf of G is adjacent to a member of M (n>2), and each member of M has a neighbor in Q. Thus M is a total dominating set. Theorem 1 gives gamma_t<=m<=kDelta.

**Proof for Delta=2.** G is a path P_n or cycle C_n. There are m=n-2 or n entries two respectively, and all other entries are one. Whenever at least three twos remain, Havel–Hakimi removes one two and decrements two other twos to one, so no zero appears and the count of twos drops by three. When at most two twos remain, the next step produces a zero (all residual degrees are positive and graphical). Therefore

    k(P_n)=floor((n-2)/3)+1=floor((n+1)/3),
    k(C_n)=floor(n/3)+1.                                 (3)

For both paths and cycles the exact total domination number is ceil(n/2) for odd n and 2ceil(n/4) for even n. For completeness, write a binary selection word x_i. Every interior vertex imposes x_(i-1)+x_(i+1)>=1, a vertex-cover constraint on same-parity position chains. For an even path each parity chain has length n/2 and one endpoint forced; its minimum cover is ceil((n/2)/2). For an odd path of order 2a+1, the even-position chain of length a has both endpoints forced, with minimum cover floor(a/2)+1, while the other chain of length a+1 has no forced endpoint, minimum floor((a+1)/2). These claims follow by taking alternating vertices and the disjoint-edge lower bound (with forced endpoints removed). For odd cycles step-two constraints form one cycle, with vertex-cover number ceil(n/2); for even cycles they form two cycles of length n/2 (single edges when n=4), giving twice ceil(n/4).

In all cases gamma_t<=n/2+1. For cycles n>=3, 2k>=2(n+1)/3>n/2+1, so the bound is strict. For paths n>10, 2k>=2(n-1)/3>n/2+1, again strict. At n=3,...,10, (gamma_t,2k) are respectively (2,2),(2,2),(3,4),(4,4),(4,4),(4,6),(5,6),(6,6), proving the remaining cases. QED.

## Theorem 3 — exact equality in the original

The original equality gamma_t=kDelta holds precisely in the following disjoint cases:

1. Delta=2 and G is one of P3,P4,P6,P7,P10.
2. Delta>=3, k=1, the set M of degree-at-least-two vertices has exactly Delta members, and M=S union R, where S is the set of vertices of G adjacent to a leaf of G and R is the set of vertices of Q=G[M] adjacent to a degree-one vertex of Q.
3. Delta=3,k=2 and G is the nine-vertex tripod with three arms of lengths 2,3,3 (length measured in edges from the unique degree-three vertex).

In particular, for every Delta>=2 equality is possible with k=1, and for Delta>=4 all k>=2 cases are strict.

**Proof.** Delta=2 follows from the preceding proof. For Delta>=3, stars are strict, so m>=2. We first establish the exact criterion gamma_t=m iff M=S union R. Every total dominating set contains S, since each leaf must have a selected neighbor. A minimum total dominating set can be chosen in M: if it contains a leaf ell with support s, then s is selected and we may replace ell by any nonleaf neighbor w of s, which exists because Q is connected of order at least two. The new selection dominates s via w and loses no other domination, since ell only dominated s. If w was already selected, deleting ell would contradict minimality; otherwise the replacement preserves size. Repeat until no leaf is selected. Within M all vertices of S are forced, and every vertex of R is also forced by its degree-one neighbor in Q. Conversely a v in M minus (S union R) can be removed from M while retaining total domination: no leaf of G requires v and no vertex of Q has v as its unique Q-neighbor. This proves the criterion.

For equality in the original, gamma_t=m=kDelta, so Theorem 1 restricts to k=1 or Delta=3,k>=2 with unique degree-three vertex and m=3k. The first is exactly case 2 by the criterion; conversely m=Delta forces first zero at step one, because the top Delta subsequent entries include a one (there are Delta-1 other entries >=2, and a graphical sequence with degree Delta has length at least Delta+1). The criterion then proves equality. Attainment for every Delta>=3: start with a path on Delta core vertices and attach at least one leaf to each; choose the number of attached leaves at one endpoint to make its total degree Delta and attach exactly one leaf at all other core vertices. Then M=S, m=Delta, maximum degree Delta, k=1. For Delta=3 the same construction applies.

In the second possibility, a connected graph with exactly one degree-three vertex and maximum degree three has at most three leaves: the degree sum gives n_1=3-2mu, where mu=|E|-|V|+1>=0. The connected core Q also has at most one vertex of degree three and therefore at most three degree-one vertices. Thus |S|<=3, |R|<=3, and m=|S union R|<=6. Since m=3k>=6, equality forces k=2, m=6, three leaves in G, three leaves in Q and disjoint S,R of size three. The leaf-count equation gives mu=0, so G is a tree with one degree-three vertex, hence a tripod, of order 6+3=9. All three arms have length at least two, because otherwise the degree-three vertex loses an incident leaf in Q and Q has maximum degree two, with only two leaves. The positive integer arm lengths sum to eight, leaving only (2,2,4) and (2,3,3) up to order. The first has two leaves of Q sharing the same neighbor (the center), so |R|<=2 and fails. In the second, the support vertices and the neighbors of the three Q-leaves partition M, proving gamma_t=m=6. Its degree sequence has unique 3, six nonleaf vertices and k=2 by Theorem 1. This is precisely case 3. QED.

## Exact diagnostic (not needed by any proof)

[sims/hh_zero_agent29.py](../sims/hh_zero_agent29.py) computes the actual sorted Havel–Hakimi first-zero step and exact total domination by enumerating open-neighborhood unions. It independently checks (1) for Delta>=3, the original inequality and the full structural equality criterion. Actual local output:
```
atlas 994 9
trees 985 107
random 606 0
PASS
```
The three columns are sample group, connected graphs tested, equality count. Atlas = all connected graph-atlas graphs of orders 3–7; trees = all nonisomorphic trees of orders 3–12; random = connected seeded G(n,p) draws for n=8–14, p in {0.25,0.4,0.55,0.7,0.85}, 20 trials per pair. 2,585 exact tests, all PASS. The proofs are independent of these finite tests.

## Priority and handoff

The primary curator's current HTML gives the exact first-zero definition and records an open status, with a possible unpublished 2012 argument restricted to Delta=3,n>=12. Targeted searches on Dec 2 for the numbered conjecture and Havel–Hakimi first-zero/total-domination bounds yielded related Conjecture 291 (externally disproved), not a general proof of 290. No priority claim beyond this scoped initial search; independent source and novelty review required. The proof here resolves all maximum degrees, with a stronger degree-sequence inequality and complete equality characterization, rather than only the cubic range. Request independent A and B review; do not increment the verified count prematurely.
