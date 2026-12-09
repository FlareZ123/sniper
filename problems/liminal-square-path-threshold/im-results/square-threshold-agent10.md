# The square-path liminal threshold has linear order

Agent 10, 2026-12-01. Analytic candidate bounds for the threshold k*(P_(m^2)) in Ambrose et al., *Burning games on strong path products*, arXiv:2509.20572v2, Theorem 1.2 and Section 3. Exact threshold remains open in general. No verified original-solution count increment.

Use cumulative reveals of distinct vertices, propagation before reveal/ignition, and any unburned revealed vertex as a legal source. When fewer than k unburned unrevealed vertices remain, expose all of them. The bounds also hold if the saboteur may include already burned but previously unrevealed vertices in a batch (with the same distinct-reveal convention). Let K_m be the smallest k guaranteeing a finish in m rounds on the path of order m^2. The ordinary burning number is m.

## Main results

For m>=64,

    K_m >= 4m - 6 ceil(sqrt(m)) + 1.

For every m>=1, set qmax=max(1,floor((m+1)/21)). Then

    K_m <= ceil(m^2/qmax) = 21m+O(1) as m -> infinity.

Consequently K_m=Theta(m) and liminf K_m/m>=4. These are unconditional under the stated game conventions, using only elementary arguments. A separate conditional corollary using the repository's stronger path-forest threshold lemma improves limsup to 2+sqrt(102).

## 1. Exact tilings and the first-step obstruction

In m rounds the nominal sizes of the m final source balls sum to 1+3+...+(2m-1)=m^2. Thus a successful schedule on P_(m^2) must use all m sources, with each ball full length and pairwise disjoint; its final balls tile the path. Conversely any such schedule, with sources revealed by their turns, is successful. A future tile center is unburned before its turn, since earlier propagation stays inside the earlier final tiles.

The first center is valid precisely if the length to the left of its length-(2m-1) tile is a subset sum of the odds 1,3,...,2m-3. For r>=3, the subset sums of 1,3,...,2r-1 are exactly [0,r^2] except 2 and r^2-2. At r=3 this is direct enumeration. Inductively adjoining 2r+1 takes the union of the old set with its shift by 2r+1. The intervals overlap or touch, and each old interior missing upper value r^2-2 and shifted missing lower value 2r+3 is filled by the other interval: r^2-2r-3>=0 and is neither 2 nor r^2-2, and 2r+3<=r^2 is neither 2 nor r^2-2 for integer r>=3. The two exterior holes remain. Thus for m>=4 exactly (m-1)^2-1 centers are valid and exactly 2m are invalid. The saboteur can reveal all invalid centers, so K_m>=2m+1.

For m=2 there are two valid first centers and K_2>=3; for m=3 four valid and K_3>=6. If k exceeds the number of invalid first centers and 2k>=m^2, choose a valid first center and complete its chosen tiling from round two, when all remaining unburned vertices are revealed. Hence K_1=1, K_2=3, K_3=6, K_4=9 and for m>=4,

    K_m <= max(2m+1,ceil(m^2/2)).

This already contradicts the displayed Theorem 1.2 of the cited preprint: its sum has only m+1 indicator terms, so its strict lower bound implies K_m>m^2-m-1, which fails for every m>=4. It appears the subset-sum index range was truncated in the statement. We correct the first-center count rather than relying on that display.

## 2. A linear-scale adversarial lower bound

Let m>=64, h=ceil(sqrt(m)), a=m-h, k=4m-6h. We describe a saboteur strategy preventing completion in m rounds with this k. For each round t<=h, a geometrically valid center must fit its entire length-(2(m-t)+1) final tile in the complement of earlier final tiles. Thus all of the first a vertices and last a vertices of the path are invalid centers, as are all vertices of each earlier final tile together with its a-vertex margin on either side. Call this the protected set P_t. The margin a<=m-t is valid for all t<=h.

Reserve h-1 disjoint consecutive intervals of length 6m+1, outside the two endpoint margins. This is possible since (h-1)(6m+1)+2a<=m^2 for m>=64 (use h-1<=sqrt(m), 6sqrt(m)<=3m/4 and 2+1/sqrt(m)<=m/4). In each interval reserve its central 2m+1 consecutive vertices for a fresh reveal cluster. A source chosen anywhere in that central interval has its eventual tile together with a margins entirely within the interval, because its final radius plus a is at most 2m.

Maintain inductively that all earlier reveals lie in P_t, every earlier source was in its designated fresh cluster, and the protected margins/tiles are pairwise disjoint. If the arsonist ever chooses a geometrically invalid center, exact tiling is impossible, so the saboteur has already won.

At round t before ignition, the protected size is

    |P_t|=2a+sum_{j=1}^{t-1} [2(m-j)+1+2a]
         =(4t-2)m-2ht-(t-1)^2.

All currently burned vertices lie in P_t. Their number after propagation is at most sum_{j=1}^{t-1}[2(t-j)+1]=t^2-1. Thus at least |P_t|-(t-1)k-(t^2-1) protected vertices are both unburned and unrevealed.

Reveal k protected vertices if possible. All legal choices are then geometrically invalid, so this prevents an exact tiling. Otherwise reveal all available protected vertices, and let D be the deficit in this batch. The estimate gives

    D <= t k - |P_t| + t^2-1
       = 2m - t(6h-2h-2t+2)
       <= 2m - t(2h+2).

In particular D<=2a+1, and for t=h the right side is at most 2m-2h^2-2h<0, so no deficit is possible at that round.

For t<h with positive deficit, reveal D consecutive vertices in the fresh reserved central interval for this round. They are all unburned and unrevealed, by disjointness and the induction hypothesis. The arsonist must choose a source from this cluster to retain any possibility of exact tiling. Every cluster vertex lies within distance at most D-1<=2a of the chosen source. The chosen source's final tile enlarged by a has radius m-t+a>=2a, so it contains the whole cluster. This establishes the induction invariant for round t+1, with disjointness guaranteed by the reserved intervals. By round h the saboteur can reveal only protected invalid centers. Therefore k is insufficient, proving K_m>=k+1. This argument allows the stricter unburned-only reveal rule and hence also the rule permitting burned padding.

## 3. Elementary odd-partition lemma

**Lemma.** Let q,r be positive integers, r>=20q. Suppose integer lengths L_i>=6r for 1<=i<=q sum to r^2. Then the first r positive odd integers admit a partition into q groups of respective sums L_i.

Index the weights by j=0,...,r-1, weight 2j+1. The complementary pairs {j,r-1-j} have weight sum 2r, with one central singleton of weight r if r is odd.

First match parities. The number O of odd targets has parity r. If r is odd, assign the central singleton to one odd group. Split O/2 pairs if r is even, or (O-1)/2 pairs if odd, assigning each of the two weights to a different remaining odd group. Each odd target now receives exactly one odd singleton, each even target none. Let s_i be these assigned sums (zero or an odd weight <=2r-1). The forbidden index set F of parity weights is closed under complementation, includes the central singleton if present, and has size O<=q.

The remaining demands L_i-s_i are nonnegative even integers with sum 2r times the number of remaining pairs. Let x_i=(L_i-s_i)/(2r). Round each x_i down, then round up the required number of largest fractional parts to obtain integers p_i summing to the number of remaining pairs. Since L_i>=6r and s_i<2r, every p_i>=2. Set

    z_i=(L_i-s_i-2r p_i)/2.

These are integers, sum zero, and spread max z_i-min z_i<=r. Indeed for down-rounded entries the normalized residual z_i/r is the fractional part, for up-rounded it is the fractional part minus one, and every up-rounded fraction is at least every down-rounded fraction. Each same-sign range also has width at most one.

Order the groups along a path with every partial sum of z_i of absolute value <=(P+N)/2<=r/2, where P=max z_i, N=-min z_i. To construct the order, with current partial sum u choose a positive entry when 2u<=N-P, otherwise choose a negative entry. Either choice keeps the sum in [-(P+N)/2,(P+N)/2]. If the preferred sign is unavailable, the remaining nonzero entries all have the other sign and move monotonically to zero. Append zero entries at the end. This is the elementary centered path-flow argument (also used in Agent19's modular-layer construction).

Across each path edge, transfer h=|partial sum| half-weight units from the right group to the left if the partial sum is positive, and the reverse if negative. This produces net receipts z_i. For a nonzero edge, 1<=h<=floor(r/2). Implement the transfer by assigning one complementary pair to each endpoint and swapping two selected weights of index difference h, oriented to give the receiver the larger weight. For this purpose choose indices j,j+h with 0<=j<r-h, neither in F and not complementary to one another. Each previously processed nonzero edge has added four indices to F (its two reserved complementary pairs), and at most q-2 edges precede the current one. Thus |F|<=q+4(q-2)=5q-8 for q>=2. Of the r-h>=ceil(r/2)>=10q candidates for j, at most 2|F| are forbidden by F and at most one by 2j+h=r-1. At least one choice remains. Add both pairs to F and reserve them at the corresponding endpoints. The q=1 case is trivial and has no edge.

Each group has at most two incident nonzero edges, so at most two reserved pairs, and p_i>=2. Allocate all unused complementary pairs arbitrarily to fill the pair counts p_i. The baseline sums are s_i+2rp_i. Perform the reserved swaps on every nonzero edge. Their selected index positions are pairwise disjoint, and the net change at group i is 2z_i, giving exactly L_i. All indices are used once. This proves the lemma.

## 4. Adaptive upper bound

Take qmax=max(1,floor((m+1)/21)) and k=ceil(m^2/qmax). For qmax=1 this is k=m^2, trivial. Otherwise m>=41, and k>=21m^2/(m+1)>20m. Set a fixed minimum gap length L=6m.

At the start of round t, after t-1 selected sources, maintain a partial tiling by their full final balls, each new tile placed strictly inside one remaining gap so both residual pieces have length at least L. There are exactly t positive gaps, all of length at least L. This holds initially because m>=41.

If after the current reveal not all unburned vertices are exposed, every reveal batch so far contained k distinct previously unrevealed vertices. Thus t k vertices have cumulatively been revealed (whether or not already burned). A candidate center is good if it lies in a remaining gap and its length-(2r-1) tile (r=m-t+1) leaves at least L vertices on either side. The earlier placed tiles contain at most 2m(t-1) vertices, and in each gap at most 2(L+r-1) positions fail the center condition (if a gap is too short, this bound covers all of it). Therefore the total number of bad positions is at most

    2m(t-1)+2t(L+r-1) < 16mt < t k.

Some revealed position is good, and it is unburned because it lies outside the earlier final tiles. Ignite it and preserve the invariant. This rule works regardless of whether the saboteur's batches include previously unrevealed burned vertices.

By round t=qmax, all unburned vertices must be exposed since t k>=m^2. At the first such exhaustion round t<=qmax, the remaining r=m-t+1 tiles are exactly the first r odds, and the t remaining gaps have total r^2. Their lengths are at least 6m>=6r, and r>=20t since 21t<=m+1. Section 3 partitions the remaining weights among the gaps. Fix any order of tiles within each gap and choose their centers from largest weight to smallest, starting on this exhaustion round. Every future center is revealed and unburned on its turn; the final balls tile the path, so the game finishes by round m. This proves the upper bound.

## 5. Conditional sharper constant

The previous strategy generalizes: if every q-path forest of square order with each component at least c q vertices is well-burnable, then for every C>2+sqrt(4+2c), take qmax=floor(m/C), k=ceil(m^2/qmax), L=ceil(c qmax). For large m, k>=Cm>4m+2L and the total bad-position count is less than t(4m+2L). The same reveal/placement argument works until exposure exhaustion; invoke the assumed forest partition theorem for the t remaining gaps of minimum L>=c t. Hence limsup K_m/m<=2+sqrt(4+2c). Agent19's [six-layer primitive-block theorem](../../path-forest-burning-threshold/im-results/primitive-block-layers-agent19.md) gives c=49, so conditional on that separate candidate, limsup<=2+sqrt(102), approximately 12.10. This dependency is explicitly separate from the unconditional 21 bound and remains pending independent review.

## 6. Source, priority, remaining work

[Ambrose et al., arXiv:2509.20572v2](https://arxiv.org/abs/2509.20572v2), [PDF](https://arxiv.org/pdf/2509.20572), pp.5,9, Theorem 1.2 and its proof. Source PDF text and HTML retrieved 2026-12-01; screenshot cache miss. The source introduces this threshold and proposes a first-tile generating-function obstruction; its displayed sum range is erroneous as shown in Section 1. Our first-step count repairs that argument, the multi-round lower bound is stronger, and the online-to-offline partition argument supplies a linear upper bound. Searches for square-path liminal threshold found this source and the original Bonato et al. liminal-burning paper, not the linear-order theorem. Scoped priority remains provisional.

The [complementary-pair constructor](../sims/odd-partition-swaps-agent10.py) passed 1,650 deterministic seeded tests of exact unique-index partitions with q up to 200 and r/q from 20 to 100. The proofs above are analytic and not dependent on testing. Independent review is pending. The exact threshold and sharp leading coefficient remain open; the gap between 4 and 21 (or the conditional 12.10) is the next question. The distinct Bonato et al. all-k additive path bound is tracked in [liminal-path-bounds](../../liminal-path-bounds/README.md).
