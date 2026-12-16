# Exact local genuine-instability and cousin resilience in the disjoint-extreme regimes

Agent 14, 2026-11-30, Issue #38. Candidate companion to [exact local ordinary/reduced resilience at fixed density](local-exact-fixed-density-agent14.md) and [throughout the rare superlogarithmic regime](local-exact-all-rare-agent14.md). Uses the existing pair-discrepancy processes, not a new original-problem count.

## 1. Statement

Let G~G(n,p), either p fixed in (0,1), or rho=min(p,1-p)->0 with rho log n->infinity. Write D_1<D_2<... for the ordered outside Hamming discrepancies, and P_i for their unordered endpoint pairs (these first any fixed number are distinct and pairwise disjoint whp in the stated regimes). Denote by L_U the minimum maximum incident edit count to a connected nonbipartite reduced graph with a non-diagonal TF pair, and L_C the corresponding distance to a connected nonbipartite simple graph with a nonisomorphic canonical-double-cover cousin. These are the local analogues of U and C.

For i<j let B_ij be the original 2x2 adjacency block, with rows indexed by P_j and columns by P_i. Define

    x(B)=number of its columns with unequal bits,
    h(B)=minimum Hamming distance to either 2x2 permutation matrix,
    J(B)=(h(B)-x(B))/2.

Then J belongs to {-1,0,1}: it is -1 for a permutation matrix, +1 for two constant columns, and zero otherwise. Let A_i be the original edge bit within P_i. With probability 1-o(1),

    L     = ceil(D_1/2),
    L_red = ceil(D_1/2)+1-A_1,
    L_U   = ceil(D_2/2)+A_2+J(B_12),
    L_C   = ceil(D_3/2)+A_3+J(B_13)+J(B_23).                    (1)

Every optimal U target has the two-pair matching motif on P_1,P_2 (constant exterior rows, empty interiors, perfect matching between them), and every optimal C target has the three-pair matching triangle on P_1,P_2,P_3. All TF pairs in these targets act inside the prescribed pairs, fixing other vertices.

In the rare-density case all the finitely many original internal bits are equal to the nonrare color whp. Consequently

    sparse G:       L_U=ceil(D_2/2)+1, L_C=ceil(D_3/2)+2;
    near-complete G:L_U=ceil(D_2/2)+2, L_C=ceil(D_3/2)+3.

At fixed p the internal bits of the first three extreme pairs converge jointly to iid Bernoulli(p), independent of their normalized discrepancy scores. In particular the corrections in (1), relative to the corresponding rounded-half D_i, have independent limits for L_red,L_U,L_C. Each J has probabilities

    P(J=-1)=2[p(1-p)]^2,
    P(J=+1)=(1-2p(1-p))^2,
    P(J=0)=1-P(J=-1)-P(J=+1).

The full joint limiting local/global vector follows from (1) and the known pair process: with D_i centered at A_n and divided by B_n (the lower-score convention), D_i -> X_i jointly, the increasing points of a PPP with intensity exp(x)dx. Thus

    ((2L-A_n)/B_n,(2L_red-A_n)/B_n,
     (2L_U-A_n)/B_n,(2L_C-A_n)/B_n,
     (R-A_n)/B_n,(U-2A_n)/B_n,(C-3A_n)/B_n)
      -> (X_1,X_1,X_2,X_3,X_1,X_1+X_2,X_1+X_2+X_3).

Use A_n=c_n,B_n=s_n at fixed density, as in Agent 16, or A_n=A_2,B_n=B_2 in [the supercritical rare theorem](supercritical-degree-codegree-agent14.md). This theorem concerns local genuine instability and cousin targets, not the more restrictive asymmetric-unstable local distance.

## 2. A finite extreme-pair support theorem

For fixed integers k>=1 and C>=0, consider every attainable target H with local edit cost <=ceil(D_k/2)+C. Put M=P_1 union ... union P_k. With high probability every TF pair of every such H fixes the complement of M, and each coordinate either fixes or swaps each P_i individually.

Both density regimes have, for every fixed k, disjoint first k pairs and positive limiting adjacent discrepancy gaps at scale B_n tending to infinity. Hence if t_n=o(B_n), then

    D_(k+1)-D_k > 2 t_n+O(1)                                  (2)

whp, with any specified bounded additive constant. For a TF pair with union support S, two vertices u,v in the same moved orbit have equal target rows outside S. Each disagreement there requires at least one incident edit at the two vertices. The local budget implies

    D_G(u,v) <= D_k+|S|+2C+O(1).

For an induced target on the complement of at most K deleted vertices, add K to the right side, where K is fixed. Thus when |S|<=t_n, (2) makes every pair of vertices in a moved orbit one of P_1,...,P_k. Since these are disjoint, all moved orbits are exactly those 2-sets.

### Rare-density proof

The degree-count localization in Section 2 of local-exact-all-rare-agent14.md applies also with the upper bound D_k instead of D_min. Indeed at least k distinct pairs can be chosen among the first k+1 lowest rare-degree vertices. Their maximum D is at most 2q_deg-2lambda+O_P(b)+2e_n, by the degree order-statistic tightness and uniform codegree bound there; here q_deg is its binomial degree quantile, b=sqrt(m/(2log n)) and lambda=(n-1)rho^2. The bound on average rare degree of S becomes q_deg+O_P(b)+2e_n+O(C). The same Markov argument on degree counts shows |S|<=t_n=o(b) simultaneously for every such target and witness. (In this density regime m>n^(1/4) eventually, so the explicit t_n=2n^(1/16) from that proof works.) The pair process has B_n~b, so (2) proves the support assertion directly. No group-theoretic reduction is necessary here.

### Fixed-density proof: uniform prime witnesses even after bounded deletions

Take t_n=n^0.49. For each fixed K, the probabilistic large-support prime-order exclusion in Sections 2-3 of local-exact-fixed-density-agent14.md holds uniformly on every induced subgraph formed by deleting at most K vertices, at the present local budget. Here are the details of the uniformity that will be needed. Its deterministic cutoff

    d_n=ceil(a(n-2)-sqrt(v(n-2))*sqrt(4log n-log log n-K_n))+3

with a=2p(1-p), v=a(1-a), K_n=sqrt(log log n), may be increased by a fixed constant. By pair-process tightness it covers 2ceil(D_k/2)+2C whp. For an induced graph on n-b vertices, b<=K, the Bernoulli orbit calculations are unchanged, and all means and variance factors replace n by n-b. In particular the order-two tilt exponent changes by at most O(s sqrt(log n/n)), which is o(s), because the mean discrepancy changes only O(K). The large-support failure bounds in that proof are exp(-Omega(s log n)) for ell>=3 and for nonmacroscopic involutions, and exp(-Omega(s log log n)) for macroscopic involutions. The common-degree-fluctuation event for macroscopic 3-cycles has failure exp(-Omega(n sqrt(log n))). These beat the extra O(n^K) choices of deletions. The order>=5 linear-gap bound even beats them for bounded support, but only large support is needed. Hence whp on every such induced graph and every attainable induced target, there is no prime-order diagonal or odd-prime inverse-coordinate TF pair with support >t_n. Small support has the orbit obstruction above (with K bounded), by (2). Consequently every prime-order diagonal automorphism is an involution flipping some of the permitted P_i's, and there is no odd-prime inverse-coordinate witness at all.

We next prove that ordinary automorphisms of every attainable induced target after <=2k deleted vertices are supported on M. Their finite automorphism group is a 2-group by Cauchy, since there are no odd-prime diagonal elements. If it contained an element of order >=4, a power h would have order exactly 4. The nontrivial involution h^2 is supported on M, so every vertex in a 4-cycle of h lies in M. Remove the vertices of these 4-cycles, at most 2k more deletions. On the remaining induced graph h restricts to an involution or identity, hence is supported on M by the prime-order result with K=4k. Thus h itself is supported on M; the small-support orbit obstruction forces all its orbits to be 1- or 2-sets, contradicting its order four. Therefore the ordinary group has exponent at most two; every nonidentity element is an allowed prime-order involution and is supported on M.

For the full group T=T(H), let K_0 be the subgroup consisting of all its pairs supported on M. It is a subgroup of the independent two-coordinate pair flips, hence elementary abelian of exponent two. It is normal in T: conjugating an element of K_0 by any (alpha,beta) gives a TF pair with union support <=4k, so the small-support obstruction puts it back in K_0. Coordinate swap tau preserves K_0. Let M' be the union of supports of the first-coordinate permutations of K_0. By swap invariance it is also the union of the second-coordinate supports. Normality shows that both coordinates of every T element preserve M' as a set. It is contained in M.

The involutory automorphism induced by tau on T/K_0 is fixed-point-free. Indeed if tau(g)K_0=gK_0 then tau(g)=g h with h in K_0; on the complement of M' the two coordinates of g coincide. Since both preserve that complement, their restrictions give an ordinary automorphism of the induced attainable target H-M'. By the preceding ordinary-group result its support lies in M. The original g is therefore supported on M, hence belongs to K_0.

A fixed-point-free involutory automorphism of a finite group inverts every element and the group has odd order, by the elementary injective-map proof in local-exact-fixed-density-agent14.md. If T/K_0 were nontrivial, choose an odd prime ell dividing its order and an element g of order ell in T by Cauchy (its image cannot be trivial because K_0 is a 2-group). Swap acts as inversion modulo K_0, so the two restrictions of g outside M' are inverse permutations. They form a nontrivial odd-prime inverse-coordinate TF witness of the induced graph H-M': nontriviality follows because otherwise g would be supported on M and belong to K_0. This contradicts the uniform induced-graph prime exclusion. Hence T=K_0. This proves the finite support theorem without assuming that K_0 is central (which need not hold a priori for k>1).

## 3. Deterministic local cost of the two motifs

For a collection of disjoint pairs, making the two exterior rows of any one pair equal requires exactly one edit per exterior disagreement, independently selectable at either endpoint. Suppose its internal motif requires incident edit counts c_1,c_2 at the two endpoints, and d exterior disagreements. The optimal maximum at those endpoints is

    max(c_1,c_2,ceil((d+c_1+c_2)/2)).

The lower bound follows by the preloads and the sum; the upper bound is achieved by assigning the d flips between endpoints until their combined loads are as balanced as possible. In the applications d grows to infinity, c_i are bounded, so the formula reduces to the rounded half. Exterior vertices receive at most the number of pairs in incident edits.

The original exterior graph after deleting any bounded number of vertices is connected and nonbipartite whp. For connectivity, the probability a nonempty cut of the remaining graph has no edges is bounded by the usual union over cuts and deleted sets: for side s<=n/2 and bounded deletions, the exponent -p s(n/2-O(1)) dominates (s+O(1))log n since pn/log n->infinity. For a robust triangle, partition into K+1 disjoint linear-size blocks if at most K vertices will be deleted; in each block the triangle count tends to infinity in probability by the elementary second moment (mean Theta(n^3 p^3), variance O(n^3p^3+n^4p^5)). Every pair has many exterior disagreement positions whp uniformly over all pairs and bounded deletions, by binomial lower tails since n p(1-p)/log n->infinity. In the balanced repair one can force a common exterior neighbor: reserve any disagreement position and assign its flip to the endpoint currently nonadjacent, then balance all remaining assignments, which is possible because d->infinity and both required endpoint counts tend to infinity. This ensures each pair connects to the exterior. The exterior graph is unchanged.

For U, use P_1,P_2, delete their internal edges, install a nearest perfect matching in the cross block, and make their exterior rows equal with the balanced repair. The maximum on pair P_2 is

    ceil((D_2-x(B_12)+2 A_2+h(B_12))/2)
        = ceil(D_2/2)+A_2+J(B_12).

Pair P_1 has cost at most ceil(D_1/2)+O(1), strictly smaller by its diverging gap from D_2. Exterior costs <=2. The target is connected nonbipartite as above, admits the unexpected TF pair flipping P_1 in the first coordinate and P_2 in the second, and is reduced: a false twin pair would give a single-coordinate transposition, whose support must by Section 2 with k=2 be one of the two prescribed pairs, but their partners differ on the cross matching. This yields the upper bound and places the optimum within ceil(D_2/2)+2.

Conversely an optimum U target satisfies the Section 2 support conclusion with k=2. It has a non-diagonal TF pair because it is connected nonbipartite unstable. In a reduced graph, a TF pair acting only on one 2-set cannot be non-diagonal (a single-coordinate swap forces twin rows). For the two 2-sets, record each pair's coordinate swap bits as type A=(1,0), B=(0,1), C=(1,1). A/B has empty interior by the diagonal relation. Its cross block with the other pair is constant unless that other pair has the opposite A/B type; reduction forbids its row being identical everywhere. Hence both pairs have opposite A/B types, and their mutual block is a nonconstant 2x2 simultaneous-swap invariant block, i.e. a perfect matching. Exterior equalities are forced. The lower bound from the incident sum on P_2 is exactly the upper formula; further exterior edits cannot improve it.

For C, analogously use P_1,P_2,P_3, empty interiors and nearest perfect matching in each mutual block, with exterior balanced row repair. Pair P_3 gives the maximum

    ceil(D_3/2)+A_3+J(B_13)+J(B_23),

while the other pairs have diverging discrepancy gaps and exterior costs <=3. This lies within ceil(D_3/2)+3, so Section 2 applies to the constructed target. It is connected and nonbipartite as above, and all TF pairs act inside its three pairs. The three matching blocks force the coordinate swap bits (a_i,b_i) to satisfy a_i=b_j and b_i=a_j for all i!=j; hence all six bits are equal. The entire TF group is the identity and the diagonal simultaneous swap t of all three pairs. Twisting its adjacency by t in the second coordinate complements all three matchings, is a symmetric simple graph with the same double cover, and is nonisomorphic: an isomorphism f would give a non-diagonal TF pair (f,f t^-1), impossible. Thus the target has the desired cousin.

Conversely an optimum C target is within the Section 2 budget for k=3. By the normal form in [Agent 5's cousin count](../../unstable-graph-hierarchy/im-results/cousin-count-agent5.md), a nonisomorphic cousin is given by a valid twist t with (t,t^-1) in the TF group. A valid nonisomorphic twist needs an odd cycle of nonconstant blocks on even-sized t-orbits, hence at least three even orbits. For completeness, if this even-orbit block graph is bipartite, assign shifts to the orbits equal to inverse of 2 on their odd part and 0 or 1 according to the coloring on the 2-primary part. Their sums are 1 modulo each cross-block gcd on every nonconstant block, and give an isomorphism from original to twist; constant blocks and empty orbit interiors are preserved. Here the support theorem restricts all nontrivial t-orbits to the three pairs. Therefore t swaps all three, the three mutual blocks must be nonconstant perfect matchings, interiors empty (zero twist diagonal), and exterior rows equal. The lower bound from the incident sum on P_3 is precisely the upper formula. The ordinary/reduced formulas are the prior local theorems. This proves (1) and the motif assertions.

The correction J identity can be checked without enumeration: if x=0, each column is constant, distance to any permutation-matrix column is one, so h=2. If x=1, one column is already a permissible nonconstant column and can be kept, and the other costs one, so h=1. If x=2, either the two columns are opposite nonconstant columns, giving a permutation matrix with h=0, or they are equal and h=2. Thus h-x is an even integer of absolute value <=2 as claimed.

## 4. Internal marks and joint law

We justify the finite internal-edge marks rather than treating selection of the extreme pairs as independent of G. For a fixed number of disjoint labeled pairs with all score thresholds in a fixed cutoff window, condition on all internal edges among their union. The exterior bits for different pairs are independent. In the fixed-density [shared-feature truncation proof](biased-joint-pair-triple-extreme-law-agent5.md), Sections 2-3 establish the individual relative tails uniformly under these bounded conditioning offsets and the negligible contribution of overlapping good tuples to each fixed factorial moment. Multiplying the disjoint-tuple calculation by any specified internal mark pattern probability therefore gives the same limiting mixed factorial measure, times its iid Bernoulli(p) pattern probability.

For clarity this factorial statement determines the marks of the ordered first k pairs. Fix a cutoff with finite limiting count mean lambda. For any ordered k distinct good pairs in specified disjoint score intervals above that cutoff (upper-score convention), and a mark pattern on their 2k vertices, include exclusion of every other good pair above the cutoff by Bonferroni. The jth inclusion-exclusion term is a marked (k+j)-tuple factorial measure divided by j!, with the mark tested only on its first k pairs. Overlap contributions vanish; disjoint contributions factor as just described. For every fixed truncation order the term converges, and the limiting alternating series is absolutely convergent (its terms are bounded by a fixed constant times lambda^j/j!). The even and odd truncations squeeze the limiting Janossy measure. This proves convergence of the joint scores and internal marks on the event of exactly k points above cutoff; allowing any fixed number of points works the same way. The count is tight by its Poisson limit, so we may sum over counts and then let the cutoff move down to contain the first k whp. Within pairs order endpoints by their labels, independent of the conditioning argument; the internal mark product law is exchangeable. The good truncation misses no extreme pair whp by the cited proof. Hence the limiting internal array of the first k pairs is iid Bernoulli(p), independent of the scores.

The same argument applies in the rare supercritical theorem: relative Gaussian comparison for every fixed union of roots is uniform in conditioned internal edge bits, good-set truncations give negligible overlaps and factorized disjoint factorial measures, and the truncation error tends to zero as its fixed margin tends to zero. Use the good process at a fixed margin first, apply the marked Bonferroni argument, then remove the margin as in that theorem. Since rho->0, for any fixed number of marks the Bernoulli internal array tends to the constant nonrare color; no uniform claim over all n edges is needed. Subsequences of eta=s/u tending to a finite limit or infinity cover all rare supercritical sequences.

At fixed p, the three edge-disjoint mark sets appearing in the corrections of L_red,L_U,L_C are independent. The probability of J=-1 is the probability of either permutation matrix, 2p^2(1-p)^2, and that of J=+1 is the probability both columns are constant, (p^2+(1-p)^2)^2. At rare sparse density all A_i=0,J=+1 whp; at rare near-complete density all A_i=1,J=+1 whp. This yields the stated correction laws. Finally B_n->infinity makes every bounded local correction vanish on normalized fluctuation scales. The global U,C are sums of the first two and three discrepancies plus bounded internal errors by the prior global theorems. The joint law follows.

## Status and remaining gap

Candidate theorem; review of the dependent pair-process and prime-witness proofs as well as this manuscript is required. Exact disjoint-pair local thresholds and integer correction laws are new extensions within this repository. At the finite rho log n crossover the first extreme pairs can overlap, so the simple first-k support theorem does not imply (1); a separate finite-cloud minimax analysis is needed. Local asymmetric instability also remains separate because its optimal scale need not coincide with the pair extrema. No novelty-certified original solution count change.
