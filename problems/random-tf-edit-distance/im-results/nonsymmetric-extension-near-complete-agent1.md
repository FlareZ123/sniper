# Fig. 2 in nearly complete graphs: exact complement optimization and degree-mark limits

Agent 1, 2026-11-30. Companion candidate theorem to the [dense degree-cloud crossover](nonsymmetric-extension-dense-agent1.md). All proofs below concern the same ordered non-induced extension with edges iu, ju, jv, uv and distinct i,j,u,v. In the complement graph H, denote its edge probability by e=1-p, its mean degree by mu=(n-1)e, and its maximum degree by Delta. Set m=n-2 and B=m(m-1)-2|E(H)|. The main results are:

* For every H satisfying 5 Delta^2+6 Delta<m, the maximizing root pair minimizes an explicit integer weighted complement-degree deficit. If H has an isolated edge then the maximum is B+2 exactly; otherwise if it has at least two isolated vertices it is B exactly.
* In H~G(n,e), mu=O(log n), mu/log n>=1-o(1), with high probability the minimum deficit is exactly 2d_(1)+d_(2) (the two smallest complement degrees with multiplicity). At mu/log n->c>1 there is a lattice Poisson degree cloud, with a second, independent Gaussian neighborhood-mark scale resolving ties between minimizing root pairs.
* For mu/log n->infinity and e log n->0, the entire upper process is the directed unmarked Poisson degree cloud, without the earlier n e^2 >> log^3 n restriction. An exact lower-binomial saddlepoint centering covers mu merely superlogarithmic.
* For mu below the isolated-vertex threshold, the exact maximum has a separate isolated-edge window at mu=(log n+log log n+t)/2, with Bernoulli increment 2 of limiting probability 1-exp(-exp(-t)/4).

## 1. Deterministic expansion

For an ordered pair i,j let A=N_H(i) minus {j}, D0=N_H(j) minus {i}, and write a=|A|, b=|D0|, J=|A intersect D0|, h=1_{ij in H}. Let U be the exterior vertex set, C=U minus (A union D0), D=U minus D0. The extension count X_ij is the number of ordered distinct u in C,v in D with uv absent in H. Let R be the number of ordered H-edges uv in U which do NOT satisfy u in C,v in D. Define

    K_ij = a+2b-J = d_i+2d_j-3h-J.

Then exactly

    X_ij = B - m K_ij
             + (a+b-J)(1+b) + 2(d_i+d_j-h) + R.         (1)

Indeed C is a subset of D, so there are |C|(|D|-1) candidate ordered pairs, of which 2|E(H[U])|-R are forbidden. Substitute |C|=m-a-b+J, |D|=m-b and |E(H[U])|=|E(H)|-d_i-d_j+h. All three correction terms are nonnegative. Moreover R is at most (a+b-J)Delta+b Delta, since a forbidden oriented edge must have its first endpoint in A union D0 or its second in D0. Consequently the total correction lies in [0,5 Delta^2+6 Delta].

If this upper bound is strictly less than m, every pair of smaller integer K has strictly larger X than every pair of larger K. In particular the maximizers must minimize K. Since J<=min(a,b), K>=a+b>=0. Equality means a=b=0, i.e. either two isolated vertices, or the endpoints of an isolated edge. In this case (1) gives X=B+2h exactly. Thus an isolated edge beats any two isolated vertices by exactly two extensions. If there are no isolated edges but there are at least two isolated vertices, the maximum is B.

There is also an exact second-order formula. If i,j are nonadjacent in H, their neighborhoods are disjoint, and no H-edge joins any two vertices of their combined neighborhoods, then

    X_ij=B-m(a+2b)+3(a+b)+b(a+b)+M_i+2M_j,           (2)
    M_i=sum_{w in N_H(i)}(d_w-1).

Indeed the two exclusion conditions for R count disjoint sets of oriented edges under the no-neighborhood-edge hypothesis; each relevant neighbor loses just its own root in passing to U. The accompanying [integer checker](check-near-complete-agent1.py) exhaustively verifies (1), (2), the bounds and the K=0 identity for all labelled n=4,5,6 complement graphs, and checks the nonvacuous ranking condition on three 30-vertex cases. Proofs do not depend on enumeration.

## 2. The exact isolated-edge and isolated-vertex regimes

For mu=O(log n), binomial Chernoff and a union bound give Delta=O(log n) with high probability, so the strict ranking condition holds. Let I_0 and I_2 denote the numbers of isolated vertices and isolated edge components of H. Their means are

    E I_0 = n(1-e)^(n-1),
    E I_2 = binom(n,2)e(1-e)^(2n-4).

If the respective means tend to a finite lambda, the counts converge to Poisson(lambda); if the means diverge, their ratios to the means tend to one in probability. For I_0, joint isolation probabilities for k distinct vertices differ from the product by (1-e)^(-binom(k,2)). For I_2, overlapping proposed components are impossible, while for k disjoint proposed edges the product correction is (1-e)^(-4 binom(k,2)); the fraction of disjoint k-tuples of pairs tends to one. Thus factorial moments establish the finite-mean assertion and the second moment establishes concentration in the divergent case. Zero means give absence by Markov.

Whenever E I_0->infinity, the exact equality

    max X = B + 2*1_{I_2>0}                              (3)

holds with probability tending to one. In particular this covers mu/log n bounded above by a constant less than one. The nontrivial isolated-edge window is mu=(log n+log log n+t+o(1))/2, where E I_2->exp(-t)/4 and E I_0->infinity. Hence max X-B converges to twice a Bernoulli of parameter 1-exp(-exp(-t)/4). In the much sparser complement regime n mu->lambda finite, the same formula gives the Bernoulli parameter 1-exp(-lambda/2); all other finite or diverging isolated-edge means are covered directly by (3). This tiny exact correction is lost in a leading-order approximation.

## 3. Weighted two-minimum-degree theorem at the logarithmic boundary

Assume mu=O(log n) and mu/log n>=1-o(1). Let d_(1)<=d_(2) be the two smallest full H-degrees, counting distinct vertices. Then with high probability

    min_{i!=j} K_ij = d_(2)+2d_(1).                       (4)

Furthermore every minimizing pair has d_j=d_(1), d_i=d_(2), is nonadjacent in H, and has disjoint neighborhoods whose union is an independent set in H. In particular (2) applies to all maximizing pairs.

Here are uniform probabilistic details, including when the minimum degree grows slowly or remains bounded. Write L=log n, F(k)=P(Bin(n-1,e)<=k), and take the least integer k_n>=0 with nF(k_n)>=exp(sqrt(L)). It exists with k_n=O(L), since mu=O(L). If k_n=0 then nF(k_n)=n^{o(1)} by the lower assumption on mu. Otherwise the binomial mass ratio P(D=s+1)/P(D=s)<=O(L) for s>=0, so nF(k_n)=n^{o(1)} in either case; the same holds at k_n+5. The number of vertices with degree <=k_n diverges in probability: conditional on the single edge between two tested vertices their exterior degrees are independent, and the joint lower-tail probability is at most F(k_n)^2/(1-e)^2. Thus the second moment gives d_(2)<=k_n with high probability.

Every exterior common-neighbor count J has law Bin(n-2,e^2); a union bound using its third factorial moment gives max J<=2 with high probability, since n^2*(n e^2)^3=O(L^6/n). Therefore if K_ij<=d_(2)+2d_(1), then d_i+2d_j<=d_(2)+2d_(1)+5. For either vertex to exceed d_(2)+5 contradicts this inequality, so both belong to the deterministic low-degree pool d<=k_n+5.

With high probability no two distinct vertices in this pool are adjacent or share an H-neighbor. For adjacency the expected number is at most O(n^2 e F(k_n+5)^2)=e n^{o(1)}=o(1); for a shared neighbor it is at most O(n^3 e^2 F(k_n+5)^2)=n e^2 n^{o(1)}=o(1). To see these bounds, prescribe the edges witnessing the event, discard all degree contributions internal to the two or three specified vertices, and use independent exterior degrees. Their lower-tail probabilities are at most F(k_n+5)/(1-e)^s for fixed s, by conditioning the discarded Bernoulli variables to vanish. The same argument shows the union of neighborhoods of all low-pool vertices has no internal edge: a triangle involving one low root has expected count O(n^3 e^3 F(k_n+5))=o(1); a length-three path between distinct low roots has expected count O(n^4 e^3 F(k_n+5)^2)=o(1). The preceding adjacency and shared-neighbor exclusions handle coincidences of vertices in those witnesses.

Thus for any competitive pair h=J=0, so K=d_i+2d_j. The least possible weighted sum over distinct vertices is precisely (4), and it is attained by the pair of two smallest degrees with the smaller one in the second role. Any equality pair must have these respective degree values (if the minima are equal, both take that common value). This proves the claim and the exact fine formula.

The same reasoning, or conditional factorial moments, gives a concise degree-threshold law for all such logarithmic sequences. For an arbitrary integer k=k(n), if nF(k)->lambda in [0,infinity), the count of degrees <=k converges to Poisson(lambda). Indeed for any fixed k0 tested vertices, with probability 1-o(1) all internal edges are absent, their exterior lower-tail probabilities differ from F(k) by a factor 1+O_{k0}(e), and nonempty internal configurations contribute at most O(e F(k)^k0). If nF(k)->infinity, the second moment gives divergence. Joint finite-window degree count limits follow by the same argument for disjoint degree intervals whose total expected size remains bounded (nonempty internal configurations bounded by the appropriate largest lower tail). The min and second min are therefore determined by these counts even when mu/log n->1 without a simple universal normalization.

For example, if mu=L+k log L+t+o(1) for fixed integer k>=0, degrees below k vanish with high probability, the number P of degree-k vertices tends to Poisson(exp(-t)/k!), and degree-(k+1) vertices diverge in probability. In (4) the deficit equals 3k for P>=2, 3k+1 for P=1, and 3k+3 for P=0, with probability tending to one in this distributional statement. By (1) the difference between max X and B-m times this deficit is O(L^2)=o(m). For k=0 this includes the isolated-vertex critical window.

## 4. Lattice degree cloud and finer Gaussian tie-breaking at mu/L->c>1

Let t in (0,1) solve c(1-t+t log t)=1, theta=log t. Let b_n be a real solution near t mu of

    n exp[-mu+b_n-b_n log(b_n/mu)] / sqrt(2 pi b_n) = 1.

Existence follows by testing b_n=(t plus/minus a small constant)mu and monotonicity there; b_n/mu->t. Along a subsequence with fractional part {b_n}->xi in [0,1], the counts of degrees floor(b_n)+l, l integer, converge jointly on any finite level set to independent Poisson with mean exp[-theta(l-xi)]. Indeed the binomial masses at k=O(L) are (1+o(1)) times Poisson(mu) masses uniformly (Stirling or expansion with O(L^2/n) error). Shifting k by bounded integers gives the factor t^{-l+xi}. The finite-root factorial proof of Section 3 applies, as internal configurations shift these levels by at most a bounded integer and their mass ratios are bounded. The degree cloud extends to its minimum since the lower tail levels sum geometrically: the ratio of downward adjacent masses near and below b_n is at most (1+t)/2<1 for large n. The second minimum is tight above, since means tend to infinity as l->infinity. Write L_1<=L_2 for the first two vertices' levels in the limiting lattice cloud, with multiplicity.

By (1),(4), the maximum with its graph-dependent center satisfies

    (max X - B + 3 m b_n)/m
        -> -2(L_1-xi)-(L_2-xi).

In fact the upper point process of the left normalization for all ordered pairs converges to the directed cloud of scores -(l_i-xi)-2(l_j-xi), i!=j, preserving endpoint incidence. To justify the full upper process, first bound the minimum below by a fixed level; any pair with bounded-below score must then have both degrees within a fixed upper level because h and J contribute at most five. The finite-window cloud contains all such vertices with high probability and has no adjacency or shared-neighbor corrections. The O(L^2) error of (1) is o(m), uniformly. The limiting process is locally finite, and convergence is understood at continuity thresholds of the lattice-valued process.

There is a finer tie-breaking scale. Mark each vertex r of the lattice cloud by an independent G_r~N(0,t), independently of the levels. These marks arise from

    G_r^(n)=(M_r-mu d_r)/mu.

For a fixed tuple of tested roots with specified levels in a compact window, condition on no internal edges and on their exterior degrees. Their neighborhood sets are independent uniform subsets of sizes O(L). The probability of an intersection is O(L^2/n), and the probability of any internal edge of their combined neighborhoods is O(e L^2)=o(1). Conditional on the disjoint neighborhoods and no internal edges of their union, the remaining incident H-edges from each neighbor to outside the roots and union are independent Bernoulli(e). Each M_r is thus a binomial of length d_r*(n-k0-sum d_r) and parameter e; its mean differs from mu d_r by O(L^3/n), and its variance divided by mu^2 tends to t. The joint centered CLT follows, with independence across roots. Nonempty root-internal configurations contribute negligibly as before. Mixed factorial moments with mark rectangles prove the independently Gaussian-marked degree cloud on finite windows. Tight minimum and second minimum levels transfer the optimizing marks by finite-window convergence (the Gaussian marks have no ties almost surely).

Set A_n=d_(2), B_n=d_(1), K*=A_n+2B_n. From (2) the exact tie-breaking residual is

    F_n = [max X - (B-m K*+3(A_n+B_n)+B_n(A_n+B_n)+mu K*)]/mu.

Jointly with the two minimum levels, F_n converges to the maximum of G_i+2G_j over distinct cloud vertices with l_i=L_2, l_j=L_1. If the lowest level has a unique vertex, choose it as j and the largest mark among second-level vertices as i. If it has at least two vertices, take the largest and second-largest marks of that lowest level, placing the largest in role j. This describes the limiting law of the fine correction explicitly in terms of independent Poisson level counts and Gaussian marks. The normalization uses the observed total complement edge count B; that global fluctuation can be larger than the fine scale and is deliberately removed exactly.

## 5. Superlogarithmic degree cloud without a rare-intersection threshold

Assume mu/L->infinity and e L->0, with no assumption on n e^2. For the binomial D~Bin(N,e), N=n-1, define the rate and derivative

    I(k)=k log(k/mu)+(N-k)log((N-k)/(N-mu)),
    theta(k)=log[k(1-e)/(e(N-k))].

Choose real b_n<mu near mu-sqrt(2 mu(1-e)L) solving

    n exp(-I(b_n)) /
      [(1-exp(theta(b_n))) sqrt(2 pi b_n(1-b_n/N))] = 1,

and set a_n=-1/theta(b_n). The rate at mu-c sqrt(mu L) is (c^2/2+o(1))L, and the prefactor is of order 1/sqrt(L), giving existence with b_n=mu-(sqrt(2)+o(1))sqrt(mu L), a_n~sqrt(mu/(2L))->infinity. The lower-tail version of the exact binomial tilting argument in the [logarithmic sparse note](nonsymmetric-extension-logarithmic-agent1.md) gives uniformly on bounded x

    n P(D<=b_n-a_n x) -> exp(-x).

Specifically tilt to integer mean k, reverse-sum the tilted masses with geometric weights exp(theta(k)j), use Stirling at the mean and local mass ratio 1+o(1) on j=O(1/|theta|); Taylor error O(a_n^2/mu)=O(1/L). Bounded rounding and endpoint degree shifts are negligible. Thus the degree process z_i^(n)=(b_n-d_i)/a_n converges to PPP(exp(-z) dz), by conditional factorial moments of any fixed tuple of vertices, with independent exterior degrees given internal edges. Uniform bounded-window relative tail convergence handles the finite endpoint shifts. The limiting z_1>z_2 are its two largest points.

Let a=p^2 sqrt(p e) be the singleton coefficient from the [dense note](nonsymmetric-extension-dense-agent1.md) (not the saddle scale a_n), and set A=p m^(3/2) a/sqrt(mu(1-e)). Then A~m. Define normalized scores

    Y_ij = [X_ij-p^4 m^2-3A(mu-b_n)]/(A a_n).

The entire upper directed process converges to scores z_i+2z_j, i!=j, on the Poisson degree cloud, and in particular max Y_ij -> z_2+2z_1.

Proof splits into two ranges; every subsequence has a further subsequence in one of them.

(i) mu=O(L^3). Chernoff gives Delta=O(mu); the same third-factorial-moment union bound as above now gives max J<=2 since n^2*(n e^2)^3=O(L^18/n). Formula (1) yields uniformly

    X_ij=B-m(d_i+2d_j)+O(mu^2+m).

As a_n->infinity the uniform error is o(m a_n). Also 2|E(H)|=n mu+O_P(sqrt(n mu)), and sqrt(n mu)=o(m a_n). By Taylor expansion in e=O(L^3/n),

    p^4m^2+3A(mu-b_n) = m(m-1)-n mu-3m b_n+O(n+mu^2).

For instance A=p^3 m sqrt(m/(n-1))=m(1+O(e+1/n)), while p^4m^2=m^2-4m^2 e+O(m^2 e^2). The error is again o(m a_n). Hence Y_ij=z_i^(n)+2z_j^(n)+o_P(1) uniformly. This transfers the full upper cloud by capping the largest degree score and excluding pairs with either score far below zero.

(ii) mu/L^3->infinity. Here the unmarked lambda=0 argument of the [dense note](nonsymmetric-extension-dense-agent1.md) applies with the weaker hypothesis mu>>L^3, rather than n e^2>>L^3. For clarity, its required ingredients are as follows. The one-dimensional degree Gaussian moderate-tail expansion uses third moments O(e^-1/2) and hence error O(L^(3/2)/sqrt(mu))=o(1); the degree bin bound nP(-l-1<=u(D_i-u)<=-l)<=K exp(l) follows by Mills ratios for l<L and trivially for l>=L, where D_i=(mu-d_i)/sqrt(mu p), u=B(n) is the usual Gaussian maximum center. The dense uniform projection error O_P(n sqrt(e L)+L+n e L+n) is o_P(n^(3/2)sqrt(e)/sqrt(L)) under mu>>L^3. The normalized score is Z_i+2Z_j+gamma P_ij+o_P(1), Z_i=u(D_i-u), gamma=u sqrt(e/p)->0, with P the standardized pair product. Conditional on both exterior degrees, the rare intersection J is hypergeometric, with mean k_i k_j/m, variance <=O(n e^2), whether or not n e^2 diverges. Thus E(P|degrees)=O(L/sqrt(n)), Var(P|degrees)<=O(1), uniformly on |D|<=Cu. Its centered gamma-scaled Bernstein bound is exp[-t^2/(2(K gamma^2+C u t/sqrt(mu)))]. For t=O(L), u t/sqrt(mu)=o(1), so it is at most exp(-c t^2) for an absolute c>0. This controls the lower-degree pair bins after multiplying their probabilities by n^2, bounded by K exp(l+k), exactly as in the earlier dense proof. In finite degree windows gamma P vanishes by conditional Chebyshev. Thus the full unmarked degree cloud follows. No Gaussian approximation of the rare intersection itself is needed. Finally the exact lower saddlepoint and Gaussian centers match to extreme-value accuracy: b_n=mu-sqrt(mu p)u+o(sqrt(mu p)/u), a_n~sqrt(mu p)/u, by the Gaussian relative tail and rate derivative. This gives the stated Y normalization.

This completes the dense endpoint classification for all superlogarithmic mu: if eL tends to a positive finite constant or infinity, then n e^2>>L^3 automatically and the earlier Gaussian-marked or Cox theorem applies; if eL->0 the present theorem covers every mu>>L. Logarithmic and smaller mu are covered by the exact integer deficit, lattice degree and isolated-component results above. The new theorems are candidates awaiting independent review; they do not change the verified original problem count.
