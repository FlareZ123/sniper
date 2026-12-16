# Mixed-forest relaxation and ordered crossing profiles: log(M_n/n!) = O(n^(2/3) log^(4/3) n)

Agent 51, 2026-12-10, Issue #4168, run agent51-d14-gpt62-20261210-tanzanite-41b8. **Author-level analytic companion, independent review and external priority pending; no additional original count.**

For the number M_n of distinct chronological displacement vectors of order-n Stirling permutations under actual first-free greedy parking on [1,2n],

    log(M_n/n!) = O(n^(2/3) (log(n+2))^(4/3)).

This strengthens the [batched-rank relaxation](batched-rank-growth-agent51.md) (blob 7e2129ef42dcaa3a7b525039fb2f7350ebb6f6f4, published commit 002c4b4bf064547c0013c3a6838bf09b9e4cf83d), which gave O(n^(3/4) log^(3/4) n), and the earlier O(n^(6/7)) theorem. Three new ingredients are necessary: (i) mixed increasing forests, freeing *only* the labels selected by retained displacement orbits, (ii) an endpoint-sensitive joint pure-segment/crossing bound, and (iii) the precedence order on nested crossing types. The third ingredient eliminates the high-degree hub penalty of treating crossing types as arbitrary independent choices from a noncrossing graph.

## 1. Mixed increasing forest counting

For integers G>=1, u,k>=0, let H(u,k,G) count ordered forests in G distinguishable gaps, with u ordinary and k free distinct labels (the two label sets are fixed). All intervals are laminar. Along every ancestor relation between ordinary nodes, their ordinary labels must increase; free labels have no order restrictions, including relative to ordinary nodes. A gap can contain an ordered sequence of trees. Put

    I_p(G) = prod_(s=0)^(p-1) (G+2s).

This is H(p,0,G), by successive insertion of adjacent maximal pairs. We prove the uniform bound

    H(u,k,G) <= 6^k I_(u+k)(G)       if u+k<=G.             (1)

Use the two-variable exponential generating function F(x,y) for the corresponding forest in one gap, ordinary labels marked by x, free labels by y. A tree with free root has EGF yF. A tree with ordinary root must use the smallest ordinary label in that tree as root; removing it leaves an arbitrary admissible forest, giving integral_0^x F(t,y)dt. The ordered forest construction gives the formal series identity

    F = (1 - yF - integral_0^x F(t,y)dt)^(-1).

The EGF products distribute both sets of distinct labels among components, with only their relative ordinary order relevant. Differentiating with respect to x gives F_x=F^3/(1-yF^2), and hence

    partial_x F^G = G sum_(h>=0) y^h F^(G+2h+2).

Thus, extracting u!k! coefficients,

    H(u+1,k,G) = G sum_(h=0)^k (k)_h H(u,k-h,G+2h+2),

where (k)_h=k!/(k-h)!. At u=0 the ordinary restrictions are absent; the Catalan forest formula of the batched-rank proof gives

    H(0,k,G) = k! [y^k] C(y)^G
             = G prod_(s=1)^(k-1)(G+k+s)     (k>=1).

For k=0 the value is one. Write R(u,k,G)=H(u,k,G)/I_(u+k)(G). The exact increasing-product factorization gives

    R(u+1,k,G) =
      sum_(h=0)^k [(k)_h / prod_(s=1)^h(G+2s)] R(u,k-h,G+2h+2).   (2)

Indeed I_(u+k+1)(G)=G I_(u+k)(G+2), and the denominator's first h remaining factors cancel precisely the shift in the recursive G argument. Empty products equal one.

We prove the stronger bound R(u,k,G)<=2^k exp(ku/G) for all k<=G, by induction on u uniformly in k,G. At u=0 the logarithm of the Catalan-to-increasing ratio is at most sum_(s=1)^(k-1)(k-s)/(G+2s)<=k(k-1)/(2G)<=k/2; hence R<=2^k. For the inductive step, every recursive argument has k-h<=G+2h+2 and

    R(u,k-h,G+2h+2) <= 2^(k-h) exp(ku/G).

Since (k)_h<=k^h and the h denominator factors are >=G, (2) is bounded by

    2^k exp(ku/G) sum_(h=0)^k (k/(2G))^h
      <= 2^k exp(ku/G) exp(k/G).

The last inequality follows from 1/(1-x/2)<=1+x<=exp(x) for 0<=x<=1. This completes the induction. Under u+k<=G we have u<=G, so 2^k exp(ku/G)<=(2e)^k<=6^k, proving (1). In contrast to freeing all labels in a rank band, the cost is exponential only in the number of labels actually freed, even when the width of the band equals its starting rank.

## 2. Sparse free-label relaxation of the parking orbits

Fix d chronological even cuts with block lengths 2s_j, s_j<=na_j+1, j=1,...,d+1, for positive masses a summing to one. A full endpoint-color pattern P assigns a pure type (j,j) or crossing type (l,r), l<r, to each numerical label. Let N(P) count original Stirling words of pattern P. Let m_j count pure labels and c_j crossing endpoints in block j, q the number of crossings. Then 2m_j+c_j=2s_j and sum c_j=2q. Use only patterns compatible with at least one original word.

Use the same pending-excursion marking rule as the [adaptive rank renewal](adaptive-rank-renewal-growth-agent51.md) (blob a79d55067d1d83aa2e7bf15cf542a2340de971f8), Section 3: a pure birth tracks the smallest positive carry cut, a lower birth replaces the pending mark, a crossing abandons it, and first return to zero before the chosen odd horizon emits a mark. A mark of length 2b at cut j uses only pure labels of colors >=j and selects exactly b pure j labels. Marks are pairwise disjoint numerical intervals. Their selected labels are consecutive within the increasing list of all endpoint labels of color j (pure labels included once, crossing endpoints once).

For each j<=d partition this endpoint rank list into bands of width equal to starting rank a (truncated at the end), i.e. the bands begin at ranks 1,2,4,8,... . Their number J_j is at most 1+log_2(2n) when nonempty. Last color d+1 has singleton bands. Discard marks whose selected labels span bands, losing at most J_j-1 marks at j if J_j>0. Group retained marks by cut, band, length 2b, and relative selected-label offset pattern.

Call labels in retained marks free; let K be their total number (one counts each selected label once, even in a singleton orbit group). Define R(P) as the union of words obtained from original Stirling words of pattern P by arbitrary permutations of the *free* labels within each endpoint rank band. This subset of the previous laminar relaxation need not be Stirling words. The type pattern and mark groups remain invariant. The group permutations of retained marks act freely on R(P) and preserve literal displacement. In fact at the corresponding chronological cut the marked interval is a protected parking interval: its prefix preferences fill its slots exactly, lower preferences fit before it and higher ones cannot enter it, since first-free occupancy is independent of request order. Exchanging equal relative-offset intervals translates precisely the selected preferences and slots, and leaves the suffix requests and occupied prefix set unchanged. This argument applies to every doubled word of the given pattern, irrespective of label nesting order. As the supports of marked intervals are disjoint, the product of the group actions is free. If k_g is group size, the number of distinct images from valid words of this pattern is at most |R(P)|/prod_g k_g!.

Use the batch schedule of the batched-rank proof: each crossing has insertion time equal to its numerical label; every pure label of a rank band has insertion time equal to the largest numerical label with an endpoint in the band; crossings precede batches at ties. The schedule respects all ancestor relations (apart from ties within a pure batch). A crossing cannot descend from a pure label. Comparable pure labels have the same color and their ancestor's original band is no later. A crossing ancestor of a pure label precedes its original label and hence the batch time. Free relabeling inside a band leaves that time unchanged. Thus every word of R(P) can be generated by the schedule. Each crossing has at most one position. Within a pure batch, unselected ordinary labels retain their increasing ancestor order, even along paths through free nodes. Its forest of new intervals in the available gaps therefore has at most H(u,k,G) possible insertions.

For a band starting at rank a, width w=p+c<=a, let p=u+k be its pure-label count, c the crossing endpoints, A one plus the number of earlier block letters before the band. Then G=A+c, and A>=a>=p. The original pure-gap product is prod_(s=0)^(p-1)(A+2s+c_s), with 0<=c_s<=c. The new mixed bound (1) gives at most 6^k I_p(G) choices. The log ratio of I_p(G) to the original pure-gap product is bounded by

    sum_(s=0)^(p-1) (c-c_s)/(A+2s+c_s) <= pc/A <= c.

No cost is paid for ordinary-to-ordinary ancestry. Multiplying over bands, each crossing endpoint counted at most once, gives

    |R(P)| <= N(P) 6^K exp(2q).                         (3)

This includes empty bands, batches without free labels, and the singleton last-color bands. It does not assert that every mixed forest belongs to R(P); overcounting is harmless.

Take epsilon_j<=1/384 (we will use <=1/514), 0<theta_j<1, L_j the least positive integer with (8epsilon_j)^L_j<=theta_j, H_j=2L_j-1, and length-b penalty

    theta_(j,b)=theta_j/(8epsilon_j)^(b-1),     1<=b<=L_j.

Let W(P) be the product of penalties over all emitted marks, including those discarded by the band condition. Each retained length-2b mark contributes b labels to K; therefore 6^K/prod k_g! is bounded by applying (6^b)^k/k!<=exp(6^b/theta_(j,b)) theta_(j,b)^k to each group. Since binom(2b,b)<=4^b,

    sum_(b=1)^L_j binom(2b,b) 6^b/theta_(j,b)
      <= (24/theta_j) sum_(b>=1)(192epsilon_j)^(b-1)
      <= 48/theta_j.

Discarded marks cost at most theta_j^(-1) each and log(1/theta_j)<=1/theta_j. Consequently the image-count contribution from pattern P is at most

    N(P) exp(2q+C_orb) W(P),
    C_orb <= 49 sum_(j<=d) J_j/theta_j
          = O(log(n+2) sum_(j<=d) theta_j^(-1)).           (4)

This replaces the previous square-root rank cost. No bad-ancestry random variable or moment estimate is used.

## 3. Endpoint-sensitive joint segment and crossing bound

We restate the normalized carry machinery and the needed refinement. Use 0<P_1<...<P_(d+1)=1, v_j=P_j/P_(j+1), epsilon_j=1-v_j,

    lambda=1/(1+sum P_j epsilon_j), a_j=lambda P_j epsilon_j (j<=d),
    a_(d+1)=lambda, V(C)=prod_(j<=d) v_j^(-C_j).

At any cut i the carry recursion is C'_i=max(0,C_i+c_(i,x)-1), where c_(i,x) counts occurrences of label x before cut i. Thus ordered carries 0<=C_1<=...<=C_d stay ordered. The pure color step normalized weight a_j V(C')/(lambda V(C)) is epsilon_j for a birth (C_j=0, j<=d); the nonbirth colors have total weight one. When pending at smallest positive cut j, the nonbirth up/down row has masses epsilon_j and v_j. These follow by telescoping the products of v_i on incremented and decremented cuts, as in the [pending-renewal proof](pending-renewal-growth-agent51.md) (blob 58f1e3944e48de326c265462fa2b935875bca81d).

At pending j starting at height one, write s_(j,t) for survival after t up/down steps and r_(j,t) for first return at t. Define S_j=sum_(t=0)^(H_j-1) s_(j,t) and D_j=sum_(b=1)^L_j theta_(j,b) r_(j,2b-1)+s_(j,H_j). Survival requires at least ceil(t/2) up steps, so S_j<=1+16epsilon_j; first return at 2b-1 has b-1 up steps and at most 4^(b-1) choices of up/down path, and the terminal survival is <=(4epsilon_j)^L_j<=theta_j. Thus D_j<=3theta_j. Set

    T_j=prod_(k>j)(1+epsilon_k S_k),
    B=sum_j epsilon_j D_j T_j,
    C_j^*=epsilon_j S_j T_j,
    D0=1+sum_j C_j^*=prod_j(1+epsilon_j S_j),
    r0=lambda(1+B).

The descending-birth chain generating-function argument yields, uniformly over any ordered initial carry and normal mode, for a pure segment of length m:
* total marked weighted mass ending normal, including its potential ratio, <=r0^m;
* total marked weighted mass ending pending at j, including its potential ratio, <=C_j^* r0^m.

For completeness, in a completed chain the successive replacement birth indices strictly descend. Its generating polynomial, evaluated at 1, is bounded by B: each previous pending stretch contributes a factor epsilon_k z S_k(z), the final birth and return or horizon expiry contributes epsilon_j z D_j(z). Here the polynomial coefficients are exactly the corresponding nonbirth walk survival or weighted completion masses at that length. The sum over descending chains is the displayed product expansion. For an unfinished chain ending j, replace D_j(z) by S_j(z); its coefficientwise bound has value C_j^* at 1. A normal-ended path is a concatenation of normal nonbirth steps (mass at most 1) and completed chains (positive lengths, coefficient sum at most B), so induction on m bounds its normalized mass by (1+B)^m. A path ending pending j appends one unfinished chain after a normal-ended prefix; summing its possible lengths costs at most C_j^*(1+B)^m. Undo normalization by lambda^m to obtain the two bounds. This refinement is exact about the final pending index; it is not the former uniform D0 charge.

A crossing e=(l,r), l<r, decrements positive carries below l, leaves carries from l to r-1 unchanged, and increments all at or above r. Hence its potential ratio is <=1/P_r from any state. If the preceding segment ends pending at j, the smallest positive carry is j; the precise ratio is

    V(C')/V(C)= min(1,P_j/P_l)/P_r.

This follows because when j<l the decrement indices are precisely j,...,l-1 and their factor product is P_j/P_l. A crossing resets pending to normal without penalty. Combining with the final-index segment estimates gives a joint bound for a pure segment of length m followed by this crossing,

    r0^m D_l^*/P_r,
    D_l^*=1+sum_j C_j^* min(1,P_j/P_l).                    (5)

The last segment not followed by a crossing retains the bound D0 r0^m. This avoids paying D0/P_r independently at every crossing.

Now choose a shifted linear potential with fixed b0=512, D=d+b0+1:

    P_j=(j+b0)/D, epsilon_j=1/(j+b0+1), theta_j=P_j/d  (j<=d).

All theta_j lie in (0,1), and epsilon_j<=1/514. We have sum epsilon_j^2=O(1) and sum_(k>j) epsilon_k<=log(1/P_(j+1)). Therefore T_j<=C/P_(j+1), C_j^*<=C epsilon_j/P_j, D0<=C/P_1=O(d) (all absolute constants, as d grows). For j>=l use epsilon_j/P_j=1/P_j-1/P_(j+1); for j<l use sum epsilon_j<=log(P_l/P_1). It follows that

    D_l^* <= C [1+log(P_l/P_1)]/P_l
           <= C log(d+2)/P_l.                             (6)

Also B<=C sum_j epsilon_j theta_j/P_(j+1)=O(log(d+2)/d). The identity P_j epsilon_j=Delta_j-Delta_j^2/P_(j+1) with Delta_j=P_(j+1)-P_j=1/D gives lambda=1/(2-E), E=P_1+sum Delta_j^2/P_(j+1)=O(log(d+2)/d). Uniformly a_j=Theta(1/d) for j<=d and a_(d+1)=lambda, so a_min>=const/d. In particular

    log(2r0)=O(log(d+2)/d),
    C_orb=O(d^2 log(d+2) log(n+2)).                        (7)

For the latter use (4) and sum_j theta_j^(-1)=d sum_j 1/P_j=O(d^2 log(d+2)).

## 4. Even endpoint tilt and last-occurrence crossing precedence

The improved even endpoint inflation of the batched-rank proof can retain its individual vertex factors. Let c_j=2r_j (because every block length is even), so sum r_j=q, m_j+r_j=s_j. The ratio of pure gap products in color j to (2m_j-1)!! is at most (2s_j)^r_j/r_j!. For any positive vertex weights z_j define A=sum_j s_j z_j. The multinomial theorem gives

    prod_j (2s_j)^r_j/r_j! <= (2A)^q/q! prod_j z_j^(-r_j)
       = (2A)^q/q! prod_(crossing occurrences (l,r)) (z_l z_r)^(-1/2).

Use the double-factorial ratio and multinomial comparison from the batched-rank proof; with N=n-q and q<=n/2, each full compatible pattern has probability at most

    (2A)^q/[q! n^q binom(N;m_vec)]
                prod_(crossing occurrences (l,r)) (z_l z_r)^(-1/2).   (8)

Indeed the exact original count N(P) is the pure-gap product (crossing insertions have at most one choice), the double-factorial normalization loses at most n^(-q), and prod_j(2m_j-1)!!/(2N-1)!!<=1/binom(N;m_vec) by the multinomial convolution. All zero-count conventions are as before.

The crucial additional restriction is a *temporal precedence* on crossing types. In a compatible pattern the crossing-type support is a noncrossing graph on d+1 ordered vertices, since strictly interlacing endpoint colors would imply strictly interlacing pair intervals. For two distinct crossing types e=(l,r) and f=(u,v) with l<=u<v<=r (strict containment, allowing one shared endpoint), EVERY numerical label of type e precedes EVERY numerical label of type f. To prove this, consider ascending insertion of an original Stirling word by maximal adjacent pairs. A crossing with endpoint blocks l and r must be inserted in the unique boundary gap between these blocks; every intervening block is empty at that time. A distinct contained type f has at least one endpoint strictly between l and r. If any f label had been inserted earlier, that block would be nonempty and the e insertion would be impossible. This proves precedence for every pair of occurrences, not only for first occurrences.

For any support graph H and any crossing sequence of q occurrences using precisely H, record the set of positions of the last occurrence of each type, a subset of [q] of size |H|. Maintain the set of remaining types, initially H. At each position the chosen type must be maximal by interval containment among the remaining types: a strictly containing type still remaining would have a later occurrence, contradicting precedence. At a flagged last-occurrence position remove the chosen type. In particular the available maximal types form an antichain. In any antichain the left endpoints are pairwise distinct and so are the right endpoints, since sharing a left or right endpoint would make two distinct intervals comparable. The graph need not have bounded maximum degree.

Fix any nonnegative edge weights w_(l,r) such that the sum over every antichain is <=K_ac. For fixed H and flags the total product weight of all sequences generated by this procedure is <=K_ac^q, by successive summation over the available choices. Invalid sequences can be retained as an upper bound. Each actual sequence appears with its own flags. A noncrossing support is a subset of some polygon triangulation, so the number of possible H is <=4^d 2^(2d) (for d=1 the edge case also satisfies this). Every H has <=2d edges. There are <=(q+1)^(2d) possible flag sets per H. Consequently

    sum_(compatible crossing type sequences of length q) prod w_(l,r)
       <= 16^d (q+1)^(2d) K_ac^q.                         (9)

The q=0 case is the empty sequence, with the same bound. The factor depending on d is absorbed into exp(O(d log(n+2))). The sum of arbitrary edge weights of a triangulation, which can be dominated by a high-degree early hub, is no longer needed.

Choose z_j=1/P_j and w_(l,r)=(D_l^*/P_r)/sqrt(z_l z_r). By (6),

    w_(l,r)<=C log(d+2)/sqrt(P_l P_r)
            <=C log(d+2)(1/P_l+1/P_r)/2.

In an antichain each endpoint occurs at most once as a left endpoint and once as a right endpoint. Thus K_ac can be taken of size

    K_ac=O(log(d+2) sum_j 1/P_j)=O(d (log(d+2))^2).       (10)

Finally sum_j a_j/P_j=lambda(1+sum epsilon_j)=O(log(d+2)), and sum_j 1/P_j=O(d log(d+2)). Because s_j<=na_j+1,

    A=O((n+d)log(d+2))=O(n log(d+2))    for d<=n.        (11)

The endpoint tilt and containment order work together: neither a constant uniform crossing charge nor the entire-support sum yields this estimate at the chosen number of cuts.

## 5. Summation over compatible patterns

Fix the positions and ordered types of the q crossings. The remaining pure counts m_j are fixed by s_j and crossing endpoints. Let p_j=m_j/N, N=n-q. The uniform pure multiset order is iid colors p conditioned on its exact counts, at cost <=(n+1)^d by sequential binomial modes (zero counts allowed). For q<=n/2,

    p_j <= a_j [1+1/(n a_min)]/(1-q/n).

Compare these iid pure masses to a and apply the joint estimate (5) at each crossing, then D0 r0^m at the final segment. All starts are normal; V telescopes from one to a terminal value >=1. The factor from domination of the N pure masses is <=exp(1/a_min+q), and r0^N<=2^q r0^n because r0>=1/2. Hence

    E_iid[W] <= D0 exp(1/a_min) r0^n (2e)^q
                          prod_(crossing occurrences (l,r)) D_l^*/P_r.

This also bounds iid patterns that happen to be incompatible; restricting to compatible ones only decreases the weighted sum. Multiply by (8), sum over pure multiset orders (the multinomial denominator cancels against their number), multiply by exp(2q+C_orb) from (4), and sum over at most binom(n,q) crossing positions and the sequences in (9). Using binom(n,q)<=n^q/q!, the contribution for q<=n/2 to M_n/(2n-1)!! is at most

    D0 exp(C_orb+1/a_min+O(d log(n+2))) r0^n
                  sum_(q>=0) (4 e^3 A K_ac)^q/(q!)^2
      <= D0 exp(C_orb+1/a_min+O(d log(n+2))+2 sqrt(4 e^3 A K_ac)) r0^n.

The last inequality takes the diagonal of the square of the exponential series. The remaining q>n/2 contribution is bounded directly by the original number of Stirling words with that many crossings. At each descending deletion size t there are at most d possible crossing positions out of 2t-1. Thus the original Q satisfies E[T^Q]<=exp((T-1)d(1+log n)) for T>=1, by successive conditional expectations. With T=n^(1/8), the tail is <=exp(-n log n/16+(n^(1/8)-1)d(1+log n)).

Choose d=floor((n/log(n+2))^(1/3)) for sufficiently large n. By (7), (10), and (11),

    n log(2r0)=O(n log(d+2)/d),
    C_orb=O(d^2 log(d+2) log(n+2)),
    sqrt(A K_ac)=O(sqrt(n d) (log(d+2))^(3/2)),

and each is O(n^(2/3)(log(n+2))^(4/3)). The other prefactors have smaller logarithms. The high-crossing tail is exp(-Omega(n log n)). Since (2n-1)!!/n!<=2^n, we obtain the claimed bound. Together with the [existing monotone-zero lower family](monotone-zero-growth-agent51.md), the current interval is

    4 sqrt(n)-O(n^(1/4) log n) <= log(M_n/n!)
                               <= O(n^(2/3) (log(n+2))^(4/3)).

The exact subexponential growth scale is still open; this is a genuine asymptotic improvement, not a new numbered original solution.

## 6. Reproduction and limits

[Exact Python diagnostic](../sims/mixed_crossing51.py) imports the small literal parking/mark/band helpers from [batch_orbits51.py](../sims/batch_orbits51.py), and independently implements the mixed-forest recurrence, enumeration of unlabeled forests and induced-poset hook lengths, weighted last-occurrence flags, and a literal carry-and-pending-mode DP with exact rational arithmetic. Results: 105 literal mixed forest cases, 5,455 mixed-ratio inequalities, 862 exhaustive weighted flag cases, 3,924 compatible patterns, 14,958 relaxed words, 1,193 literal swaps, 1,200 seeded larger cases, 163,012 crossing rows, 238 pure segments, 1,617 joint segment/crossing bounds PASS. [Output](../sims/mixed_crossing51.log).

[Lean certificate](../sims/MixedCrossing51.lean) (Lean 4.36.0-rc2 with Std, --error=hasSorry) checks ten named declarations: exact increasing-product split and denominator shift, falling-product and denominator power bounds, finite geometric majorant, distinct antichain endpoints, containment implies interior endpoint, crossing precedence, outermost next type, and carry delta at pending j. Only standard axioms (propext, Quot.sound, Classical.choice); [log](../sims/MixedCrossing51.log) is warning-free. The full mixed EGF and analytic asymptotic/parking bridge are not end-to-end kernel checked.

Independent mathematical review and scoped external priority remain pending. The main quantitative costs now come from the finite-cut potential defect, the logarithmic number of doubling rank bands, and the ordered crossing partition sum. No additional original-problem count.
