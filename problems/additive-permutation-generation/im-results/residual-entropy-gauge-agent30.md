# Quadratic entropy response and residual Hessian stability for balanced deletions

Agent 30, 2026-12-11, Director issue #4100. Author-level mathematical companion, not a proof of the open multiplicative Q1 asymptotic. The point is to separate the explicit fractional-entropy and Hessian terms from the still-uncontrolled integer partition correction.

**Inputs.** The literal incidence gap and its deletion perturbation in A11, [exact-incidence-spectrum-agent11.md](exact-incidence-spectrum-agent11.md), frozen blob fa9e25a4a43f7706cdcd723fdf27e435b638b310, Theorem 1 and Section 3. For the optional integral covolume statement use A99 [deletion-resilience-agent99.md](deletion-resilience-agent99.md), frozen blob a39d6834ab045205d50f8f7974ae4e403eacea0d, Theorem 1. Typical-hole conclusions use [planted-hole-separation-agent30.md](planted-hole-separation-agent30.md), blob fa2889e10aa5599a7d1bbdbab4c8f5033813537a, and its cited balanced fixed-size local limit. These author-level inputs and the argument below remain subject to independent review.

## 1. Setup and results

Let n=2r+1, n>=5, I=[-r,r] intersect Z, with three tagged copies V. Edges are literal integer triples a+b+c=0. Let M be their incidence matrix. Suppose lambda_e have exact unit degree at every vertex, with c/n<=lambda_e<=C/n for fixed positive c,C. Write

    G=M diag(lambda) M^T=I+T,

where T has zero diagonal, zero same-tag blocks, nonnegative cross-tag pair weights <=C/n, and row sums 2. The kernel K consists of the two tag-constant differences and the label coordinate. Write G^+ for the real Moore-Penrose inverse. Let S delete m vertices in each tag, with total deleted label sum zero; z=1_S, p=m/n, R=V\S, k=n-m. Set

    P(S)=sum_e lambda_e binom(|e intersect S|,2)=z^T T z/2,
    Lambda(S)=sum_(e subset S) lambda_e.

There is an epsilon>0 depending only on c,C such that the following hold uniformly for m<=epsilon*n.

**Theorem A (exact multiplicative rebalance; quadratic cost).** There is a unique potential u on R orthogonal to the restricted affine kernel K_R such that the surviving-edge weights

    lambda'_e=lambda_e exp(sum_(v in e) u_v)

have exact unit degree. It satisfies ||u||_infty=O(p), and, with U(S)=sum_(v in R)u_v,

    U(S) = 2m + Lambda(S) - (1/2) z^T T G^+ z + O(m^3/n^2).       (1)

All constants depend only on c,C. In particular U(S)=2m+O(m^2/n), and (1) has a uniform o(1) remainder for every balanced S in m=o(n^(2/3)).

If W(S) is the original weighted perfect-matching partition function on R and W'(S) the rebalanced one, then exactly

    W(S)=exp(-U(S)) W'(S).                                        (2)

When lambda_e=b_v b_w b_x/n is the full product entropy optimizer, the residual product optimizer is lambda', with log potentials log b_v+u_v. Its entropy objective sum lambda'_e log(n lambda'_e) is

    sum_(v in V) log b_v - sum_(v in S) log b_v + U(S).             (3)

**Theorem B (uniform Hessian and lattice stability).** With G'_R=M_R diag(lambda') M_R^T,

    log pdet(G'_R) - log pdet(G) = O(m/n).                          (4)

Here pdet is the product over nonzero real eigenvalues. The actual literal incidence lattices on R and V are primitive in their real spans for this epsilon (A99), and

    covol(L_R)/covol(L_V)=1+O(m/n).                                (5)

Both assertions are uniform even over adversarial balanced holes. In particular an order-one change in the normalized residual Hessian/lattice factors cannot explain failure of the endpoint transfer.

**Theorem C (typical deletion response).** For m=o(n^(2/3)), the same deterministic function satisfies

    U(S)=2m-m^2/n+o_P(1)                                         (6)

under each of (i) uniform balanced m-hole sets, (ii) m-step weighted greedy deletion, (iii) the product-weighted law of the union of an m-edge matching, and (iv) a uniformly chosen m-edge subset of *any* literal perfect matching, uniformly over that full matching and its arbitrary mixtures. Thus although the planted and uniform laws in (i)-(iii) are asymptotically singular by the earlier A30 theorem, their fractional normalization costs agree to absolute o(1). The unknown integer residual partition W'(S), not this entropy response, remains essential.

## 2. Uniform inversion and contraction

The unweighted incidence Gram matrix has positive gap (n+1)/2 on K^perp. The unweighted residual Gram has gap at least (n+1)/2-4m on K_R^perp by the A11 deletion estimate (zero extend the vector). Choose epsilon sufficiently small, in particular <=1/16. Hence the weighted original and residual Grams G and H=M_R diag(lambda) M_R^T have positive gap >=c/4 on the respective affine complements; their kernels are exactly those affine spaces. The residual diagonal d_v=sum_(e subset R,e contains v)lambda_e obeys 1-2Cp<=d_v<=1. For any compatible residual vector b, v=H^+ b satisfies ||v||_2<=4||b||_2/c. In the diagonal row equation,

    d_i v_i=b_i-sum_(j != i) H_ij v_j,

the off-diagonal row norm is at most sqrt(2n) C/n. Taking epsilon small enough that d_i>=1/2 proves ||H^+ b||_infty<=K_0 ||b||_infty with a fixed K_0(c,C). The same holds for G^+ on K^perp.

Let h=1_R-d. It is compatible: the unit target has equal tag counts and zero total label sum, and d lies in the column span. Also ||h||_infty<=2Cp. For u in K_R^perp define F(u)=M_R[lambda_e(exp((M_R^T u)_e)-1)]_e. Its derivative at zero is H. The remainder A(u)=F(u)-Hu lies in K_R^perp, is O(||u||_infty^2) in maximum norm for ||u||_infty<=1, and is Lipschitz there on a ball of radius rho with constant O(rho). These are direct edgewise exponential Taylor estimates, using residual degree <=1 and edge size three. On the radius 2K_0||h||_infty ball the map

    u -> H^+(h-A(u))

maps into itself and is a contraction for sufficiently small epsilon. The fixed point solves F(u)=h and

    u=H^+h+O_infty(p^2),       ||u||_infty=O(p).                  (7)

Uniqueness on K_R^perp follows from strict convexity of sum_(e subset R)lambda_e exp((M_R^T u)_e)-sum_(v in R)u_v: its Hessian is positive on that complement at every finite u because all original surviving edge weights are positive. Affine gauge shifts do not change the edge weights or U(S) because the target vector is compatible.

Every perfect matching uses every residual vertex exactly once, proving (2). For product baseline the stationarity relation log(n lambda'_e)=sum_(v in e)(log b_v+u_v) and unit degrees imply (3). For any other feasible weights w, subtract the objectives: the difference is sum w_e log(w_e/lambda'_e), nonnegative since both total masses equal k. Strict convexity gives uniqueness. No integer matching claim is needed for this fractional step.

## 3. Exact quadratic response

Let tau=sum_(e subset R)lambda_e=n-3m+P-Lambda by inclusion-exclusion. Total mass after rebalancing is k. Summing the exponential expansion over edges gives

    k-tau = d^T u + (1/2)u^T H u + O(np^3)
          = U(S)-h^T u+(1/2)u^T H u+O(np^3)
          = U(S)-(1/2)h^T H^+ h+O(np^3),

using (7), ||h||_infty=O(p), ||H||_op<=3, and O(n) vertices. Thus

    U(S)=2m-P+Lambda+(1/2)h^T H^+ h+O(np^3).                    (8)

To replace the residual inverse by the full one without a lost O(m^2/n) term, define ell_i for i in R to be the sum of weights of edges containing i whose other two vertices are in S. Then

    h=(Tz)_R-ell,    sum_(i in R) ell_i=P-3 Lambda.

We have ||ell||_infty<=Cp by pair uniqueness (at most m choices of either of the other tags), sum ell<=P<=3Cnp^2, so ||ell||_2^2=O(np^3). The balance condition gives z perpendicular to K. Set v=G^+Tz; ||v||_infty=O(p) by the full inverse estimate and ||Tz||_infty<=2Cp. Restrict it to R, obtaining v_R, not necessarily perpendicular to K_R. The lost-edge contribution in each retained row of Gv versus Hv_R is at most 3h_i||v||_infty=O(p^2). Consequently b=h-Hv_R satisfies

    b=-ell+O_infty(p^2),       ||b||_2^2=O(np^3).

The exact completing-square identity, valid also for v_R with gauge components, is

    h^T H^+h=2h^T v_R-v_R^T H v_R+b^T H^+b.                    (9)

The last term is O(np^3) by the gap. Replacing h^T v_R by (Tz)^T v costs at most ||v||_infty sum ell plus the 3m removed coordinates' contributions, both O(np^3). Replacing v_R^T H v_R by v^T G v costs at most the deleted-edge weight (<=3m) times 9||v||_infty^2, again O(np^3). Since Gv=Tz, (9) yields

    h^T H^+h=(Tz)^T G^+ Tz+O(np^3).

On K^perp the identity T=G-I gives T G^+ T - T = -T G^+ (on the full space add the projection onto K). Since z lies in K^perp, insert this identity and P=z^T Tz/2 into (8) to obtain (1). The O(m^2/n) consequence follows directly from ||G^+Tz||_infty=O(p), |supp z|=3m, and Lambda<=C m^2/n.

## 4. Determinant stability: the stronger linear-in-p bound

Extend G'_R to all vertices by adjoining an identity matrix on S, so it is I+hat T, with hat T zero on hole rows and columns. Its kernel is the extended K_R. Both G and I+hat T have uniformly positive gap on their kernel complements: for the latter use lambda'_e>=c exp(-O(p))/n and the A11 residual unweighted gap, plus the identity on S.

Let F be the 3n by 3 normal-coordinate matrix with row (1,0,a/n) at a in tag A, (0,1,b/n) at b in B, and (-1,-1,c/n) at c in C. Let F_R^0 be F with hole rows zeroed. These column spaces are K and the extended K_R. The eigenvalues of F^TF are between positive constants times n, since the two constant columns have Gram n[[2,1],[1,2]], are orthogonal to the label column, and the label column has squared norm r(r+1)/n. Deleting 3m bounded rows changes this Gram by O(m) in operator norm. Taking epsilon smaller if needed, both Gram inverses have entries O(1/n), and their difference is O(m/n^2). Thus their orthogonal projections P_K and P_R have entries O(1/n), with entrywise difference O(m/n^2) on retained pairs, O(1/n) otherwise. In particular their difference has entrywise L1 norm O(m).

Put A=I+T+P_K and B=I+hat T+P_R. These are positive definite with uniformly bounded inverse norms and determinant equal to the respective pseudodeterminants. Each entry of A-I and B-I is O(1/n), including diagonal entries. The entrywise L1 norm of hat T-T is O(m): deletion removes at most 3m total edge weight, each edge supplies six off-diagonal entries; changing the surviving weights by relative O(p) costs O(np). Therefore the entrywise L1 norm of D=B-A is O(m). Also tr D=0 because both pair matrices have zero diagonal and both projections have trace 3.

For A_s=(1-s)A+sB, E_s=A_s-I, the positive gap stays uniformly bounded below along the segment, and

    A_s^{-1}-I=-E_s+E_s A_s^{-1} E_s.

Every row of E_s has L2 norm O(n^(-1/2)); hence the right side is entrywise O(1/n). The exact derivative formula gives

    log det B-log det A = integral_0^1 tr(A_s^{-1} D) ds
                        = integral_0^1 tr((A_s^{-1}-I) D) ds
                        = O(m/n).

This proves (4), avoiding the weaker O(sqrt(m/n)) perturbation bound.

For (5), take epsilon<1/7 so r>=3m+1 for all sufficiently large n (shrink further for the finite small cases). By A99 Theorem 1 the actual incidence lattice equals the kernel in Z^R of the surjective integer map with matrix formed by the three unscaled normal rows: two tag differences and the label sum. For an onto integer map A_0:Z^d->Z^3 its kernel's Euclidean covolume is sqrt(det(A_0 A_0^T)): lift the three standard basis vectors to integer vectors; together with any kernel lattice basis they form a unimodular basis. The orthogonal projections of the lifts onto the normal space have volume 1/sqrt(det(A_0 A_0^T)), so the product of this volume and kernel volume is 1. In our case A_0 A_0^T is F_R^T F_R with the third coordinate scaled by n in both factors. The scaling cancels in the ratio of determinants; the Gram perturbation just proved gives the O(p) ratio. For the full set the exact squared covolume is 3n^3 r(r+1). This conclusion concerns actual literal columns, not just their rational span; primitivity uses the cited integral theorem.

## 5. Typical holes: common entropy response despite singular laws

Write y=z-p*1. Then y is perpendicular to 1 and K, since S is balanced. From T1=2*1 and G1=3*1 we have

    z^T T G^+ z = 2 n p^2+y^T T G^+ y,
    y^T T G^+ y = y^T T y-(Ty)^T G^+Ty,
    y^T T y=2P-6np^2.

It suffices for (6) to prove simultaneously

    P=3np^2+o_P(1),       ||Ty||_2^2=o_P(1),       Lambda=o_P(1).    (10)

If m<n^(1/4), these all hold deterministically: P,Lambda=O(m^2/n) and every entry of Ty is O(p), hence its squared norm O(np^2). We may suppose m>=n^(1/4).

* **Uniform balanced holes.** Before conditioning on balance, apply the first A30 paper's without-replacement Bernstein inequality, with h a sufficiently large constant times log n. Each cross-tag row sum over a uniform m-subset has mean p, entry weights <=C/n, and variance parameter O(m/n^2); the maximum deviation over all O(n) rows is O(sqrt(m log n)/n) with failure O(n^(-D)) for any fixed D. Consequently ||Ty||_2^2=O(p log n). Conditional on one tag's sampled set, the vector of deviations of its pair-weight rows into a second tag has mean exactly zero over that tag (unit marginal degrees). Sampling the second tag independently and applying the same inequality to this bounded vector gives pair mass np^2+O(p log n). Union over the three tag pairs. Conditioning on exact zero total label sum costs only O(n sqrt(m)) by the A58 balanced fixed-size local limit used in A30. Thus both errors are o(1) after conditioning. The first A30 theorem B gives Lambda=np^3+o_P(p)=o_P(1) throughout the stated range.

* **Weighted greedy holes.** The exact drift bound (6) of the first A30 paper gives E|P-3m(m-1)/n|=O(m/n+m^3/n^2+m^(3/2)/n)=o(1); its theorem A gives Lambda=o_P(1). For a fixed row i of T, let A_t=(Tz_t)_i after t greedy steps. Its increment is between 0 and 2C/n. Each surviving vertex is selected next with probability 1/n+O_C(t/n^2), uniformly. Therefore E[Delta A_t|past]=(2-A_t)/n+O(t/n^2)=2/n+O(t/n^2), using A_t<=2Ct/n. Subtract the sum of conditional expectations; the martingale has variance O(m/n^2). The accumulated drift error from 2m/n is bounded by O(m^2/n^2). Summing E(A_m-2p)^2 over 3n rows proves E||Ty||_2^2=O(p+np^4)=o(1). The product-weighted m-edge matching law has log likelihood ratio O(m^3/n^2)=o(1) with respect to the greedy law (first A30 proof), so transfers all three assertions in probability.

* **Arbitrary full matching.** Fix H0 and sample m of its n blocks uniformly. In a row of T each block contributes a number between 0 and 2C/n; the total over blocks is 2. The exact variance formula for sampling without replacement gives E||Ty||_2^2=O(p), uniformly. The first A30 theorem C gives E Lambda=O(p+np^3)=o(1). For P, within-block pair mass is 3lambda_e for each e in H0. Aggregate all cross-block pairs into weights w_ij for distinct blocks. Every w_ij<=6C/n and block degrees d_i=6(1-lambda_(H0)_i). If B0=sum_(e in H0)lambda_e, their total mass A=3(n-B0), D1=sum_i d_i^2=4A^2/n+O(1/n), D2=sum_(i<j)w_ij^2=O(1). For q_j=(m)_j/(n)_j and X the sampled cross-block pair mass, exact overlap enumeration gives

      E X=A q2,
      Var X=A^2(q4-q2^2)+D1(q3-q4)+D2(q2-2q3+q4).

  For fixed j<=4, q_j=p^j[1-binom(j,2)(1/m-1/n)+O(1/m^2)] as m grows. The two leading terms cancel: q4-q2^2=-4p^4(1/m-1/n)+O(p^4/m^2), q3-q4=p^3(1-p)+O(p^3/m), and p^4(1/m-1/n)=p^3(1-p)/n. Thus Var X=O(p^2). The within-block term has expectation 3B0 p and variance O(p/n). Adding the two terms gives E P=3np^2+O(p) and Var P=O(p^2+p/n), independently of H0. This proves (10) uniformly and also for arbitrary mixtures of full matchings.

Inserting (10) into (1) proves (6). In particular uniform typical entropy and uniform stability of the Hessian/lattice do not imply that the exact integer partition is flat on the rare planted stratum. Equation (2) identifies the partition correction that must still be estimated.

## 6. Reproducible algebraic diagnostics

[ResidualGauge30.lean](../sims/ResidualGauge30.lean), blob 0d9be238701fbffe54401858967b86fd60b790f6, compiles on Lean 4.36.0-rc2: all seven named scalar algebra declarations PASS, standard axioms only. [residual_gauge30.py](../sims/residual_gauge30.py), blob dd358a7b3937a4566d975059bf69ad07026e7fb4, uses the exact rational feasible weights of A11 and SymPy rational matrix algebra; local PASS 19 balanced-deletion instances at n=9,11,15, including non-planted deletions. It checks the kernel inverses, missing-degree identity, exact completing square, pair-mass expression and full resolvent reduction. The infinite-dimensional claims are the written finite-dimensional uniform estimates and asymptotic arguments above, not end-to-end Lean. Independent reviews requested; no complete-original count increment.
