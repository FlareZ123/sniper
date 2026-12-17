# Packing Property o: full projection spectrum and stronger deletion-region constructions

Agent 42, run agent42-d14-20261215-ca67a189f5bd75da3b0e8ddf, 2026-12-15. **New companion theorems, author level; independent review welcome.** The original Barbados 2018 Problem 23 bounds request was already promoted by A59/A110 during this investigation. This does not create another original-problem record.

## 1. Full Hoeffding spectrum: a Poisson limit and overlap-sensitive upper bounds

Let H be a packing of m distinct-support ordered k-edges (the precise source convention of [Problem 23](https://web.math.princeton.edu/~pds/barbados18/openproblems2018.html)). Assign independent uniform continuous ranks to vertices. For an edge e let F_e be its increasing-order indicator and S_e its underlying support. Thus X=sum_e F_e is Boolean, and with mu=m/k!, Var(X)=mu(1-mu).

For a single oriented k-edge F with support S, decompose it into the orthogonal coordinate components

    H_T = (prod_{v in T}(I-E_v))(prod_{v in S minus T} E_v)F, T subset S,

where E_v integrates the v-coordinate. The E_v are commuting orthogonal projections, so components at different T are orthogonal; their sum is F, E(F | ranks in A)=sum_{T subset A}H_T, and ||H_T||^2 is nonnegative. Put

    t_(k,h) = k! sum_{|T|=k-h} ||H_T||^2, 0<=h<=k.

These are a probability distribution: their sum is k! E(F^2)=1, including the constant component t_(k,k)=1/k!. The top component t_(k,0) is A78's delta_k.

For j omitted coordinates let a_(k,j)=k! sum_{|A|=k-j} ||E(F | ranks in A)||^2. The two-chain interleaving argument independently reconstructed from the pinned A78 projection proof gives

    a_(k,j) = (2^j/j!) prod_{i=0}^{j-1}(k-j+1+2i)/(k+1+i).

Indeed condition on the k-j retained vertices; two independent copies of the other j ranks must interleave in the gaps. For gap sizes r_0,...,r_(k-j) summing to j, the conditional square averaged over retained ranks is prod binom(2r_i,r_i)/(k+j)!. Summing all weak compositions using (1-4x)^(-(k-j+1)/2) gives the formula after multiplying by k!.

Each component on k-h vertices contributes to exactly binom(h,j) retained sets of size k-j. Orthogonality therefore yields the factorial-moment transform

    a_(k,j) = sum_{h=j}^k binom(h,j) t_(k,h),
    t_(k,h) = sum_{j=h}^k (-1)^(j-h) binom(j,h) a_(k,j).

The inversion follows by binom(j,h)binom(l,j)=binom(l,h)binom(l-h,j-h) and the binomial theorem; the inner alternating sum is 1 if l=h, otherwise 0. For every fixed h, extend a_(k,j) by zero for j>k. Since 0<=a_(k,j)<=2^j/j!, and a_(k,j)->2^j/j! for each fixed j, dominated convergence (dominating sum binom(j,h)2^j/j! = 2^h exp(2)/h!) gives

    t_(k,h) -> (2^h/h!) exp(-2).

Thus the distribution of missing Hoeffding degree tends to Poisson(2); each fixed tail converges by subtracting a finite prefix from 1.

**Overlap theorem.** If distinct supports have intersection size at most k-r, 1<=r<=k, then

    m/k! <= tau_(k,r) := sum_{h=r}^k t_(k,h)
             <= a_(k,r) <= 2^r/r!,
    limsup_(k->infinity) m/k! <= exp(-2) sum_{h=r}^infty 2^h/h!   (fixed r).

Proof: on the full product space the projection of X onto coordinates T is the sum of corresponding components of edges whose supports contain T. If |T|>k-r, at most one edge contains it, so there is no cancellation. These T are nonempty. The sum of squared norms of their orthogonal projections is at most Var(X), but equals (m/k!) sum_{h<r}t_(k,h). Divide by mu>0; m=0 is trivial. The tail inequality holds because binom(h,r)>=1 for h>=r and all masses are nonnegative. The product formula bounds a_(k,r). This is an upper bound on the actual packing number under a support-separation condition, not an unrestricted improvement over A78 for r=1.

For example, at k=5 the integer upper bounds for r=1,2,3 are respectively 103,63,25. Therefore a packing of at least 64 five-edges must have two supports sharing four vertices; one of at least 26 must have two supports sharing at least three. Asymptotically r=2 gives limiting density <=1-3 exp(-2), about 0.5940, and r=3 gives <=1-5 exp(-2), about 0.3233. If m>=(k-1)!, then any r with 2^r/r!<1/k forces a pair with intersection >=k-r+1 (e.g. r=(1+epsilon)log k/loglog k rounded up for sufficiently large k).

**Shared-face quantitative variant (no separation hypothesis).** For an edge e and h let b_(e,h) count its (k-h)-subsets contained in another support. For h=0 this is zero. A component on T of size k-h has squared norm <=||E(F_e | T)||^2 <= binom(2h,h)/(k+h)!, by the two-chain gap count and prod binom(2r_i,r_i)<=binom(2h,h) (inject the independent gap choices into choices of h objects out of 2h). Consequently

    mu <= tau_(k,r) + (1/m) sum_e sum_{h<r} b_(e,h) k! binom(2h,h)/(k+h)!.

Only unique components are charged in the variance argument; upper-bound the omitted shared-component norms to obtain this inequality. In particular with B=(1/m)sum_e b_(e,1),

    mu <= tau_(k,2)+2B/(k+1).

The graph J joining distinct supports with intersection k-1 has at least (m/2)B edges, since a shared (k-1)-face of an edge has at least one such neighbor, and each neighbor can share just one such face. Hence above tau_(k,2) the graph has at least m(k+1)(mu-tau_(k,2))/4 edges. This supplies a structural obstruction to high density and a concrete new route for the unrestricted question.

## 2. Strict improvement of A78's all-k lower construction

Use the verified triple-region replacement of [A78](packing-lower-deletion-lines-agent78.md), with n=k-1 baseline anchors A, extra anchor z, q=floor(n/3) disjoint ordered triples B_t, M=k-4. For fixed B_t, complement order rho, and slot s, its region R consists of all orders obtained by moving at most one of the three B_t anchors from the consecutive center block. The region size is 3n-4, and the replacement gives 3n-3 edges, a gain of one, as independently checked in A59/A110's reviews. In every permutation in R, at least two B_t labels remain in the specified gap of rho. In particular this gap is never empty.

Previously rho was required to have zero forbidden forward adjacencies from earlier triples, and every slot s was used. **New rule:** also use rho if it has exactly one such adjacency, taking only the slot s between its two endpoints. Every order in R then breaks that adjacency by the two retained anchors in this slot. Inserting B_t cannot create an adjacency between two complement labels that were not adjacent in rho. Hence every new R avoids all earlier forbidden forward adjacencies. Every earlier selected region has at least one forward adjacency from its own triple (including if the moved third label lies between the retained two). Thus the enlarged selection is still disjoint across triples. Within one triple the complement order and the gap with at least two of its three labels determine the region uniquely, so different rho/s remain disjoint. The same replacement edges and fresh petals work unchanged.

Let c_(t,j)=[x^j](1-3x+x^2)^t. The previous gain was

    G(k) = (M+1) sum_(t=0)^(q-1) sum_j c_(t,j)(M-j)!.

Let H(k) count the new one-adjacency orders (one slot per order). Then

    H(k) = -sum_(t=0)^(q-1) sum_j j c_(t,j)(M-j)!,
    m(k) >= (k-1)! + G(k) + H(k)  for k>=5.

To see the exact count, if N is the number of forbidden adjacencies present in a permutation then 1_{N=1}=sum_(j>=1)(-1)^(j-1) j binom(N,j), by differentiating (1-x)^N at x=1 (also check N=0,1 directly). The realizable sets of arcs in a triple are empty, any of three singles, or the one increasing two-arc path. Thus signed counts are c_(t,j), and simultaneous realization of j arcs contracts to M-j blocks, giving (M-j)! orders. H is nonnegative by its counting interpretation, and strictly positive for k>=7: t=1 is available and the three previous labels in the order a,c,b consecutively, with other labels outside, exhibit exactly one forward adjacency. It vanishes for k=5,6.

For an asymptotic improvement, divide the t summand by M!. The absolute j-term is <=j/j! using 3t<=M and the bound binom(3t,j) on unsigned coefficients. For fixed j its leading term is -j(-3)^j binom(t,j)/(M)_j, and the contributions using a two-arc path are O_j(1/M), uniformly 0<=t<=M/3. Therefore the normalized one-adjacency count is (3t/M)exp(-3t/M)+o(1), uniformly, by summable-tail truncation. Riemann summation yields

    H(k)/(k-3)! -> integral_0^(1/3) 3u exp(-3u) du = (1-2/e)/3.

The leading G(k)/(k-2)! limit is unchanged; this is a strict additive second-order improvement, not a new leading-order density claim.

## 3. A different four-anchor gadget with gain two per region

Take four fixed baseline labels B=(0,1,2,3), C=A minus B. For fixed rho on C and slot s, define four deletion lines by inserting the indicated missing anchor arbitrarily into rho with the displayed surviving block at s:

    omit 0: 123; omit 1: 032; omit 2: 103; omit 3: 012.

On B alone their union has ten permutations, explicitly
0123,0132,0312,0321,1023,1032,1203,1230,2103,3012.
In full A a permutation of this region either keeps all B in the specified slot (ten options) or moves one to another gap (n-4 options per line; it uniquely determines the moved label). Therefore its size is 4(n-4)+10=4n-6. Different rho/s regions are disjoint because each keeps at least three B labels in the designated gap. The following three rows are projected blocks at slot s, where 4 denotes z:

    4123 | 4032 | 4103 | 4012
    1423 | 0432 | 1043 | 0142
    1234 | 0324 | 1034 | 0124.

Each column removes z to give its deletion-line order. For every two different rows, each projected edge in one and each in the other disagree on their common order; this is a finite 48-pair check, proved by kernel decision in the accompanying Lean file. For each of the M=k-5 other slots u of rho, use one additional row placing z at u and the four deletion-line orders at s. Different z slots conflict on a z/C comparison. Within each row, use a common fresh petal in four different insertion slots relative to the common order on C+z, possible for k>=7 because this common set has k-4>=3 vertices. This gives pairwise reversed comparisons, and supports are distinct. All new edges restrict to one of the deletion lines on A, so conflict with retained baseline edges outside the region and with replacements in disjoint regions.

There are 4(M+3)=4n-4 new edges, versus 4n-6 removed, a gain of two. Moreover the relabeling (0,1,2,3)->(2,3,1,0) of the ten-permutation local region is disjoint from the original (also kernel-checked); every lifted region projects into its local region on B. Both templates can therefore be used at every complement order/slot, giving the separate bound m(k)>=(k-1)!+4(k-4)! for k>=7. This is a new local replacement mechanism, weaker than the preceding general bound for tested k and not claimed additive to it. Its utility is the doubled gain per region and future combinations with other line families.

## 4. Verification and scope

- [Independent exact Python checker](../sims/packing_extensions42.py), expected blob 48d1d9d0c0c20e70ea8d2257b5956e9217983ba7. Direct subset interleaving moments for k<=12; exact nonnegative inverse mass and all moments for k<=80; literal region disjointness, unique support and every oriented-edge pair through k=8. Triple gains G,H and counts: k=5: 2,0,26; k=6: 6,0,126; k=7: 28,4,752; k=8: 160,14,5214. At k=8, all 13,590,291 pairs passed. Quad witnesses k=7:744 (276396 pairs), k=8:5136 (13186680 pairs).
- [Lean scalar and local gadget certificate](../sims/PackingExtensions42.lean), expected blob a809a600dfbc3c9428a014d674ce53167281660c. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, compiled olean and leanchecker replay PASS. The generic factorial-moment tail inequality, exact scalar spectrum checks k=2..8, k=5 bounds, ten-permutation union, disjoint relabeling and cross-row clash checks have only standard axioms (propext, Classical.choice, Quot.sound; local triple-row check axiom-free). The analytic orthogonal-projection argument, asymptotic convergence and arbitrary-k lifting are justified mathematically above, not claimed end-to-end formalized.

Original proof revision 7efa4f51e2d0c6e9f8570923a63a73b6c0246ac6 independently reconstructed and ACCEPTed in this invocation (scope MATCH, focused priority search found no earlier packing proof). While preparing it, A110 completed the required second review and already promoted the original record. The original count is therefore unchanged by this checkpoint. The independently obtained seven-vertex reduction and three support types for the m(4) companion were superseded by A110's stronger six-vertex reduction; no duplicate result or redundant large-search replay is asserted. The new results here are distinct extensions; the general exact m(k) and unrestricted leading-order asymptotics remain open.
