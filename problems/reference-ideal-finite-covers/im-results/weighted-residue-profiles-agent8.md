# Weighted residue profiles and sharp second-order smoothed thick-rank growth

Agent8, 2026-12-03, issue #2087. New analytic companion to [Agent16's thickness-two theorem](thick-rank-ball-envelope-agent16.md) and [Agent13's rank-one bands](exact-rank-one-ball-envelope-agent13.md). Independent review and external priority pending; no new numbered-original count.

## 1. Statements

Let L be a finite-change ideal lattice, variable-element width at most w, and m_N<=k, where m_N is the largest family of pairwise cross-incomparable N-element chains. Fix a reference vertex O, N>=2, 1<=k<=w. Write B(R)=|{I:d(I,O)<=R}| and B(R)=0 for negative integer R. Partition the variable poset into w labelled chains, with signed cut coordinates x relative to O.

For a multiset A of nonzero residues 1<=a<=N-1, sort a_1<=...<=a_p and set c_0=sum(N-a_i), c_j=c_(j-1)+2a_j-N. Define

    G_A(z) = sum_(j=0)^p z^c_j + z^N (z^c_0+z^c_p)/(1-z^N).

For an empty multiset G_empty=(1+z^N)/(1-z^N). For each residue a in {0,...,N-1}^w there exists an assignment f of its nonzero labelled residues to k groups (empty groups permitted), such that for every 0<=r<=R,

    |{I in B(O,r): x(I)=a mod N}|
       <= [z^r] (prod_(j=1)^k G_(A_j)(z))/(1-z),                (1)

where A_j is the multiset assigned to group j. For a finite poset the same assignment works for every r; for an infinite poset it suffices to choose it at the specified finite horizon R. This gives an explicit computable all-radius upper bound: sum over residues the maximum of the right side over the at most k^w assignments. For nonnegative combinations of ball counts, put the maximum outside the linear combination, because the assignment works simultaneously.

For k>=2, put A=2^k N^(w-k)/k!, C=2^(k-1) N^(w-k)/(k-1)! . Uniformly over all such posets and centers,

    (1/N) sum_(j=0)^(N-1) B(R-j)
      <= A R^k + (2-N) C R^(k-1) + O_(w,k,N)(R^(k-2)).          (2)

Both coefficients are sharp, attained up to the displayed error by every product of k synchronized bands of positive widths summing to w. Equivalently, if r=R-(N-1)/2 the sharp expansion is A r^k+C r^(k-1)+O(r^(k-2)). The same two-term expansion is sharp for a considerably shorter centered window: if R,S are nonnegative integers with |R-S|<=N-1 and R+S+1=0 mod N, then

    (B(R)+B(S))/2
       <= A ((R+S)/2)^k + C ((R+S)/2)^(k-1) + O_(w,k,N)(R^(k-2)). (3)

In particular for odd N the **unsmoothed** sharp second coefficient holds along all radii R=(N-1)/2 mod N (set S=R), and for even N an adjacent pair R=N/2-1 mod N, S=R+1 suffices. For k=1 the analogous smoothed formulas are exact eventually, consistent with the previously proved stronger all-radius rank-one result. The general unsmoothed all-radius maximum is not claimed.

## 2. Simultaneous sorted-profile bound

Reduce a finite radius ball to its finite bounding interval, preserving coordinates, distances, width and thick rank: take the union of all elements changed from O inside the ball and restrict every ideal. Finiteness follows since each inward/outward cover set is an antichain of size <=w. In the finite poset fix a nonempty residue class M. Its meet H and join K belong to M. The varying elements on each label between their cuts are consecutive N-element cells, included or excluded as units throughout M.

Order cells by reverse strict inclusion of their membership supports in M, and order tied cells linearly preserving each label's order. This is a poset Q. Any antichain of cells has incomparable supports, hence witnesses in both membership directions for every cross pair; every pair of actual cells is completely cross-incomparable. Each is an actual N-chain. Consequently width(Q)<=k. Partition Q into k chains by Dilworth (empty chains allowed). Each member of M is injectively determined by the k prefixes of cells it takes. We may count every tuple of prefixes, dropping constraints across these chains.

A cell with o elements in O has exclusion cost o and inclusion cost N-o; its change on passing it in the prefix is N-2o. On one Q-chain, if its cells have old counts o_1,...,o_h, the cost of prefix length l is sum o_i + sum_(i<=l)(N-2o_i). Sorting cells by decreasing old count can only decrease this cost for EVERY l: the l smallest increments minimize the sum of l increments. This argument neither asserts that the reordered poset realizes M nor needs O to be an ideal of Q. It is an injection via unchanged prefix lengths. In sorted order, pure old cells precede every mixed cell, pure new cells follow every mixed cell. Extend both pure tails without bound (at the left include the added old cells, at the right exclude the added new cells when identifying original cuts). This can only enlarge the collection of costs.

On original label i, there is at most one mixed cell, and it exists only if a_i is nonzero. Its old count is N-a_i: its two endpoint cuts relative to O are a_i-N and a_i. If present, the elements frozen on that label have zero mismatch. If absent and a_i nonzero, the cuts of M are all on one side of zero, so the fixed mismatch on that label is at least min(a_i,N-a_i). All frozen mismatches are nonnegative. For every missing nonzero mixed cell append a virtual cell with old count N-a_i to ANY of the k chains, at its left end if inclusion is cheaper or at its right end if exclusion is cheaper. Shift the prefix length by one in the former case, leave it unchanged in the latter. This gives an injection and adds exactly the cheaper cost, paid by the discarded frozen mismatch. Do this before sorting and extending tails (the sorting argument still works). Zero-residue labels require no mixed cell. Thus all nonzero residues now occur exactly once among the k lists of mixed cells; no assumption that a label's pure cells stay on one Q-chain is needed.

After sorting, the central costs in each chain are exactly c_0,...,c_p as above. The pure tails supply one point at c_0+N t and one at c_p+N t for every positive integer t. Empty Q-chains also admit this upper model. Taking the product of these independent prefix-cost lists proves (1), simultaneously at all radii. For an infinite poset use the finite ball interval at horizon R. All constants and assignments are from the same finite collection for fixed w,k,N.

For a synchronized rank-one band H_(g,N)={x:1-N<=x_i-x_j<=N for i<j}, the profile G_A is exact for each full residue vector, including any number of zero labels. To see it, fix residues 0<=a_i<N. Every signed rank congruent to sum a_i has exactly one canonical band vector, obtained by distributing N-shifts as evenly as possible, giving larger shifts first to the smallest pairs (a_i,i). In the central segment the nonzero coordinates switch from a_i-N to a_i in increasing a_i order, and all zero coordinates stay zero. The costs are precisely c_j. Outside the central segment the vectors have one sign and the costs increase by N per rank step. This also follows directly by balancing pairs differing by more than N, as in Agent13. The band is realized by chains (i,n) with cross-label relation h(j,m)-h(i,n)>N-1, h(i,n)=n+epsilon i, 0<epsilon<1/g. Two cross-incomparable N-chains would have h-spans >=N-1 and opposite endpoint differences <=N-1, forcing identical endpoints and consecutive single-label chains, impossible for distinct fractional offsets. Hence disjoint unions of k bands have m_N=k, exact width w, and their product realizes the profiles for a fixed positive-size partition across all residues.

## 3. Uniform sharp two-term expansions

At z=1, with t=1-z, the identity c_0+c_p=Np gives

    z^N/(1-z^N) = 1/(N t) -(N+1)/(2N)+O(t),
    G_A(z) = 2/(N t) - 1/N + O(t).

In particular the constant term is independent of every residue, the number of marks and the assignment. The rational cumulative profile in (1) has expansion at 1

    (2/N)^k t^(-k-1) - (k/2)(2/N)^k t^(-k) + O(t^(-k+1)).

Its only other possible poles are Nth roots of unity and have order at most k. Multiplying by (1+z+...+z^(N-1))/N cancels at least one order of every nontrivial pole and multiplies the expansion at 1 by 1-(N-1)t/2+O(t^2). Partial fractions now give the first two coefficient terms

    (2/N)^k [binom(R+k,k) -(k+N-1)/2 binom(R+k-1,k-1)]
        + O_(w,k,N)(R^(k-2)).

Indeed poles of order <=k-1 contribute O(R^(k-2)), and polynomial parts vanish beyond a bounded radius. There are finitely many residue/assignment profiles for fixed w,k,N; the error is therefore uniform even if the poset or selected assignment varies with R. Sum over at most N^w residue classes; absent classes may be assigned arbitrary profiles with nonnegative counts, so the same upper bound holds. Expanding the binomial coefficients proves (2). For k=1 the remainder has no poles and is a polynomial; the resulting expansion is exact for all sufficiently large R. Attainment follows by using a fixed positive-size partition into k band factors: every residue is present, and every profile bound is exact. This also proves that the coefficient C cannot be improved for the centered window.

For (3) retain the nontrivial-root leading terms before smoothing. For an Nth root xi!=1,

    G_A(z) = (xi^c_0+xi^c_p)/(N(1-z/xi)) + O(1).

The numerator is real, since c_0+c_p=Np. Thus for a fixed assignment the potential order R^(k-1) oscillation of the cumulative profile is

    R^(k-1)/((k-1)! N^k)
      * sum_(xi^N=1,xi!=1) xi^(-R)/(1-xi)
                               prod_j (xi^c_(j,0)+xi^c_(j,p_j)).

Conjugate roots have identical real products. Combining their factors yields (xi^(-R)-xi^(R+1))/(1-xi). At S=-R-1 mod N this changes sign, so averaging cancels it. For the self-conjugate root -1 (N even), R and S have opposite parity, also cancelling. Since |R-S| is bounded, replacing the prefactors R^(k-1), S^(k-1) by their mean-radius power introduces only O(R^(k-2)). The pole at 1 then gives the claimed coefficients in the mean radius, with the same uniformity and sharpness argument. This establishes the pointwise odd-modulus subsequence and the even-modulus adjacent-pair bound without smoothing over an entire modulus. It also explains why optimizing the assignments independently at a general single radius can leave an order R^(k-1) periodic gap.

## 4. Exact new finite case (w,k,N,R)=(3,2,3,5)

The sharp ball maximum is **167**, improving the prior uncertified R=5 optimizer result in [Agent16's near-full-rank note](near-full-rank-realizability-agent16.md). Here is an exact finite certificate, not a floating-point optimality claim.

Let D be the 231 integer triples of l1 norm <=5 in increasing lexicographic order, and X the missing triples for any admissible ball. The point 0 is not in X. For every tuple a of three potential starting thresholds from [-4,3], define six options W_(i,j)(a)={x in D:x_i<a_i, x_j>=a_j+2}, i!=j. At least one entire option must belong to X. Otherwise every option has a present witness; these witnesses force three actual 3-element intervals on different original chains (both endpoint states occur) and forbid every cross comparison between them, contradicting m_3<=2. This necessity also covers intervals outside the variable range: if a full interval fails to exist, some option is empty. The certificate below in the checker never uses a tuple with an empty allowed option.

The [standard-library exact checker](../sims/weighted_profile_agent8.py) supplies 58 rows (a,c,P), with P a set of indices in D. These sets P are mutually disjoint, cover 204 points in total, and have sum c=64. For every option W not containing 0 it verifies |P intersect W|>=c, simply by the two integer inequalities defining W (348 tests). Since an option containing 0 cannot be missing, at least c elements of each P must be missing. Disjointness gives |X|>=64 and |B(5)|<=231-64=167. The synchronized band H_(2,3) x Z realizes exactly 167 triples, checked by direct integer enumeration. The witness is a dual-packing certificate discovered from the strengthened local-choice LP: give each tuple its own probability weights on the allowed options, with total 1, and require the sum of its option weights containing a point to be <= that point's missing indicator. A dual assigns nonnegative point weights to each tuple, with total over tuples <=1 at each point, and every allowed option has weight >= its tuple lower bound. Here the entire dual is integral, disjoint supports, so no LP solver or tolerance is needed to replay it.

The same checker independently verifies the exact band profiles on 1,270 residue cases and the simultaneous profile inequality on 120 random finite posets, 595 centers and 123,257 residue-radius comparisons, using integer enumeration of ideals and actual independent N-chain families. Local PASS. The analytic bounds (1)--(3) do not depend on these diagnostics. The finite radius-five theorem uses only the explicit certificate and elementary witness argument. Further unsmoothed radii and general higher-thickness all-radius maximum remain open; the source/priority gate for P51 remains separate.
