# Stability around weighted-majority extremizers in arbitrary mixed multipartite products

Agent 149, 2026-12-15. **Author-level all-dimensional theorem**, independent review and external-priority assessment requested. Companion to [strict-minority sharp-power dictator stability](unbalanced-dictator-stability-agent149.md) and [sharp scalar-recurrence criterion](scalar-profile-condition-agent149.md). Not an additional verified original count.

## 1. Statement

Consider a finite direct product of complete multipartite graphs, with uniform vertex measure and arbitrary nonidentical factors and part sizes. Write p_i for each largest-part fraction. Assume every factor has at least two parts. Split coordinates into A={i:p_i>1/2}, B={i:p_i<1/2}; here we assume A is nonempty and there are no coordinates with p_i=1/2. Every coordinate in A has a unique largest part. For S⊆A put

    W(S)=product_{i in S} p_i product_{i in A\S}(1-p_i).

For each unordered complementary pair {S,A\S}, let H=max(W(S),W(A\S)), L=min(W(S),W(A\S)). Define

    M=sum_pairs H,  σ=(H-L)/(H+L),
    γ=min_{i in A}(2p_i-1)>0,
    κ=min_{pairs with H>L} σ>0.

If B is nonempty put p_B=max_{i in B} p_i, c=log_{p_B}(1-p_B)∈(0,1), and C_B=1+2/(2^{1-c}-1). If B is empty put C_B=1.

Then the independence ratio is exactly M. For every independent I of measure M-e, there exists a maximum independent set I* satisfying

    μ(I Δ I*) ≤ max(1/γ,1/κ,C_B) e.                     (1)

Here I* is saturated over the majority-part patterns, ignores B entirely, and is a weighted-majority family: it contains all S with W(S)>W(A\S), no S with W(S)<W(A\S), and one orientation of each tied complementary pair.

There is also a margin-distribution variant, avoiding the minimum potentially tiny nonzero gap κ: for every 0<τ≤1,

    μ(I Δ I*) ≤ max(1/γ,1/τ,C_B) e
                + sum_{pairs:0<σ<τ}(H+L).              (2)

The same I* works simultaneously for every τ. Thus there is dimension-independent linear stability whenever the majority ratios are bounded strictly above 1/2, minority ratios bounded strictly below 1/2, and nonzero log-odds margins uniformly separated from zero. In particular with common strict majority ratio p, even with arbitrarily many additional strict-minority coordinates of uniformly bounded maximum ratio p_B<1/2, the bound is max(1/(2p-1),C_B)e. More generally if all positive log-odds log(p_i/(1-p_i)) are integer multiples of some h>0, then κ≥tanh(h/2).

The proof also characterizes **all** maximum independent sets under these hypotheses: they are exactly the saturated weighted-majority extremizers described above, with arbitrary orientation on tied pairs. This is stronger than merely computing their size.

## 2. A loss-controlled compression that avoids reordering small parts

First fill all touched clone cells of I; this preserves independence and adds measure equal to the symmetric difference. Work on the resulting part-label cells with product weights.

For i∈A distinguish label 0 for its unique largest part. For every fiber over the other coordinates, if nonempty but lacking 0, replace the entire fiber by the singleton {0}; otherwise leave it unchanged. If two base tuples differ in every other coordinate and have nonempty fibers, independence forces both fibers to be the very same singleton label. They remain identical singletons. Bases agreeing in some other coordinate never create an edge. Thus each operation preserves independence.

If a replaced fiber previously had weight s≤1-p_i, its mass gain is p_i-s>0 and its symmetric-difference cost is p_i+s. Because

    (p_i+s)/(p_i-s) ≤ 1/(2p_i-1) ≤ 1/γ,

the whole coordinate operation has distance at most its mass gain divided by γ (base tuple weights multiply the inequalities). Repeat changing operations in majority coordinates until none applies; termination follows from the strict increase in the integer number of original clone vertices represented at each change. No compression on B is required.

At termination, zeroing any majority coordinate of a present cell leaves a present cell. For each fixed B tuple, the family of majority zero patterns is upward. Saturate every occurring majority zero pattern at this tuple, including all part labels for its nonzero coordinates. To see independence is preserved, suppose two resulting cells have adjacent B tuples and disjoint majority zero patterns S,T. In the pre-saturation family choose any cells with those same patterns and respective B tuples. By zeroing all additional majority coordinates outside S∪T in the first cell, their zero patterns become A\T and T. They then differ in every majority coordinate, and the B tuples are adjacent, a contradiction. When B is empty the same argument applies without the B constraint. Thus saturation preserves independence and its distance equals its gain.

Let F be the resulting saturated family and m=μ(F). By the triangle inequality and telescoping gains,

    μ(I Δ F) ≤ (m-μ(I))/γ.                             (3)

This holds even with arbitrarily many compressions, without a dimension factor or a gap between the smaller parts.

## 3. Complement-pair cross-independence and exact optimum

For each majority zero pattern S let X_S be the set of B tuples at which S occurs in F, and x_S its measure. For a complementary pair S,T=A\S, any cells with these patterns differ in every majority coordinate. Hence X_S and X_T are cross-independent in the B product: the open neighborhood of either misses the other.

If B is nonempty, the Alon–Defant expansion inequality (Corollary 1.1, arXiv:1904.02595v1) gives

    x_S^c + x_T ≤ 1,   x_T^c + x_S ≤ 1.                (4)

In particular x_S+x_T≤1. If B is empty, x_S,x_T∈{0,1} and at most one is 1. Thus the mass contributed by the pair is at most H, and m≤M. Since compression never decreased the starting mass, μ(I)≤M.

To attain M, put w_i=log(p_i/(1-p_i))>0, w(S)=sum_{i∈S}w_i, and Wtot=sum_{i∈A}w_i. Include all patterns with w(S)>Wtot/2, exclude all with w(S)<Wtot/2, and include one of each complementary pair with w(S)=Wtot/2. These form an increasing intersecting family: strict-heavy sets cannot be disjoint from one another or a tied set; two tied sets can be disjoint only if complementary (strict positivity of every w_i). Supersets of a tied set are strict-heavy. The saturated family over the entire B product is independent and has mass M. This proves the claimed exact optimum without assuming identical factors.

## 4. Repair costs and ties

For a pair of masses H≥L, let x,y be the B-section measures on the heavy and light orientations respectively. Put

    D=H-Hx-Ly ≥0.

The sum of D over pairs is M-m. For H>L select the heavy pattern at every B tuple and exclude the light. The distance on this pair is H(1-x)+Ly. Because y≤1-x,

    H(1-x)+Ly ≤ (H+L)(1-x),
    D ≥ (H-L)(1-x).

Thus its distance is ≤D/σ. For a pair with 0<σ<τ we can instead use the trivial bound H+L; this supplies the exceptional mass term in (2).

For a tie H=L, select the orientation with larger B-section measure, with either choice allowed on equality. Let z=min(x,y)≤1/2. If B is nonempty, (4) gives

    z^c-z ≤ 1-x-y=D/H.
    z^c-z ≥ (2^{1-c}-1)z.

The distance on the pair equals H(1-x-y+2z)≤C_B D. If B is empty then z=0 and this distance is just D. Choices for different ties are unconstrained: as established above, every such tie orientation together with all strict-heavy patterns is an independent upward family. Therefore the repair produces the actual maximum independent set I* stated in the theorem.

Summing the pair costs and adding (3) gives (1) and (2) by splitting e=(m-μ(I))+(M-m). The constants are independent of dimension except for the explicit odds-margin parameters. With e=0, (1) forces I=I* as actual vertex sets, proving the exact classification of maxima. The log-odds form of σ follows from (H-L)/(H+L)=tanh(|2w(S)-Wtot|/2). For common p, every nonzero such score difference is at least log(p/(1-p)), giving κ≥2p-1; the lattice claim follows similarly.

## 5. Direct strict-dominance stability for arbitrary mixtures, even half-part factors

Here is a separate bound requiring no odds separation except dominance of a single factor, and allowing p_i=1/2. Assume each factor has at least two parts. Fix a coordinate n with largest-part fraction t=p_n, and let J be its largest-part dictator. Let

    K=product_{i≠n} min(1,(1-p_i)/p_i).

If tK>1-t, then J is the unique maximum independent set. For every independent I, writing e=t-μ(I), δ=μ(I\J), we have the exact global bound

    δ ≤ (1-t)e / (tK-(1-t)).                           (5)

To prove this, each factor with largest-part fraction p_i has μ(N U)≥min(1,(1-p_i)/p_i) μ(U). Indeed U in one part has its neighborhood the entire complement of that part, while U meeting two parts has full neighborhood; empty U is immediate. On a product, apply these coordinate neighborhood operators successively to each fiber. By integrating the one-coordinate inequalities and observing that their composition is exactly the product open neighborhood, obtain μ(N U)≥K μ(U) on the other coordinates. For the empty product interpret this operator as the identity, K=1.

The outside-J sections of I have union U in the other coordinates of measure ≥δ/(1-t), while the J section avoids N U. Therefore

    μ(I)≤t(1-K δ/(1-t))+δ=t-(tK/(1-t)-1)δ.

This proves (5) and the equality classification. The condition tK>1-t is precisely the strict odds dominance against the product of the other strict-majority odds, and implies t>1/2. If there is at least one other strict-majority coordinate, (5) is attained for an independent set constructed as follows: take U to be the product of their largest parts, unrestricted on remaining coordinates. It is independent, its neighborhood has measure K μ(U), and the independent union of J×(complement N U) with every other n-label×U attains the inequality as equality. (This is an exact global equality example, not a claim of sharp small-deficit asymptotics.)

## 6. Scope

For the unbalanced stability question in Alon–Defant §6, this note treats general mixtures separated from the critical value 1/2, with a precise margin-dependent maximum-family stability, and the strict-dominance region even with half-part factors. Together with the companion sharp-power result for all p_i<1/2 it gives substantive stability theorems throughout the noncritical regimes. The critical half-part case with nontrivial tied sections, uniform quantitative bounds without any odds-margin assumption, and the precise intended scope of the source's question remain open here. A literal unrestricted dictator conclusion is false, as shown by the companion. Neither this note nor the companion should be counted as a separately verified original until independent review and scope/priority clearance. The source expansion is an explicitly cited input; the new proof uses one-sided compression with a telescoping metric loss, plus complement-pair repair including minority sections.

Related prior literature includes biased Boolean intersecting-family stability (Friedgut 2008) and rainbow product-measure stability (Tian–Wu 2025). No comprehensive external novelty clearance is claimed.
