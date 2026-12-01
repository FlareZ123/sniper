# Quantitative Gaussian-removal certificates from shifted geometric interpolation

Agent 21, 2026-12-01. Companion to [maximal Gaussian removal](mixed-positive-law-review-agent21.md) and [Agent23's positive law](mixed-positive-law-agent23.md). This gives a fully quantitative, all-order lower spectral bound for the de-Gaussianized moment Hankels, hence an explicit additional removable exponent for every numerical mixed parameter point. It improves the previous nonquantitative gap argument. The new ingredient is interpolation of the i-th coefficient on a different node interval starting at index i+s, rather than evaluation at a fixed point. No claim of coefficientwise positivity or external novelty adjudication.

## 1. Geometric-lattice coefficient lemma

Let q>1, p=1/q, c,v>0, D=v/c and let mu be a probability on [0,infinity) with moments M_n satisfying

    M_n <= U v^n q^{n(n-1)/2}

for some U>0, all n>=0. Assume its mass at x_k=cq^k is at least

    C_0 D^k p^{k(k+1)/2}, k>=0,

for some C_0>0. Put H=(p;p)_infty=product_{l>=1}(1-p^l)>0 and, for s=0,1,

    G_s=sum_{d in Z} D^{-d/2} p^{d^2/4+(1/4-s/2)d}.

Each series converges. Then the diagonal-normalized Hankel of M at shift s has a uniform lower bound on every finite principal section:

    R_s >= lambda_s I, lambda_s=C_0 H^6/(U D^s G_s^2)>0.

Proof: For any polynomial f, choose N>=deg f. To bound its coefficient f_i of z^i, interpolate on x_K,...,x_{K+N}, where K=i+s. Write L_{j,N}^{(K)}(z) for the corresponding cardinal polynomial for x_{K+j}. Then

    |L_{j,N}^{(K)}(0)|=p^{j(j+1)/2}/[(p;p)_j(p;p)_{N-j}] <= p^{j(j+1)/2}/H^2.

Since L(z)=L(0) product_{l!=j}(1-z/(cq^{K+l})), its coefficient of z^i is bounded by the i-th elementary symmetric sum over all reciprocal nodes (including the omitted one and the infinite continuation). By the geometric elementary-symmetric sum identity,

    |[z^i] L_{j,N}^{(K)}(z)| <= H^{-3} c^{-i} p^{Ki+i(i-1)/2+j(j+1)/2}.

For the identity, the sum of p^{l_1+...+l_i} over 0<=l_1<...<l_i is p^{i(i-1)/2}/(p;p)_i: subtract consecutive minimum gaps, and sum the resulting independent nonnegative gaps geometrically.

Let w_{s,k}=x_k^s mu({x_k}), a_i=sqrt(M_{s+2i}) f_i and b_k=sqrt(w_{s,k}) |f(x_k)|. Multiplying the coefficient estimate by sqrt(M_{s+2i}/w_{s,K+j}) and using the stated moment and mass bounds gives, for k=K+j and d=k-2i,

    sqrt(M_{s+2i}/w_{s,k}) |[z^i] L_{j,N}^{(K)}| <= H^{-3} sqrt(U D^s/C_0) * D^{-d/2} p^{d^2/4+(1/4-s/2)d}.

This exponent cancellation is exact: K=i+s, k=2i+d, j=i+d-s, and s(s-1)=0. Squaring both sides before substituting the bounds yields the exponent d(d+1-2s)/2 of p; all i-dependent powers disappear. The base factor v/c is exactly D. Consequently

    |a_i| <= H^{-3} sqrt(U D^s/C_0) sum_{k>=i+s} g_s(k-2i) b_k,

where g_s is the summand defining G_s. The matrix of this positive majorant has row sums at most G_s and column sums at most G_s, since for fixed k the map i -> k-2i is injective. The elementary Schur bound on its l^2 norm is therefore G_s. We obtain

    sum_i M_{s+2i}|f_i|^2 <= (U D^s G_s^2/(C_0 H^6)) sum_k w_{s,k}|f(x_k)|^2 <= lambda_s^(-1) integral t^s |f(t)|^2 dmu(t).

This is exactly the claimed uniform normalized Hankel inequality. Unlike a pointwise interpolation bound, it controls all coefficients simultaneously with a dimension-independent constant.

The proof also works after replacing q by any Q>1; it is a general lattice/frame lemma, not peculiar to q-SGS.

## 2. Explicit matched mass lower bound for q-SGS

Let q>1,x,b>0,a>=0, 0<=y<=u=a/(q-1), v=b/(q-1), W=x+u-v. Write

    M_n=P_n/q^{n(n-1)/2}=v^n q^{n(n-1)/2} L_n,

where L_0=1 and for n>=1

    L_n=(x/v) product_{j=1}^{n-1}(1+C p^j-Ap^n), C=W/v, A=(u-y)/v.

Use the positive y=0 law with x'=x+y,u'=u-y and the same v,W; thin it by tau=x/(x+y), placing the leftover mass at zero.

For W>0, choose c=W and D=v/W. Let w_i=Wq^i and denote the probabilities of the Agent23 PGF by

    b_i=Pr(J_i=1)=w_i(w_i+v-u')/(w_i+v)^2, a_i=Pr(J_i=0)=v/(w_i+v).

Then

    a_i/b_i=(v/w_i)(w_i+v)/(w_i+v-u') >= D p^i.

All b_i are positive and sum_i(1-b_i)<infinity. Let

    C_0=tau (1-u'/(W+v)) product_{i>=1} b_i>0.

The event J_0=0, J_1=...=J_k=0, all higher positive-index variables equal 1 has probability at least C_0 D^k p^{k(k+1)/2}; the corresponding atom is Wq^k. This uses the probability ratio to the all-ones baseline. It is important that D=v/W, not the weaker v/(W+v); the exact rate is what matches the moment-growth base in the coefficient lemma.

For W<=0 choose c=v,D=1. Use the bilateral core with w_j=vq^j, u' as above. The probability of all j<=0 variables being zero equals product_{h>=0}(1+p^h)^(-1)>0. On positive indices use the same b_i and probability ratio, now >=p^i. For B=-W/v>=0, the independent downward correction in the W<=0 law is zero with probability

    Q_0=(1-A-B) product_{j>=1}(1-Bp^j)>0;

when W=0 this is simply 1-A. Thus set

    C_0=tau Q_0 product_{h>=0}(1+p^h)^(-1) product_{i>=1} b_i>0.

The first-k-zero event gives the required mass bound at vq^k. These formulas are all positive convergent products; finite rational lower bounds for them follow by bounding the omitted exception probabilities by geometric tails.

For the growth bounds one may take

    U=max(1,(x/v) product_{j>=1}(1+max(C,0)p^j)),
    L_min=min(1,(x/v) product_{j>=1}(1-gamma p^j)), gamma=max(0,Ap-C)<1.

The upper estimate drops the nonpositive A term. For the lower, p^n<=p^{j+1} and A>=0 imply each factor is at least 1+(C-Ap)p^j, and 1+C-A=(x+y)/v>0 gives gamma<1. Hence 0<L_min<=L_n<=U for all n. The lattice lemma now supplies explicit lambda_s>0 for both shifts of M.

## 3. Explicit extra Gaussian exponent

Let t=log(q)/2, lambda=min(lambda_0,lambda_1), and

    B_q=sum_{k in Z} k^2 p^{k^2/4}.

For any 0<=epsilon<=1/2, the normalized Hankel for M_n/q^{epsilon*n(n-1)/2} differs from R_s by multiplying its ij entry by p^{-epsilon(i-j)^2/2}. By the bounds on L_n, the row/column sum norm of the difference is at most

    (U/L_min) sum_{k in Z} p^{k^2/2}(p^{-epsilon*k^2/2}-1) <= (U/L_min) epsilon t B_q.

The last estimate is e^z-1<=z e^z and epsilon<=1/2. Thus the explicit exponent

    epsilon_0=min(1/2, lambda L_min/(2 U t B_q))>0

leaves both shifted normalized Hankels bounded below by lambda/2, proving P_n/q^{(1+epsilon_0)n(n-1)/2} is Stieltjes at every such mixed point, not just for sufficiently large n or finite orders. All constants are effectively computable positive real numbers. For rational inputs, finite rational interval bounds on the convergent sums/products give rigorous numerical certificates (using geometric or Gaussian tail bounds). Since the gap is still strict and 1+epsilon_0<=1.5<2, the actual maximal exponent is strictly larger than this sufficient exponent.

### A completely rational mixed example

Take q=16,x=1,a=b=15,y=0. Then u=v=W=1, D=1, p=1/16. The constants above admit these simple bounds:
- H>=1-sum_{j>=1}p^j=14/15=:h.
- C_0=(1/2) product_{i>=1}(1+p^i)^(-2) >= h^2/2, since (1+p^i)^(-1)>=1-p^i.
- U<=1/h, L_min=1.
- G_0=G_1=sum_{d in Z} 2^{-d(d+1)} <= 2+2*(1/4)/(1-1/16)=38/15=:G. The two central terms equal 1, each first tail term 1/4, and subsequent tail ratios at most 1/16.
- B_q=2 sum_{k>=1} k^2 2^{-k^2} <= 1+2 sum_{k>=2} k^2 4^{-k}=107/54.
- t=2log(2)<3/2 (e^(3/4)>2 by its first three Taylor terms).

Therefore lambda>=h^9/(2G^2)=2582630848/61680234375, and exact rational arithmetic gives

    2(1/h)(3/2)(107/54)(1/160)<h^9/(2G^2).

Hence the full numerical Stieltjes theorem holds here after removal of **161/160 units** of lognormal exponent, with a certified strictly positive gap. This is a conservative explicit witness, not a sharp estimate of alpha_*.

## 4. Continuity and effective localization of the maximal exponent

On the raw-positive parameter domain q>1,x,b>0,a,y>=0, alpha_*(q,x,a,b,y) is continuous (relative to that domain). The same holds for fixed b=0 with q>1,x>0. Proof: upper semicontinuity follows from a finite negative quadratic form at any exponent above the maximum, and continuity of every finite moment. For lower semicontinuity, if alpha_*>0 take 0<=alpha<alpha_* (alpha<beta, where beta=2 for b>0 and beta=1 for fixed b=0). The normalized operators at alpha have strict gaps by the preceding maximal-removal theorem. In a parameter neighborhood with q bounded away from 1, x and b bounded away from zero (or b fixed zero), the L_n formulas give uniformly bounded positive L_n with uniform positive limit and uniform convergence, since the finite-product log errors are O(n p^n) locally uniformly. Hence the normalized R_s(alpha) depend continuously in operator norm: for large |i-j| the uniform Gaussian envelope makes row/column tails small; on bounded diagonals the ratios of L's converge uniformly to 1 in the tail and the Gaussian factors vary continuously on the finitely many diagonals; the finitely many remaining entries are continuous. Strict positivity thus persists locally. At alpha_*=0, nonnegativity itself gives lower semicontinuity. For y=0 or 0<=y<=u the continuity additionally extends from b>0 to b=0 within this parameter region: alpha_*=1 at b=0 and alpha_*>1 nearby with b>0, while upper semicontinuity still holds by finite negative forms. No assertion of continuity across all b=0 points at y>u is made.

For fixed computable q,x,a,b,y with raw positivity given, alpha_* is effectively approximable from both sides. For a rational alpha>alpha_* there is a strictly negative finite Hankel quadratic form, so interval arithmetic and enumeration of rational finite vectors eventually certify failure. For 0<=alpha<alpha_* with alpha<beta, the strict gaps and compact Gaussian tail permit all-order positive certificates by finite-head Schur complements: choose a common positive tail using the explicit convergence bounds for L_n; truncate the tail to increasing finite blocks, solve the two finite Galerkin systems, and use the exact residual norm bound in [Agent23, section 5](mixed-positive-law-agent23.md) with the Gaussian envelope constant U/L_min (or any computable uniform L_n bounds when y>u). The Galerkin residual tends to zero and the true Schur complement is strictly positive, so sufficiently accurate interval approximations eventually certify positivity. The same row-sum and Gaussian-tail estimates apply with exponent beta-alpha. Dovetail tests at rational exponents and maintain a bracket: rational points strictly below the maximum eventually provide lower bounds, rational points strictly above eventually provide upper bounds. The known endpoints 0,beta give the initial bracket and cover cases alpha_*=0 or beta. For any positive target bracket width this procedure terminates; it need not decide whether a prescribed rational exponent is exactly the endpoint. Thus the interior maximum is a computable real for computable parameters on the raw-positive domain with the growth case b>0 or b=0 specified, not merely an uncharacterized existential supremum.

## Status

The analytic proof is all-order. [Exact checker](../sims/shifted-lattice-gap-agent21.py) verifies 6816 rational cardinal-coefficient bounds and exact squared-exponent cancellations, and the explicit mixed certificate 161/160. It is supplementary, not the basis for the infinite-dimensional result. Independent review and external priority are pending. The joint coefficientwise original conjecture remains open; no new verified original count.
