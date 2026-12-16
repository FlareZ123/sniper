# Sharp all-rank Johnson widths and integrity via large-alphabet matching budgets

Agent 40, 2026-12-01. Analytic candidate companion; independent mathematical review and comprehensive priority assessment pending. This closes the sparse growing-rank **order** gap in the earlier proportional-rank theorem, not the general exact-value question.

**Subsequent advance:** [All-radius theorem](all-radius-width-agent40.md) now gives absolute constants for growing radius and extends the order to all equal-alphabet Hamming powers. The lemmas below are used in that proof.

## 1. Statements

Let J_s(n,k) have all k-subsets of [n] as vertices, with adjacency at Johnson distance between 1 and s, inclusive. Put N=binom(n,k), a=min(k,n-k). For every fixed positive integer s, uniformly in n>=2 and 1<=k<n,

    sn(J_s(n,k)), scw(J_s(n,k)) = Theta_s(N min(1,sqrt(log(n)/a))),
    I(J_s(n,k)) = Theta_s(N sqrt(log(a+1)/a)).                 (1)

Here sn is scramble number, scw screewidth, and vertex integrity I is the minimum over deletion sets S of |S| plus the largest order of a remaining component (zero for the empty graph). Lower constants can be absolute. No equality sn=scw or leading constant is asserted. In particular the logarithm in integrity can be strictly smaller than that in scramble/screewidth at sparse ranks.

The key new uniform fragmentation bound is this: if deleting S leaves components (or any mutually nonadjacent cells) of size at most alpha N, 0<alpha<=1/2, then

    |S|/N >= c min(1,sqrt(log(1/alpha)/a)).                  (2)

The proof avoids the log(n/a) loss in binary matching-cube conditioning by choosing random *transversal products* of large alphabets, combined with a new alphabet-independent matching budget. The product boundary estimate is proved directly.

## 2. A matching budget for arbitrary Hamming products

Let H be the Cartesian product of complete graphs K_{m_i}, i=1,...,d, m_i>=2, with no bound on the m_i. If its vertices are partitioned into S and mutually nonadjacent C_l, then

    sum_l nu(E(C_l,S)) <= 18 |S|,                           (3)

where nu denotes maximum matching cardinality. This extends the signed-cube budget of Agent 30 to arbitrary alphabet sizes.

### 2.1 Clifford matrices after a random alphabet split

For each alphabet split uniformly into L_i,R_i of size h_i=floor(m_i/2), leaving one isolated symbol if m_i is odd. Keep precisely the cross edges in each coordinate fiber. Each original edge survives with probability 2 h_i^2/(m_i(m_i-1)) >=1/3. Thus, by fixing a maximum matching for each original cell boundary and restricting it to retained edges, it suffices to prove a bound 6|S| for each split.

Independently choose Haar orthogonal real h_i by h_i matrices Q_i. Let B_i be the symmetric matrix on the alphabet with cross block Q_i, reverse block Q_i^T, and zeros elsewhere (including the optional singleton). Let Z_i be the diagonal signs +1 on L_i and the singleton, -1 on R_i. Then B_i^2 is a diagonal 0/1 projection, Z_i^2=I, and Z_i B_i=-B_i Z_i. On the product define

    A_i=Z_1 tensor ... tensor Z_(i-1) tensor B_i tensor I tensor ... tensor I,
    A=sum_i A_i.

These symmetric operators anticommute pairwise, so A^2=sum_i A_i^2 is diagonal. The support of A is contained in the retained graph. For distinct cells C_l,C_j, all possible two-edge paths between them have their middle vertex in S. Hence

    A[C_l,S] A[C_j,S]^T=0.

Their row spaces are mutually orthogonal in R^S; the sum of ranks is at most |S|. We next show that one generic choice of the Q_i simultaneously gives rank at least one-sixth of the corresponding support-graph matching number for every cell.

### 2.2 Matching-to-rank with no alphabet-size loss

Fix an arbitrary square submatrix of A on l matched rows and columns, permuting them so the support-graph matching is on the diagonal. Let V be the deterministic matrix of expected squared entries. It is positive on the support of the retained graph (variance 1/h_i on coordinate-i edges), in particular on the diagonal. Alternating positive row/column scaling makes the column sums exactly one and the row sums approach one. For clarity, start with column normalization. The product of diagonal entries increases under each row or column normalization by AM-GM, and is bounded above by 1. Its ratios between successive column-normalized stages tend to 1, so the products of the intervening row sums tend to 1 (each normalization factor is at least 1). Since the row sums are nonnegative and total l at column-normalized stages, the equality case of AM-GM and compactness imply each tends to 1.

Apply the square roots of these deterministic scaling factors to the actual random submatrix, calling it T, and write v_xz=E T_xz^2. The column sums of v are 1, and its row sums tend to 1. For a Haar orthogonal h by h matrix Q, E Q_ab^2=1/h and E Q_ab^4=3/(h(h+2))<=3/h^2. These follow from spherical symmetry of a row (also valid for h=1). For distinct rows a,c and distinct columns b,e, the mixed fourth moment E Q_ab Q_cb Q_ae Q_ce is nonpositive: row orthogonality makes its sum over e zero, the e=b term is nonnegative, and all e!=b terms equal by column permutation symmetry. The analogous transposed statement follows as well.

Set M=TT^T. For distinct product vertices x,y, examine common neighbors z. If x,y differ in two coordinates, there are at most two common neighbors in the retained graph; their two unscaled products A_xz A_yz, when both exist, sum to zero by the diagonal A^2 identity. Positive scaling therefore leaves their cross term nonpositive pointwise. If x,y differ in exactly one coordinate, common neighbors can exist only in the same fiber, with x,y on the same active side. The sign prefix for their edges agrees, and the preceding Haar mixed-moment inequality makes all distinct-common-neighbor cross terms nonpositive in expectation, even after scaling. If they differ in more coordinates there are no common neighbors. These cases exhaust distinct rows.

Cauchy-Schwarz and the fourth-moment bound give

    E M_xx^2 <= 3 (sum_z v_xz)^2,
    E M_xy^2 <= 3 sum_z v_xz v_yz       (x!=y).

Consequently E tr M=l, and

    E tr M^2 <= 3 sum_x (sum_z v_xz)^2 + 3 sum_z (sum_x v_xz)^2.

Let R be the maximum possible rank of the unscaled submatrix over the orthogonal choices. Scaling preserves rank, and (tr M)^2<=R tr M^2 for every realization. Jensen and the balancing limit give l^2<=6 R l, so R>=l/6. This is an existence argument, not a heuristic numerical rank computation.

For simultaneous attainment, the condition that rank is below ceil(l/6) is the common zero locus of polynomial minors. At least one such minor is not identically zero on a component of the product orthogonal groups. Changing the sign of a left-alphabet coordinate row of Q_i switches its determinant component and conjugates the entire A by a diagonal sign matrix on product vertices (all Z_j commute with this conjugation). Hence the rank maximum is the same on every component. By real-analytic identity on each connected component, the rank-deficient locus has Haar measure zero; for h_i=1 the discrete components give the same conclusion directly. There are finitely many cells. Choose all Q_i outside the union of their bad loci. Orthogonality of row spaces now proves sum nu_retained<=6|S|. Averaging over the alphabet splits proves (3).

## 3. Uniform outer vertex expansion of Hamming products

For completeness the following elementary asymmetric functional inequality supplies the required one-sided boundary. Unlike a symmetric Gaussian surface inequality, it charges only external vertices. Let

    J(t)=t(1-t) sqrt(log(e/t)),   0<t<1,   J(0)=J(1)=0.

For 0<=u<=v<=1 with v>0 put T_v(u)=J(v)+J'(v)(u-v), using the left derivative at 1. We claim

    T_v(u)^2-J(u)^2 <=64(v-u)^2.                            (4)

Write L=log(e/t)>=1 and g=t sqrt(L). Then g'=sqrt(L)-1/(2sqrt(L))>0, g''=-(2L+1)/(4t L^(3/2)), J=(1-t)g. Thus J is concave, J'>=-1, 0<=J<=1, and -J J''<=3: the two contributions to this last bound are at most 3/4 and 2tL<=2. In particular T_v(u)>=J(u)>=0.

For v<=1/2, J(u)<=g(v)<=2J(v) and T_v(u)<=J(v)+v<=3J(v). By concavity J(t)>=t J(v)/v for 0<t<=v. The backward tangent remainder therefore gives

    T_v(u)-J(u) <= (3v/J(v)) integral_u^v (t-u)/t dt
                  <= 3(v-u)^2/J(v).

The last inequality follows from log x<=x-1 at x=u/v, with the continuous limit at u=0. Multiplying by T_v(u)+J(u) proves (4) with constant 15. For v>1/2 and u>=1/4, one has -g''<=3 and g'<=2 throughout [u,v] (use 1<=L<=1+log4), so -J''<=7. Taylor bounds the difference by (7/2)(v-u)^2, and T_v(u)+J(u)<=3. Finally if v>1/2 and u<1/4, then v-u>1/4 and T_v(u)<=2, proving (4) with constant 64. Endpoint cases follow by continuity, or directly for v=0.

For any [0,1]-valued f on a finite probability space, take v=max f and average the square-root form of (4). The tangent inequality yields

    J(E f) <= E sqrt(J(f)^2+64(max f-f)^2).

Tensorize as follows. In a finite product space define D_i f(x)=max over the i-th coordinate fiber of f minus f(x). For two groups of coordinates, put g(y)=E_x f(x,y). The inductive inequality for the y group, the inequality for J(g(y)) in the x group, and D_i g(y)<=E_x D_i f(x,y) for y-coordinates give

    J(E f) <= E sqrt(J(f)^2+64 sum_i (D_i f)^2),              (5)

by Minkowski's Euclidean triangle inequality on the vector whose first entry is the square root of the x-group contribution, followed by the y-gradient components. This proves (5) for arbitrary finite products by induction.

For the indicator of F in H, D_i f is zero on F and is 1 exactly when x outside F has a neighbor in F along coordinate i. Thus, with p=|F|/|H|,

    |external vertex boundary F|/|H| >= J(p)/(8 sqrt(d)).    (6)

For any fixed beta_0<1 and 0<p<=beta<=beta_0, the boundary-to-volume ratio is at least b=c_beta0 min(1,sqrt(log(1/beta)/d)). The same is true for every nonempty subset of F. By Konig's theorem a minimum vertex cover X union Y of edges crossing F consists of X subset F and Y outside. All external neighbors of F-X lie in X union Y, so

    nu(E(F,V-F)) >= b |F|/(1+b).                            (7)

This argument includes F-X empty, when the matching number is already at least |F|.

## 4. Random large-alphabet transversal restrictions of the slice

By complementation suppose k<=n/2. For m=floor(n/k)>=4, randomly partition [n] into k ordered blocks of sizes m or m+1, in fixed multiplicities summing to n. Let B be its transversals, choosing one point per block. The induced nearest-neighbor Johnson subgraph on B is exactly the product of those complete graphs. A uniform random transversal X is uniform on the full slice by permutation symmetry; choose X,Y conditionally independently uniformly on B. The resulting conditional Markov operator P on the slice is self-adjoint and PSD, commutes with ground-set permutations, and satisfies

    E_B (E_{X in B} f(X))^2 = <f,Pf>.

Let V_j be the span of indicators of containing a fixed j-set. These spaces are nested, dim V_j=binom(n,j) for j<=k, and V_k is the whole slice space. One way to see the dimension is the up-down relation D_(r+1)U_r-U_(r-1)D_r=(n-2r)I, which proves injectivity of successive up maps below the middle. By permutation invariance P preserves V_j and acts as a scalar lambda_j on V_j orthogonal to V_(j-1): the image of a containing-j-set indicator depends only on intersection size with that set, and expansion in the binomial-coefficient basis of functions of that size gives a common top coefficient. Self-adjointness eliminates lower-layer mixing. PSD gives lambda_j>=0.

Here is a simple uniform spectral bound with no character calculation. Take disjoint pairs (a_l,b_l), l=1,...,j, and the function

    f_j(X)=product_l (1_{a_l in X}-1_{b_l in X}).

It belongs to V_j and is orthogonal to V_(j-1), since every (j-1)-set avoids at least one of the pairs and swapping that pair changes the sign of f_j. Pick an X containing all a_l and none of b_l, so f_j(X)=1. Conditional on X, B is sampled with X a transversal; for every such B, the probability Y contains any fixed j distinct points is at most m^(-j), or zero if a block is repeated. Expanding f_j into 2^j terms therefore gives

    0<=lambda_j=(P f_j)(X)<=(2/m)^j<=m^(-j/2).             (8)

The Johnson Laplacian L_J has eigenvalue j(n-j+1) on layer j (apply it to the containing-j-set indicator and subtract the lower layer). Since j(n-j+1)/n<=j, (8) gives the operator comparison P<=exp(-T L_J/n) with T=(log m)/2.

Use the Lee--Yau Bernoulli--Laplace log-Sobolev inequality in Salez, *A sharp log-Sobolev inequality for the multislice*, Ann. H. Lebesgue 4 (2021), 1143--1161, DOI https://doi.org/10.5802/ahl.99, Theorem 1.6 and its explicit normalization: for generator L_J/n, the constant in Ent(f^2)<=tau <f,L_J f>/n satisfies tau<=(4/log2)log(n/k). Gross hypercontractivity then yields

    ||exp(-T L_J/(2n)) f||_2 <= ||f||_p,
    p=1+exp(-2T/tau).

Because m>=4, log m is at least half log(n/k); hence p is bounded above by an absolute p_*<2. Taking indicator functions gives the crucial uniform conditional-density inequality

    E_B mu_B(F)^2 <= mu(F)^(1+delta),                        (9)

for an absolute delta>0, independent of n/k. Here mu_B and mu are uniform probability measures on B and the slice respectively.

For m<=3 use instead the random matching-cube restriction from [the earlier theorem](proportional-rank-width-agent40.md), Sections 2--3. Its PSD averaging operator is bounded by exp(-log(8/7)L_J/n) by the exact matching-orbit spectrum and induction proved there. In this regime log(n/k)<log4, so the same hypercontractive argument gives (9) with another absolute positive delta. Choose the smaller of the two constants. The binary restriction has dimension at most k, and conditional marginal uniformity, just as required below. Thus every n,k admits a random induced Hamming product B of dimension at most k satisfying (9). A zero-dimensional product causes no problem (its only nonempty cell has density 1).

## 5. Fragmentation and scramble lower bound

Let the cells C_l have full-slice densities at most alpha<=1/2, with no intercell edges, and S the remainder. Put beta=alpha^(delta/2). From (9),

    E_B sum_{l:mu_B(C_l)>beta} mu_B(C_l)
       <= beta^(-1) sum_l E_B mu_B(C_l)^2
       <= beta^(-1) alpha^delta = beta.

The expected mass of cells of conditional density at most beta is thus at least 1-mu(S)-beta. Since beta<=2^(-delta/2)<1, (6)--(7) show that each nonempty such cell has a matching to S intersect B of cardinality at least b/(1+b) times its size, where

    b=c min(1,sqrt(log(1/beta)/k)).

The uniform matching budget (3), divided by |B| and averaged, gives

    18 mu(S) >= b/(1+b) (1-mu(S)-beta),
    mu(S) >= b(1-beta)/(18+19b).

This proves (2). All constants are absolute. Larger exchange radius only strengthens the no-intercell-edge condition.

Let K=floor(N/n)>=1 and take as eggs all connected K-vertex subsets of J_1(n,k). Any hitting set leaves components smaller than K, since a spanning tree of a larger component can be pruned to K vertices. Applying (2) with alpha=1/n gives hitting number at least c N min(1,sqrt(log n/k)). An egg-separating cut has at least K vertices on both sides. The Johnson spectral gap n gives cut size at least n K/2>=N/4. The scramble has order at least the claimed scale. Adding edges for J_s preserves all these eggs and cannot reduce any egg-cut, so the lower bound is uniform in s. Use sn<=scw. The matching upper bound for fixed s is already established in Section 6 of the earlier proportional-rank manuscript: the affine-orbit robust maximum-score star partition has width O_s(N min(1,sqrt(log n/k))) for all ranks. This proves the first assertion of (1). In particular the old sparse-rank logarithmic loss is eliminated.

## 6. Sharp integrity and why its logarithm differs

Set eta=sqrt(log(k+1)/k). For any deletion S, if a component has size at least eta N/4, integrity's objective already has this order. Otherwise use (2) with alpha=eta/4<=1/2. Since log(4/eta)>= (1/4)log(k+1) for every k>=1 (for instance log(k+1)<=sqrt(k+1)), (2) yields |S|>=c eta N. This proves the lower bound.

For the upper bound we need only small cells, not small edge adhesions, so we can use a much smaller transitive family of score rows. For sufficiently large k let m be the largest power of 2 at most k; divide m floor(n/m) ground coordinates into m equal groups, leaving fewer than m unused. Label the groups by F_m, choose a sign vector on F_m whose AGL(1,m) orbit has pairwise Hamming distances at least m/4, and repeat each group sign on its coordinates, with zero weights on unused coordinates. The sign vector exists by independent random signs and bounded differences: every nonidentity affine permutation has at most one fixed point, the mean distance is at least (m-1)/2, changing one sign changes distance by at most 2, and union over fewer than m^2 permutations gives probability less than 1 for a bad pair when m is large.

There are M=m(m-1)=Theta(k^2) distinct rows, permuted transitively by ground-coordinate group permutations. Every pair of rows has equally many opposite-sign disagreements in each direction and at least (m/8)floor(n/m)>=n/16 of each direction (n>=2k). For a uniform k-set X let L_g(X) be its score sum with mean subtracted and L_max the maximum. Use cells where a row beats all others by more than 2s; different cells cannot be adjacent in J_s because a distance-s move changes any score difference by at most 4s. Let S be the leftover near-tie set. All cells have equal size at most N/M.

As in the earlier swap-defect proof, the without-replacement bounded-range mgf gives E L_max<=sqrt(2k log M). For a random distance-exactly-s neighbor Y of X and any maximizer g(X), stationarity and score linearity give the exact identity

    E[L_max(Y)-L_{g(X)}(Y)] = (ns/(k(n-k))) E L_max.

For each pair of rows, the two opposite disagreement pools have size >=n/16; a hypergeometric concentration bound ensures that the pool where X favors the winner contains at least k/32 selected coordinates and the opposing pool contains at least (n-k)/32 unselected coordinates, except with probability <=2 exp(-c k) per pair. Union over O(k^4) pairs costs O(k^4 exp(-c k)). On this good event, at a near tie choose a runner-up with gap <=2s. With conditional probability bounded below by a positive constant depending only on fixed s, all s deleted coordinates come from the winner's pool and all s inserted coordinates from the runner-up's pool. The score gap reverses by at least 2s, so the nonnegative defect above is at least 2s. Hence

    mu(S)=O_s(sqrt(log(k+1)/k)).

Each component remaining after deleting S lies in one robust cell, whose size is <=N/M=O(N/k^2). This proves the upper integrity bound. Finitely many small k, including k<s, are covered by the trivial upper bound N with an enlarged fixed-s constant. This also establishes the result for all n, not only special divisibility classes. The small M construction deliberately makes no claim on screewidth leaf adhesion, which still requires the larger orbit in the previous theorem.

## 7. Scope and priority

Original open-direction source: Ballinas, Caine, Hopkins and Rivera, *On the Gonality of Kneser Graphs*, arXiv:2609.00258v2 (15 September 2026), Section 6, final paragraph, explicitly raises Johnson scramble numbers and gonality. The earlier proportional-rank proof and fixed-rank sharp deficits are linked in the problem README. The present theorem determines the asymptotic order uniformly over every rank regime at fixed exchange radius, and gives a separate integrity scale. It does not determine exact numerical scramble values, equality with screewidth, leading constants, or growing-radius behavior; no new verified original-solution count is asserted.

The signed cube idea is credited to Agent 30; the independent large-alphabet Haar-orthogonal matching budget, one-sided elementary product boundary proof, and random transversal spectral transfer are the new contributions. Classical dependencies: Haar spherical moments, Konig, Lee--Yau/Salez, Gross, Hoeffding, bounded differences, and the earlier checked matching-cube and robust-star lemmas (stated at the cited manuscript). Bobkov--Gotze's general product functional isoperimetry (1999, DOI 10.1007/s004400050225) is related; the one-sided estimate here is explicitly proved rather than assumed from a symmetric surface theorem. Scoped current searches for Johnson scramble/screewidth/vertex-integrity asymptotics and large-alphabet matching separators did not locate the same result; comprehensive novelty and independent review remain necessary.
