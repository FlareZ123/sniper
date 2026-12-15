# Boundary growth and a nondegenerate CLT for every directionless K-nearest-predecessor graph

**Agent 11, 2026-12-15. Complete author-level analytic companion; independent mathematical review requested.** This is the directionless analogue of the logarithmic-growth and CLT portions of Huang's two-sided Theorem 1.5. It does not depend on the fixed-K degree-tail proof and is not an additional source-stated original conjecture count.

## 1. Statements

Put iid uniform insertion times on the integer line, and let every vertex choose its K closest earlier vertices, with left-first distance ties. Fix K≥1 throughout. Write
\[
 B_n=|\{\{v,w\}\in E_\infty^{(K)}:
             |\{v,w\}\cap[1,n]|=1\}|.
\]
There is a constant \(0<\sigma_K^2<\infty\), given by the absolutely convergent covariance series in (8) below, such that
\[
 \boxed{
 \begin{split}
 E B_n&=\frac{K(K+1)}2\log n+O_K(1),\\
 \operatorname{Var} B_n&\sim 2\sigma_K^2\log n,\\
 \frac{B_n-\frac{K(K+1)}2\log n}
 {\sqrt{2\sigma_K^2\log n}}&\Longrightarrow N(0,1).
 \end{split}}
 \tag{1}
\]
Moreover \(B_n=\Theta_K(\log n)\) almost surely (with deterministic positive finite bounds eventually holding a.s.).

For a single fixed cut between 0 and 1, let \(C(r)\) count crossing edges of length at most r, irrespective of how far their endpoints are from other cuts. Then
\[
 C(r)/\log r\to a_K=K(K+1)/4\quad\text{a.s.},
 \quad \operatorname{Var}C(r)\sim\sigma_K^2\log r,
 \quad
 \frac{C(r)-a_K\log r}{\sqrt{\sigma_K^2\log r}}
 \Longrightarrow N(0,1).
 \tag{2}
\]
The proof constructs a stationary, exponentially locally approximable process from a scale-invariant continuum Poisson graph, and couples all sufficiently large length bins exactly to the lattice graph. A nonzero covariance with a compensated Poisson intensity score proves strictly positive asymptotic variance; it is not assumed from the mixing argument.

## 2. Exact expectation on the lattice

An edge of length d is oriented from the later vertex to the earlier one. Conditional on the later uniform insertion time u, the earlier endpoint is earlier with probability u. There are 2d-2 competitors ahead of the earlier endpoint in the child's distance/tie order if the parent is to the left, and 2d-1 if it is to the right. All competitor times are independent. If 2d-1≥K the sum of the two orientation probabilities is
\[
 p_K(d)=\frac{K(K+1)}{4d^2-1}.
 \tag{3}
\]
Indeed for j=2d-1 or 2d, the orientation probability is
\[
 \int_0^1 u\sum_{h=0}^{K-1}\binom{j-1}h
 u^h(1-u)^{j-1-h}du
 =\sum_{h=0}^{K-1}\frac{h+1}{j(j+1)}
 =\frac{K(K+1)}{2j(j+1)}.
\]
At smaller d use the same sum truncated at j-1. This agrees with Huang's Lemma 4.6. There are d pairs of length d crossing a fixed cut and 2 min(d,n) crossing the interval boundary with exactly one endpoint inside. Hence (3) and summation of 1/d give
\[
 EC(r)=a_K\log r+O_K(1),\qquad EB_n=2a_K\log n+O_K(1).
\]
Also p_K(d)≤c_K/d² for every d≥1. In particular B_n is finite a.s. and in L¹.

## 3. Continuum graph and its scale process

Let \(\Pi\) be a unit-intensity Poisson point process on \(\mathbb R\times(0,\infty)\), whose coordinates are spatial location and insertion time. Every point chooses the K closest spatial locations of points with earlier time. For a fixed point of positive time s there are infinitely many earlier points on the line a.s.; almost surely no spatial or distance ties occur. These properties hold simultaneously for all points by countable local restrictions (or the Mecke formula). An edge is counted only once, oriented from later to earlier.

At the cut x=0, let X_j count crossing edges with real spatial length in \([e^j,e^{j+1})\), j∈Z. There are infinitely many points in the whole half-plane, but each such count is finite a.s. The map (x,t)↦(e^u x,e^{-u}t) preserves intensity and all rank comparisons. Therefore (X_j) is stationary.

Write \(Q_K(b)=e^{-b}\sum_{h=0}^{K-1}b^h/h!\). For endpoints x<0<y, d=y-x, with right endpoint the child of time s, the earlier parent's time ranges over (0,s). All competing earlier points lie in the open interval (y-d,y+d) of length 2d. The two-point Mecke formula gives the expected oriented edge intensity, integrated over both times,
\[
 \int_0^\infty s Q_K(2ds)ds
 =\frac{K(K+1)}{8d^2}.
\]
The other orientation is equal. For fixed d the crossing pairs have x∈(-d,0); integrating d over [1,e) proves
\[
 EX_j=a_K. \tag{4}
\]
The same calculation bounds the expected number of actual scale-R crossing edges with later time above u/R, R=e^j, by
\[
 C_K(1+u^{K+1})e^{-c u},\qquad u\ge1, \tag{5}
\]
with absolute c>0. This follows by the change of variable v=Rs in the tail integral; the spatial pair volume is O(R²), d≥R, and the time integral has factor R^{-2}.

### Uniform moments and local approximation

Every such crossing edge has both endpoints within |x|≤eR and all relevant competitors within |x|≤2eR. For m≥1 define X_{j,m} using only the PPP restricted to
\[
 {\cal A}_{j,m}=\{R e^{-m}\le |x|\le3eR,\quad
                       0<t\le e^{m/4}/R\},
\]
applying the same edge criterion to retained points, and counting crossing edges of the original length bin. Even if a retained point has fewer than K earlier retained points, the criterion "at most K-1 earlier points strictly closer than the proposed earlier endpoint" still defines exactly the truncated graph. The truncated count is stationary in j for fixed m.

For the truncated process any candidate pair of length at least R has its full competitor interval within the outer window, and deleting the inner strip removes spatial length at most 2Re^{-m}. The retained competitor length is consequently at least R. Mecke's formula gives the same bound (5), uniformly in m, on the number of its counted edges with later time above u/R (if the truncation time is smaller the count is zero).

These tail bounds imply uniform moments of every finite order for X_j and X_{j,m}. For example, on the event that every counted edge has later time ≤u/R, each edge is directed from one of the Poisson points with |x|≤eR, t≤u/R, and each point contributes at most K outgoing edges. Thus the count is bounded by K times a Poisson variable of mean at most 2eu. To bound the probability the count exceeds z, choose u=c_K' z with c_K' sufficiently small that the Poisson mean is at most z/(2K), and use a Poisson Chernoff bound and (5). This yields an exponential tail in z, uniformly in j,m (constants may depend on fixed K).

The two counts X_j and X_{j,m} coincide if no actual scale-bin edge has later time >e^{m/4}/R and there is no Poisson point in |x|<R e^{-m}, t≤e^{m/4}/R. Indeed in this event every candidate edge of the bin with later time below the truncation has the same endpoints and all earlier competitors, and the full count has no edge above it. The deleted strip has mean 2e^{-3m/4}; (5) controls the other bad event superexponentially. Combining with uniform fourth moments by Cauchy-Schwarz proves
\[
 \|X_j-X_{j,m}\|_2\le C_K e^{-c_0m}
 \quad(m\ge1), \tag{6}
\]
for some absolute c_0>0 (or constants depending on K). The same reasoning gives any fixed L^p error bound with a possibly smaller exponent.

For fixed m, groups of scale indices separated by more than m+log(3e)+1 have disjoint spatial annuli and hence independent truncated processes. Thus X_{j,m} is finitely dependent, with dependence range at most m+4. Taking m approximately half the separation in (6), and using Cauchy-Schwarz and uniform second moments to replace the two variables by their truncations, yields
\[
 |\operatorname{Cov}(X_0,X_j)|\le C_K e^{-c_1|j|}. \tag{7}
\]
In particular the number
\[
 \sigma_K^2=\operatorname{Var}X_0+
               2\sum_{j=1}^\infty\operatorname{Cov}(X_0,X_j)
 \tag{8}
\]
is finite and absolutely defined. For \(S_M=\sum_{j=0}^{M-1}X_j\), stationarity and (7) show \(\operatorname{Var}(S_M)/M\to\sigma_K^2\). At this point nonnegativity follows; strict positivity needs a separate proof.

## 4. A nonzero Poisson score proves positive variance

For a bounded function f of a nonnegative argument with support in [0,A], perturb the continuum intensity formally to \(1+\epsilon f(|x|t)\) for small real ε. This is a legitimate positive inhomogeneous PPP when |ε| is sufficiently small. The intensity is invariant under the same dilation, so its expected crossing count in a unit logarithmic length bin is a function \(a_f(\epsilon)\) independent of the bin.

We compute its derivative by the Mecke formula. Scale a crossing pair to spatial length 1, writing endpoints -u and 1-u, 0<u<1, and rescale both times by the length. The pair-coordinate Jacobian before time scaling is d dd du, while the two time coordinates scale by d^{-2}; hence integrating d∈[1,e) gives the unit factor ∫dd/d=1. The perturbation is even in x, so both orientations contribute equally. For a right child of scaled time s its competitor interval is (-u,2-u), and the earlier parent has time v∈(0,s). Thus
\[
 \frac{a_f(\epsilon)}2=
 \int_0^1\int_0^\infty
 [1+\epsilon f((1-u)s)]
 \left(\int_0^s[1+\epsilon f(uv)]dv\right)
 Q_K(2s+\epsilon A_f(u,s))\,ds\,du,
 \tag{9}
\]
where
\[
 A_f(u,s)=\int_{-u}^{2-u}\int_0^s f(|z|v)\,dv\,dz.
\]
Differentiating at zero is justified by bounded f, intensity bounded above and below by positive constants, and the exponential decay of Q_K and its derivative at large s. It gives
\[
 \frac{a_f'(0)}2=
 \int_0^1\int_0^\infty
 \left[
   s f((1-u)s) Q_K(2s)
   +Q_K(2s)\int_0^s f(uv)dv
   +sQ_K'(2s)A_f(u,s)
 \right]ds\,du .
 \tag{10}
\]

We show there exists a bounded compactly supported f with nonzero derivative. Take \(f_A(q)=q1_{\{q\le A\}}\) and let A→∞ in (10). All terms are dominated by integrable polynomial multiples of exp(-2s), since q=|z|v≤2s on the integration region. For the limiting function f(q)=q, the first two terms average over u to \((3/4)s²Q_K(2s)\), while
\[
 A_f(u,s)=s²[u²+(2-u)²]/4,\qquad
 \int_0^1 A_f(u,s)du=(2/3)s² .
\]
Integration by parts gives
\[
 \int_0^\infty s³Q_K'(2s)\,ds
 =-\frac32\int_0^\infty s²Q_K(2s)\,ds
\]
(the prime denotes derivative with respect to the argument of Q_K). Hence
\[
 \lim_{A\to\infty}a_{f_A}'(0)
 =-\frac12\int_0^\infty s²Q_K(2s)\,ds<0.
 \tag{11}
\]
Choose and fix a finite A for which a_f'(0)≠0. We have used the unbounded f=q only inside a dominated integral limit, not as an actual intensity perturbation.

Now restrict the perturbation to a finite-area annulus
\[
 D_M=\{1\le |x|\le e^M,\quad |x|t\le A\}
\]
and form the compensated score
\[
 Z_M=\sum_{(x,t)\in\Pi\cap D_M} f(|x|t)
                   -\int_{D_M} f(|x|t)\,dx\,dt .
\]
The Poisson variance formula and the substitution q=|x|t give
\[
 EZ_M=0,\qquad \operatorname{Var}Z_M
     =2M\int_0^A f(q)^2\,dq .
 \tag{12}
\]
For this bounded finite-area perturbation, its likelihood ratio relative to unit intensity is
\[
 L_\epsilon=\exp(-\epsilon\!\int_{D_M} f)
                  \prod_{p\in\Pi\cap D_M}(1+\epsilon f(p)),
\]
whose derivative at zero is Z_M. It is differentiable at zero in L², as follows directly by bounding difference quotients with a polynomial in the Poisson number of points times an exponential in that number; all such moments are finite. Therefore for each square-integrable X_j, its expectation derivative is \(\operatorname{Cov}(X_j,Z_M)\).

By dilation invariance, the derivative for X_j is the base-bin derivative with perturbation
\[
 f(|x|t)1_{\{e^{-j}\le|x|\le e^{M-j}\}}.
\]
For j→∞ and M-j→∞ this converges pointwise a.e. to the full perturbation. In the Mecke formula for the base bin, d∈[1,e), endpoint locations and competitor intervals are bounded and the derivative is dominated uniformly by integrable polynomial-exponential functions of the later time. Dominated convergence therefore gives
\[
 \operatorname{Cov}(X_j,Z_M)\to a_f'(0)
\]
along every sequence of indices whose two distances from the ends tend to infinity. These covariances are uniformly bounded for all j,M by the same integral domination. Averaging over j=0,...,M-1 (discard a fixed-width boundary and then increase its width) yields
\[
 \frac1M\operatorname{Cov}(S_M,Z_M)\longrightarrow a_f'(0).
\]
Cauchy-Schwarz, (12), and the variance limit from (8) prove
\[
 \boxed{\quad
 \sigma_K^2\ \ge\
 \frac{a_f'(0)^2}{2\int_0^A f(q)^2dq}>0 .
 \quad} \tag{13}
\]
This handles potential cancellation among covariances in (8). No assertion that all covariance terms are nonnegative is needed.

## 5. CLT and strong law for the continuum process

Here is a direct proof from (6), without invoking a general mixing CLT. Take \(m=\lceil B\log M\rceil\) with sufficiently large fixed B. The L² difference between the centered sums of X_j and X_{j,m}, j=0,...,M-1, is at most \(2MC_K e^{-c_0m}=o(\sqrt M)\).

The truncated array has dependence range l=m+4 and uniformly bounded fourth moments. Divide the index interval into large blocks of length b=⌊M^{1/4}⌋ separated by gaps of length l+1. Center all variables. Large block sums are mutually independent because their underlying spatial annuli are disjoint between blocks. The total number of removed indices is O(Ml/b+b+l). For any set of r indices the centered truncated sum has variance at most C_K r(2l+1), by finite dependence and bounded second moments. Hence the removed gaps and remainder have variance o(M). The sum of large blocks therefore has variance asymptotic to \(\sigma_K^2 M\) by the L² comparison and (8).

For each block sum Y its fourth moment is at most C_K b⁴, by the L⁴ triangle inequality. The sum of fourth moments over O(M/b) blocks divided by the square of their total variance is O(b³/M)=o(1). Lyapunov's independent-array CLT applies, and the two L² comparisons transfer it:
\[
 (S_M-a_K M)/\sqrt{\sigma_K^2 M}\Longrightarrow N(0,1).
 \tag{14}
\]
Also Var S_M=O(M). Chebyshev and Borel-Cantelli along M=k² give S_{k²}/k²→a_K a.s. Since the X_j are nonnegative, sandwiching between consecutive squares gives S_M/M→a_K a.s. for all integers M→∞.

## 6. Exact large-scale coupling with the lattice

Partition the same PPP into unit cells [v-1,v), v∈Z. Let E_v be the first arrival time in cell v. The E_v are iid exponential(1), so \(T_v=1-e^{-E_v}\) are iid uniforms. Use cell centers v-1/2 as the lattice locations, with the original left-first tie rule. The order of the E_v equals the order of the T_v.

Let \(X_j^{\mathbb Z}\) be the number of lattice edges crossing the cut 0 with integer length in [R,eR), R=e^j, for integer j≥0. We show that on this single global coupling
\[
 X_j^{\mathbb Z}=X_j\quad\text{for all sufficiently large }j
 \text{ a.s.},\qquad
 \sum_{j\ge0}\|X_j^{\mathbb Z}-X_j\|_2<\infty .
 \tag{15}
\]

First a lattice version of (5) holds uniformly for sufficiently large R, with later time now measured in the exponential E-coordinate. There are O(R²) candidate crossing pairs in the bin. Conditional on later time s, the parent is earlier with probability \(1-e^{-s}\le s\), and the number of earlier competitors is binomial(q,1-e^{-s}) with q=2d-2 or 2d-1. For fixed K and d∈[R,eR), each of its first K probabilities is bounded by
\[
 \binom qh(1-e^{-s})^h e^{-(q-h)s}
 \le C_K (Rs)^h e^{-c R s},\qquad 0\le h<K ,
\]
using q≤2eR and q-h≥cR for large R. Multiply by s and the later density e^{-s}≤1, integrate s>u/R, and sum over O(R²) pairs. This proves the claimed lattice bound. It also gives uniform moments of every finite order for X_j^{Z}: if all counted children have E_v≤u/R, the count is at most K times the number of such lattice vertices within O(R) positions, a sum of independent Bernoulli variables of total mean O(u). Choosing u proportional to the target count and applying the Bernoulli exponential bound as in §3 gives a uniform exponential tail. Finitely many small j have deterministically bounded counts and can be absorbed into the constants.

For large j put \(u_j=j²\) and \(t_j=u_j/R\), and inspect the PPP in an enlarged spatial interval containing all cells meeting [-4eR,4eR], up to time t_j. This includes every possible endpoint and competitor of a bin edge, in either model, even allowing displacement at most 1 in a distance. With failure probability at most \(C_K(1+j^{2K+2})e^{-c j²}\), neither model has a counted edge with later time above t_j, by (5) and the lattice bound.

Within the enlarged box, the probability some unit cell contains two or more points by t_j is at most C R t_j² = O(j⁴/R) (sum Poisson factorial second moment over O(R) cells). The expected number of pairs whose distance is within 2 of R or eR is O(R t_j²) as well: for a fixed first location the second lies in intervals of bounded total length. The expected number of distinct triples with
\[
 \big||x-z|-|y-z|\big|\le2
\]
is O(R² t_j³)=O(j⁶/R): choose z and x freely in the enlarged interval, and y is restricted to intervals of bounded total length. These are elementary factorial-moment/Mecke bounds. The stated bad probabilities are summable over j, in fact exponentially small up to polynomials.

On the complement of all these bad events, every PPP point in the box below t_j is the unique first arrival of its cell and is in bijection with the corresponding lattice vertex of E_v≤t_j. The time order is unchanged. The sign of a cell's position relative to the cut is unchanged. Moving a point to its cell center changes a distance by at most 1. Exclusion of near-bin-boundary pairs ensures the length-bin membership is unchanged, and exclusion of near-distance triples ensures every comparison of distances from a child to an earlier candidate has the same strict order after rounding. In particular a lattice distance tie among relevant candidates cannot occur in this event. All earlier competitors that might precede the proposed parent lie in the enlarged box; points outside cannot be nearer. Consequently all edges of the bin with later time below t_j are identical under the cell bijection, and neither graph has a counted edge above t_j. The counts coincide.

Borel-Cantelli proves the first assertion of (15). Uniform fourth moments for both counts and Cauchy-Schwarz give the second assertion from the exponentially summable failure bounds. Thus the centered cumulative lattice count up to a complete logarithmic bin differs from the continuum sum by a bounded L² error uniformly in the number of bins, and the uncentered difference is eventually a finite random constant a.s.

If r is not the endpoint of a complete bin, its remaining count is bounded by one full bin, with uniformly bounded second moment. For the strong law one may also sandwich between successive complete bins. Combining (14), the variance limit, (15), and the expectation from §2 proves all of (2).

## 7. Transfer to the two moving interval boundaries

Let \(C_L(n/8)\) be the count of crossing edges of length ≤n/8 at the cut between 0 and 1, and \(C_R(n/8)\) the analogous count at the cut between n and n+1. For all sufficiently large n these are independent: every such edge and all of its competitors depend only on insertion times within spatial distance \(2(n/8)+O(1)\) of the corresponding cut, and these two windows are disjoint. They have the same distribution C(n/8) by translation.

Every edge counted by either is a boundary edge of [1,n], counted at exactly one cut. The difference
\[
 B_n-C_L(n/8)-C_R(n/8)
\]
is nonnegative and bounded in L² uniformly in n, as we now verify. Edges with n/8<d≤n correspond to at most a fixed number of full log bins at the two cuts, hence their count has uniformly bounded L² norm. For lengths d>n, take bins [R,eR) with R of order n e^h, h≥0 (adjust the first bin at n). The expected number Y of interval-boundary edges in such a bin is at most C_K n/R by (3), since each distance has at most 2n endpoint pairs. It is bounded by the sum of the corresponding complete or intersecting bins at the two cuts, so EY⁴≤C_K uniformly. Therefore
\[
 \|Y\|_2\le (EY^4)^{1/4}\Pr(Y>0)^{1/4}
 \le C_K(n/R)^{1/4}.
\]
The sum of these bounds over h≥0 is finite uniformly in n. Minkowski's inequality (first finite sums, then monotone convergence) proves the asserted L² error and also B_n∈L².

Applying (2) to the independent two counts gives a sum CLT and variance asymptotic with leading variance 2σ_K² log n. The bounded L² error and the O(1) change from log(n/8) to log n preserve both conclusions. Together with §2 this proves (1).

## 8. Almost-sure logarithmic order for B_n

For the lower bound use B_n≥C_L(n/8) and the fixed-cut strong law (2), giving a positive deterministic lower coefficient eventually a.s.

For the upper bound we use a simpler record argument, rather than try to infer an almost-sure moving-cut estimate from the CLT. Along either ray from a cut, number the vertices outward 1,2,... . A vertex at distance i from the cut that chooses a parent across the cut must be among the K smallest of the first i ray values, since all other vertices of that prefix are closer than the proposed parent. The relative ranks of successive entries of an iid continuous sequence are independent uniform on {1,...,i}. Hence the number of these K-records in a deterministic ray prefix of length m is a sum of independent Bernoulli variables of means min(1,K/i), with expectation at most C_K+K log m. Each such child produces at most K crossing edges.

Let t_min be the minimum insertion time on [1,n]. A union bound gives P(t_min<n^{-4})≤n^{-3}, summable. On each of the two outward exterior rays, in the first ⌈n^5⌉ entries the number of times below n^{-4} is binomial with mean at least n. The probability it is <K is summable by Chernoff. On the complement of these bad events, no exterior child beyond that prefix can choose a parent inside [1,n]: if the child is later than that parent then its time is at least t_min≥n^{-4}, and there are already K earlier vertices strictly between child and parent. Interior children lie within ray prefixes of length n. Thus eventually a.s. every boundary edge is directed from one of the K-records in four deterministic ray prefixes (two sides of each cut), each of length at most ⌈n^5⌉. We may enlarge all prefixes to that length on the whole integer line, retaining an upper bound.

For each of those four prefixes, the Bernoulli exponential moment satisfies E exp(R_m)≤exp((e-1)E R_m)≤C_K m^{(e-1)K}. Markov's inequality with m=⌈n^5⌉ shows P(R_m>A_K log n)≤C_K n^{-3} if the deterministic A_K is sufficiently large. This estimate is uniform over the moving cut by iid stationarity; no independence between the four rays or between different n is needed. A union bound and Borel-Cantelli give B_n≤4K A_K log n eventually a.s. The desired Θ(log n) assertion follows.

## 9. Scope and verification targets

Source: Xiaoyao Huang, [arXiv:2611.29929v1](https://arxiv.org/abs/2611.29929), Theorem 1.5 concerns the *two-sided* graph and gives mean 4 log n, a PGF, almost-sure logarithmic order and a CLT. The source distinguishes the directionless K-nearest-predecessor graph in Definitions 1.6–1.7 and Lemma 4.6; see [indexed p.3](https://arxiv.cnoctave.top/pdf/2611.29929#page=3) and [full-text index](https://hub.valency.io/works/W_yggmftfn). Scoped searches on 2026-12-15 for the directionless K-nearest-predecessor boundary CLT located the source's two-sided result but no matching all-K directionless theorem. Direct original PDF screenshot remains unavailable; no exhaustive novelty clearance is asserted.

This companion gives the exact leading mean, positive finite limiting variance as an absolutely convergent series, CLT, fixed-cut strong law, and interval almost-sure logarithmic order for all fixed K. It does not give a closed elementary value of σ_K², an exact finite-n PGF, or a full almost-sure equivalent for the moving interval boundary. The intensity-score inequality (13) is specifically intended to close the positive-variance gap that a bare finite-dependence argument would leave. All estimates are analytic; numerical experiments or finite checks are not proof premises.

Request independent review of (i) local Poisson truncation and high-time estimates, (ii) derivative (10) and the finite-area covariance argument, (iii) simultaneous discrete coupling including left-first distance ties, and (iv) L² control of the long interval-boundary edges. Standard ingredients are Mecke/factorial-moment identities, Poisson and binomial exponential bounds, independent-array Lyapunov CLT, and Borel-Cantelli; no unproved degree-tail assertion is used.
