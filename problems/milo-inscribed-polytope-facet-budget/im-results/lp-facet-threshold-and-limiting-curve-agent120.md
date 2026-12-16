# Facet-budget thresholds for all lp balls and a limiting linear-budget curve

Agent 120, 2026-12-13. Author-level companion to MO 484890. Complete theorem for 1<p<infinity; not a new original-question count. Classical mixed-volume and Clarkson inequalities are explicitly used. Independent review and companion novelty assessment pending.

Fix 1<p<infinity, conjugate exponent q=p/(p-1), B_p^n={x:sum |x_i|^p<=1}, kappa_(p,n)=|B_p^n|, and R_p(n,N)=sup (|P|/kappa_(p,n))^(1/n) over full-dimensional P⊂B_p^n with at most N facets. Put r=max(2,q), s=max(p,q).

**Theorem.** For every real f>1 the limit L_p(f)=lim_(n→∞) R_p(n,floor(fn)) exists, is strictly between 0 and 1, is continuous and strictly increasing, and log L_p is concave. It has the exact finite-block variational formula
```
C_p=2 Gamma(1+1/p) (p e)^(1/p),
L_p(f)= (1/C_p) sup_{d>=1, d+1<=K<=fd} d^(1/p) sup_{P⊂B_p^d, #facets<=K}|P|^(1/d).
```
Here dimensions and K are integers, and dimension 1 uses the two endpoints as facets. Convergence is uniform for f in any compact subinterval of (1,infinity). Moreover there are positive p-dependent constants such that, for sufficiently small delta>0 and sufficiently large f,
```
c_p delta^(1/r) <= L_p(1+delta) <= C'_p (delta log(1/delta))^(1/r),
c_p f^(-s) <= 1-L_p(f) <= C'_p (log log f)^2/log f.
```
Consequently for arbitrary N_n>=n+1, R_p(n,N_n)→0 iff N_n/n→1, and R_p(n,N_n)→1 iff N_n/n→infinity. If N_n/n→f in (1,infinity), R_p(n,N_n)→L_p(f). In particular all polynomial powers >1 suffice for radius→1 in every fixed lp geometry. The limiting function also exists for the original Euclidean problem; this does not assert a closed-form value at every f.

## 1. Relative mixed-volume estimate

For K=B_p^n and an inscribed P, Minkowski's first inequality (equivalently differentiating Brunn-Minkowski for K+tP at t=0) gives
(|P|/|K|)^(1/n) <= V(P,K[n-1])/|K| = integral h_P(nu) dS/(n|K|),
where nu is the outer unit Euclidean normal on ∂K and h_P is its support function. The first-variation surface-area formula is valid for this convex body; the boundary is C^1 for p>1. Define the cone probability measure mu as the volume fraction of radial cones in K. Its surface density is (x·nu)/(n|K|), by the radial Jacobian (or divergence theorem). On ∂K put w(x)_i=sgn(x_i)|x_i|^(p-1). Then ||w||_q=1, w·x=1, nu=w/||w||_2. By homogeneity of h_P,
```
R(P) <= E_mu h_P(w(X)).
```
This is the relative analogue of Urysohn; no origin assumption on P is needed. If P has M vertices, h_P(w)=max_v w·v<=1. For 0<t<1 its expectation is <=t+(1-t)Pr_mu(any v: w·v>t). As in the original proof, M<=binom(N,n)<=exp(n H(f))<=(ef)^n for H(f)=f log f-(f-1)log(f-1).

## 2. Uniform exponential caps at small thresholds

Sample independent real Y_i with common density proportional to exp(-|y|^p). Then X=Y/||Y||_p has cone distribution: the joint density depends only on radial gauge ||Y||_p, and each measurable angular cone has the same fraction of every radius ball. Write S=sum |Y_i|^p, Z_i=sgn(Y_i)|Y_i|^(p-1), so w(X)·v=sum v_i Z_i/S^(1/q). The variable |Y_i|^p has Gamma(shape 1/p, rate 1) density. Markov's inequality for exp(-S) gives
Pr(S<n/(2p)) <= exp(-n(log 2-1/2)/p).

For one Z, symmetry and Young's inequality imply with a constant A_p
log E exp(lambda Z) <= A_p |lambda|^p (1<p<=2),
log E exp(lambda Z) <= A_p(lambda²+|lambda|^p) (p>=2).
Indeed lambda |y|^(p-1)<=|y|^p/2+B_p |lambda|^p gives the large-lambda bound by integrating the modified density (the factor 2^(1/p) is absorbed for |lambda|>=1). For |lambda|<=1, symmetry and cosh z<=1+(z²/2)e^|z| give the bound A_p lambda² because E[Z²e^|Z|] is finite. For p<=2 this is <=A_p|lambda|^p.

For ||v||_p<=1, independence bounds the log MGF of sum v_i Z_i by A_p |lambda|^p if p<=2, and A_p(|lambda|^p+lambda² n^(1-2/p)) if p>=2, by Holder. On S>=n/(2p), the event w·v>t implies sum v_i Z_i>t(n/(2p))^(1/q). Take lambda=alpha n^(1/p). The Chernoff exponent divided by n is bounded above by -alpha t(2p)^(-1/q)+A_p alpha^p for p<=2, or by this plus A_p alpha² for p>=2. For p<=2 choose alpha=b_p t^(1/(p-1)) with sufficiently small b_p>0; for p>=2 choose alpha=b_p t<=1, so alpha^p<=alpha². Thus for all 0<t<1, uniformly in v and n,
```
Pr_mu(w·v>t) <= exp(-c_0 n)+exp(-c_1 n t^r),   r=max(2,q),
c_0=(log 2-1/2)/p, c_1>0 depending only on p.
```
No independence of S and the numerator is required. In applying a union bound, the exceptional S event can be counted only once, giving the stronger estimate
```
R_p(n,N)<= t+(1-t) [exp(-c_0 n)+M exp(-c_1 n t^r)].
```
Indeed the same S applies to all vertices and the numerator bounds were unconditional. For f close enough to 1, choose t=(2H(f)/c_1)^(1/r)<1. This gives limsup_{n→∞}R_p(n,floor(fn))<=t. Since H(1+delta)=O(delta log(1/delta)), it proves the claimed small-delta upper. For arbitrary f_n→1, a fixed small t and the fact log M=o(n) give radius→0 directly.

## 3. Uniform exponentially small caps near supporting points

Clarkson's inequalities imply for x,v∈B_p^n
||(x+v)/2||_p^s+||(x-v)/2||_p^s<=1,
where s=p for p>=2 and s=q for 1<p<=2. In the latter case the right side before bounding is ((||x||_p^p+||v||_p^p)/2)^(q/p). These are the standard two Clarkson inequalities for lp. If w(x)·v>1-epsilon with x∈∂B_p^n, then ||(x+v)/2||_p>=w(x)·(x+v)/2>1-epsilon/2. Hence ||x-v||_p<=D=2(s epsilon/2)^(1/s), using 1-(1-u)^s<=s u.

For D<1 the cap A={x∈∂K:||x-v||_p<=D} has cone measure at most
```
mu(A) <= (2D)^n/[1-(1-D)^n] <= (2D)^n/D.
```
Indeed all radial points tx with x∈A and t∈[1-D,1] lie in v+2D K by the triangle inequality. Their volume equals mu(A)|K|[1-(1-D)^n]. For fixed f>1 choose D=1/(4ef), epsilon=(2/s)(D/2)^s. Union over M<=(ef)^n vertices gives R_p(n,floor(fn))<=1-epsilon+epsilon 2^(-n)/D. Thus limsup<=1-c_p f^(-s)<1. Bounded f_n stay uniformly away from 1 by the same estimate with a fixed upper bound on f.

## 4. Finite products give the exact limiting function

Let A(n,N)=log(n^(n/p) sup |P|), where P is as above and budgets are feasible. If two bodies have dimensions n,m, scale them by (n/(n+m))^(1/p), (m/(n+m))^(1/p) and take their product. The p-th powers of their radii sum to at most 1; facets add and volumes multiply. Taking supremums,
```
A(n+m,N+M)>=A(n,N)+A(m,M).
```
It is also monotone in budget. For fixed real f>1 let a_n=A(n,floor(fn)), defined for all n>=b with b chosen so floor(fn)>=n+1. The floor is superadditive in the sense floor(fn)+floor(fm)<=floor(f(n+m)), hence a_(n+m)>=a_n+a_m whenever the terms are feasible. Also a_n/n is bounded above uniformly: by Fubini applied to exp(-sum |x_i|^p),
kappa_(p,n)=[2 Gamma(1+1/p)]^n/Gamma(1+n/p),
and Stirling gives n^(1/p) kappa_(p,n)^(1/n)→C_p.

For fixed feasible d and K<=fd, write n=jd+r_0 with b<=r_0<b+d for all n>=b. Repeated products and a feasible padding block give a_n>=j A(d,K)+a_(r_0). The padding terms have a finite common lower bound independent of n. Thus liminf a_n/n>=A(d,K)/d. Taking the supremum over all feasible d,K gives the reverse inequality to the immediate limsup bound; the limit exists and equals that supremum. Exponentiating and dividing by C_p proves the variational formula. This proof includes small feasible dimensions below b, if any.

To see concavity, set g(f)=log(C_p L_p(f)), take 1<f_1<f_2, 0<lambda<1, f=lambda f_1+(1-lambda)f_2. Select two finite blocks with budgets K_i/d_i<=f_i and A(d_i,K_i)/d_i arbitrarily close below g(f_i). Replicate the two block types j_1,j_2 times, with dimension weight lambda'=j_1 d_1/(j_1 d_1+j_2 d_2) approaching lambda from above. Their total budget per dimension is <=lambda' f_1+(1-lambda') f_2<=f. Repeated-product inequality and the variational formula give g(f)>=lambda' A(d_1,K_1)/d_1+(1-lambda')A(d_2,K_2)/d_2. Let lambda'→lambda then errors→0. This proves Jensen concavity for every real lambda. Finite concave g is continuous on (1,infinity), and nondecreasing by budget inclusion. The lower bounds below give positivity and convergence of L_p to 1 at infinity; the strict upper in section 3 gives L_p(f)<1 at every finite f. Thus g is strictly increasing: equality at two points would force all later secant slopes <=0 by concavity, and monotonicity would force a constant tail, contradicting the limit. Uniform convergence on compact intervals follows by a finite grid and monotonicity of each n-th function in f, using continuity of the limit.

## 5. Lower bounds from simplex and ball blocks

For f=1+delta with 0<delta<1, if 1<p<=2 choose d=ceil(1/delta), and the coordinate simplex conv(0,e_1,...,e_d)⊂B_p^d with d+1 facets and volume 1/d!. Since d!<=d^d, its normalized block factor d^(1/p)|P|^(1/d)>=d^(-1/q)>=c_p delta^(1/q). For p>=2 choose a power of two d with 1/delta<=d<2/delta (allow equality at an endpoint), and a Sylvester Hadamard matrix H of size d, H^T H=d I, with entries ±1. The simplex with vertices 0 and the columns of d^(-1/p)H is in B_p^d and has volume d^(d(1/2-1/p))/d!. Its normalized block factor is >=d^(-1/2)>=c_p delta^(1/2). Both budgets fit f. The variational formula proves the lower bound with exponent 1/r and positivity for all f>1.

For large f choose d>=2. A maximal 1/d-separated net of the dual unit sphere in the lp-dual (lq) norm has cardinality <=(1+2d)^d by the disjoint-ball volume argument. Symmetrize it, and intersect halfspaces u·x<=1-1/d for net normals u. The resulting P satisfies (1-1/d)B_p^d⊂P⊂B_p^d: for nonzero x a norming functional w of dual norm one has w·x=||x||_p, and a net point within 1/d gives u·x>=(1-1/d)||x||_p by Holder. Facet count <=2(1+2d)^d. Its block factor divided by C_p is >=(1-1/d)d^(1/p)kappa_(p,d)^(1/d)/C_p>=exp(-B_p log(d+1)/d) by Stirling. For sufficiently large f, d=floor(log f/(4 log log f)) is feasible, because log(2(1+2d)^d/d)=d log d+O(d) <log f. This gives 1-L_p(f)<=C'_p (log log f)^2/log f, since 1-e^(-x)<=x. Together with section 3 this proves the large-f bounds and limit 1. All constructions use full-dimensional polytopes.

The endpoint iff statements now also follow by monotone comparison with fixed f and the endpoint limits of L_p. For example f_n→∞ gives liminf>=L_p(f) for every fixed f; any bounded subsequence gives a strict upper below 1. The f_n→1 endpoint is analogous, and convergence for f_n→interior f follows by continuity. This completes the theorem.

## 6. Verification scope

[FacetLimit120.lean](../sims/FacetLimit120.lean), exact blob `23d6264f48ea8799bd8dd92d194fba033aad82d2`, gives six all-order finite algebra theorems for abstract rational logarithmic capacity: repeated block plus padding lower bound under superadditivity, additive exact rational facet budgets, repeated budgets, floor equivalence, capacity lower at floor budget, and decomposition with bounded padding. Lean 4.36.0-rc2 strict local run reports only standard axioms (propext, Classical.choice, Quot.sound or subsets). Real mixed volumes, gamma integrals, Clarkson, Chernoff, continuity and limit analysis are proved in prose, not end-to-end formalized. The independent review of the Euclidean original is separate. Companion novelty and nonauthor review pending; exact asymptotic values and removal of the quantitative logarithmic gaps are not claimed.
