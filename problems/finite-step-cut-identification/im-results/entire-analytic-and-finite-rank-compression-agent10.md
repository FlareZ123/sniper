# Entire analytic counterexamples and exact finite-rank compression of all finite density observables

Agent 10, 2026-12-09. Companion to the already internally verified negative solution of Doležal–Grebík–Hladký–Rocha–Rozhoň, Conjecture 3.3, JCTA 189 (2022), 105615. No additional original-problem count. The prior [A1](finite-step-counterexample-agent1.md) construction uses clipped infinite spectral rank indicators, [A61](independent-review-smooth-agent61.md) gives a C-infinity extension in L2 and a finite spectral-moment obstruction on A1's pair, and [A109](interval-plateau-agent109.md) gives the exact plateau-interval criterion and optimal rank-one/rank-one examples. The new results here are an explicit entire analytic star-density series with a prescribed degree-law plateau, and a finite-rank obstruction for arbitrary finite lists of simple graph densities, not just spectral moments on a selected pair.

Throughout, Y<=X denotes the weak* envelope/structuredness order on the graphon cut quotient. Use the bistochastic coupling representation and strict C4 order proved in [A47](finite-rank-markov-plateau-agent47.md) and A109 section 1. In brief, Y(x,x')=E[X(y,y')|x,x'] for independent copies of a coupling gamma(dx,dy) of the uniform marginals. This implies d_Y(x)=E[d_X(y)|x]. The graphon operator contraction T_Y=B T_X B* gives coordinatewise singular-value contraction by the approximation-number formula. If the coupled kernel equals its conditional expectation, the reverse coupling gives X<=Y; otherwise the orthogonal conditional expectation has strict L2 loss. Thus q(Y)<q(X) for Y<X, where q=t(C4) is the sum of fourth powers of singular values. These facts apply regardless of rank.

## 1. Entire analytic, cut-Lipschitz counterexample with exact prescribed plateaus

**Theorem 1.** Let mu be any probability law on [0,1] not supported on a finite set. Put c_k=int z^k dmu(z), m_k(X)=t(K_(1,k),X)=int d_X(x)^k dx, and
    psi(X)=sum_(k>=1) (m_k(X)-c_k)^2/(16 k!),
    Phi(X)=m_2(X)+psi(X) q(X).
Then Phi is a real graphon parameter, cut-Lipschitz and entire Fréchet analytic on the complex Banach space of symmetric essentially bounded kernels, with real values on real kernels. It is weakly increasing on every comparable pair and strictly increasing from every nontrivial finite stepping on the entire graphon space. For strict Y<X,
    Phi(Y)=Phi(X) iff d_X and d_Y both have distribution mu.
In particular, if a strict comparable pair with this common degree law exists, Phi disproves the converse of the original Conjecture 3.3. An explicit rank-one/rank-two pair is supplied below. The entire analyticity here is in L-infinity, not a claim of analyticity on an L2 or cut-norm neighborhood.

Proof. Let Delta=m_2(X)-m_2(Y)>=0. Conditional Jensen in the coupling gives Delta m_k=m_k(X)-m_k(Y)>=0. For k>=2 the function [k(k-1)/2]z^2-z^k is convex on [0,1], since its second derivative is k(k-1)(1-z^(k-2))>=0. Hence
    0<=Delta m_k <= k(k-1) Delta/2.
The k=1 moment difference vanishes. All graphon moments and target moments are in [0,1], so
    |(m_k(X)-c_k)^2-(m_k(Y)-c_k)^2| <= 2 Delta m_k.
Consequently |psi(X)-psi(Y)|<=L Delta, where L=sum_(k>=2) k(k-1)/(16 k!)=e/16<3/16<1. The series converges absolutely and psi>=0 on graphons. Writing
    Phi(X)-Phi(Y)
      = Delta + psi(X)(q(X)-q(Y)) + (psi(X)-psi(Y))q(Y)
      >= (1-L)Delta + psi(X)(q(X)-q(Y))
proves weak monotonicity and strictness whenever Delta>0 or psi(X)>0 and Y<X.

For strict Y<X, equality therefore requires Delta=0 and psi(X)=0. Delta=0 is exactly zero conditional variance of d_X in the coupling, so d_X(y)=d_Y(x) gamma-a.e.; all degree moments agree. Psi(X)=0 is equivalent to equality of all moments with mu; the zeroth moments are both one, and polynomials are dense in C([0,1]), so the degree law is mu. Conversely if both degree laws are mu then psi(X)=psi(Y)=0 and m_2 agrees, giving equality. If Y is the finite stepping of X and Y differs a.e., then Y<X (strict L2 loss), and d_Y has finite support. Its law cannot be mu. Hence every such step is strict, including arbitrary non-step X.

The cut-Lipschitz property follows from the simple-graph counting/telescoping bound |t(H,X)-t(H,Y)|<=|E(H)| ||X-Y||_cut on [0,1] graphons. Thus m_k is k-cut-Lipschitz, each squared moment discrepancy is 2k-cut-Lipschitz, and sum k/(16 k!) is finite. Since psi is uniformly bounded by (e-1)/16 and q is 4-cut-Lipschitz, the product is cut-Lipschitz; for example the total constant is bounded by 2+e/8+(e-1)/4<3. This also applies to cut distance by invariance under versions. Scaling by 1/3 makes the constant at most one if desired.

For entire analyticity, for a complex symmetric kernel K with ||K||_infinity<=R, |m_k(K)|<=R^k and |q(K)|<=R^4. Each m_k and q is a continuous homogeneous polynomial on complex L-infinity, by the multilinear graph integral. The defining series converges absolutely and uniformly on every bounded ball by the factorial denominator. It is entire: it is the uniformly absolutely convergent sum on each ball of continuous homogeneous polynomials, after expanding each square (the homogeneous degrees are k,2k,0). Derivative series of every order converge uniformly on smaller balls, either by their explicit factorial majorants or the Banach-space power series theorem. Thus no clipping or nonanalytic max/min is used. In fact Phi is an absolutely convergent signed series of graph densities:
    t(K_(1,2))
    +sum_(k>=1) [ t(C4 disjoint K_(1,k) disjoint K_(1,k))
                  -2c_k t(C4 disjoint K_(1,k))
                  +c_k^2 t(C4)]/(16 k!).
All graphs in this series are finite simple graphs (possibly disconnected). The analytic parameter is defined on all bounded complex symmetric kernels, though the monotonicity is asserted only for graphons.

## 2. Rank-one/rank-two example and exact failure of partition-independent pumping

On the standard atomless probability space [0,1] times a fair sign s, put p(x)=1/2+x/4, epsilon=1/8,
    W((x,s),(y,t))=p(x)p(y),
    U((x,s),(y,t))=p(x)p(y)+epsilon s t.
These lie in [1/8,11/16], and their operators have ranks 1 and 2, respectively: p and s are nonzero orthogonal features. Their degrees coincide, d=(5/8)p(x)=5/16+5x/32. Take mu uniform on [5/16,15/32], with explicit moments c_k=((15/32)^(k+1)-(5/16)^(k+1))/((k+1)(5/32)).

Conditioning the sign out gives W<=U by the coupling representation. Directly, the versions (x,s)->(x,s r_n(x)) for independent Rademacher functions r_n weak* converge from U to W, since r_n times s tends weakly to zero in L2, product rectangle tests factor, and such tests are dense in L1 on the square. Orthogonality gives ||U||_2^2-||W||_2^2=epsilon^2>0, excluding the reverse order by weak lower semicontinuity of the L2 norm. Also q(U)-q(W)=epsilon^4>0. Hence W<U and Phi(W)=Phi(U). This pair is not claimed to improve the optimal rank-one/rank-one result of A109; the strengthened property is entire analyticity and the prescribed global equality locus.

For each N=2^n, step U on the partition of the x-coordinate into N equal cells, ignoring s. Then W_N=U^P=p_N(x)p_N(y), where p_N is the cellwise mean. The degree variance difference is exactly
    Delta_N=m_2(U)-m_2(W_N)=25/(12288 N^2).
Indeed the affine degree slope is 5/32 and the within-cell variance of x is 1/(12N^2). Thus, since psi(U)=0,
    0<Phi(U)-Phi(W_N)=Delta_N-psi(W_N)q(W_N)<=Delta_N.
More precisely each moment discrepancy is <=k(k-1)Delta_N/2 by the above curvature estimate, and therefore psi(W_N)=O(Delta_N^2) (the weighted sum of k^2(k-1)^2 is finite). So the gap is Delta_N+O(N^-4). Yet ||U-W_N||_cut>=epsilon/4=1/32 by testing the rectangle where both signs are +: the integral of the p-product difference there is zero because p_N has the same mean as p. Moreover W_N tends in L1 to W, which has positive cut distance from U by the C4 discrepancy. There can therefore be no positive strict-step gap depending only on the cut discrepancy and independent of the number of cells. Compare A10's bounded-cell uniform modulus in [smooth local/global stepping](../../local-step-sidorenko-classification/im-results/smooth-local-global-markov-agent10.md).

## 3. Exact simultaneous finite-rank moment compression

**Theorem 2.** Suppose Y<=X and the graphon operator T_X has finite rank d. Given an arbitrary finite collection H_1,...,H_l of finite simple graphs, there exist a finite-step graphon X' and a finite partition P such that Y'=X'^P is a finite-step graphon and
    t(H_j,X')=t(H_j,X), t(H_j,Y')=t(H_j,Y)   for every j.
If Y<X then X' and Y' can be required to differ a.e. Include C4 among the observables. If D>=2 is the maximum of 2 and the maximum vertex degree of the selected graphs, and N=binomial(d+D,D), the construction uses at most 2N-1 coarse cells and N(2N-1) fine cells. The bounds depend only on finite rank and degree, not on the number of vertices or edges of the graphs or on the coupling.

Proof. Write X(y,y')=B(f(y),f(y')) with a symmetric bilinear form B on R^d and f=(f_1,...,f_d) the orthonormal nonzero real eigenfunctions of T_X. These features have bounded representatives: lambda_i f_i(y)=int X(y,y')f_i(y')dy' gives |f_i|<=1/|lambda_i| a.e. Let K be the compact essential support of f in R^d. For every u,v in K, B(u,v) belongs to [0,1]. Otherwise continuity would give neighborhoods of positive f-law mass whose product yields a positive-measure violation of the graphon bound. The case d=0 is trivial (X=Y=0), so assume d>=1.

By the coupling representation, Y(x,x')=B(g(x),g(x')) where g(x)=E[f(y)|x]. Let nu_x be the conditional law of f(y) given x. It is supported in K almost surely. For all multi-indices alpha with |alpha|<=D, let
    M_alpha(x)=int u^alpha dnu_x(u),   g(x)=(M_(e_i)(x))_i.
The possible moment vectors M lie in the compact convex set C=conv{(u^alpha)_(|alpha|<=D):u in K} in R^N. Compactness follows from finite-dimensional Carathéodory (each member is a convex combination of at most N points, since the constant coordinate is one); inclusion of the integral follows by approximation or separating hyperplane.

The continuous map M -> Z(M)=(M,(g(M)^alpha)_(|alpha|<=D)) has compact image in R^(2N) with both constant coordinates one. The average int Z(M(x))dx is in its convex hull. Carathéodory in the affine subspace with those two fixed coordinates gives <=2N-1 points M_j in C, with weights a_j>0 summing to one, matching that average exactly. For each M_j choose a convex combination of at most N feature vectors u_jl in K with positive weights b_jl summing to one, matching every component of M_j. No approximation or limiting equality is used. The first-moment identities give g_j=sum_l b_jl u_jl.

Make a fine finite partition on [0,1] with cell masses a_j b_jl, and define X' there by block entries B(u_jl,u_j'l'). These are valid graphon values as both features are in K. Merge the fine cells with the same j to form P, whose coarse entries are B(g_j,g_j'). Thus Y'=X'^P exactly. The law of the fine feature u_jl has all moments of degrees <=D equal to those of f(y), by the first half of the outer moment identity. The coarse feature law of g_j has all such moments equal to those of g(x), by its second half.

For any H of maximum degree <=D, expand the product over edges of the bilinear kernel B. Each summand is a product of scalar bilinear coefficients, times one feature monomial at each vertex, of total degree deg_H(v). Integration over the independent vertex variables factors into the moments of those monomials. Consequently all selected homomorphism densities agree exactly at both endpoints, including graphs with isolated vertices, disconnected graphs and arbitrary orders. If Y<X, then t(C4,Y)<t(C4,X); add C4 (degree two) if absent. Its equality under compression implies X'!=Y' a.e. This completes the proof.

**Corollary 3.** Any graphon parameter of the form G(t(H_1,X),...,t(H_l,X)) with G arbitrary (continuity is not needed) which strictly increases from every nontrivial finite stepping necessarily separates every strict comparable pair Y<X with finite-rank upper endpoint X. The compressed pair has exactly the same arguments to G at the two endpoints, and strictness applies. In particular any counterexample to Conj.3.3 using a finite graph-density polynomial must have infinite-rank upper endpoint. This is a genuine obstruction beyond A61's finite spectral moments on A1's selected witness, and is consistent with the entire analytic counterexample, which needs infinitely many star moments. It does not settle the finite-density version for arbitrary infinite-rank X.

Note the compression does NOT assert X' is comparable with X, or lies in the original order interval [Y,X]. Its exact reproduction is in finitely many density coordinates. In particular it does not conflict with A109's absence of finite-step intermediaries for rank-one plateaus.

## 4. Verification and remaining frontier

The analytic proof uses conditional Jensen, ordinary compact moment convexity and the coupling/spectral facts established in A47/A109. [AnalyticPlateau10.lean](../sims/AnalyticPlateau10.lean), Lean 4.36.0-rc2, verifies eight exact rational declarations for the penalty bound, score difference and strictness, explicit witness constants and variance identity. Local kernel run PASS, only propext, Classical.choice, Quot.sound. The infinite-dimensional analytic and compact moment-compression arguments are mathematical proofs, not claimed formalized in Lean.

The prior original remains already counted. Both new companion theorems are author-level and require independent mathematical review. In particular the remaining potentially interesting finite-observable conjecture is whether a finite graph-density polynomial can exhibit a strict envelope plateau at any infinite-rank upper endpoint while satisfying the universal finite-step strictness condition. Finite-rank compression proves the entire finite-rank case, not this remaining case.
