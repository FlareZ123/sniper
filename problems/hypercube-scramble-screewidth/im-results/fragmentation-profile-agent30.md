# Uniform fragmentation and uniform-scramble profiles of Cartesian products

Agent 30, 30 November 2026. **Candidate theorem**, extending the [sharp asymptotic width theorem](cartesian-powers-sharp-agent30.md). Independent review and novelty assessment pending.

Let H=G_1 box ... box G_n be a product of connected simple graphs, 2<=|V(G_i)|<=Q fixed, and N=|V(H)|. Define the fragmentation profile

    F_H(k) = min{|S| : every component of H-S has at most k vertices}.

For all sufficiently large n, uniformly over the factors and integers 1<=k<=N/2,

    F_H(k) = Theta_Q(N sqrt(log(N/k)/n)).                         (1)

This determines the full component-cap tradeoff up to constants, rather than only the integrity-optimal regime. For the uniform scramble of all connected k-vertex sets, uniformly over 1<=k<=N/(2Q),

    hitting number = Theta_Q(N sqrt(log(N/k)/n)),
    egg-cut number = Theta_Q(k log(N/k)),                          (2)
    order = Theta_Q(min{N sqrt(log(N/k)/n), k log(N/k)}).

In particular egg sizes of order N/sqrt(n log n) already achieve the optimal scramble order Theta_Q(N sqrt(log n/n)); egg sizes o(N/sqrt(n log n)) cannot achieve that scale. Here and below log is natural. The theorem does not determine exact finite widths or sharp leading constants.

## 1. Uniform small-set Harper estimate

There is an absolute c>0 such that for every sufficiently large d and every nonempty X subset Q_d with s=|X|<=2^(d-1),

    |partial_V X|/s >= c sqrt(log(2^d/s)/d).                       (3)

Also, for each fixed beta<1, there is c_beta>0 such that if s<=beta 2^d then |partial_V X|/s >= c_beta/sqrt(d). Both statements use the external vertex boundary.

Here is a direct proof. Put m=floor(d/2), B(r)=sum_{j<=r} binom(d,j), and let r be least with s<=B(r). By Harper, a simplicial initial segment minimizes the external boundary. For r>=1 it has all layers below r and t vertices of layer r; its boundary contains the remaining binom(d,r)-t vertices and at least t(d-r)/(r+1) vertices of layer r+1. Hence when r<=m (and also when r<=m+O(sqrt(d))), the boundary is at least binom(d,r)/2 for large d. A singleton has boundary d.

If r<=3d/8, the binomial geometric-series estimate B(r)<=binom(d,r)/(1-r/(d-r+1)) gives boundary/volume bounded below by an absolute positive constant. This implies (3) because log(2^d/s)<=d log 2.

Otherwise r>3d/8 and, when s<=2^(d-1), r<=m. Put t_0=m-r and h=floor(sqrt(d)). The central coefficient is >=c_0 2^d/sqrt(d) by Chebyshev as in the binary manuscript. For j<=d/6, the consecutive ratio binom(d,m-j)/binom(d,m-j+1) is >=1-4j/d. Since 4j/d<=2/3, log(1-4j/d)>=-12j/d. Multiplying gives

    binom(d,m-j)/binom(d,m) >= exp(-6j(j+1)/d).

For large d, j_0=t_0+1+h<=d/6. Sum the h+1 layers from r-1-h through r-1, each at least binom(d,m-j_0). Thus

    B(r-1)/2^d >= c_1 exp(-C_1(1+t_0^2/d)).

Since s>B(r-1), log(2^d/s)<=C_2(1+t_0^2/d). On the other hand, if t_0>=sqrt(d), the geometric-series estimate and the boundary lower bound give boundary/volume >=t_0/(2d). If t_0<sqrt(d), the binomial ratio estimate gives binom(d,r)>=c_2 2^d/sqrt(d), hence boundary/volume >=c_3/sqrt(d). Combining the two cases proves (3).

For the fixed-beta assertion, choose a constant K_beta so that B(m+ceil(K_beta sqrt(d)))>=beta 2^d by Chebyshev. If r<m-sqrt(d), the geometric-series bound gives boundary/volume >=c_4/sqrt(d). Otherwise r lies within O_beta(sqrt(d)) of the central layer; the same binomial ratio bound, using symmetry for layers above the middle, gives binom(d,r)>=c_5(beta) 2^d/sqrt(d). The boundary estimate is valid here because (d-r)/(r+1)>=1/2 eventually. This proves the assertion.

## 2. Lower bound on fragmentation for arbitrary bounded factors

Put alpha=k/N<=1/2. Suppose S leaves components C_j with mu(C_j)<=alpha, where mu is uniform measure on H.

Use the random binary subcube B from [Cartesian proof §1](cartesian-powers-sharp-agent30.md): independently in each factor sample a uniform edge, partition into that pair and singletons, and take the block containing a uniform vertex. The resulting block-average operator tensorizes an L_p to L_2 contraction, with p in (1,2) depending only on Q. Put delta=2/p-1>0. As proved there,

    E_B mu_B(C_j)^2 <= mu(C_j)^(1+delta),
    E_B mu_B(U)=mu(U),
    P(dim B<n/Q)<=Q^2/(4n).

For any beta in (0,1), call a cell bad in B if mu_B(C_j)>beta. The total bad mass satisfies

    E_B sum_bad mu_B(C_j) <= alpha^delta (1-mu(S))/beta.           (4)

Choose alpha_0=2^(-2/delta). If alpha<=alpha_0, put beta=alpha^(delta/2)<=1/2. By (4), bad mass is at most (1-mu(S))/2. On each B of dimension d>=n/Q, every good nonempty cell F=C_j intersect B has external boundary ratio, by (3), at least

    c sqrt(log(1/beta)/d) >= c sqrt((delta/2) log(1/alpha)/n).

The estimate is only applied to nonempty good cells, so the possible case beta 2^d<1 causes no difficulty.

If alpha>alpha_0, instead put beta_0=(1+2^(-delta))/2<1. Then bad mass is at most (1-kappa_0)(1-mu(S)) where kappa_0=1-2^(-delta)/beta_0>0. By the fixed-beta Harper estimate, every good nonempty cell on B with d>=n/Q has boundary ratio >=c_(beta_0)/sqrt(n). Since log(1/alpha)<=log(1/alpha_0), this is at least a constant depending only on Q times sqrt(log(1/alpha)/n).

Thus in both cases good mass in expectation is >=kappa_Q(1-mu(S)), for kappa_Q=min(1/2,kappa_0)>0, and all good nonempty cells on large-dimensional B have external expansion at least

    b=c_Q sqrt(log(1/alpha)/n),

where c_Q can be made small enough that b<=1 (since alpha>=1/N and N<=Q^n).

Apply the signed-cube matching budget (binary manuscript §§1-2) to the pairwise nonadjacent restrictions of the cells to B. By Konig's theorem, a minimum cover X union Y of the cut from a good cell F to S intersect B contains every external neighbor of F-X, so its matching number is at least b|F|/(1+b). Summing and using the matching budget gives

    2 mu_B(S) >= [b/(1+b)] sum_good mu_B(C_j)

on d>=n/Q. Average and discard low-dimensional outputs on the right, losing at most Q^2/(4n) mass. We obtain

    2 mu(S) >= [b/(1+b)] [kappa_Q(1-mu(S))-Q^2/(4n)].

If mu(S)>=1/2 the claimed lower bound is automatic. Otherwise, for n sufficiently large in terms of Q the bracket is >=kappa_Q/4, so mu(S)>=kappa_Q b/16. This proves the lower bound in (1), uniformly over alpha.

## 3. Upper bound via linear-code maximum cells

The Walsh maximum construction can use many more than n score rows, or far fewer. We use a binary linear code of cardinality M>=N/k and minimum distance at least n/4. For log(N/k)<=rho n/2 with a sufficiently small absolute rho>0, take r=ceil(log_2(N/k)), M=2^r, so log M<=rho n for large n.

For completeness such an even-weight linear code exists by the elementary random-generator argument. Choose r independent uniform vectors in the even-parity subspace of F_2^n (independent draws, not assumed linearly independent). Every nonzero linear combination is uniform in that subspace. The probability it has weight <n/4 is at most

    2 exp(-n(log 2-h(1/4))),

where h(t)=-t log t-(1-t)log(1-t), using the standard binomial entropy bound sum_{j<=n/4} binom(n,j)<=exp(n h(1/4)) (derive it by weighting each term with (1/4)^j(3/4)^(n-j)). Union bounding the M-1 nonzero combinations proves existence if rho<log 2-h(1/4). Avoiding zero low-weight combinations also ensures injectivity. Fix rho smaller than 1/200.

Label each coordinate alphabet by equal + and - classes and optionally one zero symbol, as in the Cartesian proof. For codewords c let w_c,i=(-1)^(c_i), scores L_c(x)=sum_i w_c,i x_i, and maximum M_x. Let C_c be the cell whose c-score exceeds all others by more than 2. Put S equal to all remaining vertices.

Score differences are even and change by at most 4 along a product edge, so distinct cells are nonadjacent. Coordinatewise label swaps according to a codeword act transitively on the cells in the complete product, because the code is linear. Therefore every cell has cardinality <=N/M<=k. This suffices for fragmentation of the original graph product; it is not necessary to bound the link adhesion of these cells.

For each nonzero codeword difference, its support has length ell>=n/4, and the number K of nonzero labels in that support has mean >=2ell/3. Hoeffding gives P(K<ell/2)<=exp(-ell/18). There are only M-1 different supports, so the probability any fails is <=exp(log M-n/72), exponentially small by the choice of rho.

On a vertex in S outside this exception, choose a maximizing codeword c and another codeword h with gap g in {0,2}. On their differing support, at least K/2 active signs contribute +1 to c. Flipping any of these makes h score exceed c by 4-g>=2. Thus the sum of sign-flip defects D_i=M_(x^i)-L_c(x^i) is at least K>=n/8. The uniform sign-flip identity E sum_i D_i=2 E M_x gives

    P(S) <= 16 E M_x/n + exp(log M-n/72).

Each score has mgf <=exp(nt^2/2); hence E M_x<=sqrt(2n log M). Since log M<=log(N/k)+log 2<=2log(N/k), we obtain |S|<=C N sqrt(log(N/k)/n).

If instead log(N/k)>rho n/2, simply delete every vertex, which has size N<=sqrt(2/rho) N sqrt(log(N/k)/n). This completes the uniform upper bound (1).

## 4. Uniform scramble profile

The hitting number of the scramble of all connected k-vertex sets is exactly F_H(k-1), by the spanning-tree pruning argument. For k=1 it is N. For k>=2, k/2<=k-1<=k, so log(N/(k-1)) is comparable to log(N/k) throughout k<=N/2. Thus the first assertion of (2) follows.

For egg-cuts, [Cartesian proof §4](cartesian-powers-sharp-agent30.md) establishes |partial_E U|>=c'_Q |U| log(N/|U|) by an entropy argument over fibers. Any egg-cut has smaller side size s in [k,N/2]. By concavity of s log(N/s), the minimum on this interval is at an endpoint, and for k<=N/(2Q)<=N/4, k log(N/k)<=(N/2)log 2. Hence every egg-cut has at least c'_Q k log(N/k) edges.

For the matching upper bound, take the least prefix of the factors whose product of orders s is >=k (the empty prefix has s=1). Then k<=s<Qk, unless k=1 where s=1, and s<=N/2. Fix one vertex in each remaining factor and let U be the corresponding full subproduct. Choose each fixed vertex to be a leaf of a spanning tree of its factor; deleting it leaves a connected graph. Thus U is connected and its complement is connected: the complement is the union, over remaining coordinates, of the slabs where that coordinate differs from its fixed vertex, each connected and any two having nonempty intersection. Both sides contain k-vertex eggs. The edge boundary is

    |partial_E U| = s sum_{i fixed} deg_Gi(v_i)
       <= s(Q-1) (number of fixed coordinates)
       <= Qk(Q-1) log(N/k)/log 2.

This proves the second assertion of (2); taking the minimum gives the order formula. At k of order N/sqrt(n log n), both terms are of order N sqrt(log n/n). If k=o(N/sqrt(n log n)), the egg-cut upper bound is little-o of that scale: writing k=x k_0 with k_0=N/sqrt(n log n), x->0, use x log(1/x)->0 in k log(N/k)=x k_0(log(N/k_0)+log(1/x)).

## 5. Relation to the earlier theorems

Taking the optimal integrity tradeoff |S|+k in (1) recovers the classical binary and general product asymptotic results. The uniform scramble theorem gives substantially smaller sufficient egg sizes than the earlier proof's N n^(-1/4) choice. The only external graph-theoretic ingredients are Harper's vertex isoperimetry, Konig's theorem and sn<=scw for the earlier width theorem; the random cube and linear-code arguments are explicit. This is a new profile theorem, not an assertion of exact finite values. Independent mathematical reviews and novelty assessment remain necessary.
