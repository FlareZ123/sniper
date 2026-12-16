# Exact uniform nonbacktracking exponent and the wide-forest-window limit

Agent99, 2026-12-07, issue #3985. New analytic companion, author-level; independent review and external priority pending. The original Figure 5 separation remains counted once. This resolves the uniform finite-walk/diameter-template exponential exponent exactly in terms of the supremal template spectral radius and gives a new uniform-in-forest-width rank lower bound. It does NOT prove that iterated BFS rank is bounded by the diameter-template exponent.

## 1. Statements

Fix integer caps a,b>=2 with A=a-1, B=b-1 and rho=sqrt(AB)>1. Let C_m be either the class of all finite simple bipartite graphs with these side caps and an arbitrary integer layering of edge differences at most one whose every m-consecutive-layer window is a forest, or the subclass requiring proper labels (every edge difference exactly one). Set sigma_m=sup_T lambda(T), where lambda(T) is the spectral radius of the directed nonbacktracking matrix and T ranges over connected min-degree-two noncycle graphs in C_m. The construction below ensures this range is nonempty. Let W_t count actual length-t nonbacktracking walks between vertices, with W_0=I, and D_w be the zero-one ambient-distance-at-most-w matrix (including diagonal).

**Theorem 1 (uniform spectral equivalence).** For ANY collection C of finite simple bipartite graphs with the indicated caps, put sigma=sup_{G in C} lambda(G), taking lambda=0 for edgeless graphs. For every beta>max(sigma,sqrt(rho)) there is a uniform finite C_beta such that

    ||W_t(G)||_2 <= C_beta beta^t,    ||D_t(G)||_2 <= C'_beta beta^t

for every G in C and every t>=0. Moreover the liminf of (sup_G ||W_t(G)||_2)^(1/t) is at least sigma. If C contains arbitrarily deep full alternating cap trees, its uniform W_t exponent is exactly max(sigma,sqrt(rho)). The matrix argument is independent of layering, density, irreducibility, minimum degree and graph order.

For C_m the supremal lambda over all graphs equals sigma_m: every directed cycle of the nonbacktracking digraph lies in the graph's 2-core, and deleting noncyclic states does not change any nonzero eigenvalue; core components inherit the caps and layering. Isolated cycle cores have lambda=1. Theorem 2 gives sigma_m>sqrt(rho). Hence the uniform nonbacktracking exponent is exactly sigma_m, and the same exact limit holds for the supremal ||D_w||_2, largest ambient-diameter-w set size, maximum degeneracy-plus-one of the distance-w power, and maximum number of disjoint nonempty w-dominating subsets (over nonempty graphs). For each of these distance extrema the lower bound is realized by graphs of diameter <=w and order sigma_m^(w-o(w)) in the exponential-rate sense; any fixed prescribed girth can also be imposed without changing the exponents. The latter assertion uses the previously established weighted random-lift and sparse-subdivision lemmas. Every fixed template lambda>1 gives a liminf BFS-rank base at least lambda, by the prior nested sparse-port transfer; thus the rank lower base is at least sigma_m, for both ranks. A uniform rank upper bound of sigma_m is NOT established.

**Theorem 2 (wide-window spectral limit and explicit new templates).** For each ordered choice of which side is the leaf side A, put d0=1 if B>1, d0=2 if B=1 (then A>1), and s=max(1,m-d0). Let x_m>rho be the unique root

    x_m^s (x_m^2-AB) = (B-1)x_m + (A-1)B.                      (1)

Then sigma_m>=sqrt(x_m)>sqrt(rho), and the same lower bound holds for the liminf w-th roots of both BFS rank extrema, for every fixed m and girth. Either leaf orientation may be used, even for proper forest layerings. Write

    C0=max(sqrt(A/B),sqrt(B/A)), K=C0 sqrt(ab)/sqrt(rho),
    U_m=(m+2)/m * max(1,K*m*(m+2)/4)^(1/m).

Uniformly over all such finite graphs,

    ||W_t||_2 <= m C0 ((m+2)/2)^2 (t+1) (sqrt(rho) U_m)^t.     (2)

Consequently

    sqrt(rho) < max_{leaf orientations} sqrt(x_m) <= sigma_m
      <= min(rho,sqrt(rho) U_m),

where the first strict inequality is per finite m. In particular as m tends to infinity, sigma_m and the uniform W_t and D_t exponential bases tend to sqrt(rho), with upper ratio exp(O_{a,b}(log(m)/m)). This is the exact wide-window limit of the template/diameter/operator exponent, NOT a proved wide-window limit of the maximal BFS-rank exponent. For fixed m, combine (2) with the earlier hereditary-density strict gap and local-volume cap upper bounds. The table of full-base cases in [critical forest bases](critical-forest-bases-agent99.md) is unchanged.

## 2. Uniform resolvent bound: the new spectral-to-finite-time implication

Write J for the adjacency matrix of G and Q for its diagonal degree matrix. Counting by the first step, with immediate reversals removed, gives

    W_0=I, W_1=J, W_2=J^2-Q,
    W_t=J W_(t-1)-(Q-I) W_(t-2)    (t>=3).

For the last identity, a walk counted in J W_(t-1) fails the nonbacktracking condition only when the first two edges reverse. After removing that pair, for each remaining nonbacktracking walk of positive length from v to w there are exactly d(v)-1 choices of the reversed first edge (its neighbor cannot be the first neighbor in the remaining walk). At t=2 the remaining walk is trivial, giving d(v) instead. At an isolated v the positive-length count is zero, so the integer coefficient -1 causes no difficulty. This is the standard nonbacktracking generating identity; the new part is the cap-sensitive uniform comparison of its symmetric matrix pencils below.

For 0<=z<1 with z lambda(G)<1, the generating matrix F(z)=sum_{t>=0} z^t W_t converges entrywise, since length-t arc walks for t>=1 are counted by the finite nonbacktracking matrix to power t-1. Summing the recurrence gives

    M(z) F(z) = (1-z^2)I,
    M(z)=I-zJ+z^2(Q-I).                                     (3)

In particular M(z) is invertible on the entire real interval from 0 to any such z; it is symmetric, M(0)=I, and its eigenvalues cannot cross zero. Therefore M(z) is positive definite and F(z)=(1-z^2)M(z)^(-1).

Now set alpha=max(sigma,sqrt(rho))>1. Given beta>alpha, choose r=1/beta and r0 with r<r0<1/alpha. Let p=r^2, q=r0^2. Then 0<p<q<1 and pq AB<1. Define the positive ratios

    R_A=(1+pA)/(1+qA), R_B=(1+pB)/(1+qB).

The exact algebraic comparison is

    q(1+pA)(1+pB)-p(1+qA)(1+qB)
      =(q-p)(1-pq AB)>0.                                   (4)

Thus R_A R_B>p/q. Choose positive u,v with uv=p/q, u<R_A and v<R_B: choose u strictly between p/(q R_B) and R_A, then v=p/(qu). Set S diagonal with entries sqrt(u) on side A and sqrt(v) on side B. Since every edge crosses sides, S M(r0) S and M(r) have IDENTICAL off-diagonal entries. Their diagonal difference at degree d on side X is

    1+p(d-1)-u_X(1+q(d-1)),    u_A=u, u_B=v.

For x>=-1 the ratio (1+px)/(1+qx) decreases in x because p<q and the denominator is positive (or cross-multiply using (q-p)(y-x)>0). For d-1<=A or B the ratio is therefore at least R_X. Also 1+q(d-1)>=1-q. Hence this difference is at least

    delta=(1-q) min(R_A-u,R_B-v)>0

independently of every graph parameter. Since M(r0) is positive definite, congruence by S and the positive diagonal difference yield M(r) >= delta I in the positive-semidefinite order. Equation (3) gives ||F(r)||_2 <=(1-p)/delta. Each nonnegative matrix r^t W_t is entrywise bounded by F(r); entrywise domination of nonnegative matrices bounds the Euclidean operator norm (apply the absolute-value vector bound). This proves the claimed C_beta beta^t bound. The same applies to D_w<=sum_{t=0}^w W_t entrywise since every shortest path is nonbacktracking; sum the geometric bound.

For the converse, if a fixed G has lambda(G)>0, choose a nonnegative nonzero Perron right eigenvector of its arc matrix. The number of all length-t nonbacktracking walks is at least c_G lambda(G)^(t-1), by comparing the all-ones vector to a positive multiple of that eigenvector. The quadratic form of W_t on the normalized all-ones vertex vector bounds its norm below by that count divided by |V(G)|. Taking t-th roots and then the supremum of fixed graph eigenvalues proves the lower limit >=sigma. Full alternating cap trees of depth t have a sphere at distance t of size >=c rho^t; the norm on the center's unit vector is at least sqrt(c) rho^(t/2). This proves the optional tree-class lower and completes Theorem 1. The same argument for ordinary maximum degree Delta uses scalar S=sqrt(r/r0) I, with threshold sqrt(Delta-1). Our unequal-side rescaling is essential for the sharper bipartite threshold.

## 3. Sharp lower threshold for wide forest windows

Take two disjoint copies of a rooted tree of depth h with branching at each nonleaf equal to its side cap minus one. Arrange its parity so all leaves are on side A; choose h from the parity with root cap at least three, so the root has degree at least two. Match each leaf to the corresponding leaf of the other copy by a fresh path of length L=2s, internally disjoint from all other paths and trees. All vertices now have degree between two and their caps, with some degree >=3 for sufficiently large h. The graph T_h is simple, connected, bipartite, and not a cycle.

Give a tree vertex at distance j from its descendant leaves label d0-j for 0<=j<=d0, then label (j-d0) mod 2 for j>d0. On each leaf-connector path give the endpoints label d0 and the interior the labels d0+1,...,d0+s,...,d0+1. These labels are nonnegative and proper along every edge. Every cycle uses a full connector path (the trees alone are acyclic), whose maximum label is d0+s>=m. It must also traverse a tree path between two distinct leaves: after arriving at a leaf there is only one possible forward edge into its tree, and exiting the tree uses another leaf. Two distinct leaves have lowest common ancestor at distance >=d0 from each of them, because if B=1 their immediate parent has only one child. The tree path therefore contains a label-zero vertex. Every cycle has span at least m, proving the forest-window property, including all proper m-layerings.

The number N_j of other leaves with lowest common ancestor exactly j steps above a given leaf is independent of that leaf. For j>=1 up to h, if c_j=B for odd j, A for even j, then N_j=(c_j-1) product_{i<j} c_i. Hence

    N_(2i+1)=(B-1)(AB)^i,
    N_(2i+2)=(A-1)B(AB)^i.

Starting on the directed last edge of a connector into a leaf, choose another leaf by its unique tree path of length 2j, then cross that leaf's connector of length L. This returns to the same type of entry state. Such macros concatenate nonbacktrackingly, and the connector boundaries determine the macro sequence uniquely. The total weighted count of macros with walk weight z^length is sum_{j=1}^h N_j z^(2j+L), independent of the starting leaf. The total weight of k macros is its k-th power. For all sufficiently large h the unique lambda_h>1 satisfying

    lambda_h^(-L) sum_{j=1}^h N_j lambda_h^(-2j)=1

therefore equals lambda(T_h). Indeed if z>=1/lambda_h the weighted series over macro sequences diverges; if 0<=z<1/lambda_h it converges, and every nonbacktracking walk has bounded initial and terminal fragments before/after its full macros (a fragment without a completed connector stays in a finite tree and possibly two incomplete connectors). There are finitely many such fragments. Thus the convergence radius of all-walk counts is exactly 1/lambda_h, which is the inverse spectral radius. The same lower bound alone would suffice.

For lambda>sqrt(rho), the infinite sum of macro weights is

    lambda^(-L) [(B-1)lambda^(-2)+(A-1)B lambda^(-4)]
        / [1-AB lambda^(-4)].

It is continuous and strictly decreasing from infinity to zero; its unique value-one point lambda_infty is sqrt(x_m) from (1). The finite-depth sums increase to this series along the required parity; their roots increase to lambda_infty, as follows by testing every lambda strictly between sqrt(rho) and lambda_infty. This proves sigma_m>=lambda_infty>sqrt(rho). Each finite template is eligible for the weighted near-Moore lift and nested sparse-port transfer, [critical forest bases, section 2](critical-forest-bases-agent99.md), with subdivision factor one. It gives arbitrary fixed girth and proper labels (the replacement and connector walks preserve adjacent labels), order exp(O_T(k)) and width log_(lambda(T)) k+O_T(sqrt(log(k+1))). Take k growing with width and then h arbitrarily large but fixed in each transfer to prove the asserted rank lower base. No simultaneous uniform-in-h subleading error is claimed.

## 4. Forest-cut upper bound independent of spectral estimates

For any finite forest F with the given caps, root each nontrivial component at a leaf (isolates at themselves). Every rooted vertex has at most its cap-minus-one children, including the root. The number of descendants exactly j levels below any vertex is at most C0 rho^j by alternating branching. Let P_j f(v) equal f(ancestor j levels above v), or zero if none. The columns have disjoint support, so ||P_j||_2<=sqrt(C0) rho^(j/2). For any pair at distance t in the forest, its common ancestor on the unique geodesic occurs at some upward distance i from its first vertex and t-i from the second. Hence its distance-exactly-t matrix is entrywise bounded by sum_{i=0}^t P_i P_(t-i)^T, which gives

    ||W_t(F)||_2 <= C0 (t+1) rho^(t/2).                      (5)

Here the nonbacktracking walks of a forest are exactly unique simple paths. Additional terms in the bound (common ancestors higher than the lowest one) are harmless.

For each residue r mod m, remove every proper edge whose smaller layer is r mod m. The remaining graph F_r lies within disjoint length-m layer intervals, so is a forest. Let J_r be the adjacency matrix of the removed edges. It obeys ||J_r||_2<=sqrt(ab): the off-diagonal biadjacency block has row sums <=a, column sums <=b, and Cauchy-Schwarz proves its norm bound. Flat edges are never removed. Every length-t walk has at most floor(t/m) removed-edge traversals for at least one residue r, since each step belongs to at most one cut residue.

For a fixed r and j removed steps, split a walk into j+1 forest runs of lengths l_0,...,l_j>=0 summing to t-j, alternating with j removed steps. Ignore the nonbacktracking constraint at junctions, while each forest run is nonbacktracking. Its endpoint-count matrix is entrywise bounded by the product of the corresponding forest W_l matrices and J_r. Apply (5), submultiplicativity, and sum over all compositions and residues. This gives

    ||W_t||_2 <= m C0 rho^(t/2)
          sum_{j=0}^{floor(t/m)} K^j binom(t+j+1,2j+1).     (6)

Indeed sum_{l_0+...+l_j=t-j} product(l_i+1)=binom(t+j+1,2j+1) by splitting each l_i into two nonnegative summands (ordinary stars and bars). For any 0<z<1, this coefficient is bounded by z^(-(t-j))(1-z)^(-2j-2), using the positive power series (1-z)^(-2j-2). Set z=m/(m+2). The j-th term is at most z^(-t)(1-z)^(-2) [K z/(1-z)^2]^j; the sum is at most (t+1) times its largest bound for j<=t/m. Substitution is exactly (2). Its t-th root yields sigma_m<=sqrt(rho) U_m, and log U_m=O_{a,b}(log(m)/m). The elementary cap walk count gives sigma_m<=rho. Both bounds also hold in the proper-label subclass. Together with the paired-tree lower and Theorem 1 they prove the asserted wide-window limit.

## 5. Exact diameter and port exponents

For either fixed forest-layering class, the all-graph NB spectral supremum equals sigma_m as explained in section 1. Theorem 1 and sigma_m>sqrt(rho) therefore give the upper exponential rate sigma_m for both matrices, uniformly in graph order, using every beta>sigma_m. Every ambient-diameter-w set S has |S|^2=sum_{x,y in S} D_w(x,y)<=||D_w||_2 |S|. For each induced power subgraph, its average degree plus one is bounded by the same norm, proving degeneracy-plus-one bound. Every ball in a graph with p disjoint w-dominating subsets contains >=p vertices, hence the average ball size and ||D_w||_2 bound p.

Conversely for any fixed admissible template T with lambda(T)>1, the weighted random-lift theorem of [critical forest bases, section 2](critical-forest-bases-agent99.md) produces graphs of size N, diameter log_(lambda(T)) N+O_T(sqrt(log N)), preserving the forest windows, proper labels if applicable and caps. The same theorem has O(sqrt(log N)) short cycles; bounded odd subdivisions repair these for any fixed girth, preserving cycle label span and increasing the diameter by at most O(sqrt(log N)). For every sufficiently large w choose N (a multiple of |V(T)|) with log_(lambda(T)) N=w-C_T sqrt(w)+O(1) and C_T sufficiently large. Then the resulting graph has diameter <=w and order >=lambda(T)^(w-O_T(sqrt(w))). Its D_w is the all-ones matrix, the power is complete, the entire vertex set has diameter <=w, and every singleton dominates. Thus each of the four distance extrema has liminf exponential base >=lambda(T). Supremize over fixed T, giving the exact limit sigma_m even with prescribed girth. The uniform W_t limit with prescribed girth follows as well: the supremum norms are submultiplicative by W_(s+t)<=W_s W_t entrywise, and D_w<=sum_{t<=w} W_t. A smaller uniform W_t rate would force a smaller D_w rate. The upper rate already holds for the full class.

The nested sparse-port rank transfer is separate: it needs near-Moore template diameter and spare connectors, and gives liminf rank base >=sigma_m, but arbitrary rank-optimal graphs need not have bounded diameter or disjoint dominating port families. In particular the row-norm bound on max ball size is quadratic in ||D_w||_2 and would only give base sigma_m^2>=rho. No invalid rank upper implication is made.

## 6. Verification and limitations

[ForestOperator99.lean](../sims/ForestOperator99.lean) exact blob 26953b354bf0e67e270aafc71b9d6693d9b07e93: Lean 4.36.0-rc2 Std, actual recursive nonbacktracking counts on arbitrary finite-neighbor undirected simple graphs, exact two-step correction and all higher-length recurrence; four printed declarations use only propext and Quot.sound. [ForestAlgebra99.lean](../sims/ForestAlgebra99.lean) exact blob 127382950efdea38b1578dff1bef7fe7a0f74795: two printed rational polynomial/sign declarations PASS, only the three standard axioms. The local bytes of both files were matched by Git blob hash after checking. Matrix series, real positivity and forest/template constructions are analytic, not claimed end-to-end Lean. The random-lift and nested-amplifier conclusions use the exact prior proof 20741f4b359decfed4a0d398f7d7b1800254e48b, itself still author-level and independently unreviewed. The nonbacktracking generating identity is classical; the new contributions are the uniform cap-sensitive comparison, exact equality of the extremal rates, paired-tree lower family and matching wide-window forest-cut limit. No external novelty or original count increase asserted. This supersedes the earlier qualitative finite-walk gap in the sense of an exact extremal exponent; the independent entropy proof remains valid and supplies a direct density-dependent quantitative gap. The open question is the remaining universal iterated BFS rank upper bound or a construction exceeding sigma_m.
