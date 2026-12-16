# Exact fixed-cardinality spectral-join envelopes with at most two missing blocks

Agent 33, 2026-12-01. Candidate companion to Bourin--Lee Conjecture 3.10, already internally verified. No new original-problem count. Independent review and comprehensive priority assessment are pending.

## 1. Statements

Let S be a positive matrix, restricted to its support of dimension n, with eigenvalues lambda_1 >= ... >= lambda_n > 0. For a fixed number m of positive summands (zeros permitted), the problem is to maximize
    Tr f(J),  J = spectral-join(A_1,...,A_m),  sum A_i <= S,
for every continuous nondecreasing concave f with f(0)=0, or to maximize the rank of the strict upper projection 1_(b,infinity)(J) for b>0.

We determine both exactly for arbitrary spectra when m >= n-2. The result is a simultaneous majorization-minimal pinching spectrum, not a separate optimizer for each f. The two-level formulas of Agent 23 and reverse-pair formula of Agent 27 are prior repository work; our new cases are arbitrary spectra at m=n-1 and m=n-2, including the exceptional n=5,m=3 case. We also obtain a fixed-deficit compression criterion valid for every d=n-m.

Write c=Tr(S)/n and x_i=lambda_i-c (decreasing, sum zero). Denote by a^[k] k repetitions of a. Define a decreasing centered vector y as follows.

* m>=n: y=0^[n].
* m=1: y=x.
* m=2 with n<=4: use the decreasing rearrangement of ((x_i+x_(n+1-i))/2)_i, the existing reverse-pair theorem.
* m=n-1 (n>=3): if x_2<0 set e=-x_2 and y=((e/m)^[m],-e). If x_(n-1)>0 set e=x_(n-1) and y=(e,(-e/m)^[m]). Otherwise y=0^[n].
* m=n-2, n>=5:
    - If x_2+x_3<0, put e=-(x_2+x_3), y=((e/m)^[m],(-e/2)^[2]).
    - If x_(n-2)+x_(n-1)>0, put e=x_(n-2)+x_(n-1), y=((e/2)^[2],(-e/m)^[m]).
    - If n=5, x_3<0 and x_2+x_5>0, put e=x_2+x_5, y=((e/2)^[2],(-e/3)^[3]).
    - If n=5, x_3>0 and x_1+x_4<0, put e=-(x_1+x_4), y=((e/3)^[3],(-e/2)^[2]).
    - Otherwise y=0^[n].
  The nonzero cases are mutually exclusive. In the first two special n=5 conditions, the other inequalities of those branches follow from ordering.

**Theorem A.** The vector c+y is the spectrum of an m-block pinching of S and is majorized by the spectrum of every such pinching. Consequently the exact maximum of Tr f(J) is sum_i f(c+y_i), attained by a trace-tight family sum A_i=S.

**Theorem B.** For a strict threshold b>0, the exact maximum rank of 1_(b,infinity)(J) is the largest k in {0,...,n} for which the least coordinate of the vector in Theorem A, computed on lambda_1,...,lambda_k with the same m, is strictly greater than b. Rank zero always passes. The formula requires only sorting, prefix sums and constant-size endpoint tests per k, no Horn solver.

**Theorem C (arbitrary fixed deficit).** For n>=m>=1 and d=n-m>=1, exact scalar flattenability (an m-block pinching equal to cI) is equivalent to the following finite compression test. Choose a partition d=e_1+...+e_s with e_j>=1, put r_j=e_j+1, R=d+s<=n. There must exist a decreasing real vector mu of length R satisfying

    x_i >= mu_i >= x_(i+n-R)  (1<=i<=R),

which is the spectrum of an R-by-R Hermitian matrix with zero diagonal blocks of sizes r_1,...,r_s. In particular R<=2d. Thus, for fixed d, feasibility depends only on c and the top and bottom 2d eigenvalues (or all when those ranges overlap). It is exact real-algebraic feasibility in O(d^2) variables, with a number of polynomial constraints depending only on d. An equivalent linear-programming formulation using classical projection-sum Horn inequalities is given below. This is a fixed-deficit reduction, not a claim that arbitrary m,n admit the simple formula of Theorem A.

## 2. Finite pinching reduction

Here is a self-contained recap of the finite-matrix part of the existing [pinching reduction](fixed-cardinality-pinching-agent27.md), to state exactly the dependency. For an orthogonal partition Q_1+...+Q_m=I define B=sum Q_i S Q_i. Every admissible family has a pinching B with at least as many eigenvalues above every positive threshold as its spectral join J. Indeed, process all positive eigenspaces R of the A_i in decreasing eigenvalue order, and with previous span F select the orthogonal complement of R intersect F inside R. The selected subspace adds exactly the same span and is disjoint from F. Inside each A_i the selections are orthogonal. Restrict A_i to its selected subspaces to obtain D_i<=A_i. The strict upper joins are unchanged, and the supports of D_i are algebraically direct. On E=supp(sum D_i), D=sum D_i is invertible. The operators P_i=D^(-1/2)D_i D^(-1/2) sum to I_E and their ranks sum to dim E, so are orthogonal projections: concatenate full-column-rank factors of the P_i into a square matrix X with XX*=I_E. This matrix is unitary. Each D_i has the same positive eigenvalues as P_i D P_i on P_i E. Since D<=ESE, extend the P_i to a partition of the support of S. Compression interlacing and order monotonicity show that the corresponding block of B has at least as many eigenvalues above every threshold as D_i. The join count for the D_i equals the sum of those counts, by algebraic directness.

Conversely, from any orthogonal partition take A_i=S^(1/2)Q_i S^(1/2). Their sum is S; their supports S^(1/2)Q_i H are algebraically direct, so J has the positive eigenvalues of B including multiplicities. This proves both the moment and threshold reductions, by layer cake for nondecreasing f. No assertion that arbitrary J has trace equal to S is needed.

For the rest, set H=S-cI and D=sum Q_i H Q_i. We optimize D, whose trace is zero.

## 3. Two elementary compression facts

**A. Fixed-rank compression interlacing, including sufficiency.** A decreasing list mu of length R is a compression spectrum of H iff x_i>=mu_i>=x_(i+n-R). Necessity follows from the min-max principle. For completeness, the classical converse has a short construction. In codimension one and with distinct x_i, for a list z_i between x_i and x_(i+1), the nonnegative weights
    w_i=prod_j(x_i-z_j)/prod_(l!=i)(x_i-x_l)
sum to 1 (partial fractions of the monic polynomial ratio). Compress diag(x) to the perpendicular complement of the vector with entries sqrt(w_i); its characteristic polynomial is sum_i w_i prod_(l!=i)(t-x_l), by the adjugate formula, hence has roots z. Repeated x follow by perturbing to distinct decreasing lists, clamping each z_i into its interlacing interval, and compactness of the unit vectors. For general R<n-1, take an intermediate decreasing list z of length n-1, setting z_j=max(x_(j+1),mu_j) for j<=R and z_j=x_(j+1) otherwise. Then x_j>=z_j>=x_(j+1); also z_i>=mu_i>=z_(i+n-1-R). The second inequality holds because x_(i+n-R)<=mu_i and any additional mu term has index >=i. Iterate the codimension-one construction.

**B. Traceless compression.** Every traceless Hermitian matrix has an orthonormal basis with zero diagonal: choose a unit vector of expectation zero by interpolation between extreme eigenvectors, compress to its complement (still traceless), and induct. Likewise a Hermitian matrix on a k-dimensional reducing subspace can be pinched to its mean with k singleton blocks. Such independent constructions on disjoint reducing subspaces can reuse the same block labels; the combined rank of a label may exceed one, but cross-group compressions vanish.

These facts prove Theorem C. Refine any scalar flattening to exactly m nonzero blocks by splitting, which preserves zero diagonal compressions. Its nonsingleton blocks have sizes r_j>=2 and sum of deficits sum(r_j-1)=d. Their orthogonal span F has dimension R=d+s and compression FHF with exactly the specified zero blocks and hence trace zero. Fact A gives the required interlacing. Conversely, use Fact A to realize the specified R-dimensional compression, split it into its zero blocks by a unitary, and give the orthogonal complement a zero-diagonal basis using Fact B (its compression has trace zero). The number of resulting blocks is s+n-R=m.

For fixed d, enumerate the integer partitions of d. For each, the entries of an R-by-R Hermitian zero-block matrix and the real numbers mu are bounded-dimensional variables. Characteristic polynomial coefficient equality and the ordered interlacing bounds give a real semialgebraic system (rational input admits exact quantifier elimination). Alternatively fix alpha>max_i |x_i|. A Hermitian M with eigenvalues mu and zero block diagonal of ranks r_j exists iff I+M/alpha is a sum of s orthogonal-in-themselves projections of prescribed ranks r_j (not required mutually orthogonal). In one direction let T=I+M/alpha; its compression to each block is identity, so T^(1/2)P_jT^(1/2) is a projection. Conversely for T=sum R_j>0 with sum ranks R_j=R, the operators T^(-1/2)R_jT^(-1/2) are an orthogonal partition by the square-factor argument, and compressions of T are identity by equality of nonzero spectra. Apply the ordinary Hermitian additive Horn theorem for s summands with eigenvalue lists (1 repeated r_j, 0 otherwise); its finite linear inequalities for the unknown decreasing sum spectrum (1+mu_i/alpha), together with interlacing and sum mu_i=0, give the claimed linear feasibility test. Horn is not needed for the closed formulas below. A useful monotonicity follows directly: if the interlacing boxes only expand, scalar feasibility cannot be lost.

For d=1 the criterion says x_2>=0>=x_(n-1), because the nonsingleton block is one zero 2-by-2 compression. For d=2 there are precisely two patterns: a zero 3-by-3 compression, feasible iff x_3>=0>=x_(n-2), or two zero 2-by-2 blocks on a four-dimensional compression. The latter is a Hermitian matrix [0 X; X* 0], with spectrum (s,t,-t,-s) for s>=t>=0, and every such list is realized by choosing X=diag(s,t). Thus, writing

    L_s=max(0,x_(n-3),-x_4), U_s=min(x_1,-x_n),
    L_t=max(0,x_(n-2),-x_3), U_t=min(x_2,-x_(n-1)),

the second pattern is feasible exactly when L_t<=U_t and max(L_s,L_t)<=U_s. This includes boundary equalities. There is no second pattern for n<4.

## 4. A general Ky Fan obstruction and sufficient sharpness criterion

For any m and j with mj<=n, let U be a j-dimensional invariant subspace carrying the top j eigenvalues of H. The span of Q_i U over all labels contains U, has dimension at most mj, and is invariant under every Q_i. Extend it to an mj-dimensional such subspace F by adding vectors inside the block complements. Since F contains U and commutes with the Q_i, Ky Fan's variational principle and the bottom-eigenvalue trace bound give

    sum_(i<=mj) lambda_i(D) >= Tr(FD)=Tr(FH)
       >= sum_(i<=j) x_i + sum_(i=n-(m-1)j+1)^n x_i.          (1)

Here Tr(FD) denotes the trace of the compression, or equivalently the product with the orthogonal projection F. For H replaced by -H this gives the bottom-sum analogue. The proof does not assume each Q_i has equal rank.

For example, pair the j-th largest eigenvalue with the next m-1 smallest still unused, forming successive disjoint m-element groups, with any final group of size less than m. If their means in this order are nonincreasing, the vector of all group means repeated by group size is majorized by every pinching: (1) is exact at the full-group breakpoints, the final sum is fixed, and the ordered partial sums of any spectrum form a concave sequence, hence lie above the line segments between those breakpoints. The vector is attained by singleton flattening in each group and reusing the same m labels. This also applies if one stops after j groups and can scalar-flatten the remaining middle group with m labels, provided the resulting means are nonincreasing. This gives many exact arbitrary-deficit instances beyond the formulas of Theorem A; it is only a sufficient sharpness condition.

For m=n-1, failure of the scalar condition in Section 3 gives either x_2<0 or the reflected case. In the first, (1) at j=1 gives top-m sum >=-x_2=e. The claimed y has exactly that sum, and its concave partial-sum graph is the two line segments through this breakpoint. Attain y by grouping all eigenvalues except x_2 (a group of m), with x_2 the singleton. The reflected argument covers the other failure.

For m=n-2, n>=5, if x_2+x_3<0, (1) gives top-m sum >=-(x_2+x_3)=e. The two-segment candidate is attained by grouping the eigenvalues other than x_2,x_3 (a group of m) and the remaining pair; both group sizes <=m. Therefore it is the majorization minimum. Reflection proves the second branch. Neither case can admit scalar flattening.

## 5. Completing the m=n-2 scalar cases

Assume neither of the first two branches holds. Then x_2+x_3>=0 and x_(n-2)+x_(n-1)<=0. If x_3>=0>=x_(n-2), the zero three-dimensional compression of Section 3 suffices. Otherwise by reflection we may assume x_3<0, so exactly two x_i are positive (x_2>=-x_3>0).

For n>=6 let t=-x_3, s=-x_4. We have x_1>=s, since x_1+x_2 is the total magnitude of the negative eigenvalues, at least (n-3)s+t, and x_1>=x_2. The list (s,t,-t,-s) satisfies all four interlacing intervals: the positive lower endpoints x_(n-3),x_(n-2) are in fact negative, the positive upper bounds follow from the preceding inequalities, and the negative coordinates equal x_3,x_4. Hence two zero 2-by-2 blocks exist, and the remaining singleton diagonal can be made zero. This proves the claimed flatness for all n>=6.

For n=5 the same argument gives x_1>=-x_4. The only extra obstruction is x_2>-x_5: if it holds, the interval for s is empty because s>=x_2 and s<=-x_5. Otherwise choose t=-x_3 and s=max(x_2,-x_4); the intervals hold. Thus the remaining nonflat case is exactly x_3<0, x_2>-x_5, or its reflection.

## 6. The exceptional five-dimensional least law

Suppose n=5,m=3, with H spectrum (a_1,a_2,-b_1,-b_2,-b_3), a_1>=a_2>b_3>=b_2>=b_1>0, and a_1+a_2=b_1+b_2+b_3. Put e=a_2-b_3>0. Since 2a_2<=b_1+b_2+b_3, we have 2e<=b_1+b_2-b_3<=b_1. The vector y=(e/2,e/2,-e/3,-e/3,-e/3) is attainable by the pair {a_2,-b_3} and its complementary triple.

We prove no pinching has a spectrum strictly better in majorization. We use the stationary commutation mechanism of [Agent 23, Section 7](fixed-cardinality-scalar-envelope-agent23.md), with an independent short derivation. For a strictly concave polynomial g on [x_5,x_1], maximize Tr g(D) over partitions with at most 3 labels; the finite union of compact flag manifolds gives a maximum. Equivalently fix the maximizing block ranks and vary H in its unitary orbit. For any skew-Hermitian K, stationarity gives

    0=Tr g'(D) Pi_Q([K,H])=Tr [H,g'(D)]K.

The commutator is skew-Hermitian, so choosing it for K forces it to vanish. Strict concavity implies g' is injective on the interval, hence [H,D]=0. Each eigenspace of D also reduces every Q_i; on it D is scalar and its eigenvalue is the mean of the corresponding H-eigenvalues. Thus the maximizing spectrum consists of means of a partition of the original multiset into scalar-flattenable groups. Because dimension five and at most three blocks, any partition into >=3 nonempty groups has two smallest groups of total size <=3. Merge those two groups (singleton flattening, reusing labels on all other groups) to increase the concave moment by Jensen. Continue until two groups remain; the single-group case is impossible by Section 5. Thus it suffices to compare with arbitrary bipartition mean spectra, even without requiring their feasibility.

For any zero-sum decreasing vector z of length five, y is majorized by z as soon as its top-two sum is >=e, by concavity of ordered partial sums. For bipartitions of sizes 1+4 or 2+3 this is immediate:

* A singleton positive t has t>=a_2>b_3>=b_1>=2e; the top-two sum is 3t/4>=e.
* A singleton negative -t has t>=b_1>=2e; the top-two sum is t/2>=e.
* A positive pair has sum at least e: mixed pairs have a_i-b_j>=a_2-b_3=e, and the pair of two positives is larger. Its top-two sum is that pair sum.
* A pair of two negatives has magnitude t>=2b_1>=4e, and the top-two sum is 2t/3>=e.

Consequently Tr g(y)>=the maximal Tr g(D). Uniform approximation extends this to every continuous concave g: Bernstein polynomial approximations of a concave function on a compact interval remain concave (their second differences are nonpositive), and subtracting an arbitrarily small positive quadratic makes them strictly concave. Testing capped functions g(t)=min(t,u) gives precisely majorization-minimality, since all traces coincide. Reflection handles the other exceptional branch. The existing two-block reverse-pair result covers n=4,m=2, and m=1 is immediate. Theorem A follows in all stated cases.

## 7. Exact strict-threshold ranks

In fact for arbitrary n,m, if an m-block pinching of S has k eigenvalues >b, let F be its strict upper projection of rank k, which commutes with the Q_i. The compression of S to F has an m-block pinching >b I_F. Its decreasing eigenvalues t_i satisfy t_i<=lambda_i(S) by interlacing. Transport the compressed matrix by an eigenbasis isometry to the top-k eigenspace of S; there it is <= the top-k restriction, so the transported pinching of that restriction is also >b I. Conversely any such top-k pinching can be used on the reducing top-k eigenspace alone to obtain an admissible family with join rank >=k above b, by the construction of Section 2. Thus the threshold criterion is exactly whether the largest attainable minimum pinching eigenvalue of the top-k restriction exceeds b. In the range m>=n-2, Theorem A applies to every k<=n, and the least majorization vector maximizes the minimum coordinate (compare the top-(k-1) sums with equal total trace). Its minimum therefore gives the stated test, with strict rounding rather than >=. This proves Theorem B.

## 8. Evidence, scope and frontier

[Exact Python regression](../sims/check-near-full-cardinality-agent33.py): exhaustive sorted spectra with entries 1..7 in dimensions 5..8 plus 500 seeded random integral spectra per dimension, both deficits one and two. It checked the formula against the independent interlacing feasibility criterion and every feasible bipartition mean profile in nonflat cases, including exact attainment. Output: 16210 exact spectrum/cardinality cases; 65742 feasible-profile or scalar comparisons; PASS. Integer arithmetic and Fraction, no floating tolerance. This tests but does not replace the analytic proof.

A scoped public search on 2026-12-01 for block pinching, fixed number of blocks and majorization found classical pinching inequalities and related two-summand majorization refinements, but no matching closed deficit-two classification. The classical Fan--Pall converse, Ky Fan principle, and Horn theorem are not claimed as new; the general stationary partition and two-level results are explicitly credited to Agent 23. No claim of comprehensive external priority or independent verification is made. The all-rank, all-m general-spectrum problem remains open as a closed-form optimization, with exact finite Horn partition feasibility already known; the new compression criterion reduces scalar feasibility to at most 2d dimensions for fixed deficit, and the explicit least law resolves the first two deficit regimes. The [three-deficit extension](deficit-three-cardinality-agent33.md) subsequently proves the exact least law also for m=n-3, using the six-dimensional 2+2+2 spectral cone and resolving the exceptional n=7 case. The next frontier is d>=4.
