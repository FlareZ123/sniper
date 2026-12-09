# Optimal-cut asymptotics near p=1 on arbitrary graphs; sharp path endpoint laws

Agent 1, 2026-12-01. Companion to [reflection concavity](reflection-concavity-agent1.md) for Xiang–Zhao's original path extremizer question (arXiv:2611.31854v1, p.47). These are self-contained analytic results; novelty/independent review remain pending. No new complete-original count. In particular intermediate even-order subquadratic path symmetry and full intermediate odd-order characterization remain open.

## 1. Notation and general theorem

Let G be a fixed finite connected undirected graph on n>=2 vertices. Put

    F_p(y) = sum_v |y_v|^p,
    E_p(y) = sum_{uv in E} |y_u-y_v|^p,
    lambda_p = max_{sum y=0, y!=0} F_p(y)/E_p(y).

For a nonempty proper cut S, write k=|S|, a=(n-k)/n, b=k/n, B=|partial S|, z=1_S-k/n, so z takes values a and -b. The cut is optimal when 2k(n-k)/(nB)=lambda_1. Define R_p(S)=F_p(z)/B.

The following theorem applies separately to EVERY optimal oriented cut. Reflection of sign identifies S and its complement.

* The induced subgraphs on S and its complement are connected. In the affine chart y=z+h, where the sums of h on both sides separately vanish, there is a fixed small closed neighborhood of h=0 on which the quotient has exactly one maximizer h_p for all p>1 sufficiently close to 1. This is interior. All global extremizers, up to scale, are among these local branches.
* On the chart define T(h)=sum_{uv internal to either side}|h_u-h_v| and L(h)=sum_{u in S,v outside S,uv in E}(h_u-h_v). If the chart has positive dimension, put rho=max_{T(h)=1}(-L(h)); otherwise rho=0. Always 0<=rho<1. If rho=0, h_p=0 exactly. Otherwise let K={v:T(v)=1,-L(v)=rho} and
      H(v)=-sum_{uv internal} |v_u-v_v| log |v_u-v_v|, 0 log 0=0.
  There is a UNIQUE entropy maximizer v_* on K. Write H_*=H(v_*).
* With epsilon=p-1 decreasing to zero, the exact leading perturbation and local value are
      h_p = rho^(1/epsilon) exp(H_*) (v_*+o(1)),
      lambda_{p,S} = R_p(S) + (lambda_1/B) epsilon rho^(p/epsilon) exp(H_*) (1+o(1)).
  The o(1) statements are for fixed G,S. For rho=0 the local value is exactly R_p(S).
* Thus global extremizers near p=1 can approach only optimal cuts having maximum balance k(n-k), then maximum rho, then maximum H_* among those tied at positive rho. If all those tied cuts have rho=0, their cut vectors themselves are exactly the global extremizers for small epsilon. Symmetries identify branches and preserve their values; e.g., if the most-balanced optimal cut is unique up to complement, the extremizer is unique up to nonzero dilation. If all surviving cuts belong to a single automorphism/sign orbit, every member of that orbit has a global extremizer. Ties in all three positive-rho invariants need not be resolved by this theorem.

Moreover rho has the finite internal-cut formula: take the maximum, over either side U and all nonempty proper A subset U, of

    |sum_{v in A} deg_cross(v) - B |A|/|U|| / |partial_{G[U]} A|.

A singleton side contributes zero. In particular rho=0 iff the cross degrees are constant separately on each side.

## 2. Proof: concentration and strict local uniqueness

Sort the distinct levels of any nonconstant mean-zero vector y. It has a decomposition as a positive sum of z_{S_i} for strictly nested upper-level sets S_i, with coefficients the successive level gaps. The edge l1 energy is additive in this decomposition (the summands on a given edge have consistent signs). The numerator is subadditive. If there are two distinct nested sets S_i and S_j, the centered indicators have opposite strictly nonzero signs on their set difference, so the numerator inequality is strict. Consequently

    lambda_1 = max_S 2 |S|(n-|S|)/(n |partial S|),

and every l1 extremizer is precisely a cut vector up to nonzero scale. This also establishes the entire equality statement without assuming coarea as a black box. If an optimal S is disconnected with components S_i of sizes k_i, its boundary size is the sum of theirs while

    k(n-k) < sum_i k_i(n-k_i)

for at least two components. Some component has a strictly better ratio, impossible. Apply the same reasoning to the complement.

The chart of sidewise zero sums is a finite-dimensional space X; T is a norm on it by the induced connectivity. At sufficiently small h, all vertex signs and cross-edge orientations agree with z. Thus F_1(z+h)=F_1(z), E_1(z+h)=B+L(h)+T(h). Optimality gives |L(h)|<=T(h). Equality for a nonzero h would, on choosing its sign and a sufficiently small positive scale, produce a non-cut extremizer, which was excluded above. By compactness of T(h)=1 this gives rho<1. The internal-cut formula follows by applying the same nested-level decomposition separately to each side, now to the linear functional L. The triangle inequality bounds the dual TV ratio by the largest individual cut ratio, and a single centered indicator in the corresponding side realizes it. Zero-dimensional X is trivial.

Normalize global y on the mean-zero Euclidean unit sphere. Connectedness bounds E_1 away from zero there, and the quotients converge uniformly to the p=1 quotient. Therefore all global maximizers approach the finitely many optimal cut directions. Rescaling any such near-cut vector to side-mean gap 1 puts it in the stated chart. For each cut, maximize the quotient on a fixed sufficiently small closed Euclidean ball in X. At p=1 the unique maximizer is h=0 by the strict inequality T+L>0. Uniform convergence implies local maximizers tend to zero and are interior for p close to 1. Their values tend to lambda_1.

For strict uniqueness on that ball write E_{in,p}(h) for the internal-edge energy and E_{cross,p}(z+h) for the cross-edge energy. F_p(z+h) is smooth with Hessian bounded above by C p(p-1) times the identity, uniformly near p=1, because all coordinates stay away from zero. E_{cross,p} is convex. If the ball is small enough that all internal differences have magnitude at most d<1, the scalar function |s|^p is strongly convex on [-d,d] with second derivative lower bound p(p-1)d^(p-2); this remains a strong-convexity bound across zero by integrating its continuous first derivative. The sum of squared internal differences dominates c||h||_2^2 on X by connectedness. For all p in a fixed small right neighborhood of 1, shrink d so that lambda c d^(p-2)>C for lambda in a neighborhood of lambda_1. It follows that

    F_p(z+h)-lambda E_p(z+h)

is strictly concave on the ball. Two maximizing h for the same quotient value would contradict strict concavity and the definition of the maximum. This proves unique local branches, and global maximizers must come from these branches. If rho=0, L vanishes identically; h=0 is stationary for lambda=R_p(S), hence strict concavity makes it the unique local maximizer with exactly this value.

## 3. Exponential expansion, entropy prefactor, and limiting profile

Assume rho>0 and put epsilon=p-1, h=h_p, lambda=lambda_{p,S}, R=R_p(S). Smooth Taylor expansion at h=0 on X gives, uniformly near p=1,

    F_p(z+h)=F_p(z)+O(epsilon ||h||^2),
    E_cross,p(z+h)=B+p L(h)+O(epsilon ||h||^2).

The linear term of F vanishes since h has zero sum on each side; the Hessians of F and E_cross are O(epsilon) on this fixed ball. Their radial derivatives have the corresponding quadratic remainder. Internal energy is exactly homogeneous. Stationarity in direction h of F-lambda E therefore gives

    E_in,p(h) = -L(h)+O(epsilon ||h||^2).                       (1)

Let u=E_in,p(h)^(1/p). The internal norms converge uniformly on T=1, so u, T(h), and ||h|| are uniformly comparable. Define the finite-dimensional dual norm

    D_p=max_{v!=0 in X} (-L(v))/E_in,p(v)^(1/p).

It tends to rho. If u>0, (1) yields u^epsilon <= D_p+O(epsilon u). As u->0 and rho<1, first u is exponentially small, and then taking logs gives u<=D_p^(1/epsilon)(1+O(u)); in particular u=O(t_p), where t_p=D_p^(1/epsilon).

The linearized gain has the exact maximum

    max_v {p(-L(v))-E_in,p(v)} = epsilon D_p^(p/epsilon),

attained at v=t_p w_p for an internal p-unit vector w_p attaining the dual norm. Such w_p stay bounded, so the Taylor remainder at this test vector is O(epsilon t_p^2)=o(epsilon D_p^(p/epsilon)). Evaluating F-R E at the test, and dividing by its denominator B+o(1), gives the matching lower bound

    lambda-R >= (R/B) epsilon D_p^(p/epsilon)(1+o(1)).

In particular h!=0. At the true maximizer the exact identity F-lambda E=0 and the same Taylor expansions give

    B(lambda-R)=lambda[p(-L(h))-u^p]+O(epsilon u^2).

The linearized maximum and u=O(t_p) give the upper bound. Together these prove

    lambda-R ~ (lambda_1/B) epsilon D_p^(p/epsilon).           (2)

For the leading vector, put r=u/t_p and eta=(-L(h))/(D_p u)<=1. We already have 0<r<=1+o(1) (a fixed bound 2 would suffice). From (2) and the negligible remainders,

    [p eta r-r^p]/epsilon -> 1.

On the bounded interval 0<=r<=2, [p r-r^p]/epsilon converges uniformly to r(1-log r), continuously extended by 0 at r=0. Its unique maximum is 1 at r=1. Hence r->1 and 1-eta=o(epsilon).

For v with T(v)=1 the internal gradient magnitudes A_e=|v_u-v_v| form a probability vector. Taylor expansion in p, uniform on this compact sphere (x log^2 x is bounded on [0,1]), yields

    E_in,p(v)^(1/p)=1-epsilon H(v)+O(epsilon^2).

The maximizers defining D_p approach the face K, by compactness and uniform convergence. Lower-testing a maximizer of H on K and upper-bounding -L(v) by rho gives

    D_p=rho(1+epsilon H_*+o(epsilon)).                         (3)

For clarity, K is convex: at the average of two of its points, -L=rho forces T>=1, while convexity gives T<=1. Equality in the triangle inequality for T holds separately on every edge; no edge gradient can have opposite strictly nonzero signs in two vectors of K. Thus the map v -> (A_e) is affine on K and injective (zero-mean normalization and induced connectivity determine v from its signed gradients). Strict concavity of Shannon entropy on probability vectors then proves uniqueness of v_*.

Set v=h/T(h). The near-equality 1-eta=o(epsilon), equation (3), and the uniform expansion of the internal p-norm give

    -L(v) = rho[1+epsilon(H_*-H(v))+o(epsilon)] <= rho.

Every subsequential limit of v belongs to K; the last inequality forces its entropy to be H_*. Uniqueness implies v->v_*. Finally T(h)/u->1 by uniform convergence on T=1, u/t_p->1, and (3) gives t_p=rho^(1/epsilon) exp(H_*+o(1)). Substitution in (2) proves both exact formulas.

## 4. Global selection

For an optimal cut of size k,

    R_p(S)=(lambda_1/2)[((n-k)/n)^epsilon+(k/n)^epsilon].

As epsilon decreases to zero its first derivative at zero is (lambda_1/2)log(k(n-k)/n^2). Thus a strictly better balance gives a difference of order epsilon, which dominates every exponentially small local gain. Among optimal cuts tied in balance, R_p is identical and the boundary sizes B are equal. The local expansion now selects strictly larger rho exponentially, and among tied positive rho strictly larger H_* by the prefactor. When all best cuts have rho=0 their branches are exact. Automorphisms and sign reversal preserve the quotient and map the small balls (use a fixed common sufficiently small Euclidean radius), so tied branches in a single symmetry orbit all attain the global maximum once any one does. This proves the claimed finite selection theorem.

## 5. All path increments and the exact number of branches near p=1

For the path on n vertices let d_j=y_{j+1}-y_j for an increasing extremizer. The sorting and strictness argument in the reflection manuscript ensures that all extremizers can be made increasing by sign, and d_j>0. The optimal cut directions at p=1 are precisely central prefix/suffix cuts: a path cut with boundary >=2 cannot tie the best one-edge cut, since its balance is at most floor(n^2/4) and its boundary is larger. Among one-edge cuts, the best index k maximizes k(n-k).

It follows that for p>1 sufficiently close to 1 there is exactly ONE increasing normalized extremizer when n is even, and exactly TWO when n is odd (n>=3), exchanged by signed reflection. In the odd case both central cuts are related by this symmetry. Normalize d_k=1 on the branch tending to the central cut at edge k. For each j!=k put

    r_j=j/k if j<k, and r_j=(n-j)/(n-k) if j>k.

Then, simultaneously for every such j,

    d_j = r_j^(1/epsilon)(1+o(1)),
    lambda_p = k((n-k)/n)^p + (n-k)(k/n)^p
             + epsilon [k((n-k)/n)^p+(n-k)(k/n)^p]
               sum_{j!=k} r_j^(p/epsilon) (1+o(1)).

The second formula is a leading gain statement (the relative o(1) applies to the gain, not the baseline). For n=2 it is exact with empty gain sum.

Proof: with T_{ij}=1_{i>j}-(n-j)/n and y=T d, stationarity in every increment reads

    lambda_p d_j^epsilon = A_j(p,d)
      := sum_i T_{ij} sign(y_i)|y_i|^epsilon.

At d=e_k a direct sum over the two vertex levels gives A_k=F_p(T e_k), and A_j/A_k=r_j EXACTLY for every p. As the optimal d approaches e_k and all vertex values stay away from zero, d_j^epsilon tends to r_j<1. Consequently delta=sum_{j!=k}d_j is exponentially small. Smoothness at the nonzero cut coordinates and the energy denominator 1+sum d_j^p give lambda_p=F_p(T e_k)+O(delta), A_j(p,d)=A_j(p,e_k)+O(delta). Hence d_j^epsilon=r_j(1+O(delta)), and exponentiation gives d_j=r_j^(1/epsilon)(1+O(delta/epsilon)). Taylor expansion of the numerator at e_k gives F_p(Td)=F_p(T e_k)+p sum_{j!=k}A_j(p,e_k)d_j+O(delta^2). From stationarity d_j^p=r_j d_j(1+O(delta)), so subtracting the baseline times the denominator leaves epsilon F_p(T e_k) sum r_j d_j(1+o(1)); here delta/epsilon->0. Dividing by 1+o(1) proves the stated formula. This refines the general-graph leading profile, giving each smaller increment as well.

## 6. Sharp large-p law on paths

For fixed n>=4 set ell=n-1 and r=(ell-2)/ell. Normalize the unique increasing p>=2 extremizer by d_1=d_{n-1}=1. Then

    d_j = 1+r^(p-1)/(p-1)(1+o(1))  for 2<=j<=n-2,
    lambda_p = (ell/2)^(p-1) [1+r^p(1+o(1))].

For n=2 or 3 the uniform increments are exactly optimal for p>=2, with lambda_p=(ell/2)^(p-1).

Indeed the reflection theorem gives d_j=d_{n-j}. Normalize initially by max d_j=1: uniform convergence of the p-norm quotient to the infinity-norm quotient on this compact set, whose antisymmetric numerator maximum is (sum d_j)/2, forces d->all ones, the unique maximizer at infinity. Normalize instead by d_1=1. Write Y=(sum d_j)/2 for the maximum absolute vertex value. Stationarity, using antisymmetry of sign(y_i)|y_i|^(p-1), gives lambda_p=Y^(p-1) and

    d_j^(p-1)=sum_{i=1}^{min(j,n-j)} (|y_i|/Y)^(p-1).

Here the first summand equals 1. For i>=2 in this sum the limiting ratios are (n+1-2i)/(n-1), positive and at most r<1. Initially the displayed equation bounds every d_j-1 by O((r')^(p-1)/(p-1)) for any fixed r<r'<1. Hence the vertex ratios differ from their limits by O((r')^(p-1)/(p-1)); raising to the (p-1) power changes their relative values by 1+o(1). For interior j the i=2 term dominates every subsequent term, giving the increment formula. Thus Y=(ell/2)[1+((ell-2)/ell) r^(p-1)/(p-1)(1+o(1))]; raise to p-1 and use ((ell-2)/ell)r^(p-1)=r^p. This proves the large-p gain law.

## Status

The general-graph optimal-cut selection theorem, entropy prefactor, local branch uniqueness and path endpoint expansions are exact analytic claims for fixed finite graphs/order. They do not purport to settle the intermediate subquadratic path problem. No numerical inference or unverified computational lemma is used.
