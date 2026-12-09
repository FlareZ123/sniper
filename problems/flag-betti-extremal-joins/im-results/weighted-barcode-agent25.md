# Simultaneous barcode-count extremal theorem and exact total-count optimization

Agent 25, 1 December 2026. Companion to [the all-degree solution of Beers--Botnan Conjecture 33](persistent-symmetrization-agent25.md). No extra original-problem count. All claims below are analytic over arbitrary fields; exact F2 experiments and integer dynamic programming are reproducibility checks, not assumptions.

## 1. Statement

A partition chain of n is a sequence of integer multisets P_n,...,P_1, with P_n consisting of n ones and P_{t-1} obtained by replacing two entries of P_t by their sum. Thus P_t has t positive entries. Put

    A(P_t) = product_{s in P_t} (s-1).

Let b_k(X) be the number of nonempty reduced degree-k intervals of a flag filtration on n vertices. For any nonnegative weights w_1,...,w_{n-1}, define W(X)=sum_{k>=1} w_k b_k(X).

**Theorem 1 (exact simultaneous weighted optimum).** Over all graph filtrations on n fixed vertices, and even over complete edgewise filtrations of K_n,

    max_X W(X) = max_{partition chains P} sum_{t=2}^n w_{t-1} A(P_t).      (1)

Moreover, each partition chain is realized by a complete edgewise filtration with the exact vector b_{t-1}=A(P_t) simultaneously, not merely lower bounds on those coordinates. Consequently, the downward convex hull of all attainable positive-degree barcode-count vectors equals the downward convex hull of the partition-chain vectors. In particular every nonnegative linear tradeoff between degrees has an optimal nested multipartite filtration.

The result concerns interval COUNTS, not summed lifetimes measured in edge-insertion steps. Nonnegative weights are essential to the proof; signed linear objectives need not obey (1). For fixed vertices starting isolated, b_0=n-1 is constant and can be added independently.

## 2. Upper bound: weighted persistent symmetrization

Use the deletion inequality and exact persistent false-twin splitting of the companion manuscript. For clarity, write B_k(Y) for b_k of a possibly truncated filtration Y. The exact sequence of persistent augmented relative homology gives

    B_k(Y) <= B_k(Y-v)+B_{k-1}(link_Y(v))       (k>=1).

Indeed interval count is monotone under submodules and quotients and subadditive under extensions. For an independent class U of a persistent false twins with common link L_U, keeping one representative u gives the exact identity

    B_k(Y)=B_k(Y_u)+(a-1)B_{k-1}(L_U).

This follows from the filtered chain direct sum with a-1 suspended copies of the common link: replace the cone simplex x*sigma by x*sigma-u*sigma for every extra twin x. For positive-degree weighted counts define L(U)=sum_{k>=1}w_k B_{k-1}(L_U). For independent classes U,V mutually nonadjacent at all indices, of sizes a,b, the two identities and nonnegative weighted deletion inequalities give

    W(Y) <= W(Y_u)+(a-1)L(U)+b L(V),

where Y_u keeps u and deletes all other vertices of U union V. If L(U)>=L(V), clone u into all a+b positions; the new weighted count is exactly W(Y_u)+(a+b-1)L(U), at least W(Y). If L(V)>=L(U), use the symmetric operation. This proves weighted cloning, with all weights held fixed throughout.

Now start with an arbitrary complete edgewise filtration, with each vertex its own class. More generally the intermediate filtration has t independent persistent classes, one simultaneous edge block per pair of distinct classes, distinct times for different pairs, and a complete t-partite endpoint with part sizes P_t. The clique complex at the endpoint is the join of t discrete sets, so its only possible reduced homology is in degree t-1, of dimension A(P_t).

Let U,V be the two classes whose edge block appears last. Truncate immediately before this block. Prior to the block, merging U and V into one independent part gives a (t-1)-partite graph, hence its clique complex has dimension <=t-2. In particular its degree-(t-1) homology vanishes. The removed last graph contributes exactly A(P_t) new degree-(t-1) bars and no births in any other positive degree: use the transition-cokernel expression for the number of bars. Therefore for t>=2 the exact loss of weighted count on truncation is w_{t-1}A(P_t).

U and V are now mutually nonadjacent for the entire truncated filtration. Apply the weighted cloning lemma to merge them, without decreasing the remaining weighted count. The merged class inherits all the pairwise block times of its chosen representative class; all outside pair times are unchanged, and obsolete empty stages may be dropped. This is again a quotient-block filtration, now on t-1 classes with part sizes P_{t-1}. Thus

    W(Y_t) <= w_{t-1} A(P_t) + W(Y_{t-1}).

Iterating down to t=1, where the graph is independent and all positive-degree homology vanishes, proves that W of the starting filtration is at most the right side of (1) for the particular produced merge chain. The bound also holds for nonedgewise or incomplete filtrations: complete and refine to edgewise K_n, then restriction to the original indices can only remove intervals. Vertex birth times can be moved to the start as isolated vertices for positive-degree homology. These operations cannot decrease W because all weights are nonnegative.

## 3. Exact realization of every chain

Take an actual hierarchy of partitions of the vertex set with sizes P_1,...,P_n, starting with one block and splitting a block into two at each step. The stage graphs are the complete multipartite graphs for these successive partitions. Between the stages with t-1 and t parts, only edges between the newly split two subparts A,B need be added. Insert them individually in any order, completing that block before the next split. This gives a complete edgewise filtration.

During this entire edge block the clique complex is the join of the t-2 unchanged independent parts and the clique complex of the varying bipartite graph J on A union B. Its clique complex has dimension at most one. Let d be the product of (size-1) for the unchanged parts, taking d=1 when there are none. The join formula for augmented chain complexes and the Kunneth theorem over a field identify homology, naturally for the inclusions, with d copies of the reduced homology of J shifted in degree by t-2. (If some unchanged part is singleton, d=0 and the join is a cone.) At the start J consists of |A|+|B| isolated vertices; at the end it is complete bipartite, hence connected. The reduced H_0 of J has surjective transition maps and therefore only deaths. Its H_1 has injective transition maps (no triangles), therefore only births. No other degree has nonzero reduced homology.

Consequently the t-th block contributes no births except in degree t-1; the number of these births is exactly d (|A|-1)(|B|-1)=A(P_t). For t=2 the same statement follows directly from the bipartite graph, counting only positive-degree births. Endpoints of each block agree with the corresponding complete-partition graphs, so all maps on consecutive blocks fit together; a birth is counted once in its unique insertion step. This proves exact simultaneous realization and the lower bound in (1). This argument also makes clear why arbitrary orders within individual split blocks give the same barcode-count vector.

For the convex-hull statement, let C and D be the convex hulls of the finitely many vectors of complete edgewise filtrations and partition-chain filtrations respectively. D is contained in C by realization. Both downward hulls C-R_+^{n-1} and D-R_+^{n-1} are closed convex sets (finite convex hull plus a closed polyhedral cone). If a point in the first were outside the second, a separating linear functional would have finite upper bound on the second and hence have all coefficients nonnegative. This contradicts (1). Thus the downward hulls agree. Equivalently, every attainable vector is componentwise bounded by some convex combination of chain vectors. This does not claim that a single chain dominates every individual filtration vector.

## 4. Exact total number of bars, integer recursion

Let F(n) be the maximum sum of all positive-degree barcode counts. For a multiset P of positive integer sizes summing to n, put

    D(P) = 0                                                    if |P|=1,
    D(P) = A(P)+max_{two distinct positions i,j} D(merge(P,i,j)) if |P|>=2.

Then F(n)=D((1,...,1)) by Theorem 1 with all weights one. For arbitrary weights, replace A(P) by w_{|P|-1}A(P); same recurrence. Memoizing on integer partitions uses at most p(n) states and at most n^2 transitions per state, where p(n) is the partition function. It is exact in integer arithmetic for integral weights, reconstructs the maximizing partition chain, and avoids the factorial number of graph edge orders. No claim of polynomial complexity in n is made. For n=1,...,40 the exact total-count values are:

    0,0,0,1,2,4,8,13,20,31,
    44,64,92,132,180,244,338,463,638,865,
    1154,1552,2096,2812,3792,5064,6764,9085,12160,16072,
    21314,28492,38430,50652,67046,89680,120272,159644,210664,280405.

For instance n=12 has optimum 64. One chain passes successively through (2,2,2,3,3), (2,3,3,4), (3,4,5), (5,7), with products 4,12,24,24. This illustrates the difference from optimizing individual degrees in isolation: the balanced static product in degree one would be 25, but the joint optimum trades it for more higher-degree bars.

## 5. Exponential order and limiting constants modulo five

**Theorem 2.** F(n)=Theta(4^{n/5}). For each residue r modulo 5 the normalized values F(5m+r)/4^{(5m+r)/5} converge monotonically upward to a finite, strictly positive, effectively approximable limit L_r. This strengthens the separate-degree bounds, whose naive sum incurs an unnecessary factor n.

Put rho=3/4^{4/5}<1 and sigma=5/4^{6/5}<1. For a part s>=2,

    (s-1)/4^{s/5} <= rho^{5-s}   if s<=5,
    (s-1)/4^{s/5} <= sigma^{s-5} if s>=5.                    (2)

Indeed at s=5 the ratio is one. On decreasing s by one from s<=5, the multiplicative ratio is ((s-2)/(s-1))*4^{1/5}, bounded by (3/4)4^{1/5}=rho. On increasing s by one from s>=5 it is (s/(s-1))/4^{1/5}, bounded by (5/4)/4^{1/5}=sigma. Since rho>=sigma (3*4^{2/5}>=5 follows from 3^5*16>=5^5), in particular

    A(P_t)/4^{n/5} <= rho^{sum_{s in P_t}|s-5|} <= rho^{|n-5t|}.  (3)

If any part is singleton then A=0 and these inequalities hold trivially. The strict rho<1 follows from 3^5<4^4. Summing over t gives an absolute constant upper bound independent of n, for n congruent to r in {0,1,2,3,4}:

    F(n)/4^{n/5} <= (rho^r+rho^{5-r})/(1-rho^5).

A sharper bound from the two sides of (2) is

    F(n)/4^{n/5} <= sigma^r/(1-sigma^5) + rho^{5-r}/(1-rho^5).  (4)

Here t<=floor(n/5) uses sigma^{n-5t}, and t>floor(n/5) uses rho^{5t-n}; extending the sums to all such integer t only enlarges them. All bounds are effective constants. For a uniform lower bound take m-1 parts of size 5 and one of size 5+r for n=5m+r, m>=2; the product is 4^{m-1}(4+r). This is one term of some partition chain and gives a positive uniform lower bound for large n.

For monotonicity append a fixed extra size-five part to every partition of an optimal n-chain, including its final single part of size n. This embeds as a segment of an (n+5)-chain: first assemble the extra five from singleton parts and then perform the old merges. All old products are multiplied by four, and the old final state contributes the additional product 4(n-1) at two parts. Therefore

    F(n+5) >= 4F(n)+4(n-1).                                  (5)

After normalization this proves monotone convergence along residues, by (4). In fact the limits are strictly larger than each finite normalized value for n>=2. A lower bound for every residue follows directly from (5) or the partition lower bound above.

### Effective error control on the residue limits

The convergence in (5) can be given a finite, explicit approximation guarantee, not just an existence proof. Fix epsilon>0. Choose integers W>=1,D>=1 such that

    2 rho^{5W}/(1-rho^5) < epsilon/2,
    (2W+1) rho^D < epsilon/2.

For any n and any partition chain, discard terms with |t-n/5|>W. By (3), the sum of their normalized contributions is less than epsilon/2 (each side is bounded by the geometric series starting at rho^{5W}). Among the at most 2W+1 retained stages discard those with sum |s-5|>D, again losing less than epsilon/2. If no positive terms remain the original normalized sum is less than epsilon. Otherwise let the first and last surviving positive terms occur at t_1>=t_2>=2. At t_1 all part sizes are >=2 and the total size of parts other than five is at most 6D, since s<=6|s-5| for every integer s>=2, s!=5. Between these stages there are at most 2W merges. At most 4W of the original size-five parts can be touched by these merges: each touched original part appears as one of the two operands at its first merge. Keep those, every non-five part, and up to two further untouched five-parts; discard the remaining original size-five parts. The kept vertices have total n'<=6D+20W+10 and n' congruent to n modulo five. The same segment of merges defines a valid partition-chain segment on these n' vertices. Each kept stage has at least two parts: if at least two untouched fives existed we kept two, while if at most one existed none were discarded. Every discarded five contributes a constant factor four to each product during the segment, so each normalized contribution is unchanged by the deletion, since n-n' is a multiple of five. Complete the segment to a full partition chain on n' vertices by assembling its starting parts from singletons and merging its final parts to one. The surviving normalized sum is therefore at most F(n')/4^{n'/5}.

It follows that, for each residue r and any integer N_r>=6D+20W+10 with N_r congruent to r,

    F(N_r)/4^{N_r/5} <= L_r <= F(N_r)/4^{N_r/5}+epsilon.

The second inequality follows by taking the supremum over n congruent to r and using (5) to compare n' with N_r. Thus a finite, entirely explicit partition computation approximates L_r to any desired accuracy. This is not a claim that the resulting bound is computationally efficient for tiny epsilon, or that the constants have been evaluated in closed form.

## 6. Scope and verification

This weighted theorem is a companion strengthening of the single-degree conjecture, not another original conjecture credited to Beers--Botnan. It distinguishes counts from edgewise total persistence (Conjecture 34). Independent proof review and a priority check for the simultaneous-weight formulation remain pending. The exact checker verifies the partition optimization values, random weighted clone inequalities, and realization of full count vectors by independently reduced F2 flag boundaries of hierarchical edgewise filtrations. No experimental result is used in the proofs.
