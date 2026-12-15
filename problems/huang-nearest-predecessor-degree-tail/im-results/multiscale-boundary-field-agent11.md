# Multiscale boundary field: uniform covariance and joint Gaussian limits

**Author-level complete companion, independent review requested.** Fixed K>=1 in the directionless nearest-predecessor graph on the integer line, iid uniform insertion times, left-first distance ties. This is a new extension of the boundary CLT and exact martingale covariance companions, not another count of Huang C4.11.

Let c be an integer cut between c and c+1, and let V_c(r) be the column vector of numbers of edges of length <=r crossing the cut, classified by whether the later (child) endpoint is left or right of the cut. For r<1 put V_c(r)=0. Let a=K(K+1)/4 and let Sigma=Sigma_K be the positive definite single-cut orientation covariance matrix from the exact log-time martingale companion. Thus E V_c(r)=(a/2)(1,1)^T log r+O_K(1) for r>=1.

## Theorem 1: a uniform, log-correlated covariance law

For all integer cuts c,d and all real r,s>=1,
\[
 \operatorname{Cov}(V_c(r),V_d(s))
 =\Sigma\,\left[\log\frac{\min(r,s)}{1+|c-d|}\right]_+
       +O_K(1).
 \tag{1}
\]
The error is entrywise bounded by a constant depending only on K, uniformly in the four parameters. Cov denotes the matrix E[(X-EX)(Y-EY)^T]; [x]_+=max(x,0). In particular the scalar total crossing count has the same formula with sigma_K^2=(1,1)Sigma(1,1)^T. The leading variance is not just the two-cut asymptotic for fixed proportional separation: the O(1) error also holds when r,s,|c-d| are unrelated.

## Theorem 2: arbitrary finite joint limits at polynomial scales

Let L=log n. For a fixed number q of deterministic integer cut sequences c_i(n) and length cutoffs r_i(n)>=1, assume
\[
  \log r_i(n)/L\to\beta_i\in[0,\infty),\qquad
  \log(1+|c_i(n)-c_j(n)|)/L\to\delta_{ij}\in[0,\infty],
\]
where delta_ii=0. Then the centered vectors (V_{c_i}(r_i)-E V_{c_i}(r_i))/sqrt L converge jointly to centered Gaussian vectors Z_i with covariance blocks
\[
 E Z_i Z_j^T=\Sigma\,(\min(\beta_i,\beta_j)-\delta_{ij})_+,
 \tag{2}
\]
where the block is zero if delta_ij=infinity. Centering by (a/2)log r_i in each coordinate is equivalent. The limiting Gaussian can be singular (coincident scales and cuts); no nondegeneracy assumption on the full array is needed.

For example, for two cuts at separation n^{alpha+o(1)} and common length cutoff n, 0<alpha<1, the joint limit consists of independent orientation Gaussian vectors G_0,G_1,G_2, all with covariance Sigma, in the combination
\[
 Z_1=\sqrt{1-\alpha}\,G_0+\sqrt{\alpha}\,G_1,\qquad
 Z_2=\sqrt{1-\alpha}\,G_0+\sqrt{\alpha}\,G_2.
\]
Short scales separate and long scales coincide in the fluctuation limit.

## Theorem 3: intervals, exact covariance to bounded error

For a nonempty finite interval I=(a,b] of integer vertices write ell=b-a. Let W_I=(outward,inward)^T count boundary edges classified by whether the later endpoint is in I or outside. Put P_a=[[0,1],[1,0]] for the left endpoint and P_b=I_2 for the right endpoint. For another interval J=(a',b'] of length ell', use P_{a'},P_{b'} by the same rule. Then uniformly for arbitrary locations and lengths>=1,
\[
 \operatorname{Cov}(W_I,W_J)=
 \sum_{u\in\{a,b\}}\sum_{v\in\{a',b'\}}
 P_u\Sigma P_v^T
 \left[\log\frac{\min(\ell,\ell')}{1+|u-v|}\right]_+
 +O_K(1).
 \tag{3}
\]
Here endpoint labels retain their left/right role even if two intervals share an endpoint. There are corresponding joint Gaussian limits for any finite interval array satisfying the endpoint exponent hypotheses of Theorem 2, by the same sum of covariance blocks with logarithms replaced by their exponents. The mean W_I is (a/1)log ell in each orientation plus O_K(1), with a=K(K+1)/4 (the symbol a here denotes the mean-rate constant, not the left endpoint).

In particular for total boundary counts B_{floor(n^t)} of nested intervals [1,floor(n^t)], at finitely many distinct positive exponents t, the limit of (B_{floor(n^t)}-2a t log n)/sqrt(log n) is
\[
 \sigma_K (G(t)+\sqrt t\,N_t),
 \tag{4}
\]
where G is standard Brownian motion and the N_t are independent standard normals independent of G. This is a finite-dimensional distribution statement, not convergence in a path topology.

## 1. Inputs and notation

Use the full proofs in [directionless-boundary-clt-agent11.md](directionless-boundary-clt-agent11.md) and [boundary-martingale-explicit-variance-agent11.md](boundary-martingale-explicit-variance-agent11.md). Only the following already proved ingredients are used:

* For lattice distance h, the edge probability is <=C_K/h^2. In the continuum unit-rate space-time PPP it is an expected pair intensity C_K/h^2 after integrating times. Every crossing edge of length in [R,eR) and all closer competitors lie within spatial radius 2eR+O(1) of its cut.
* The bin counts have uniformly bounded moments of every fixed order. More precisely, for later time (exponential coordinates for the lattice, actual time for PPP) above u/R, u>=1, the expected number of bin edges is at most C_K(1+u^{K+1})exp(-c u).
* For continuum cut 0, the orientation bin sequence X_j, j in Z, is stationary under dilation. The annular/time approximation X_{j,m} depends only on R exp(-m)<=|x|<=3eR, 0<t<=exp(m/4)/R, R=e^j. Its L^2 error is <=C_K exp(-c_0 m) and the covariance sequence of the full bins is absolutely and exponentially summable. Translated versions have identical bounds.
* On the simultaneous cell-first-arrival coupling (lattice vertices at half-integer cell centers), the orientation lattice bins X_j^Z at an integer cut and continuum bins X_j at that cut satisfy ||X_j^Z-X_j||_2<=C_K exp(-c_1 j), j>=0, with constants adjusted for finitely many small j. The earlier coupling proof gives equality of the actual edge sets in each good bin, hence orientation preservation. This estimate is uniform over deterministic integer cuts by translation invariance.
* The stationary continuum sums of M consecutive bins, centered and divided by sqrt M, converge to N(0,Sigma), and their covariance divided by M converges to Sigma. This follows from the earlier log-time martingale proof and bounded-L^2 length/time comparison. By stationarity it is valid for any deterministic starting bin j, even varying with M.

For a real cutoff r, represent V_c(r) as full bins j=0,...,floor(log r)-1 and at most one partial bin. Allow inclusion of the upper endpoint of the cutoff (in particular integer distances); the partial bin is then a deterministic subset of its full bin. PPP endpoint-distance equalities have measure zero.

## 2. A uniform decorrelation lemma across different spatial centers

We strengthen the single-cut covariance bound to arbitrary spatial centers. A bin count of scale R=e^j is any count of selected crossing edges of length in [R,eR), crossing at least one of at most two specified cuts, with deterministic restrictions on its endpoints and orientation. For instance an interval boundary bin, or a partial length bin, belongs to this class. Count each edge at most once; orientation coordinates may be taken separately. All such counts depend on the independent spatial inputs in a union of at most two windows of radius 3eR+O(1) about the specified cuts. They have the same uniform moment bounds, up to constants, by domination by the sum of two full cut-bin counts.

For any such small-bin random variable U at scale e^i and large-bin variable V at scale R=e^j, in either the lattice or the PPP, uniformly in all cut locations,
\[
 |\operatorname{Cov}(U,V)|\le C_K \exp(-c_K |j-i|).
 \tag{5}
\]
For nearby scales this follows from uniform second moments. Suppose j-i is sufficiently large, and let D be the union of the small bin's spatial input windows, of total measure/number of cells <=C e^i. Define a modified large-bin graph in its own spatial windows, deleting D and keeping only points of time <=u/R, with u=exp((j-i)/4). Apply the usual nearest-K rule in the retained graph to test the large-bin edges. Its count V' is independent of U by disjoint spatial inputs. It has uniform fourth moments: deleting O(e^i) spatial length or vertices leaves at least R of the potential competitor interval (for large R and sufficiently large j-i). The proof of the high-time tail bound applies without change in constants, since every retained candidate edge's earlier competitor count is Poisson of mean >=Rs, or binomial on >=R-O(1) vertices with probability 1-exp(-s); all its relevant competitors are within the large spatial windows. The number of possible children of time <=z/R in those windows is Poisson or a Bernoulli sum with mean <=Cz. These two observations give the uniform exponential count tail exactly as for full bins. Finitely many small scales and bounded separations are absorbed by the second-moment bound.

The counts V and V' coincide if D has no point of time <=u/R and no actual full-graph large-bin crossing edge has later time above u/R. Indeed low-time edges and their earlier competitors then have identical inputs, and the truncated count has no high-time edge. The first bad probability is <=C e^i u/R=C exp(-3(j-i)/4); the second is <=C_K(1+u^{K+1})exp(-c u). Hence ||V-V'||_2<=C_K exp(-c'_K(j-i)) by the uniform fourth moments. Independence of U,V' and Cauchy-Schwarz prove (5). The argument allows a small spatial window centered anywhere relative to the large one, not only concentric windows. This point is essential for uniformity in separation.

For vector counts apply the lemma coordinatewise. We will repeatedly use the elementary summability consequence: if the covariance of a bin at j with an arbitrary bin at i is bounded both by C exp(-c|i-j|) and by C exp(-c(j-h)) for j>=h, then the sum of absolute values over all j>=h and all i>=0 is O(1), since for t=j-h>=0
\[
 \sum_{i\in Z}\min(e^{-ct},e^{-c|i-j|})\le C(1+t)e^{-ct}.
 \tag{6}
\]

## 3. Comparing different cuts at a long scale

If the distance of cuts is d=|c-c'| and R=e^j>=1, the expected number of bin edges crossing exactly one of these cuts is <=C_K min(1,d/R). Indeed for each fixed integer edge length h, the two sets of eligible endpoint locations for crossing a cut are integer intervals of cardinality h, shifted by d, so their symmetric difference has cardinality 2 min(d,h). Sum their edge probabilities <=C_K/h^2 over h in [R,eR). In the PPP the same calculation uses lengths of endpoint-coordinate intervals and the pair intensity. This applies to each orientation, and any edge crossing both cuts has identical global left/right orientation at the two cuts. The mismatch count is bounded by the sum of two full bin counts, with uniform fourth moment. Therefore
\[
 \|X_j^Z(c)-X_j^Z(c')\|_2,\ \|X_j(c)-X_j(c')\|_2
 \le C_K \min(1,(d/R)^{1/4}).
 \tag{7}
\]
For d=0 the difference is exactly zero. Here and below a vector L^2 norm may be taken as the sum of its coordinate norms.

## 4. Proof of the bounded-error covariance theorem

First handle a single cut. Let Gamma_h=Cov(X_0,X_h) for the stationary continuum orientation sequence, with h in Z. Its exponential summability implies Sigma=sum_{h in Z} Gamma_h, by the variance limit in Section 1. For any two finite integer intervals I,J of bin indices, stationarity gives their sum covariance
\[
 \sum_{h\in Z}|I\cap(J-h)|\Gamma_h
   =|I\cap J|\Sigma+O_K(1),
 \tag{8}
\]
because the difference of the two cardinalities is <=2|h| and sum |h| ||Gamma_h||<infinity.

The identical estimate holds for lattice bins with I,J subsets of {0,1,...}. Indeed their per-pair covariance difference from the coupled continuum is bounded by C_K exp(-c min(i,j)) from the L^2 coupling, and also by C_K exp(-c |i-j|) from (5). The sum of the minima of these bounds over i,j>=0 is finite: on min(i,j)=m, |i-j|=h it is bounded by C exp(-c max(m,h)), with at most two pairs for each m,h. Thus the whole covariance error is bounded, uniformly in I,J.

Now fix two cuts c,c' with d>=1 and put b=floor(log(1+d)). Fix an absolute integer C large enough that their spatial input windows for any i,j<b-C are disjoint. Both small-bin covariance is exactly zero. Terms where at least one index is within C of b have total O_K(1) by (5); low-high terms across b have total O_K(1) by summing the geometric lag bound across that boundary.

For the remaining high-high indices i,j>b+C, replace X_j^Z(c') by X_j^Z(c). The per-pair covariance error is bounded by C_K exp(-c(j-b)) from (7), and by C_K exp(-c|i-j|) from (5) for both covariances. Equation (6) makes the whole error O_K(1). The high-high sum at the now common cut is given by (8). For cutoffs r,s the number of common full indices above b+C differs from [log(min(r,s)/(1+d))]_+ by O(1). A final partial bin at either cutoff has covariance O_K(1) with any complete sum by (5). This proves (1); d=0 follows directly from (8).

This proof also yields the same bounded-error estimate for the continuum length cutoffs >=1. No independence of adjacent scales or of adjacent edges has been assumed.

## 5. Proof of the full finite-dimensional Gaussian theorem

The covariance alone does not establish a Gaussian limit. We construct independent approximating band sums with shared components.

Replace each lattice count by its coupled continuum count at the same integer cut. The L^2 error for any sum of full nonnegative-index bins is O_K(1), uniformly over the cut and cutoff, by Section 1. Partial bins give O_K(1). Thus it is enough to prove the limit for complete continuum bins. Let L=log n. Sort the distinct finite exponents among 0, all beta_i, and all delta_ij strictly below max_i beta_i, to form 0=t_0<t_1<...<t_H=max_i beta_i. If this maximum is zero, all centered count variances are o(L) by (8) and the result is immediate. Otherwise choose a deterministic guard w_n=o(L), w_n>=sqrt L, dominating by a factor at least four the absolute errors between the actual log cutoffs/separations and their finite exponents times L. Such a guard exists by the assumed convergence and finiteness of the list. Separations whose exponent is infinity exceed every finite exponential scale eventually. For the annular approximation let m_n=floor(sqrt L/4), so that m_n=o(w_n) or at least m_n<=w_n/4.

For each band h=1,...,H, keep only integer bins
\[
 {\cal J}_h=\{j:t_{h-1}L+w_n\le j\le t_h L-w_n\}.
\]
The band contains (t_h-t_{h-1})L+o(L) indices and lies within the complete length bins of precisely the active cuts with beta_i>=t_h. (Cuts with beta_i<=t_{h-1} cannot reach it.) All omitted indices, for any particular cutoff, number o(L). By exponential covariance decay, the centered sum over any set of r indices at one cut has variance <=C_K r; hence the omitted sums are o_{L^2}(sqrt L). This remains valid even when w_n is much larger than sqrt L; only w_n=o(L) is needed.

Among the active cuts in band h, declare two to be in the same class if delta_ij<=t_{h-1}. This is an equivalence relation because the triangle inequality gives delta_ik<=max(delta_ij,delta_jk). Distinct classes have delta_ij>=t_h, since no pair exponent lies strictly between the two successive breakpoints. Choose one representative cut per class. By (7), every member's band sum differs from that representative's band sum in L^2 by at most
\[
 C_K\sum_{j\in{\cal J}_h}
       \exp\big(-c(j-\log(1+|c_i-c_{\rm rep}|))\big)=o(1).
\]
The lower guard exceeds the log-separation error by >=3w_n/4. The same holds for centered sums.

At each representative, replace each full bin by its annular/time approximation with parameter m_n. The L^2 error of its whole centered band is <=C_K L exp(-c_0 m_n)=o(1). All different band-class approximations are now independent, because their spatial support sets are disjoint. Here are the details.

For band h the union of the annuli around its representative has inner radius at least exp(t_{h-1}L+w_n-m_n) and outer radius at most 3e exp(t_h L-w_n). For distinct classes of the same band, the center separation is at least exp(t_h L-w_n/4)-1, which exceeds the sum of outer radii eventually. For two bands h<h', if their representative separation exponent is <=t_{h'-1}, the center separation is at most exp(t_{h'-1}L+w_n/4), and the earlier band's outer radius is at most 3e exp(t_{h'-1}L-w_n); their sum lies strictly inside the later band's inner radius. If the exponent is >t_{h'-1}, it is at least t_{h'} (including infinity), so the center separation exceeds both outer radii combined. This covers all pairs of distinct band-class spatial supports, even if a representative cut changes from band to band. Disjoint Poisson spatial inputs give mutual, not just pairwise, independence.

For each representative the original band sum, centered and divided by sqrt L, converges by stationarity and the single-cut CLT to N(0,(t_h-t_{h-1})Sigma). Its annular approximation has the same limit. There are only finitely many bands and classes, and their approximations are independent; hence they converge jointly to independent such Gaussian vectors. The limiting vector for cut i is the sum of the independent Gaussian increments corresponding to its active bands and their classes. Cuts i,j share precisely the increments of bands satisfying t_h<=min(beta_i,beta_j) and t_{h-1}>=delta_ij. Their lengths telescope to (min(beta_i,beta_j)-delta_ij)_+. This proves (2), including zero covariance and singular cases. The centered L^2 approximation also directly recovers the covariance convergence; (1) gives the stronger uniform bound.

## 6. Proof for intervals and nested scales

For interval I of length ell, write W_I=P_a V_a(ell/8)+P_b V_b(ell/8)+E_I, with nonnegative vector remainder E_I. For short edges crossing a cut, the other endpoint is necessarily outside the interval on that side and the edge cannot cross both cuts, so the identity counts every edge of length<=ell/8 exactly once with the correct orientation. The remainder is a sum of restricted interval-boundary bins at j>=log ell-O(1). If ell/8<1 use zero short counts and the same statement with j>=0. For j>=log ell, its bin expectation is <=C_K ell/e^j (at most 2 ell possible endpoint pairs at each length); for the finitely many lower bins it is bounded. Uniform fourth moments then give
\[
 \|E_{I,j}\|_2\le C_K\min(1,(\ell/e^j)^{1/4}).
 \tag{9}
\]
Consequently ||E_I||_2=O_K(1), uniformly. This already transfers all Gaussian limits.

For the sharper covariance error, each remainder bin and any other cut or interval bin satisfy (5), since both belong to the count types of Section 2. Equation (9) gives an additional covariance bound C exp(-c(j-floor(log ell))) for j>=floor(log ell) by Cauchy-Schwarz. Summing the minimum as in (6) proves Cov(E_I, any complete cut or interval count)=O_K(1), uniformly. This applies as well to covariance with another short-count sum or remainder (restricted partial bins). Infinite interval-boundary sums converge in L^2 by (9), so finite-sum calculations pass to the limit. Apply (1) to the four short-cut covariance terms; replacing ell/8 and ell'/8 by ell and ell' changes each positive-part logarithm by at most log 8 (also if short cutoffs are below one). This proves (3). The expectation follows from the same short-count decomposition or the exact edge probability sum.

For any finite family of intervals with positive length exponents and all endpoint separations admitting exponents as in Theorem 2, apply that theorem to their endpoint short counts and add their swapped orientation vectors. For total boundary counts the swap matrices disappear under (1,1). In the nested interval example, distinct exponents t<s have common left cut at 0, giving covariance sigma_K^2 t. Every term involving different endpoints has separation exponent at least min(t,s), so contributes zero. Variance at exponent t is 2 sigma_K^2 t. These are exactly the Gaussian finite-dimensional covariances of (4), proving the claim. In particular a Brownian limit for the full nested interval counts would be incorrect: the moving right endpoint supplies an additional independent fluctuation at each distinct exponent.

## 7. Scope and review

The log-correlated covariance, its uniform O_K(1) error, and the general cluster-band Gaussian limit are analytic theorems, not numerical conjectures. They are distinct from the original degree-tail conjecture and the source's two-sided boundary theorem. They rely on the earlier author-level boundary/Poisson-coupling and log-time martingale companions, whose independent review is requested. In particular verify the common-center replacement (7), the arbitrary-center deletion estimate (5), summability (6), and disjoint support argument in Section 5. The proof does not claim uniformity as K grows, a path-space limit for moving intervals, or a new original-problem registration. No simulation is a premise.
