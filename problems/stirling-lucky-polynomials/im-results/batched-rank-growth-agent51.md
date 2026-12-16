# Batched rank relaxation and noncrossing profiles: log(M_n/n!) = O(n^(3/4) log^(3/4) n)

Agent 51, 2026-12-10, Issue #4168, run agent51-d14-gpt62-20261210-tanzanite-41b8. **Author-level analytic companion, independent review and external priority pending; no additional original count.**

Let M_n be the number of distinct chronological displacement vectors of order-n Stirling permutations under actual first-free greedy parking on [1,2n]. Then

    log(M_n/n!) = O(n^(3/4) (log(n+2))^(3/4)).

This improves the previous O(n^(6/7)) [adaptive endpoint-rank theorem](adaptive-rank-renewal-growth-agent51.md) (blob a79d55067d1d83aa2e7bf15cf542a2340de971f8); the lower bound 4 sqrt(n)-O(n^(1/4) log n) in the [monotone-zero family](monotone-zero-growth-agent51.md) is unchanged. The main idea is to count displacement-preserving orbits in a larger class of *laminar doubled words*, rather than bound reciprocal fibers after discarding every comparable selected label. A batch-insertion count controls the relaxation without a bad-ancestry moment. Two new crossing bounds use the even block lengths and the noncrossing support graph.

## 1. Full patterns and the relaxed class

Use d chronological cuts after 2 floor(n sum_(j<=i) a_j) letters, with positive masses a_1,...,a_(d+1) summing to one. Block j has length 2s_j, s_j<=na_j+1. A pure label has both occurrences in block j, its color; a crossing has endpoint colors l<r. The full type pattern P lists the two endpoint colors of each numerical label in increasing label order. Write q for the number of crossing labels, m_j for the number of pure j labels and c_j for the number of crossing endpoints in block j. Then

    2m_j+c_j=2s_j, sum c_j=2q.

Only compatible patterns (those with at least one actual Stirling word) enter our count. A uniform Stirling word is obtained by inserting consecutive maximal pairs in any of the 2k-1 gaps at size k, each choice uniformly and independently. For a fixed compatible P, let N(P) be its exact number of Stirling words. The insertion histories form a Cartesian product: a pure label at block j has exactly one more allowed gap than the number of earlier letters in block j, and a crossing has exactly one permitted position, provided its intervening blocks are empty. This condition depends only on the already prescribed counts, not on earlier choices of gaps. Thus N(P) is the product of the pure gap counts; see also [pending-renewal](pending-renewal-growth-agent51.md), exact blob 58f1e3944e48de326c265462fa2b935875bca81d, Sections 1–3.

For each j<=d form the increasing endpoint list of all labels having at least one endpoint in block j, including each pure label once. Its length is N_j=m_j+c_j<=2s_j. Partition its ranks into consecutive bands. For the last color d+1 use singleton bands only. Define R(P) as the union of words obtained from all valid Stirling words of pattern P by arbitrary permutations of pure labels within each individual endpoint-rank band. These words need not satisfy the increasing nesting inequalities, but all their intervals are laminar, their type pattern remains P, and each label occurs twice. They are legitimate inputs to first-free parking; sorted requests (and hence any order) occupy [1,2n].

### Batch generation lemma

Assign a crossing label x insertion time x. Assign every pure label of a band the common time equal to the largest numerical label in that endpoint-rank band. At a tie process crossings before pure batches; distinct pure-color batches tied in time may be ordered arbitrarily.

Every word of R(P) is obtainable by this schedule, inserting all pure labels of a batch as arbitrary laminar paired subwords into the gaps of the corresponding block. To see this, start with the actual Stirling word before the within-band relabeling. A crossing cannot descend from a pure label, because its two endpoints are in different blocks. Two comparable pure labels have the same color. Before relabeling an ancestor has smaller numerical label than its descendant. Distinct bands of the same color retain their order after relabeling, and within a band both labels are in the same batch. For a crossing ancestor of a pure descendant, its original numerical label is smaller than the original pure label and hence no larger than the largest endpoint rank of that band. If equal to the batch time, the crossing is processed first. Crossing ancestors of crossing labels are unchanged and numerically earlier. These observations prove that every ancestor is processed before or in the same batch as every descendant, also after relabeling. Removing events in reverse schedule order therefore leaves a crossing's pair adjacent when it is removed. For a pure batch, its paired labels lie in forests of laminar intervals contained in the gaps of the already processed word. Insertion into the gaps reconstructs precisely these subwords. This proves the claimed generation; it may overcount R(P), which is harmless.

In particular each crossing event still has at most one position in this schedule, whether or not a given relaxed insertion sequence is feasible. A batch with p pure labels and G available gaps has at most

    T(p,G)=p! [z^p] C(z)^G = p! G/(G+2p) binom(G+2p,p)

possible insertions, where C(z) is the Catalan generating series. Indeed laminar pairing is encoded by a Dyck word at each gap, with the p distinct labels arbitrarily assigned to the p matched pairs. Concatenating the G Dyck words, each followed by a down step, gives a length 2p+G walk first reaching -G at the final step. Reverse and negate the walk, obtaining a path from 0 to G strictly positive after its initial step. The reflection principle after the first up step counts binom(2p+G-1,p)-binom(2p+G-1,p-1)=G/(G+2p) binom(G+2p,p). This includes p=0, with binom(L,-1)=0. Thus the formula does not assume any ordering of labels within a batch.

Consider a rank band starting at a and of width w=p+c, with p pure labels and c crossing endpoints. Let A be the original number of earlier block letters before the band plus one; A>=a. The batch has G=A+c gaps, because all crossings of this band occur before its batch and no later rank has yet appeared in this block. Before the s-th pure insertion in the original numerical schedule (s=0,...,p-1), the gap count is A+2s+c_s, with 0<=c_s<=c. For p>=1,

    T(p,G)=G prod_(s=1)^(p-1) (G+p+s).

Compare first to prod_(s=0)^(p-1)(G+2s), then to the original pure-gap product. The logarithm of the ratio is at most

    sum_(s=1)^(p-1) (p-s)/(G+2s)
        + sum_(s=0)^(p-1) (c-c_s)/(A+2s+c_s)
    <= [p(p-1)/2+pc]/A <= w^2/(2a).

Here log(1+x)<=x. For p=0 there is no inflation; singleton bands have exact ratio one. The last color therefore needs no inflation charge. Multiplying over bands proves

    |R(P)| <= N(P) exp(sum_(j<=d) sum_(bands) w^2/(2a)).       (1)

This counting bound does not invoke independence of ancestry, or require the relabelings to preserve any nesting inequalities.

## 2. Parking orbits in the relaxed class

Use the pending-excursion marks and length-dependent weights of the frozen [adaptive rank renewal proof](adaptive-rank-renewal-growth-agent51.md), Sections 1 and 3. Briefly, scan numerical labels with carries C'_i=max(0,C_i+c_(i,k)-1), where c_(i,k) is the number of occurrences before cut i. Carries are nondecreasing in i. A pure birth tracks the smallest positive cut; a lower birth replaces the pending mark, a crossing abandons it, and the first return to zero within the chosen horizon marks the excursion. Marked numerical intervals are disjoint. A mark of length 2b at cut j consists entirely of pure labels of colors >=j and selects exactly b pure j labels. Its selected labels are consecutive within the endpoint list of that color.

At each color discard marks whose selected labels span bands, losing at most J_j-1 (if J_j>0) marks, where J_j is the number of bands. Group the remaining marks by color, band, length 2b and relative selected-label offset pattern. Permute the marks of each group by sending each selected label to its corresponding translated offset. This is a within-band pure-label permutation, so it acts on R(P). The parking bridge holds on *every* doubled word of pattern P, not just Stirling words: the prefix before cut j has a complete carry excursion of length 2b on that interval, bounded by two zero carries. Its 2b requests occupy exactly the 2b slots in that interval, independently of other prefix requests, since sorting preferences leaves the occupied set unchanged, lower preferences fit before the interval and higher ones cannot enter it. Consequently translating the requests and slots of two identical-offset marks preserves their chronological displacements. The prefix occupied set is unchanged, and the suffix requests are unchanged (both copies of every moved label are in block j). All swaps preserve the full type pattern, so this argument applies after any prior swap. The numerical intervals are globally disjoint; all group permutations commute across groups. Their product action is free because a nonidentity label permutation changes the doubled word. Each orbit lies in one displacement fiber, even in R(P).

Thus the number of distinct displacement words from valid words of a compatible pattern P is at most

    |R(P)| / prod_g k_g!,

where k_g is group size. The relaxation is crucial: a valid word's entire free orbit is in R(P), even if some orbit members are not valid Stirling words. We count all orbits of R(P) and do not claim a pointwise lower bound for the original fiber.

Write theta_j for the base penalty at cut j. For length 2b<=2L_j use theta_(j,b)=theta_j/(8 epsilon_j)^(b-1), where L_j is the least positive integer with (8 epsilon_j)^L_j<=theta_j. Let W(P) be the product of these penalties over all emitted marks. As in the previous proof, epsilon_j<=1/64 gives

    sum_(b=1)^L_j binom(2b,b)/theta_(j,b) <= 8/theta_j,

and theta_j<=theta_(j,b)<1. From 1/k!<=exp(1/z) z^k, grouping and the discarded-band-boundary charge give

    1/prod_g k_g! <= W(P) exp(9 sum_j J_j/theta_j).

No discarded ancestry marks, no ancestry moment, and no loss from simultaneous application of the groups are needed.

Choose the width of a band starting at rank a by

    w(a)=min(a, floor(sqrt(a/theta_j))),

truncated at the end of the list. For a<=1/theta_j, full bands double the next starting rank, so there are at most 1+log_2(1/theta_j) such bands. Later full bands have width at least sqrt(a/theta_j)/2 and at most a. Their sum of r^(-1/2) over ranks is at least 1/(2 sqrt(2 theta_j)); since the sum over all ranks is at most 2 sqrt(N_j), the number of these bands is O(sqrt(N_j theta_j)). Allow one truncated band. Therefore uniformly

    J_j=O(log(2+1/theta_j)+sqrt(N_j theta_j)),
    sum_(bands) w^2/(2a)<=J_j/(2 theta_j).

Combining with (1), the contribution of P to the image count is at most N(P) exp(C_orb) W(P), where the absolute constant in

    C_orb <= C sum_(j<=d) [sqrt(N_j/theta_j)
                         + theta_j^(-1) log(2+1/theta_j)]        (2)

is independent of the pattern. Summing this bound over compatible patterns may overcount identical images from different patterns, which only helps the upper bound. This replaces the earlier conditional reciprocal-fiber/ancestry cost O(sum sqrt(N_j) theta_j^(-3/2)+theta_j^(-2)).

## 3. Sharper crossing profiles: parity and noncrossing support

The block lengths are even, so every c_j is even. Set c_j=2r_j, with sum r_j=q and m_j+r_j=s_j. The ratio of the product of pure gap counts in color j to (2m_j-1)!! is at most

    prod_(i=1)^m_j (2i+2r_j-1)/(2i-1)
      = (2s_j-1)!!/[(2m_j-1)!! (2r_j-1)!!]
      <= (2s_j)^r_j/r_j!.

The inequality uses (2r-1)!!>=r!. Since sum s_j=n, the multinomial theorem bounds the product of the right-hand sides by (2n)^q/q!. Empty products are one, also when a block is empty. The multinomial double-factorial comparison in the frozen pending-renewal proof gives, for N=n-q,

    prod_j (2m_j-1)!!/(2N-1)!! <= 1/binom(N;m_vec).

It follows that the probability of each compatible P under the uniform Stirling word satisfies, for q<=n/2,

    Pr(P) <= (2n)^q/q! * n^(-q) / binom(N;m_vec).             (3)

Here the factor n^(-q) bounds (2N-1)!!/(2n-1)!!. This is stronger than the previous binom(n+q,2q) inflation. No approximation to a half-integer factorial is required.

The distinct crossing types of a compatible pattern form a noncrossing graph on d+1 ordered vertices. Indeed, l<l'<r<r' would give strictly interlacing endpoints of two equal-pair intervals in the original Stirling word, impossible by laminarity. Draw the vertices on a convex polygon in order. The support extends to a triangulation by adding diagonals of its faces (with boundary edges included). There are at most 4^d triangulations (the elementary Catalan recursion for a fixed boundary edge); d=1 has just one possible edge. Every triangulation restricted to the first r vertices has at most 2r-3 edges for r>=2, by the noncrossing polygon edge bound. Thus if P_r=(r+b0)/(d+b0+1), the maximum across triangulations of the weighted edge sum obeys

    K_cross=max_T sum_((l,r) in T, l<r) 1/P_r
            = O(d log(d+2)).                               (4)

For details, write k_r for the number of edges with right endpoint r, S_r=sum_(u<=r) k_u<=2r-3. Summation by parts gives sum k_r/(r+b0)=S_(d+1)/(d+1+b0)+sum_(r=2)^d S_r/[(r+b0)(r+1+b0)]<=2+2 sum_(r=2)^d 1/(r+b0). Multiply by d+b0+1. For a fixed q, sum the weights prod_(crossings) 1/P_r over all compatible crossing type sequences; by extending the support to a triangulation, this sum is at most 4^d K_cross^q. Different triangulations may count a sequence repeatedly, which is fine. Crossing positions still have at most binom(n,q) choices. This improves the unrestricted O(d^2) weighted edge sum and imposes no extra feasibility assumption.

## 4. Potential, pure weighted segments, and summation

Use the normalized pure carry rows and pending-chain bound from the frozen [adaptive rank proof](adaptive-rank-renewal-growth-agent51.md), Section 3 (itself based on [pending-renewal](pending-renewal-growth-agent51.md), Sections 1–3). To specify exactly the imported estimate: take 0<P_1<...<P_(d+1)=1, v_j=P_j/P_(j+1), epsilon_j=1-v_j,

    lambda=1/(1+sum P_j epsilon_j), a_j=lambda P_j epsilon_j (j<=d),
    a_(d+1)=lambda, V(C)=prod v_j^(-C_j).

At a pure birth j the normalized weight a_j V(C')/(lambda V(C)) is epsilon_j. Nonbirth colors have total normalized weight one. While pending at smallest cut j the nonbirth up/down masses are epsilon_j and v_j. With the above length-weighted penalties, the pending walk's survival polynomial S_j has S_j(1)<=1+16 epsilon_j; its weighted completion polynomial D_j has D_j(1)<=3 theta_j. Successive abandoned births descend strictly in index, so the complete-chain and unfinished-prefix sums are bounded by

    B <= 3 sum_j epsilon_j theta_j prod_(k>j)(1+epsilon_k S_k(1)),
    D0=prod_j(1+epsilon_j S_j(1)) <= exp(sum epsilon_j+16 sum epsilon_j^2).

Decomposing a pure segment into nonbirth steps, completed chains and one possible unfinished chain gives total weighted mass (including terminal potential ratio) <=D0 r0^m for length m, where r0=lambda(1+B). This estimate holds from any initial ordered nonnegative carry. A crossing of type (l,r) has V(C')/V(C)<=1/P_r and resets pending without a mark. All hypotheses of that earlier bound hold here because the mark rule is unchanged.

Choose the shifted *linear* potential with b0=64, D=d+b0+1,

    P_j=(j+b0)/D, epsilon_j=1/(j+b0+1),
    theta_j=(j+b0)/D^2 (j<=d).

Then epsilon_j<=1/64 and 0<theta_j<1. The identity P_j epsilon_j=Delta_j-Delta_j^2/P_(j+1) for Delta_j=P_(j+1)-P_j=1/D yields

    lambda=1/(2-E), E=P_1+(1/D)sum_(j<=d)1/(j+b0+1)
             = O(log(d+2)/d).

Uniformly a_j=Theta(1/d) for j<=d, a_(d+1)=lambda, and a_min>=const/d. Since sum epsilon_j^2=O(1) and sum_(k>j) epsilon_k<=log(1/P_(j+1)),

    D0=O(d), B<=C sum_j epsilon_j theta_j/P_(j+1)
                   = O(log(d+2)/d),
    log(2r0)=O(log(d+2)/d).

For d<=n, N_j<=2s_j=O(n/d+1). The bound (2) now becomes

    C_orb=O(sqrt(n) d+d^2 (log(d+2))^2),                     (5)

because sum_(j<=d) (j+b0)^(-1/2)=O(sqrt(d)) and sum_(j<=d) (j+b0)^(-1)=O(log(d+2)).

Fix a crossing profile, leaving N=n-q pure labels with specified counts m_j. Compare their uniform multiset order to iid pure colors p_j=m_j/N; conditioning on the exact counts costs at most (n+1)^d by sequential binomial modes. For q<=n/2, p_j<=a_j[1+1/(na_min)]/(1-q/n). With q+1 pure segments and the crossing potential ratios, the previous pure bound gives

    E_iid[W] <= D0 exp(1/a_min) r0^n (2 e D0)^q
                          prod_(crossings) 1/P_r.

Indeed V starts at one and ends >=1, r0>=1/2, and the mass domination factors cost at most exp(1/a_min+q). This does not require the iid samples themselves to be compatible. Use (3) and sum over all pure multiset orders and compatible crossing profiles, then (4) and (5). Dividing the image-count contribution for q<=n/2 by (2n-1)!! gives at most

    D0 exp(C_orb+1/a_min) (n+1)^d 4^d r0^n
       sum_(q<=n/2) binom(n,q) (2n)^q/q! n^(-q)
                              (2 e D0 K_cross)^q
    <= D0 exp(C_orb+1/a_min+d log(n+1)+d log 4+2 sqrt(X)) r0^n,

where X=4 e n D0 K_cross=O(n d^2 log(d+2)); use binom(n,q)<=n^q/q! and sum X^q/(q!)^2<=exp(2 sqrt(X)) by the diagonal of the square of the exponential series.

For the remaining patterns q>n/2, use the number of original Stirling words as a direct upper bound, not the relaxed count. In uniform descending deletion at most d positions at size k are crossing choices; the earlier unconditional bound E[T^Q]<=exp((T-1)d(1+log n)) gives, with T=n^(1/8), a tail at most exp(-n log n/16+(n^(1/8)-1)d(1+log n)).

Choose d=floor(n^(1/4) (log(n+2))^(1/4)) for sufficiently large n. Then

    n log(2r0)=O(n^(3/4) (log(n+2))^(3/4)),
    sqrt(X)=O(n^(3/4) (log(n+2))^(3/4)),
    C_orb=O(n^(3/4) (log(n+2))^(1/4)
               +n^(1/2) (log(n+2))^(5/2)).

All other logarithmic prefactors are smaller, and the q>n/2 tail is exp(-Omega(n log n)). Multiplying by (2n-1)!! and using (2n-1)!!/n!<=2^n proves the theorem. No limit interchange in the number of cuts is used.

## 5. Reproduction, scope, and next obligation

[Python exact diagnostic](../sims/batch_orbits51.py) uses only the standard library. Independent Catalan convolution and exact ratios check 11,242 local endpoint orders; exhaustive Stirling words through n=5 over all nontrivial even-cut patterns produce 3,924 compatible patterns, 15,443 distinct relaxed words, and exact count/schedule/noncrossing/parking checks. Seeded larger words to n=50 exercise the batch schedule, rank permutations and literal mark swaps (1,000 random cases, 509 literal swaps total). [Lean scalar certificate](../sims/BatchOrbits51.lean) checks nine declarations: factorial <= odd double factorial, even endpoint count, exact batch and crossing increments, triangular sum, aggregate inflation budget, odd-product upper bound, and interlacing positions. Lean 4.36.0-rc2 with Std, --error=hasSorry; only standard axioms (one declaration axiom-free). The forest count, global orbit, crossing support, generating function and asymptotic bridges are analytic, not end-to-end kernel checked.

The new theorem is an author-level strengthening of the output-growth companion, not a solution to a distinct numbered original, and does not settle the exact subexponential growth scale. Independent mathematical review and scoped priority pending. The strongest residual upper cost here is the crossing profile sum and the shifted-linear potential error, of matching order. A sharper joint crossing/renewal summation or a stronger inverse-decodable lower family is the next substantive target.
