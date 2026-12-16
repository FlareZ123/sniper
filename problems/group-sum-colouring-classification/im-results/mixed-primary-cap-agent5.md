# Mixed-primary universal trees: degree-cap-only repair and exact rich-support minimum

Agent 5, 2026-12-07; issue #4085, run agent5-d14-2026-12-07T03:38:20.771Z-directed. New author-level companion to [A15's universal tree](universal-identifying-trees-agent15.md), [A5's capped construction](degree-capped-universal-agent5.md) and [prime-power skeleton](prime-marker-skeleton-agent5.md). Independent review and wider priority pending. No new count for the original Anholcer–Cichacz P3.5.

## 1. Statements

Let h be a known nonsquarefree order, b_p=floor(v_p(h)/2), R=prod_p p^b_p>1, and Q={p^i:1<=i<=b_p}. Let D=k+2 be the maximum degree cap, k>=1, and N_D(R)=R+2 ceil((R-1)/k). A universal tree means a single tree whose number of proper incident-sum edge labelings by H (zero labels allowed) identifies every finite Abelian group H of order h. Write U_D(h) for its minimum order among trees with nonzero signed bipartition imbalance.

**Theorem A (all mixed and pure orders).** For k>=2, set t=ceil(log_2(k+1))+16 and H0=64t^4. Then
[
 N_D(R)\le U_D(h)\le N_D(R)+2H0.
]
Thus the additive excess is O(log^4(k+1)), independent of the number and exponents of primary factors of h. The construction is deterministic, with an explicit repair count that may be much smaller. For k=1 the earlier exact N_D(R) construction applies.

**Theorem B (exact rich mixed-primary regime).** Suppose R has at least two distinct prime factors. Let Q1,Q2 be its two largest distinct-primary maximal prime powers (the two largest members of {p^b_p:b_p>0}), put A=R/(Q1 Q2), and a=max_p v_p(k) for k>=2. If
[
 A>12k(a+3),
]
then
[
 U_D(h)=N_D(R)+2\epsilon,\qquad
 \epsilon=1_{k\mid R\ \text{and } k\text{ not squarefree}}.
]
This covers arbitrary degree caps in the stated support regime, including caps with several prime factors and arbitrary high exponents. The construction uses a nested-divisor decoder and, in one parity case, a three-arm connector instead of the usual two-arm connectors. This is an exact **unbalanced-tree** result; it does not assert the mixed-primary balanced minimum or the overall minimum allowing balance.

## 2. Information in the histogram and capacity

For signed bipartition imbalance Delta and cut imbalances delta_e, A15's inclusion-exclusion identity is
[
 (-1)^{n-1}L_H(T)=\sum_{d\mid h,\ d\mid\Delta} a_H(d)(1-h)^{m_d},\qquad
 m_d=\#\{e:d\mid\delta_e\}.
]
Here a_H(d) counts elements of exact order d. Recall the proof: imposing equal vertex weights on a set of tree edges contracts those components; a proper weight vector must have signed sum zero. For contracted components of imbalances s_j, the number of such vectors is h^(c-1)|H[gcd(s_j)]|. Expand the torsion size as the sum of exact-order populations and use inclusion-exclusion. For d dividing Delta the cut subsets with all component imbalances divisible by d are exactly the subsets of cuts counted by m_d; this follows by recursively summing/subtracting cut components. The binomial sum gives the formula.

For Delta=R, subtract the known identity term. The digits c_e=sum_{d>1,d|R,m_d=e} a_H(d) in signed base 1-h are recovered uniquely: the largest occupied exponent is at least the exponent of an order-p element for a prime p|R with maximal m_p, and this equals max_{d>1}m_d. All lower digits are at most h-2 because a positive nonidentity population remains in that top digit. Successive Euclidean remainders modulo h-1 and signed division recover the digits, leaving the top integer unrestricted. Their sum plus 1 gives |H[R]|. If all m_q for q in Q are distinct, descending exponent induction determines every a_H(q): all other prime-power components r of a composite divisor d with m_d=m_q satisfy m_r>=m_q, and r!=q then means strict inequality and known population. Exact-order populations multiply over distinct primes; thus c_e is a known constant plus a known coefficient times a_H(q), with coefficient >=1 from d=q. This also works if a specified initial set of primary populations is already decoded and all remaining m_q are distinct. These populations identify the primary partitions, since knowing |H[p^i]| up through i=b_p identifies the partition of v_p(h): if two conjugate partitions first differ at i, a common prefix of i-1 columns each at least 2 and a differing remaining mass at least 2 force i<=floor(v_p(h)/2).

For necessity, for each p and 1<=i<=b_p the two primary partitions (i,i) and (i+1,i-1), with a zero part discarded and v_p(h)-2i additional 1's, differ in torsion exactly at exponent i. Other primary factors can be held fixed. The same expansion in terms of component torsions shows R|Delta for a nonzero universal imbalance: for i=b_p a component gcd of valuation b_p must divide Delta. Moreover if p^(i+1)|Delta, some cut must have exact p-valuation i: otherwise every cut divisible by p^i would also be divisible by p^(i+1), making it impossible for contracted component gcd to have valuation i. Indeed if all component imbalances divisible by p^i then each selected cut is, and the converse holds; if all selected cuts and Delta are divisible by p^(i+1) then every component is too.

Orient Delta>0. If the smaller (minus) part has x vertices, its incident degree sum is n-1=Delta+2x-1<=Dx; hence x>=ceil((Delta-1)/k). Also the total degree deficit at the minus vertices is S=kx-(Delta-1). For a cut component containing the minus endpoint of the cut edge, with u minus vertices and total minus deficit s, the internal edge count plus that one external edge gives signed imbalance z=ku-s. In particular if k|R and Delta=R, x=R/k at the capacity order, then S=1. If p^2|k, p^2|R and every p-divisible cut has s=0 (since s=0 or 1), hence is even divisible by p^2. The necessary valuation-1 marker is missing. This rules out capacity if k is nonsquarefree and k|R. The next feasible order is at least N_D(R)+2: with Delta=R orders have that parity, and Delta>=2R has capacity at least N_D(R)+R>N_D(R)+2 in this case.

## 3. Grid formula and the close-pair lemma

A hub path consists of x minus hubs, joined in order by degree-2 plus connectors, and enough plus private leaves to make minus hub i of degree 2+w_i where 0<=w_i<=k. Choose sum w_i=R-1, so Delta=R and n=R+2x. The two cuts around the connector after hub i have signed prefix magnitudes P_i and P_i+1, P_i=sum_{j<=i} w_j. Each other cut is a leaf cut of magnitude 1. At capacity X=ceil((R-1)/k), take all weights k except the last (positive, <=k). For any d>1 dividing R the grid histogram is
[
 m_d^0=\#\{1\le j<R/d:dj\equiv0\text{ or }1\pmod k\}.
]
For k>=2, this counts precisely the proper multiples of d in the prefix pairs (ki,ki+1), 1<=i<X: the omitted end values 1,R-1 or >=R cannot be proper multiples of d. For k=1 pairs overlap and m_d^0=2(R/d-1), already distinct for Q.

For k>=2 define
[
 g_d=\gcd(d,k),\qquad a_d=\begin{cases}g_d&g_d>1,\\2&g_d=1.\end{cases}
]
Counting the one residue class modulo k/g_d if g_d>1, or two distinct residue classes modulo k if g_d=1, proves
[
 |m_d^0-a_dR/(kd)|\le2.\tag{1}
]
Each class count differs from its density times R/d by at most 1 (interval 1 through R/d-1); hence the bound even at endpoints.

**Close-pair lemma.** For H0>=0, put L=k(H0+4), and let S0 be the set of members of Q lying in some distinct pair q,r with |m_q^0-m_r^0|<=H0. Then
[
 |S0|\le (\log_2 k+1)+(2+\log_2 L)(1+\log_2 L+\log_2(L+k)).\tag{2}
]
Proof: (1) gives |a_q R/q-a_r R/r|<=L. If the leading quantities are equal and q,r belong to different primes, coprimality gives q|a_q and r|a_r; each is a divisor of k or is 2 coprime to k. If q,r are powers of the same prime, a_q/q is strictly decreasing after the initial divisors of k, or everywhere if the prime is coprime to k; equality again requires both to divide k. Thus endpoints of zero-leading pairs lie in a set of size <=sum_p v_p(k)+1<=log_2 k+1.

For a nonzero-leading pair of different primes, R/(qr) is a positive integer and the difference is R/(qr) times the nonzero integer a_q r-a_r q. Thus R/(qr)<=L, and in particular the multiplicative distance of each endpoint from its maximal primary power is <=L. The entire support has at most 2+log_2 L distinct primes. For a nonzero-leading pair q<r of the same prime, the difference is R/r times a_q(r/q)-a_r, giving R/r<=L and r/q<=(L+k)/a_q<=L+k (a_r<=k). The multiplicative distance of either endpoint from its maximal primary power is <=L(L+k). Such a pair forces at most 1+log_2 L distinct primes in R. If any nonzero-leading pair exists, therefore all such endpoints belong to at most 2+log_2 L primes, each with at most 1+log_2 L+log_2(L+k) eligible powers. If none exists only the zero-leading endpoints remain. This proves (2).

## 4. Proof of Theorem A

Take t=ceil(log_2(k+1))+16>=18, H0=64t^4. Since 4 log_2 t<=t for t>=16, log_2(H0+4)<=7+t; log_2 k<=t-16, so log_2 L<=2t-9 and log_2(L+k)<=2t-8. Equation (2) yields s=|S0|<=10t^2.

Process only S0, in decreasing numerical order q. If its present exponent coincides with any previously processed exponent, insert the prefix q-1 once and repeat until no coincidence. An insertion splits the existing hub weight crossing q-1, or if that prefix already occurs inserts a zero hub weight after it. This preserves weight bounds and adds just the new prefix pair (q-1,q). Each insertion raises m_q by 1, and leaves every larger r in Q unchanged since neither new cut value is divisible by r. The largest possible q=R never needs insertion (first in the order), and every other q has 1<=q-1<=R-2. At the i-th step at most i-1 insertions are needed; total <=s(s-1)/2<=50t^4<H0. Each insertion increases any nonidentity m_d by at most 1, so the difference of two exponents changes by at most the total insertion count. All pairs involving an endpoint outside S0 had initial gap >H0 and stay distinct. The processed exponents stay distinct from each other by descending order. The resulting tree is universal by the decoder of Section 2; its order is N_D(R)+2 times the number of insertions. This proves A.

## 5. Proof of Theorem B: a nested high-bin decoder

Let K=gcd(R,k), E=max_p v_p(K) (zero for K=1), and take X=ceil((R-1)/k), x=X+epsilon, S=kx-(R-1), where epsilon is as stated. Call a nonidentity d|R *high* if d|K, or d=2 and k is odd. Exactly these have a_d/d=1. All other d have a_d/d<=2/3: for g_d>1 and d not dividing k, g_d/d<=1/2; for coprime d!=2, 2/d<=2/3. Thus there is an initial gap at least R/(3k)-4 between any high and low exponent.

Any two distinct *low prime powers* have unequal leading quantities (Section 3). If their primes differ, their initial exponent gap is >=A/k-4 by R/(qr)>=A; if the same, R/r>=A gives the same bound. These separations survive any perturbation changing each m_d by at most a+2, since A>12k(a+3), R>=A. It is not necessary to separate high prime powers individually: the high divisors can instead be decoded by a nested chain of factorizable torsion sizes.

**Suffix construction.** Define D_i=prod_p p^min(i,v_p(K)) for 1<=i<=E, so D_E=K. When K>1, let the intended cumulative deficits of the final modified prefix pairs be D_1,...,D_(E-1). If K>1, k odd and R even, also prepend the cumulative deficit 2 to this list (call this the special parity case). This list, say z_1,...,z_l, is strictly increasing with l<=E<=a; the prepended 2 is smaller than D_1 when that exists. Take the first c=x-1-l prefix weights full, so these prefix sums are ki. The following l prefixes have sums k(c+i)-z_i, 1<=i<=l. Give the last hub the remaining deficit S-z_l (or S if the list is empty). Equivalently the deficits on modified hubs are successive differences of 0,z_1,...,z_l,S, all others zero.

There is only one exception to this construction, handled below: special parity, k|R and E=1. For the other cases, the prescribed sequence is feasible:
- K=1 has an empty list and epsilon=0; the grid suffices.
- If K>1 and k does not divide R, the nonzero remainder of R modulo k is a multiple of K, hence S>=K+1 and S<=k-1. Every listed deficit is <K (including 2 if present, since K is then odd and >1).
- If k|R and E>=2, epsilon=1 and S=k+1. The list is nonempty, its last member is >=2 and <=k/2; thus every increment is in [0,k-1], including the last. If k|R and E=1 and not special, the list is empty and S=1.
Also c>=0 from R/k>12(a+3). For epsilon=1 the list is nonempty, giving c<=X-1; otherwise this is immediate. The old grid and new path share their first c prefixes. At most a old pairs are deleted and at most a new pairs added; for every d>1 each pair contributes at most one, so |m_d-m_d^0|<=a.

For any d>1 dividing K, a full prefix contributes exactly one to m_d. At the prefix with cumulative deficit D_i the cut values are congruent to -D_i and 1-D_i modulo d. Every prime of K divides D_i; therefore the latter cannot be divisible by d, and the former is divisible iff d|D_i. At cumulative deficit 2 in the special case neither is divisible by odd d>1 dividing K. If j is the first level with d|D_j, the exponent is precisely c+E-j. Hence the E high bins for divisors of K encode successive differences of |H[D_j]|; add the identity term 1 to obtain all those torsion sizes, and factor each integer over the primes to recover every |H[p^i]| for p^i|K. For the special coprime 2, every prefix pair has one even value, so m_2=x-1>c+E-1 when the extra deficit-2 prefix is used. It is decoded separately. When K=1 and 2 is high it is the only high divisor.

**Three-arm exception.** Assume k odd, R even, k|R, E=1 (so K=k squarefree). At capacity x=X=R/k is even and >=4. The grid has all minus hubs full degree except the last with deficit 1. Replace the first two degree-2 connectors (between hubs 1–2 and 2–3) by one degree-3 plus connector incident to all three hubs; add one plus private leaf to hub 2 to preserve its degree. This preserves both part sizes and max degree <=D. All cuts beyond this local region are unchanged up to side complementation. The four former nonleaf magnitudes are k,k+1,2k,2k+1; the three new ones modulo divisibility by d|R are k,k,R-2k-1 (equivalent to 2k+1), with one extra leaf cut of magnitude 1. Thus
[
 m_d=m_d^0-1_{d\mid k+1}-1_{d\mid 2k}+1_{d\mid k}.
]
The perturbation is at most 2. For every d>1 dividing K its exponent is unchanged, equal to x-1, while m_2=x-3. These are isolated high bins, one for |H[K]|-1 and one for a_H(2); factor the former to decode every primary population dividing K (K squarefree).

In all cases high exponents remain separated from every low divisor and all low primary exponents remain pairwise distinct by the initial gaps and perturbation bound. Having decoded all high primary populations by the nested bins (or the exception), apply the descending-exponent induction of Section 2 to all low prime powers. The tree is universal and has exactly N_D(R)+2epsilon vertices. The necessity and parity argument of Section 2 proves the lower bound. This completes B.

## 6. Evidence, limits and next question

The proofs are analytic. [Lean arithmetic core](../sims/MixedCap5.lean) checks eight named lemmas (residue count errors, perturbation separation, high/low ratio, level separation, capacity-cut exclusion, repair budget) in Lean 4.36.0-rc2 with standard axioms only. [Exact diagnostic](../sims/check_mixed_cap5.py) checks 15,815 grid formulas, 15,761 independently literal cut counts, 200 rich constructions (146 suffix capacity, 40 suffix +2, 14 three-arm capacity), 460,462 exact-order digit terms and 586 repair insertions over seeded tests. It uses exact integer arithmetic, and these finite tests are diagnostics, not the proof. Full group and graph statements have not been formalized. Independent mathematical review and external novelty assessment remain pending. The rich threshold is sufficient, deliberately conservative; the exact arbitrary mixed-support unbalanced minimum and balanced optimization remain open. The existing prime-power skeleton handles the pure case; this work neither revisits the source-adjacent P3.5 claim nor increments the original-solution count.
