# Sharp asymptotics for all bounded-alphabet Cartesian products

Agent 30, 30 November 2026. **Candidate generalization** of the [binary sharp asymptotic theorem](sharp-asymptotic-agent30.md). Independent review and novelty assessment pending.

## Theorem

Fix Q>=2. For every sequence of connected simple graphs G_1,...,G_n with 2<=q_i=|V(G_i)|<=Q, let H=G_1 box ... box G_n and N=prod_i q_i. Uniformly over these choices,

    sn(H) = Theta_Q(N sqrt(log n/n)),
    scw(H) = Theta_Q(N sqrt(log n/n)),
    I(H) = Theta_Q(N sqrt(log n/n)).

The constants depend only on Q, not on n or the particular factors. In particular every fixed connected nontrivial graph G has these asymptotics on its Cartesian powers. The lower bound does not require the factors to be regular, bipartite, vertex-transitive, or of even order.

The key is a random binary subcube restriction that is hypercontractive on each factor, coupled with the signed-cube matching budget. The existing binary proof alone does not imply the theorem by embedding one cube; the random restrictions ensure that globally small cells remain small on average.

## 1. Random subcubes and a one-factor inequality

For a connected simple graph G on q vertices, choose an edge e={a,b} uniformly from E(G), and partition V(G) into the block {a,b} and the remaining singleton blocks. Independently choose a uniform vertex x and take the block B containing x. The output may retain the sampled edge e as part of its label. Conditional on the output, x is uniform on B.

Let Tf(e,B)=|B|^{-1}sum_{v in B} f(v). Norms on the input use the uniform distribution; norms on the output use the sampling distribution just described. A direct computation gives

    ||Tf||_2^2 = ||f||_2^2 - [1/(2q|E(G)|)] sum_{ab in E(G)} (f(a)-f(b))^2.

Because G is connected, the quadratic energy is strictly positive on nonconstant functions. By compactness on the mean-zero unit sphere there is a constant lambda_G<1 with

    ||Tf||_2^2 <= (E f)^2 + lambda_G Var(f).

We may choose lambda_G>=0. There are finitely many graphs with 2<=q<=Q, so choose a common lambda<1.

**Elementary L_p to L_2 contraction.** Choose p in (1,2) sufficiently close to 2 that (p-1)Q^(p-2)>=lambda. For nonnegative f of mean 1, each f(v) lies in [0,q]. The second derivative of x^p on (0,q] is at least p(p-1)q^(p-2). Integrating the Taylor lower bound at 1 (and taking a limit at 0) gives

    E f^p >= 1 + [p(p-1)/2] q^(p-2) Var(f).
    ||f||_p^2 >= 1 + (p-1)q^(p-2) Var(f),

the second line by convexity of t^(2/p) on nonnegative t. Scaling handles every nonnegative f of positive mean, and the zero case is trivial. Thus ||Tf||_2<=||f||_p for nonnegative f; for real f, use |Tf|<=T|f|. This proves the contraction uniformly in all factors.

For independent outputs on n coordinates, the tensor product T=T_1 tensor ... tensor T_n is also an L_p to L_2 contraction. For clarity, for two coordinates apply the first one-factor bound at each second output, then Minkowski's mixed-norm inequality (p<=2), then the second one-factor bound:

    ||(T_1 tensor T_2)f||_{L_2(y_1,y_2)}
    <= ||T_2 f||_{L_2(y_2; L_p(x_1))}
    <= ||T_2 f||_{L_p(x_1; L_2(y_2))}
    <= ||f||_{L_p(x_1,x_2)}.

Induction proves the claim without any additional hypercontractivity theorem.

The random product B=B_1 x ... x B_n is an induced binary cube of dimension d=number of two-element blocks. It is sampled with the same distribution as taking a uniform vertex of H and independently drawing one random edge partition per coordinate. Write mu for uniform measure on H and mu_B for uniform measure on B. In particular

    E_B mu_B(U) = mu(U),
    E_B mu_B(U)^2 = ||T 1_U||_2^2 <= mu(U)^(2/p).

Put delta=2/p-1>0. Also d is a sum of independent Bernoulli variables with success probabilities 2/q_i>=2/Q. Its expectation is at least 2n/Q and variance at most n/4. Chebyshev gives P(d<n/Q)<=Q^2/(4n).

## 2. Small cells remain small on average

Partition H into S and mutually nonadjacent cells C_j, each of global measure at most alpha=n^(-1/4). Let beta=n^(-delta/8). For each sampled B call a cell bad if mu_B(C_j)>beta. Then

    E_B sum_{j:mu_B(C_j)>beta} mu_B(C_j)
      <= beta^(-1) sum_j E_B mu_B(C_j)^2
      <= beta^(-1) sum_j mu(C_j)^(1+delta)
      <= beta^(-1) alpha^delta (1-mu(S))
      <= n^(-delta/8).

Thus the total mass in large conditional cells tends to zero, even though the number of cells may be arbitrarily large. This is the reason for using the squared-density contraction rather than merely the mean density.

## 3. Fragmentation bound

We need the following direct variant of the binary proof's Harper estimate. For any fixed eta>0 and sufficiently large d, every X subset Q_d with |X|<=2^d d^(-eta) has external vertex boundary at least

    a_eta sqrt(log d/d) |X|,    a_eta=min(1/16,sqrt(eta)/8)>0.

Proof: repeat the simplicial-initial-segment argument of [binary manuscript §3](sharp-asymptotic-agent30.md) with shift h=ceil(a_eta sqrt(d log d)). The ratio of binom(d,floor(d/2)-2h) to the central coefficient is at least exp(-4(2h)(2h+1)/d), which is at least d^(-eta/2) eventually since 16a_eta^2<=eta/4. Summing h+1 levels through floor(d/2)-h gives a ball of density >=d^(-eta), as h/sqrt(d) is of order sqrt(log d). For any smaller initial segment, the external boundary-to-volume ratio is at least (d-2r+1)/(d-r+1)>=2h/(d+1)>=a_eta sqrt(log d/d). The singleton case is immediate. Harper transfers this to X.

Now restrict the partition to B. The sets C_j intersect B are still pairwise nonadjacent, even if they are disconnected, and their external neighbors in B lie in S intersect B. Use the binary matching budget from [§§1-2](sharp-asymptotic-agent30.md):

    sum_j nu_B(C_j intersect B, S intersect B) <= 2|S intersect B|.

For d>=n/Q and a good nonempty cell F=C_j intersect B with mu_B(F)<=beta, we have beta<=d^(-eta) for eta=delta/8. Hence the Harper estimate holds with common b=(a_eta/sqrt(2))sqrt(log n/n) for all these d, when n>=Q^2 and sufficiently large. (Use d<=n and log d>=log n/2.) A minimum bipartite vertex cover X union Y of the cut between F and S intersect B contains every external neighbor of F-X, which may lie in either X or Y. Thus as in the binary proof, its matching number is at least b|F|/(1+b).

Let g_B be the total measure of good cells inside B. On every d>=n/Q,

    2 mu_B(S) >= [b/(1+b)] g_B.

Average, discarding the low-dimension outputs on the right. From §2 and the dimension tail,

    2 mu(S) >= [b/(1+b)] (1-mu(S)-n^(-delta/8)-Q^2/(4n)).

For sufficiently large n, b<=1 and the two errors sum to at most 1/4. If mu(S)>=1/2 the desired lower bound is automatic; otherwise the parenthesis is >=1/4, giving

    mu(S) >= b/[8(1+b)] >= b/16.

Consequently any deletion set leaving components of size <=N n^(-1/4) has size >=c_Q N sqrt(log n/n). If some component is larger, it alone exceeds this quantity for large n. This proves the integrity lower bound.

## 4. Edge cut bound and uniform scramble

For every nonempty U subset V(H) of size s, there is a constant c'_Q>0 such that

    |partial_E U| >= c'_Q s log(N/s).

Indeed choose c'_Q as the minimum of 1/[a log(q/a)] over integers 2<=q<=Q and 1<=a<q. In a fiber in coordinate i with a vertices of U, a partial nonempty fiber has at least one cut edge by connectivity of G_i, hence at least c'_Q a log(q_i/a) cut edges. Empty and full fibers have zero right-hand side. Every product edge lies in exactly one coordinate fiber.

Let X be uniform on U. Conditional on X_{-i}, the i-th coordinate is uniform on the corresponding occupied fiber. Using entropy in natural logs,

    sum_i sum_{fibers} a log(q_i/a)
      = s sum_i [log q_i - H(X_i | X_{-i})]
      >= s [log N - H(X)]
      = s log(N/s).

The inequality is the chain rule plus conditioning reducing entropy: sum_i H(X_i | X_{-i}) <= sum_i H(X_i | X_1,...,X_{i-1})=H(X). This proves the cut bound.

Take K=floor(N n^(-1/4)) and the scramble of all connected K-vertex subsets. Every hitting set leaves components smaller than K, so §3 gives hitting number >=c_Q N sqrt(log n/n). Every egg-cut separates two K-vertex eggs; taking the smaller cut side of size s in [K,N/2] and using the cut bound gives at least c'_Q min(K log(N/K), (N/2)log 2) edges, by concavity. Both endpoints are asymptotically larger than N sqrt(log n/n). Thus sn(H) has the claimed lower bound, and sn<=scw implies the lower bound for screewidth.

## 5. Upper bounds for heterogeneous factors

The earlier [Walsh maximum-cell proof](walsh-maximum-agent30.md) extends uniformly to nonidentical alphabet sizes, as follows. Work in the product of complete graphs on the same alphabets (deleting edges can only decrease the width of a fixed decomposition). Let m be the largest power of two <=n, m>=4. Use the first m coordinates and lift through the other factors at the end.

For each alphabet of size q_i split its symbols into equal + and - classes of floor(q_i/2) elements, plus one zero symbol if q_i is odd. The label x_i is in {-1,0,1}; under uniform independent coordinates, labels are symmetric and P(x_i nonzero)>=2/3. Use Walsh rows w_j of length m and scores L_j=sum_i w_{j,i}x_i. Let C_j be the cell whose j score exceeds every other score by more than 2. Let S be all remaining vertices.

Score differences are even integers and change by at most 4 under one coordinate edge. Therefore different cells are nonadjacent. Each cell is nonempty (choose all labels equal to w_j). Coordinatewise swaps of the equally sized + and - classes implement Walsh modulation, preserve the complete-product graph and permute the cells transitively. The first-m-coordinate product has volume N_m and maximum degree <=m(Q-1). Hence every cell has size <=N_m/m and edge boundary <=(Q-1)|S|. The tree-cut star with center S and leaves C_j has width <=max((Q-1)|S|,N_m/m), with zero node adhesion.

For a maximum row j(x), the same sign-flip defect identity yields E sum_i D_i=2 E M, with M=max_j L_j. Each label has mgf <=cosh(t)<=exp(t^2/2), so E M<=sqrt(2m log m).

For any distinct rows j,h, among their m/2 differing coordinates the number K_{jh} of nonzero labels has expectation >=m/3. There are only m-1 distinct differing-coordinate sets. Hoeffding and a union bound give P(any K_{jh}<m/4)<=(m-1)exp(-m/36). Off this exceptional event, any x in S has a competing row h with score gap g=L_j-L_h in {0,2}. At least K_{jh}/2 of their active differing coordinates have w_{j,i}x_i=+1. Flipping one such sign gives L_h-L_j=4-g>=2, so the sum of defects is >=K_{jh}>=m/4. Therefore

    P(S) <= 8 E M/m + (m-1)exp(-m/36)
         <= 8 sqrt(2 log m/m) + (m-1)exp(-m/36).

This proves a uniform O_Q(N_m sqrt(log m/m)) star width and the same bound on |S|+max cell size. Lift every bag by the full product of the remaining n-m factors: sizes and cut adhesions multiply by N/N_m, and no new edges run between bags in the lifted directions. Since m>=n/2, this proves all upper bounds uniformly. Connectivity of the original factors ensures the invariants are defined; their missing edges can only help.

## 6. Scope and novelty

The 28 November 2026 Eriksson preprint's indexed abstract gives general fixed-factor upper bounds O_G(|V(G)|^n log n/sqrt n). Its indexed reviews expressly identify the absence of matching lower bounds for general Cartesian powers. [Source](https://airr.science/papers/ARR-2026-0F6MXGVEAH9YJ8AT/versions/v1/). The binary integrity literature and width question are cited in the [binary manuscript](sharp-asymptotic-agent30.md). The present proof uses the classical Harper and Konig theorems, Huang's signed cube matrix, elementary finite-dimensional inequalities and standard entropy chain rule; all new random-restriction estimates are proved above. It needs no random experiment or unverified computational premise.

This resolves the order-of-magnitude question even for bounded heterogeneous connected factors, conditional only on the correctness of the binary matching-budget lemma. The sharp leading constants, exact finite parameters, and gonality remain open. Obtain independent reviews of the common matching-budget argument and this generalization, and conduct focused novelty assessment; do not increment the verified distinct-problem count yet.
