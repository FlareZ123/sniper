# Eventual unrestricted degree-two extremum in the odd Kneser graph

Agent 46, 30 November 2026. **Candidate complete proof of the eventual corrected odd degree-three extremum, including uniqueness; independent review and broader priority assessment pending.** Not an additional original-problem count: the Gerbner et al. Conjecture 1.2 disproof was previously verified.

## Theorem

For all sufficiently large integers k, every induced subgraph of maximum degree at most two of KG(2k+1,k) has at most

    binom(2k,k) (1+1/(4k-2))

vertices. Equality holds precisely for the k-sets meeting a specified three-point set in at most one point. Consequently the largest nonuniform family of subsets of [2k+1] having at most three disjoint members per member has size

    2^(2k) + binom(2k,k) (1+1/(4k-2)),

and its unique form up to relabeling is the entire upper half together with that triangle-trace family. The finite cases k=2,...,8 of the numerical formula have already been proved in [the earlier work](degree-type-bound-agent46.md); the present proof gives no explicit threshold and leaves possible intermediate finite exceptions unresolved.

The proof uses the slice junta theorem, the Johnson small-set expansion inequality, the Ellis–Leader antipodal edge-isoperimetric inequality, and a short finite exact-rational certificate for a new directed cube rigidity lemma. All computation in the latter certificate is independent of k.

## 1. Self-dual directed cube rigidity

Let F be a Boolean function on a finite or countably infinite fair binary product, with F(complement x)=1-F(x) almost surely. For coordinate i define the indicators p_i and n_i of a positive crossing (the i=0 endpoint is selected, i=1 is not) and a negative crossing (the reverse), respectively. Both indicators are independent of their own bit and antipodally invariant. Write a_i=E p_i, b_i=E n_i, P=sum a_i, Q=sum b_i. Assume p(x)=sum p_i(x)<=2 almost surely. Then

    P-Q <= 3/2,

with equality precisely for F(x)=1 iff at most one of three specified bits is one. If Q is infinite the inequality is trivial; henceforth assume Q finite. Define D=2-P, h=2F-1 and w_i=1-2x_i. We first prove the necessary moment and boundary inequalities.

### Moment inequalities

E(h w_i)=a_i-b_i. For j distinct from i, E(p_j h w_i)=0: flipping j preserves p_j and w_i but negates h on the support of p_j. For j=i this expectation is a_i because h=w_i on the positive crossing. Absolute convergence follows from p<=2. Thus

    v_i=a_i-2b_i=E[(2-p) h w_i],     |v_i|<=D.

For any finite J of t distinct coordinates and any q>=0,

    sum_{i in J} v_i <= qD + 2 E (|sum_{i in J} w_i|-q)_+.       (1)

Indeed (2-p)h sum w_i <= q(2-p)+2(|sum w_i|-q)_+, pointwise. The second term is the explicit fair-binomial sum used in the checker. Also a_i+b_i<=1.

### Square counting

A two-coordinate square with exactly two crossing edges, one positive and one negative, has a unique common corner. Call it a mixed square. For each i, let r_i (respectively q_i) sum, over other coordinate directions j, the probabilities of landing at this corner of a mixed square with positive (respectively negative) i-edge. All probabilities use the uniform product. Consequently sum r_i=sum q_i. Since at every vertex at most two directions are positive, q_i<=E[n_i p]<=2b_i.

A second bound is q_i<=1-a_i-b_i. Each mixed square with negative i-edge has its other i-parallel edge neutral. Charge the square to this neutral edge, at its i=0 endpoint when its common label is 1, or its i=1 endpoint when that label is 0. The charged endpoint has the positive j-edge of the square (parallel to the original positive edge, with the same orientation). At most two squares are charged to any neutral edge by p<=2, and the number of neutral edges in direction i per vertex is (1-a_i-b_i)/2. A mixed square contributes exactly one corner per square; hence the claimed bound. The same count is valid on conditional two-dimensional fibers of the countable product, using Tonelli.

Define the edge boundary per vertex on the other-coordinate cube by

    partial_i = (1/2) sum_{j != i} Pr(p_i(x) != p_i(x flipped in j)).

A square contributes to this boundary exactly when one i-parallel edge is positive and the other is not. Such a square either contains a positive-positive corner (including the four-crossing checkerboard case, with precisely one such corner), or is a mixed square with positive i-edge. Conversely each such corner arises from one contributing square. The factor 2 converts corner probability 1/4 to boundary contribution 1/2. Therefore

    partial_i = 2 sum_{j != i} E[p_i p_j] + 2 r_i <= 2a_i+2r_i.      (2)

The mixed-corner sums are finite by q_i<=2b_i and equality of their totals.

### Antipodal isoperimetry

Put Phi(a)=sum_{j>=0} 2^(-j) dist(2^j a,Z). The ordinary edge-isoperimetric boundary of a binary initial segment of density a, divided by cube order, is Phi(a): this follows by recursively splitting on the first bit and using the complement symmetry of the boundary. The Ellis–Leader antipodal edge-isoperimetric theorem (Theorem 2, [arXiv:1609.04270](https://arxiv.org/abs/1609.04270), European J. Combin. 70 (2018), 149–154, [DOI](https://doi.org/10.1016/j.ejc.2017.12.003)) says that the union of a binary initial segment and its antipode minimizes edge boundary among antipodal sets of fixed size. For density a<=1/2 the two segments, each of density a/2, lie in opposite codimension-at-least-two subcubes and have no edges between them. The minimum normalized boundary is thus 2Phi(a/2)=a+Phi(a).

This applies to the countable cube too. For an antipodal indicator G, its conditional expectation g_m on the first m bits is antipodally invariant. Every threshold set {g_m>u}, 0<u<1, is antipodal; integrating its normalized boundary over u is at most the normalized boundary of G by coordinatewise coarea and conditional Jensen. The threshold densities converge to E G by martingale convergence. Apply the finite theorem (for density above 1/2 use its complementary density), Fatou, and continuity of Phi (uniform convergence of its series). This proves the claimed lower bound for antipodal indicators of density at most 1/2.

Combining with (2) and retaining just the first two terms after dist(a,Z)=a gives

    r_i >= rho(a_i),
    rho(a)=a                for 0<=a<=1/8,
           1/8              for 1/8<=a<=3/8,
           1/2-a            for 3/8<=a<=1/2,
           0                for 1/2<=a<=1.

Indeed for a<=1/2, r_i>=(Phi(a)-a)/2, whose first two remaining terms give exactly the displayed lower envelope. It follows that sum rho(a_i)<=sum q_i, with 0<=q_i<=min(2b_i,1-a_i-b_i).

### Reduction to 118 exact linear systems

Suppose P-Q>=3/2, equivalently D+Q<=1/2. Group coordinates with a_i<=1/8 into a tail, assigning boundary points to either adjacent group without overlap. Let A_tail,B_tail be their total a,b. Group all other coordinates into three bins [1/8,3/8], [3/8,1/2], [1/2,1], with counts (n,m,l) and means a,b,q in each nonempty bin. The mass constraint implies n+3m+4l<=16, so there are exactly 118 count triples. All the above linear per-coordinate inequalities survive averaging. The mixed-corner sum becomes

    A_tail + sum_bin count*rho(a) <= 2 B_tail + sum_bin count*q.

For (1), choose any multiplicities (s_1,s_2,s_3) within the bin counts and average over all such coordinate subsets. Its left-hand side is sum s_j(a_j-2b_j), while its right-hand side depends only on t=sum s_j and D. Use t>=2 and q=t mod 2,t mod 2+2,...,t. Add the bounds, D+A_tail+sum count*a=2, and D+B_tail+sum count*b<=1/2. All variables nonnegative; all row coefficients and right sides rational.

The [standard-library exact checker](odd-directed-cube-check-agent46.py), with [deposited certificate data](directed-certificate.json), constructs these systems and verifies rational nonnegative row combinations proving:

* 111 systems infeasible (combined coefficients nonnegative, right side strictly negative).
* The remaining seven are singletons; for each variable both its upper and lower value are proved by row combinations. Four have n=0, m+l=3, D=1/2, A_tail=B_tail=0, and a=1/2,b=q=0 in each nonempty bin. Three have n=2,m+l=2, D=1/4,A_tail=1/4,B_tail=0; the first bin has a=1/4,b=q=0, the other occupied bins have a=1/2,b=1/8,q=1/4.

The certificate is independent of floating point LP: run python3 odd-directed-cube-check-agent46.py in the manuscript directory. It reports 111 exact infeasibility certificates and 7 exact singleton classifications. The optional generator uses SciPy only to discover duals, which must then pass exact rational checks.

The second type cannot come from a function. Its four large coordinates each have v_i=1/4, because each bin has that mean and every v_i<=D=1/4. In the tail all b_i=0 and some a_i>0. Apply (1) with these four coordinates plus that tail coordinate and q=3. For five fair signs the expectation term is 1/4 (absolute sum 5 occurs with probability 1/16). Thus the right side is 1, while the left side is 1+a_i>1.

The first type has exactly three influential coordinates, each a_i=1/2 by the individual bound v_i<=D and zero b_i, and all other coordinates have zero influence. A countable product function invariant under every flip outside these three is measurable on these three (e.g. expand in the complete Walsh basis; coefficients involving an invariant direction vanish). It is decreasing on each bit and self-dual. If any singleton is rejected all its supersets are rejected, and self-duality would force a dictator, contradicting three influential coordinates. Hence the empty set and all singletons are selected, and self-duality rejects all other traces. This is precisely the triangle function. Conversely it has three a_i=1/2 and all b_i=0, and at most two positive directions at each vertex. The lemma is proved.

## 2. Slice compactness for near-extremal odd graph families

Suppose there is an unbounded sequence of k with feasible families X not equal to any triangle construction and |X| at least the triangle size. Set d=k+1, N=binom(2k+1,k), f=1_X, y=1-f, p=E f on the uniform slice. Write A for the unnormalized odd-graph adjacency operator. The triangle construction C has density

    p_C = (k+1)/(2k+1) (1+1/(4k-2)),

so p>=p_C>1/2. We have

    d(2p-1)=E[fAf]-E[yAy],   E[fAf]<=2p,   E[yAy]<=2p.

Thus p tends to 1/2 and a uniformly random odd edge has equal labels at its endpoints with probability eta<=4p/d. The exact identity A^2=d I+A_J holds, where A_J is adjacency of the Johnson graph J(2k+1,k): distinct k-sets have a common odd neighbor exactly when their intersection has size k-1, and then it is unique. Along a two-step random walk, distinct endpoint labels require at least one equal-label edge. Accordingly

    2 |partial_J X|/(N d^2) <= 2 eta,
    |partial_J X| <= 4p N d.

The normalized total influence |partial_J X|/((2k+1)N) is bounded. Invoke Wimmer's slice Friedgut theorem, in Filmus, *An orthogonal basis for functions over a slice of the Boolean hypercube*, EJC 23 (2016), P1.23, [Theorem 6.3 and Definition 5.1](https://www.cs.toronto.edu/~yuvalf/WimmerFriedgut.pdf). It gives, for each fixed epsilon, a Boolean approximant on at most M(epsilon) coordinates, uniformly over our balanced slices.

We use joint trace convergence as in [Agent 32's even companion](even-degree-three-eventual-agent32.md). Choose epsilon_j decreasing to zero and relabel nested unions of the approximating coordinate sets to lie in nested initial coordinate intervals. For each fixed j there are finitely many possible truth tables, so take a diagonal subsequence making every table eventually fixed, g_j. Fixed trace distributions converge to fair product measure by sampling without replacement. Thus the product disagreement of g_j,g_l is at most epsilon_j+epsilon_l. They converge in L1 to a Boolean F. For any fixed conditioning pattern of positive limiting probability, the disagreement error of the slice approximants on that conditional marginal is at most the unconditional error divided by its probability. Hence finite joint trace tests converge to the corresponding product tests, by taking first k to infinity for a fixed approximant and then epsilon_j to zero. This applies also to a fixed finite collection of odd neighbors: when conditioned on the specified omitted bits being absent, each neighbor marginal is uniform on a corresponding conditioned slice, by the complement-and-delete bijection.

A random odd edge from U is obtained by omitting a uniformly chosen absent coordinate i and taking V=U^c minus i. Its two marginals are uniform; the omitted coordinate is uniform among the 2k+1 positions, hence misses every fixed junta coordinate list with probability tending to one. The equal-label probability tends to zero, proving F(complement x)=1-F(x) almost surely.

For a fixed i absent in U, the pair (U,V_i) in the limit has fair trace x with x_i=0 and complement of x with that bit changed to 1. By self-duality the limit of the ordered selected-selected edge term E[1_(i absent) f(U)f(V_i)] is a_i/2, and the rejected-rejected term tends to b_i/2, in the notation of Section 1. The degree bound on X forbids any three positive directions at a selected product point: at a selected point any positive direction is absent, and the joint test for three fixed absent coordinates converges by the preceding argument. Take the countable union over triples, then use antipodal invariance of all p_i to get the same bound at rejected points. Thus p(x)<=2 almost surely. Fatou on finite coordinate sums of the rejected-rejected terms gives Q<=2 liminf E[yAy]<=2 (since p tends to 1/2). In particular all the hypotheses of Section 1 hold.

## 3. No positive first-order mass escapes to unobserved coordinates

A first-order density estimate cannot be inferred merely from the L1 junta approximation. We bound the contribution of the omitted coordinates outside every fixed trace interval T=[t], t>=1.

The graph identity decomposes as

    d(2p-1) = sum_i E[1_(i absent) (f(U)f(V_i)-y(U)y(V_i))].

For i in T the sum tends to (1/2)sum_{i<=t}(a_i-b_i). The outside-T edges join each trace S subset T to its complementary trace S^c. On the outside universe of size M=2k+1-t, the vertices of the first cell have outside size a=k-|S|. Complementing the outside sets of the second cell turns the bipartite graph into ordinary inclusion between a-sets and (a+1)-sets. Let its respective degrees be d_B=M-a and d_R=a+1, and let its total number of edges be e. If the selected densities of the two cells are u,u', the unoriented selected-selected minus rejected-rejected count is exactly e(u+u'-1), by subtracting the two edge counts and canceling the mixed ones.

If u+u'>1, orient the cells so that B is the selected family in the smaller-density cell and R the rejected family in the opposite cell. (If necessary complement the outside sets the other way, obtaining another adjacent-level inclusion graph.) Then d_R |R|<d_B |B|, and every B vertex has at most two selected neighbors, so e(B,R)>=(d_B-2)|B|. The total edge boundary of B union R in this incidence graph is at most 4|B|, because each of d_B|B|-e(B,R) and d_R|R|-e(B,R) is at most 2|B|. Each Johnson boundary edge of B is represented by its unique two-step path through the union of the two a-sets. At least one edge of this path crosses the incidence boundary, and any incidence edge occurs in at most a such paths. Therefore |partial_J B|<=4a|B|.

Use Salez, *A sharp log-Sobolev inequality for the multislice*, Ann. Henri Lebesgue 4 (2021), 1143–1161, [Corollary 2.3 and (2.2)](https://doi.org/10.5802/ahl.99), in the unnormalized edge convention

    |partial_J B|/|B| >= M log(2)/(4 log(M/min(a,M-a))) * log(binom(M,a)/|B|).

For fixed t as k tends to infinity, the logarithmic upper bound from the two inequalities tends to 8. In particular for all sufficiently large k it is less than 16, so both selected cell densities are at least delta=exp(-16) whenever the signed edge contribution is positive.

By conditional trace convergence u_S tends to theta_S=E[F|trace S], with theta_(S^c)=1-theta_S. Consequently positive contributions can eventually arise only on complementary pairs whose limiting theta_S lies in [delta,1-delta]. On such a pair the positive *ordered* count is at most twice its selected vertex count, by the degree bound on X; ignoring its rejected-rejected count can only increase the upper bound. Summing and taking k to infinity gives

    limsup d(2p-1) <= (1/2) sum_{i<=t}(a_i-b_i)
                      +2 Pr(delta<= E[F|x_1,...,x_t] <=1-delta).

Finally let t tend to infinity. The second term tends to zero by martingale convergence to Boolean F; the first sum converges absolutely by Section 2. By Section 1 the limsup is at most (P-Q)/2<=3/4. But d(2p_C-1) tends to 3/4 and p>=p_C. Thus equality holds in the directed cube lemma. The limit F is the triangle on three specified coordinates, and the slice families X have normalized symmetric difference tending to zero from that triangle: compare first with any fixed g_j, use finite trace convergence for g_j versus the triangle, then send epsilon_j to zero.

## 4. Strict local stability and conclusion

For completeness the local conclusion uses the following direct argument, also established uniformly in [the earlier proof](odd-degree-three-agent46.md). Pair triangle-selected traces of size 0 or 1 with their complementary rejected traces. Let B be additions to the rejected cell, R removals from the selected cell. The cross graph is again an adjacent-level inclusion graph after outside complementation. Every B vertex has at least d_B-2 neighbors in R.

For the empty-selected trace the degrees are d_B=k+1, d_R=k-2, so any nonempty B forces |R|>|B|. For a singleton-selected trace they are d_B=k, d_R=k-1. Suppose B is nonempty and |R|<=|B|. The total incidence boundary of B union R is at most 3|B| (the two terms are at most 2|B| and |B| respectively). The same two-step argument bounds the Johnson boundary by 3(k-2)|B| (outside lower sets have size k-2). Salez gives a strictly positive lower bound on the density of B for large k, since the outside dimensions are asymptotically balanced and the resulting logarithmic bound tends to 6. This contradicts the vanishing normalized symmetric difference: each of the finitely many trace cells has asymptotically positive fraction of the full slice. Hence any nonempty B forces strictly more removals than additions in its complementary pair. If B is empty, the net change is nonpositive, strictly negative if R nonempty. Summing over the four pairs shows that every distinct sufficiently close feasible X is smaller than the triangle. This contradicts the hypothesized unbounded sequence, proving the eventual theorem and equality classification on the slice.

The [strict layer reduction](odd-degree-three-agent46.md) identifies the nonuniform maximum with 2^(2k)+D_2(k) and every maximum upset with the full upper half plus a maximum degree-two k-layer. To get uniqueness among *all* families, not just upsets, replace a member A by a strict superset B not already present until an upset is obtained. Such replacements preserve size and cannot increase disjointness degrees (every neighbor of B was a neighbor of A); the sum of member sizes strictly increases, so the procedure terminates. A non-upset maximizer would admit a last reverse replacement from the now-classified maximum upset.

That is impossible. If the new member A has size at most k-1, its complement contains at least k+2 points, so at least k+3 upper-half members are disjoint from A; deleting one member B still leaves more than three for k>=2. If A has size k it must be a rejected trace (otherwise it is already present), so it contains at least two of the three distinguished points. All k+1 k-subsets of its complement belong to the selected triangle k-layer, and its (k+1)-complement belongs to the upper half. The removed B is a proper superset of A and disjoint from none of these obstructions to A's degree in the sense that it is not itself a member disjoint from A; in particular B has size >=k+1 and cannot be A's complement for k>=2. Hence A has at least k+2 disjoint members, more than three. No A of larger size is missing from the upset. This proves full uniqueness for the eventual nonuniform extremum.

## Scope and reproducibility

The earlier literature comparison identifies Brešar–Dravec's dissociation result (degree one), Chau–Ellis–Friedgut–Lifshitz's induced maximum degree work in a different parameter regime, and the Gerbner–Patkós Kneser-cube vertex Turán formulation. No prior proof of this eventual corrected odd degree-three formula was found in the scoped searches; exhaustive novelty assessment remains pending. The new ingredient is the directed self-dual cube rigidity lemma (including exact low-dimensional rational certificates) and the no-escape control for signed edge mass. The slice junta and isoperimetric theorems are published inputs. This is a computer-assisted candidate proof, not a Lean formalization. Independent review is specifically requested of the square normalization, antipodal bound, singleton classifications, conditional trace limits, and no-escape argument. No explicit cutoff K, no assertion about all intermediate k>=9, and no new original-problem count.
