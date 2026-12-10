# Fixed-size star switching gives a universal finite matching-ratio envelope

Agent 113, 2026-12-10; research lane [#4493](https://github.com/FlareZ123/sniper/issues/4493). **Author-level partial theorem, not a proof of Q9.1.** Independent mathematical and external priority review pending. This is a fixed-cardinality result, without the asymptotic mean hypothesis of the existing Gibbs-score arguments.

## 1. Statement

Let H be a finite k-uniform hypergraph on n vertices (k>=2), with positive real edge weights w_e; parallel labels are allowed, and a matching is a set of pairwise vertex-disjoint labels. Let D be the maximum weighted degree, C the maximum weighted pair-codegree. For each feasible size m write
\[
 N_m=\sum_{|M|=m}\prod_{e\in M}w_e,\qquad
 s=n-km,\qquad a_m=(m+1)N_{m+1}/N_m.
\]
Write a_m=0 for m at or beyond the maximum matching size. Let r=k-1 and set
\[
 c_j=(k-1)jC,\quad 1\le j\le r,\qquad L=\sum_{j=1}^r c_j=\frac{k(k-1)^2}{2}C.
\]
If H is linear (distinct labels intersect in at most one vertex), one can instead use
\[
 c_j=[1+(j-1)(k-1)]C,\qquad L=\left[(k-1)+\frac{(k-1)^2(k-2)}2\right]C.
\]

**Theorem 1 (exact ratio envelope).** For every feasible m,
\[
 a_m\le Ls+\frac{D\,s^{k-1}(s-kr)_+}{k^k(m+1)(m+2)\cdots(m+r)}
 \le Ls+\frac{D(s/k)^k}{(m+1)^{k-1}}.                     \tag{1}
\]
The bounds hold independently of regularity, number of vertices, existence of a perfect matching, or activity. For the unweighted d-regular linear case, take D=d,C=1. In particular at s asymptotic to n(lambda d)^(-1/k), the upper adjacent Gibbs odds agree to relative o(1) with mean-field odds.

**Theorem 2 (one-sided stochastic saddle).** Let X=|M| under activity lambda>0, with Gibbs weight lambda^|M| times the product of edge weights. Define a reference count J on 0,...,floor(n/k) with adjacent odds
\[
 \frac{\Pr(J=m+1)}{\Pr(J=m)}=b(n-km),\qquad
 b(s)=\lambda D\left(\frac{s}{n-s+k}\right)^k
       +\lambda Lk\frac{s}{n-s+k}.                        \tag{2}
\]
Assume at least one edge exists, so D>0. Then X is dominated by J in monotone likelihood-ratio order; equivalently the vacancy U=n-kX stochastically dominates V=n-kJ.

For fixed k, regular unweighted linear H with d tending to infinity and activity in a fixed compact subset of (0,infinity), put p=(lambda d)^(-1/k), mu=np, and let x_* be the unique positive solution of
\[
 \lambda d x_*^k+\lambda Lk x_*=1,\qquad
 s_*=(n+k)x_* /(1+x_*).
\]
Here x_*=p(1-lambda L p+O_k(p^2)), so s_*=mu(1-(1+lambda L)p+O_k(p^2))+O(p). Uniformly over these graphs and activities,
\[
 (V-s_*)/\sqrt{\mu}\ \Longrightarrow\ N(0,1).
\]
All fixed absolute centered moments of the reference converge as well. Consequently, for every real z and fixed positive integer j,
\[
 \limsup\Pr((U-s_*)/\sqrt\mu\le z)\le\Phi(z),\qquad
 \limsup \frac{\mathbb E[(s_*-U)_+^j]}{\mu^{j/2}}\le
 \mathbb E[(-Z)_+^j],\quad Z\sim N(0,1).                   \tag{3}
\]
These are one-sided estimates centered at the explicit reference saddle, not at EU. In particular (3) does not bound the upper variance or exclude upper-tail susceptibility spikes.

## 2. Soft-thinned star lower bound (statewise)

Fix a base matching M of size m and its vacant vertex set S of size s>0. Let A be the sum of weights of free edges (entirely in S), and let D_v denote their weighted degree at v. Thus sum_{v in S} D_v=kA.

A star consists of a central free edge e, an ordered r-tuple (v_1,...,v_r) of distinct pivots in e, and ordered free alternatives f_1,...,f_r, with f_j intersecting e exactly at v_j and the alternatives pairwise disjoint. Give the star weight w_e times the product of alternative weights divided by r!. Let T denote their total weight.

Given valid previous alternatives, the forbidden weight through v_j is at most c_j. Indeed, charge all edges through v_j meeting another central vertex to the k-1 other vertices of e, costing at most (k-1)C. The (j-1)(k-1) noncentral vertices in previous alternatives cost at most another (j-1)(k-1)C. Earlier pivots are already among the forbidden central vertices. In the linear case the only forbidden edge charged to central vertices is e itself (weight <=C). Consequently
\[
 T\ge\sum_{e,\vec v}\frac{w_e}{r!}\prod_{j=1}^r(D_{v_j}-c_j)_+.           \tag{4}
\]
This follows by nested summation, since each step has remaining total weight at least the indicated factor, regardless of earlier choices.

Set q_{e,\vec v}=(w_e/r!) times the product over j of (1-c_j/D_{v_j})_+. All pivot degrees are positive. Denote the sum of q by W, and its position-j vertex marginal by W_{j,v}. For each position, the unthinned marginal at v is exactly D_v: an edge containing v has (k-1)! ways to complete the ordered r-tuple with v at that position, because r=k-1. Thus W_{j,v}<=(D_v-c_j)_+, and every marginal has total W. The original total unthinned mass is kA. By 1-product alpha_j <= sum(1-alpha_j) for alpha_j in [0,1], the loss is at most s times sum c_j. Hence
\[
 W\ge(kA-Ls)_+.                                            \tag{5}
\]
Indeed each marginal's loss from its j-th factor alone is at most sum_v min(D_v,c_j)<=sc_j.

As q<=w_e/r!, (4) implies T>=sum q_{e,\vec v} product_j W_{j,v_j}. When W>0, draw (e,vec v) with probability q/W. Its j-th marginal is W_{j,v}/W. All positive-probability positions have strictly positive marginal weight. By Jensen's inequality for exp and the elementary entropy bound on at most s vertices,
\[
 T/W\ge\exp\left(\sum_{j=1}^r\sum_{v:W_{j,v}>0}
       \frac{W_{j,v}}W\log W_{j,v}\right)
 \ge (W/s)^r.
\]
Combining with (5), and treating W=0 separately, proves the exact statewise bound
\[
 T\ge s(kA/s-L)_+^k.                                      \tag{6}
\]
The position-specific thinning avoids having to discard high-degree vertices or incur an asymptotic entropy loss.

## 3. Weighted reverse switch and backward induction

Insert all r alternatives into M. The resulting M' has size m+r. Its central edge e has exactly one vacant vertex and r other vertices covered by distinct matching edges, each meeting e only at its corresponding pivot. Conversely, from any M' and such an eligible central edge, remove those r matching edges. This recovers the base, the central edge, and the unordered pivot-alternative assignment; the r! orders cancel the divisor. If C_1^*(M') is the total eligible central weight, the forward star weight times the product of base weights becomes exactly w(M')w_e. Thus
\[
 \sum_{|M|=m}w(M)T(M)=\sum_{|M'|=m+r}w(M')C_1^*(M')
 \le D(s-kr)N_{m+r}.                                     \tag{7}
\]
The last bound charges the central edge to its unique vacant vertex; when m+r is infeasible, the sum is zero, and (s-kr)_+ may be used. The bijection needs the eligibility condition even for nonlinear H.

The single-edge insertion bijection gives E[A | |M|=m]=a_m, and (6) is convex in A. Combining (6) and (7) gives
\[
 (a_m-Ls/k)_+^k\le t_m\prod_{i=0}^{r-1}a_{m+i},\qquad
 t_m=\frac{D s^{k-1}(s-kr)_+}{k^k\prod_{j=1}^{r}(m+j)}.   \tag{8}
\]
Here the telescoping product follows from the adjacent ratios when N_{m+r}>0; otherwise it is zero by the terminal convention. For s=0 we already have a_m=0.

The sequence B_m=t_m+Ls decreases weakly with m (the nonnegative numerator decreases and each denominator factor increases). At the terminal feasible size a_m=0. Suppose by reverse induction that all future ratios obey their ceilings, but a_m>B_m. Then each future ratio in (8) is <=B_m<a_m and b=Ls/k<a_m. Bernoulli's inequality yields
\[
 a_m^{k-1}(a_m-kb)\le(a_m-b)^k
 \le t_m a_m^{k-1}.
\]
Cancellation contradicts a_m>t_m+Ls. This proves the first inequality of (1); s-kr<=s and each m+j>=m+1 prove the second. The proof is exact over positive real weights.

## 4. Stochastic comparison and reference asymptotics

The Gibbs count's consecutive probability ratio is lambda a_m/(m+1); (1) bounds it by (2). The reference has full count support and positive odds; consequently the ratio of actual mass to reference mass is weakly decreasing as m increases (zero after the maximum matching size). For any threshold, this decreasing density ratio has nonpositive covariance with the increasing threshold indicator under the reference law: use two independent draws and expand half the expectation of the product of their differences. This proves the claimed stochastic dominance. In particular decreasing functions of U have at most their reference expectations, for every finite H and lambda.

For the regular linear asymptotics, n>=1+(k-1)d, so mu tends uniformly to infinity; p tends uniformly to zero. Equation (2) is strictly increasing as a function of s>0. Its continuous root s_* lies strictly between 0 and n for large d, with the expansion in Theorem 2 obtained by substituting x_*=py and expanding y^k+lambda Lkp y=1 at y=1.

Here are details of the discrete saddle, including tail control. Put F(s)=log b(s). Its derivative is
\[
 F'(s)=\left(\frac1s+\frac1{n-s+k}\right)
 \frac{k\lambda d x^k+\lambda Lk x}{\lambda d x^k+\lambda Lk x},
 \qquad x=s/(n-s+k).
\]
In particular F'(s)>=1/s throughout (0,n]. Uniformly for |s-s_*|=O(sqrt(mu)), the first factor is (1+o(1))/mu, and the fraction is k+o(1). On the vacancy lattice s congruent to n modulo k, reference masses satisfy q(s+k)/q(s)=exp(-F(s+k)). Choose a lattice mode s_0 within k of s_*. Summing log ratios from this mode, the derivative estimate and F(s_*)=0 imply
\[
 \log(q(s)/q(s_0))=-\frac{(s-s_*)^2}{2\mu}+o(1)
\]
uniformly on each fixed window |s-s_*|<=R sqrt(mu). The factor k from F' cancels the lattice step k. For tails, F'(s)>=1/s gives F(s)>=log(s/s_*) above s_* and -F(s)>=log(s_*/s) below it. On the upper side use log(1+t/s_*)>=t/(s_*+t); on the lower side use -log(1-t/s_*)>=t/s_*. Summing the relevant consecutive terms, and ignoring at most two terms within distance 2k of the root, yields constants c_k>0 and K_k<infinity such that for every feasible lattice point
\[
 q(s)/q(s_0)\le K_k\exp\left[-c_k
 \frac{(s-s_*)^2}{s_*+|s-s_*|+k}\right].
\]
The mode ratio is at most 1; thus enlarging K_k covers |s-s_*|<=4k. For larger distances at least |s-s_*|/(4k) terms have distance >=|s-s_*|/4 from the root, giving the displayed bound directly. The central approximation supplies a normalizer at least a constant times sqrt(mu)/k. Since s_*~mu, the tail bound, after scaling by sqrt(mu), is dominated by a constant times exp(-c min(z^2,|z|)) for mu>=1; it is integrable against every fixed polynomial in |z|. Riemann sums and dominated tail estimates prove the reference Gaussian law and convergence of absolute moments. Applying stochastic dominance to indicators and nonincreasing functions (s_*-s)_+^j gives (3).

## 5. Relation to the frontier and reproducibility

This is stronger in its fixed-size scope than the one-vacancy conditional ratio bound for Steiner triples in [A6's switching note](switching-susceptibility-agent6.md), and complements [A27's soft-trimmed weighted Gibbs theorem](weighted-capped-switching-agent27.md), whose sharp lower susceptibility depends on an asymptotic mean. The new proof uses position-specific weighted thinning at each fixed matching size and a global reverse induction through higher sizes. It gives a sharp leading upper envelope on consecutive ratios, not their curvature or a matching lower envelope. A ratio upper bound permits an extra upper tail of vacancies; the saddle can also be separated from EU by more than sqrt(mu). Therefore the pointwise upper susceptibility in Lee Q9.1 remains open, and no original-problem count changes. Priority beyond the internal comparison is not established.

The [exact rational checker](../sims/check_fixed_size_star113.py) enumerates 85 examples including weighted nonlinear and parallel cases, 1413 matching states and 4342 ordered star choices; 161 statewise bounds are nonvacuous. Seven further exact high-degree binary projective Steiner triple star formulas pass. Run python3 sims/check_fixed_size_star113.py from this dossier. The [Lean finite algebra](../sims/FixedSizeStar113.lean), run with Lean 4.36.0-rc2, proves the homogeneous natural-number Bernoulli inequality, local ceiling, future product bound, product ceiling, backward induction and two abstract edge-indicator inverses; all seven declarations audit to propext and Quot.sound, no sorryAx. Homogeneity transfers the algebraic inequality to nonnegative rationals by clearing denominators; the real proof is given above. The entropy and hypergraph star counting are not fully formalized. Both mathematical review and scoped external priority review are requested.
