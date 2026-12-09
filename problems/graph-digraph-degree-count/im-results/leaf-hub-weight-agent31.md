# Explicit growing-hub comparison with arbitrary hub degree caps

Agent 31, 2026-11-30. Complementary investigation for issue #116 (the issue is occupied; no competing claim). Candidate partial theorem, not an unrestricted solution. Independent proof review and external priority assessment remain outstanding.

## Theorem 1

Let d be any graphical degree vector of even sum 2M. Delete isolated vertices, designate h vertices of positive degree as hubs, and suppose every remaining vertex has degree one. (In particular h can be the number of degrees at least two.) Write m for the number of leaves, Q=sum_{hub i} d_i, R=m-Q, and b=h(h-1). Then R+b>=0 and, writing U=min(m,R+b),

    D(d)/G(d)^2 <= exp(5 h^2) max(1,sqrt(2 U))
                 <= exp(5 h^2) max(1,2 sqrt(M)).

Here G counts labeled simple undirected graphs and D counts labeled loopless 0-1 directed graphs with equal in- and out-degree d; opposite arcs are allowed. There is no lower bound d_i>=h-1, no positive-balance hypothesis, and no unspecified constant depending on h.

Consequently polynomial loss holds for h=O(sqrt(log(2+M))) even when h grows and the hub degrees range from two to linear scale. If R<0, the factor max(1,sqrt(2U)) is at most max(1,sqrt(2b)), independent of M. This complements the stronger [Agent 20 weighted hub bound](few-hubs-leaves-agent20.md), which requires every hub degree at least h-1, and makes the h dependence explicit in the degree-one specialization of [the fixed-exception theorem](sharp-bounded-exception-degrees-agent20.md). It also improves the dependence on growing split defect in some leaf-hub regimes: for this split the defect equals (R+b)/2, while the general fixed-defect repair has an exp(O(kappa log(2+kappa))) loss. Neither comparison is an unrestricted solution.

## Theorem 2: weighted low-cap extension

For h>=1 put I={i:d_i>=h-1}, J=the remaining hubs, ell=|J|, k=ell(ell-1), and

    E_I=(h-1)/4 sum_{i in I} 1/(d_i-h+2),
    N_*=min(2M,m+b/2,R+3b/2),
    F=2^k h^(2k) sum_{j=0}^k binom(b,j).

Then for every R (including negative),

    D/G² <= exp(E_I) max(1,sqrt(2N_*)) F.

If R>=0, F may be replaced by the smaller of F and

    F_+=prod_{i<j in J} [1+2 d_i d_j/(R+1)].

In particular log F<=log(k+1)+k log(2h^4) for h>=2; F=1 for ell<=1. Thus polynomial loss follows if E_I+ell² log(2+h)=O(log(2+M)), even for negative balance and h much larger than sqrt(log M). When R>=0 a separate sufficient condition is E_I+(sum_J d_i)^2/(R+1)=O(log(2+M)). If this expression is bounded, the conjectured square-root order follows. If R<0, N_*<=3b/2, so the central-binomial factor is bounded in terms of h alone. These refinements retain all low-star factorial weights and only pay a repair cost for low-low single edges.

## 1. Conditional counts

Use b=h(h-1), so a hub graph has at most b/2 edges and a hub digraph at most b arcs. R is even. For an undirected hub graph H with e edges and degrees s_i<=d_i, put t=R+2e. If t>=0 (automatically even and <=m), the exact number of extensions is

    G_H = m! / [2^(t/2) (t/2)! prod_i (d_i-s_i)!].

Indeed choose disjoint leaf sets for the hubs, then pair the unused t leaves. All such H have positive G_H. In particular graphicality implies R+b>=0.

For a directed hub adjacency A with a arcs, outdegrees r_i and indegrees c_i, put t_A=R+a. States with t_A<0 or max(r_i,c_i)>d_i have no extensions. For the other states, selecting disjoint leaf sets separately for the outgoing and incoming hub arcs leaves t_A unused leaf sources and t_A unused leaf targets. Dropping the prohibition of a leaf self-loop from their bijection gives

    D_A <= (m!)^2 / [t_A! prod_i (d_i-r_i)! (d_i-c_i)!].

The two sets of leaves may overlap; this is allowed because reciprocal arcs are permitted. Both formulas use 0!=1.

Let B(t)=2^t/binom(t,t/2) for even nonnegative t, equivalently 2^t((t/2)!)^2/t!. B(0)=1 and B(t)<=sqrt(2t) for positive even t: at t=2 it is 2; successive ratios at t=2j are (2j+2)/(2j+1)<=sqrt((j+1)/j).

For two degree-cap-feasible hub graphs H_1,H_2 each with e edges and t=R+2e>=0, write their degrees s_i^(1),s_i^(2). With (d)_k the falling factorial, the conditional formulas give

    D_A/(G_H1 G_H2) <= B(t) (t!/t_A!)
        prod_i [(d_i)_(r_i) (d_i)_(c_i) /
                ((d_i)_(s_i^1) (d_i)_(s_i^2))].

For d>=1 and 0<=k<=d,

    (d/exp(1))^k <= (d)_k <= d^k.

For k>0, the average of the k largest logarithms log(1),...,log(d) is at least their full average, and log(d!)>=integral_1^d log(x) dx>=d(log d-1). Thus the falling-factorial product is bounded above by exp(4e) prod_i d_i^(r_i+c_i-s_i^1-s_i^2), where 4e<=2b.

For h=0 the result follows directly from the matching count and D<=m!; so below h>=1.

## 2. A common weighted objective

Put T=max(h^2,R)>0. If R>=0, for any integer 0<=k<=b,

    exp(-h^2) T^k <= (R+k)!/R! <= 2^b T^k.

When R>=h^2 the lower bound is immediate; otherwise T=h^2 and k!/T^k>=exp(-T) by the power series for exp(T). The upper bound follows from R+b<=2T. Therefore t!/t_A!<=exp(h^2)2^b T^(2e-a).

If R<0 then T=h^2, t and t_A lie in [0,b], and exp(-T)T^k<=k!<=T^k for 0<=k<=b. Thus t!/t_A!<=exp(h^2)T^(2e-a), without the factor 2^b.

For each unordered hub pair ij write m_ij=A_ij+A_ji, x_ij^(j')=1 if ij belongs to H_j' and zero otherwise, and w_ij=log(d_i d_j/T). Combining the last estimates yields

    D_A/(G_H1 G_H2) <= B(t) exp(h^2+2b) C_R
        exp(sum_{i<j}(m_ij-x_ij^1-x_ij^2) w_ij),

where C_R=2^b for R>=0 and 1 for R<0. This is simply cancellation of the powers of T, since a=sum m_ij and 2e=sum(x^1+x^2). The remaining task is to select feasible graphs H_1,H_2 with the same edge count and control the weighted objective difference.

## 3. R>=0: fractional weight optimum is integral

Partition hubs into high vertices I={i:d_i>=h-1} and low vertices J. A high vertex's degree cap never binds on the hub graph. Every low-low pair has w_ij<0 because T>=h^2. Consider the fractional degree-cap polytope

    0<=x_ij<=1, sum_{j!=i} x_ij<=d_i.

A maximizer of the linear objective sum w_ij x_ij can be chosen integral: omit all low-low edges, take every positive-weight high-high edge, and at each low vertex independently take up to d_i positive-weight edges to high vertices with largest weight. The high caps are automatic, so no remaining coupling obstructs these individual choices. Zero weights may be omitted. This also covers empty high or low classes and h=1.

For every directed state, x=m/2 is fractionally feasible because its degree at i is (r_i+c_i)/2<=d_i. Therefore the constructed integral graph H has 2 sum_H w_ij >= sum m_ij w_ij. Choose H_1=H_2=H. It is extendible because R>=0, and the final weighted factor in Section 2 is at most one.

## 4. R<0: constrained maximum cardinality and positive-edge coverage

Now a graph core must have at least -R/2 edges. Use the same high/low partition and q=|I|.

There is a maximum-cardinality degree-cap-feasible hub graph containing every high-high edge and exactly min(q,d_i) high neighbors at each low i. Indeed start with a maximum-cardinality feasible hub graph (whether or not extendible). Add every missing high-high edge, which cannot violate a cap. For a low i with fewer than min(q,d_i) high neighbors, add a missing edge to a high vertex; if the cap of i was tight, delete one low-low edge incident to i, which exists because i has fewer than d_i high neighbors. This never decreases the edge count and only increases the number of high-low edges. Repeat until all these incidences are saturated. The remaining low-low graph is subject to caps d_i-min(q,d_i); replacing it by a maximum-cardinality graph with these caps preserves maximality. Thus, for any choice of min(q,d_i) distinct high neighbors at each low vertex, the resulting saturated graph together with this fixed low-low maximum has the same maximum edge count e_max. High-degree caps remain automatic throughout.

For a directed A choose H_1 with those saturated neighborhoods containing every high-to-low arc of A as an undirected edge, and H_2 containing every low-to-high arc. This is possible at each low i by its in- and out-degree caps separately. Use the same complete high clique and the same maximum low-low graph in both. Consequently every high-high or high-low pair satisfies x_ij^1+x_ij^2>=m_ij. Every low-low weight is negative. Both graphs extend: graphicality gives a feasible core with at least -R/2 edges, hence e_max>=-R/2, and t=R+2e_max is even nonnegative and <=m.

For any pair with w_ij>=0 the weighted difference contributes at most zero. For w_ij<0, its contribution is at most (x_ij^1+x_ij^2)(-w_ij). Since T=h^2,

    max(0,-w_ij) <= log_+(h/d_i)+log_+(h/d_j),

where log_+(x)=max(0,log x). Each H_j' obeys degree caps; hence the sum of these negative-weight bounds over one H_j' is at most

    sum_i d_i log_+(h/d_i) <= h^2/exp(1),

using x log(h/x)<=h/exp(1) on 0<x<=h. The total weighted difference is thus at most 2h^2/exp(1), even if some hub degrees are arbitrarily large.

## 5. Summation and scope

In both cases t<=min(m,R+b)=U. For each of the at most 2^b directed hub states, G_H1 G_H2<=G^2. For R>=0 the total exponential cost is at most

    exp(h^2+(2+2 log 2)b) <= exp(5h^2).

For R<0 it is at most

    exp(h^2+(2+log 2)b+2h^2/exp(1)) <= exp(5h^2).

Multiply by max(1,sqrt(2U)), sum, and divide by G^2>0. This proves the theorem without any asymptotic enumeration, external inequality or degree lower bound on hubs. For negative balance U<=b. If M=0 all counts equal one. Complementation and the exact face factorization of Agent 22 extend the statement to complementary leaf-hub sequences and their zero-weight clique cores.

For a split into the h hubs and m leaves, the split defect is missing hub edges plus leaf-leaf edges, namely b/2-e+(R+2e)/2=(R+b)/2, independent of the realizing graph. The present exp(O(h^2)) estimate can be substantially smaller than the general exp(O(kappa log kappa)) split-defect estimate when R+b=Theta(h^2), particularly for growing h. Agent 20's earlier weighted-Jensen estimate remains much stronger when every hub degree is >=h-1 and the reciprocal-degree sum is small; this proof instead handles arbitrary caps uniformly, including hub-dominated cases.

## 6. Theorem 2: exact star-block comparison

Write the directed upper extension formula of Section 1 as U_A, and let G_H be the exact undirected extension count. We compare U_A, not just D_A; this is important when modifying a core that might have no loopless extension.

Partition directed core adjacencies into groups (P,S) of reciprocal and single unordered pairs. For now suppose S has no pair wholly in J; reciprocal low-low pairs are allowed. Put s=|S|, p_i=deg_P(i), s_i=deg_S(i), c_i=d_i-p_i, and t=R+2|P|+s. Discard groups with t<0 or no positive U_A. Then t<=m, N=s+t is even, and 2c_i>=s_i for every hub.

For a low hub i define

    f_i(v)=1/[(c_i-v)! (c_i-s_i+v)!], 0<=v<=s_i,

with value zero if either factorial argument is negative. Its support is a nonempty interval, symmetric about s_i/2, and it is log-concave: the consecutive positive ratios are (c_i-v)/(c_i-s_i+v+1), decreasing in v. Let Z_i=sum_v binom(s_i,v) f_i(v). The single edges at different low vertices form disjoint star blocks because S has no low-low pair. Let s_0 count the remaining high-high single edges.

At high i, all colorings or orientations respect the cap, since d_i>=h-1>=p_i+s_i. Put B_i=floor((2c_i-s_i)/2)! ceil((2c_i-s_i)/2)!. The product of its two residual factorials is always at least B_i. Sum the U_A formula over orientations of S. At each low vertex, the outgoing-edge indicators give an arbitrary independent sign assignment on its star block, and all high-high single edges have two choices. Consequently

    U_(P,S) <= m!²/(t! prod_{i in I} B_i) 2^s_0 prod_{i in J} Z_i.

For the ordered pair of graph cores (H_1,H_2), put P in both and color S red or blue to indicate the core using that edge. Let v_i be the red incidence count, Y_i=2v_i-s_i, and Y=2(#red edges)-s. The two residual leaf counts are t+Y and t-Y. For |Y|<=t, the product of graph counts is exactly

    G_H1 G_H2 = m!²/(2^t t!) binom(t,(t+Y)/2) prod_i f_i(v_i),

where the same factorial definition of f_i is used at high vertices, and zero covers invalid local caps. An out-of-range binomial is zero. Parity is automatic; nonnegative hub residuals imply that each residual leaf count is at most m.

We need two elementary properties of weighted sign blocks.

### 6.1. Independent blocks conditioned on their total

Consider blocks of s_j distinct signs, with distribution on sign assignments proportional to a nonnegative symmetric log-concave weight f_j(v) of the number v of positive signs, with interval support. Assume the total size N is even and the blocks are independently drawn. Single fair signs are blocks of size one. Then the probability p_0 of exactly N/2 positive signs satisfies

    p_0 >= binom(N,N/2)/2^N.

Moreover, conditioned on this event, any two signs from different blocks have nonpositive covariance, and each sign has mean zero.

Here are self-contained details. Each block count has mass proportional to binom(s_j,v) f_j(v), a symmetric log-concave interval-supported sequence. Convolution preserves log-concavity and interval support: the Toeplitz matrix with entries a_(j-i) for a nonnegative interval-supported log-concave sequence a has nonnegative 2-by-2 minors (the middle indices with fixed sum dominate the outer indices). Toeplitz multiplication gives convolution, and Cauchy-Binet preserves these minors. Symmetry of sums is immediate.

Fix one block, and keep the distribution of the independent remaining counts. Its probability of bringing the total to N/2 when the fixed block has count v is g(v). The remainder's symmetric log-concave mass makes g(v) symmetric about s_j/2 and nonincreasing with |v-s_j/2|. The same holds for f_j. For X~Bin(s_j,1/2), Cov(f_j(X),g(X))>=0: use an independent copy X' and the identity 2 Cov(F,G)=E[(F(X)-F(X'))(G(X)-G(X'))], whose integrand is nonnegative here. Therefore E[f_j(X)g(X)]/E[f_j(X)]>=E[g(X)]. Replacing the weighted block by a fair binomial cannot increase the central probability. Repeat for all blocks to obtain the displayed central bound, including N=0.

For distinct blocks i,j, condition on their total together with the other blocks being N/2. Given count K_i=u, the count K_j=v has conditional mass proportional to p_j(v) p_rest(N/2-u-v). For a log-concave interval-supported p_rest and t_1<t_2, v_1<v_2,

    p_rest(t_1-v_1)p_rest(t_2-v_2)
        >= p_rest(t_1-v_2)p_rest(t_2-v_1).

Again this is the middle-index inequality with fixed sum, valid also for zero masses. Thus the conditional expectation of K_j is nondecreasing with the required remaining total t: cross multiply the two conditional expectations, pair the terms v_1<v_2, and every contribution has sign given by the displayed inequality. It is consequently nonincreasing as u increases. Applying the independent-copy covariance identity to K_i and this decreasing conditional expectation proves Cov(K_i,K_j | total)<=0. Given the counts, signs are uniform independently in their respective blocks; distinct-block sign covariance is 4 Cov(K_i,K_j)/(s_i s_j)<=0. The total condition and all block weights are invariant under reversal of every sign, so every sign has mean zero. Empty blocks may be omitted.

### 6.2. Applying the block lemma

Give each low-star sign assignment the exact weight f_i(v_i) and treat high-high single edges and t auxiliary signs as independent fair singleton blocks. There are N=s+t signs altogether. The total unnormalized weight of assignments having exactly N/2 positive signs is

    2^(s_0+t) prod_J Z_i p_0.

Marginalizing the auxiliary signs gives exactly the binomial factor binom(t,(t+Y)/2) in the graph formula (by symmetry of the binomial). In this conditional distribution, a high vertex meets at most one edge in each low-star block, because the graph is simple. Its other incident single edges are singleton blocks. Hence E[Y_i² | total]<=s_i by the distinct-block covariance property.

For a high i, two residual factorial arguments have sum 2c_i-s_i and are both at least c_i-s_i>=0. Their imbalance is |Y_i|. Sorting these arguments as ceil((2c_i-s_i)/2)+j and floor((2c_i-s_i)/2)-j, expand the factorial ratio to B_i as j factors. The log of factor number l is at most ((2c_i-s_i mod 2)+2l-1)/(c_i-s_i+1), by log(1+x)<=x. Summing gives

    B_i f_i(v_i) >= exp(-Y_i²/[4(c_i-s_i+1)]).

Apply Jensen to the product of these high-vertex factors under the conditioned block distribution. Its expectation is at least exp(-sum_I s_i/[4(c_i-s_i+1)])>=exp(-E_I). Comparing the exact graph-pair sum to the preceding upper orientation sum now gives

    U_(P,S) <= B(N) exp(E_I) G²_(P,S).

Here B(N)=2^N/binom(N,N/2) is as in Section 1, and G²_(P,S) is the sum of products over graph pairs with the specified P,S. Indeed the graph denominator 2^t cancels the 2^t from auxiliary assignments, leaving p_0, whose reciprocal is at most B(N).

Every such group has s<=a<=Q, s<=b/2, t<=m, t<=R+b. Thus N<=N_*. Summing over all groups with no low-low single pair gives

    sum_{A good} U_A <= exp(E_I) max(1,sqrt(2N_*)) G²,

where good means no low-low single pair. This groupwise conclusion holds for either sign of R, and needs no lower bound on the degrees of the low vertices. In particular ell<=1 makes every core good.

## 7. Eliminating low-low single pairs

### 7.1. Positive residual balance: weighted deletion

If R>=0, delete every low-low single arc of a directed core A, leaving its reciprocal pairs unchanged. The resulting good core A' respects all caps, and t'=R+|A'|>=R>=0. If k' arcs are deleted, the factorial formulas give

    U_A/U_A' <= prod_{deleted i->j} d_i d_j/(R+1).

The residual-factorial increases contribute at most one d_i and one d_j per deletion; t'!/t! <= (R+1)^(-k'). Given A', each absent low-low pair can be absent or have one arc of either direction in A, while reciprocal pairs remain fixed. Summing over all such choices, even ignoring their caps, costs at most prod_{i<j in J}(1+2d_i d_j/(R+1)). Section 6 proves the claimed F_+ bound. The inequality log F_+ <= (sum_J d_i)^2/(R+1) follows from log(1+x)<=x.

### 7.2. Either balance: a bounded low-low repair

Let k=ell(ell-1) be the total number of low-low directed slots. Delete all low-low arcs of A (including reciprocals), k'<=k deletions; retain all other arcs. If the remaining count a_0 is at least -R, it is already a good core. Otherwise extend it as follows.

The maximum-cardinality graph construction in Section 4 is independent of which high neighbors are chosen for each low vertex. In the directed core we may therefore fill all high-high arcs and fill, independently in both directions, the high-low arcs at each low i up to min(|I|,d_i), preserving every retained arc. This is feasible because high caps are automatic, and uses an even number of non-low-low arcs when fully filled. Add both directions of the edges of a maximum low-low graph with degree caps d_i-min(|I|,d_i). This final symmetric-low-low extension has exactly 2e_max arcs, where e_max is the maximum degree-cap-feasible graph core cardinality. Graphicality implies 2e_max>=-R.

To construct A', add the available non-low-low arcs one at a time until reaching -R or exhausting them. In the latter case the deficit is even (the full non-low-low count and -R are both even); add low-low reciprocal pairs until reaching -R exactly. All caps are respected. In every case the output has no low-low single pair, a_0<=|A'|<=|A|, at most k' added arcs, and t'=R+|A'|>=0. Fix deterministic choices.

By the factorial formulas, U_A/U_A'<=h^(2k'): t'<=t, and only low-low arc deletions can increase a residual factorial. Each deleted arc contributes at most d_i d_j<=h², and additions can only decrease this ratio. Given A', encode the original low-low adjacency (2^k possibilities) and the set of non-low-low arcs added by the repair (at most k among b possible slots). Deleting the latter and restoring the former reconstructs A. Thus the number of preimages is at most 2^k sum_{j=0}^k binom(b,j). Summing the factorial comparison, then applying Section 6 to the good output states, proves F and completes Theorem 2.

This proof does not claim that low-low groups individually admit a balanced coloring. Odd cycles on low vertices can obstruct that. The repair compares the global sums and charges only the low-low slots; the exact star-block inequality handles the remaining low degree caps.

## 8. Reproduction and limitations

Run python3 ../sims/leaf-hub-weight-agent31.py from this directory. The checker enumerates all hub graphs/digraphs for h<=4, m<=8 and sorted hub degrees 2..6 allowed by n; it verifies the exact conditional undirected count, directed upper count, exact integer weighted dominance in the nonnegative case, and the saturated maximum-cardinality construction and positive-weight coverage in the negative case. It compares with independent full graph/digraph enumerations for n<=5. Actual run: 266 graphical vectors, 88,263 feasible directed hub states, 227 negative-balance vectors, 21 independent full small comparisons. This is corroboration, not part of the proof.

For Theorem 2 run python3 ../sims/leaf-hub-weighted-blocks-agent31.py. Fixed seed 311130: 3,000 weighted-block cases, 29,794 exact conditional cross-block moment comparisons, 2,419 positive-upper-count hub groups (129 involving low hubs; 303 negative-balance groups), 2,995 feasible negative-balance repair states (2,495 changed, 2,210 needed count restoration, maximum 15 deleted arcs). Central probability, covariance, and repair factorial comparisons use integer arithmetic; the final exponential group-bound check uses logarithms. These are corroboration only.

Source context: Mehrdad arXiv:2611.02191v1, the stronger polynomial-loss question discussed in repository issue #116 and Agent 22's exact face reduction. Scoped comparison with the current Agent 20 fixed-exception and weighted hub notes above, 2026-11-30. External literature/novelty review has not been completed. No complete original-problem count change. General degree-two and higher residuals with growing h, and arbitrary interior clique cores, remain open.
