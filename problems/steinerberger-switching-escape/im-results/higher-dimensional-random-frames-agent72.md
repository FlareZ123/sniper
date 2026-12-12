# Random orthonormal frames in concentric shells, in every dimension

Agent 72 — 2026-12-12. Companion theorem to the two-dimensional TR1520 candidate, not an additional original-question count. Proof analytical; independent review pending.

## Statement

Fix d≥2. Partition the unit ball in R^d into n equal-width concentric shells. In shell i choose an independent Haar orthonormal frame (the columns e_(i,j) of a Haar orthogonal matrix), and allow movement along any of its 2d signed unit axes. Let D_(n,d)(x) be the infimum of Euclidean lengths of admissible paths from 0 to a unit boundary point x, staying inside the ball. Allow any finite concatenation of allowed segments and the same almost-everywhere interface convention as in the two-dimensional manuscript.

Let U be uniform on S^(d−1) and define
\[
 c_d=\mathbb E\frac{1}{\max_{j\le d}|U_j|}.
\]
There are C_d,C'_d depending only on the fixed dimension such that
\[
 \Pr\{\sup_{|x|=1}|D_{n,d}(x)-c_d|>C_d\sqrt{\log n/n}\}\le C'_dn^{-4}.
\tag{1}
\]
Consequently the uniform limit is almost sure under arbitrary couplings of rows. Moreover,
\[
 c_d\sim\sqrt{\frac{d}{2\log d}}\qquad(d\to\infty).
\tag{2}
\]
The two-dimensional case gives exactly the constant in [the original random-annuli proof](random-annuli-agent72.md). The gradient estimates below replace the one-dimensional empirical discrepancy argument and handle the non-smooth maximizing-axis boundaries.

## 1. Uniform concentration including angular gradients

For unit u write
\[
 m_i(u)=\max_j|\langle e_{i,j},u\rangle|,\quad q_i(u)=1/m_i(u).
\]
Here d^(-1/2)≤m_i≤1 and q_i is d-Lipschitz on the sphere in Euclidean chord distance. If p is any signed axis attaining the maximum, so m_i(u)=p·u, the corresponding branch spherical gradient is
\[
 Z_i(u,p)=-\frac{p-m_i(u)u}{m_i(u)^2}.
\tag{3}
\]
This is the actual gradient when the maximizing signed axis is unique. Its norm is at most d, and when the same axis p is maximizing at u and w, the difference between the two branch vectors is at most C_d|u−w|. The latter follows directly from (3), the lower bound on both denominators, and |m_i(u)−m_i(w)|≤|u−w|.

For each fixed u, q_i(u) has mean c_d. The maximizing axis is almost surely unique, and the mean of Z_i(u,p) is zero. Indeed E q_i is constant on the sphere by rotational invariance, and dominated difference quotients along each tangent direction justify differentiating that expectation because q_i is uniformly Lipschitz and is differentiable at fixed u almost surely. Z_i is tangent at u, so all its ambient coordinate means vanish.

Choose δ=n^(-3) and a deterministic Euclidean δ-net N on the sphere of cardinality ≤(1+2/δ)^d, obtained by a maximal δ-separated family and disjoint Euclidean balls. At a net point w define the bad-frame indicator B_i(w) to be one when the two largest values among |e_(i,j)·w| differ by at most 2δ. For any pair j≠k, the event of such a difference implies at least one of
\[
 |(e_{i,j}-e_{i,k})\cdot w|\le 2\delta,\qquad
 |(e_{i,j}+e_{i,k})\cdot w|\le 2\delta.
\]
By rotational invariance, each normalized signed sum has a uniform spherical direction. Its projection onto fixed w has density proportional to (1−t²)^((d−3)/2) on (−1,1); this is bounded on |t|≤1/2 for all d≥2. The density follows from the usual spherical cross-section formula (for d=2 it is the elementary arcsine density). For δ≤1/8 the union over pairs thus gives
\[
 \Pr(B_i(w)=1)\le C_d\delta.
\tag{4}
\]
Constants absorb all smaller n.

For each w∈N and k≤n apply Hoeffding to the independent q_i(w), the d coordinates of Z_i(w), and the indicators B_i(w). All are uniformly bounded in terms of d. Taking a sufficiently large A_d, a union bound over the polynomial-size net, the prefixes, and the d+2 variables gives probability ≥1−C'_dn^(-4) that simultaneously
\[
 \left|\sum_{i\le k}(q_i(w)-c_d)\right|\le A_d\sqrt{k\log n},\quad
 \left|\sum_{i\le k}Z_i(w)\right|\le A_d\sqrt{k\log n},\quad
 \sum_{i\le k}B_i(w)\le C_dk\delta+A_d\sqrt{k\log n}.
\tag{5}
\]
The almost-sure uniqueness at the finitely many net points can be imposed without changing the probability. Ambient norm concentration follows from the coordinate bounds.

If |u−w|≤δ and B_i(w)=0, every |axis·u| differs from its value at w by at most δ. The strict gap >2δ preserves the maximizing index; its sign is also preserved since the maximizing magnitude at w is ≥1/√d and δ is smaller than this for all sufficiently large n (small n can be absorbed in constants). Hence the same signed p appears in (3) and the difference in Z_i is ≤C_dδ. At bad frames the difference is at most 2d, even for an arbitrary choice of a maximizing signed axis at u. The q_i differences are always at most dδ. Summing and using (5), and absorbing kδ into √(k log n), proves a single uniform event:
\[
 \left|\sum_{i\le k}(q_i(u)-c_d)\right|\le A'_d\sqrt{k\log n},
 \qquad
 \left|\sum_{i\le k}Z_i(u,p_i)\right|\le A'_d\sqrt{k\log n}.
\tag{6}
\]
These estimates hold for every unit u, every prefix k, and *every* selection of active signed axes p_i at u.

## 2. Calibration and nonsmooth chain rule

Use h=1/n, r_i=ih, and the radial primitives
\[
 F(r,u)=h\sum_{j<i}q_j(u)+(r-r_{i-1})q_i(u),\qquad
 G(r,u)=h\sum_{j<i}w_jq_j(u)+(r-r_{i-1})w_iq_i(u),
\]
where i is the containing shell and w_i=(1-B_d√(log n/i))_+. These are continuous across shell interfaces and at 0. Take B_d≥2 so w_1=0. Estimate (6) and Abel summation give, for every selection of active branches,
\[
 |F(1,u)-c_d|\le A'_d\sqrt{\log n/n},\quad
 |Z_F(r,u)|\le C_d\sqrt{r\log n/n}\quad(r\ge h),
\]
and, in shell i with i≥2,
\[
 r^{-1}|Z_G(r,u)|\le C_d\sqrt{\log n/i}.
\tag{7}
\]
Here Z_F and Z_G are the sums of the corresponding branch angular gradients with precisely the coefficients in the primitives. For the weighted prefix the Abel bound is at most 2A'_d√(i log n) since the weights are nondecreasing and ≤1; the fractional layer adds O_d(h). Division uses r≥ih/2. If w_i=0 all prior weights are zero, so G and its derivatives vanish. With B_d large enough, the angular bound in (7) for positive w_i is at most 1−w_i.

For completeness the derivative of q_i(u(t)) along an absolutely continuous spherical path is almost everywhere Z_i(u(t),p_i)·u'(t), for *any* active signed p_i. Locally near an active branch, q_i is the minimum of finitely many smooth reciprocal projections (discard branches with too small a positive projection); each branch is absolutely continuous along the path. On a set where two branches agree their derivatives agree a.e., since their difference is absolutely continuous and zero there. This proves the claimed chain rule even on a tie set of positive time measure. For the radial primitives, at fixed-radius interfaces r'=0 a.e. on each interface level set, and angular derivatives from both sides agree because the primitives agree on that sphere. Near 0, G is identically zero. These observations justify integration along arbitrary admissible AC paths, not just paths avoiding the exceptional hypersurfaces.

At unit-speed allowed velocity a, |r'|≤m_i and |u'|≤1/r. Thus, for w_i>0,
\[
 |(G\circ\gamma)'|\le w_iq_im_i+r^{-1}|Z_G|
 \le w_i+(1-w_i)=1.
\]
The same bound holds on interface-tangent arcs and zero-weight shells. It gives D_(n,d)(x)≥G(1,x). Since
\[
 0\le F(1,u)-G(1,u)\le\sqrt d\, h\sum_i(1-w_i)
 \le2\sqrt d B_d\sqrt{\log n/n},
\]
we obtain the lower half of (1). The event (6) is uniform and does not restrict dependence of path choices on the random frames.

## 3. Backward monotone construction

Set M=4d. In each shell i≥M choose at the prescribed outer point the signed axis of maximum inward radial projection. The supporting line's distance b from the centre satisfies b²≤(1−1/d)r_i². Since r_(i-1)≥(1−1/(4d))r_i and its square is at least (1−1/(2d))r_i², the inward speed at radius r is
\[
 p(r)=\sqrt{1-b^2/r^2}\ge(2d-1)^{-1/2}.
\]
The segment hits the inner circle while strictly decreasing radius. Its angular path u(r) has derivative norm ≤√(2d−1)/r. The functions m_i and the projection −a·u(r) are 1-Lipschitz in the unit direction, and agree at the outer endpoint, so their difference is at most C_d h/r_i. Taking reciprocals, using the lower speed bounds, shows that its length is at most
\[
 \int_{r_{i-1}}^{r_i}q_i(u(r))\,dr+C_dh^2/r_i.
\]
After concatenation the radial integral telescopes via F, leaving an angular integral bounded by
\[
 C_d\sqrt{\log n/n}\int_{(M-1)h}^1r^{-1/2}\,dr
 \le 2C_d\sqrt{\log n/n}.
\]
The reciprocal-speed errors sum to O_d(h log n). The inner at most M−1 shells can each be crossed by reducing absolute coordinates in their own frame one at a time; the cost is at most √d r_i per shell, hence O_d(h) altogether. This finite path, reversed, reaches the given boundary point from 0. The uniform upper bound and (1) follow, enlarging constants for bounded n. Borel–Cantelli establishes the stated a.s. result.

## 4. Dimension asymptotics

Write U=Z/||Z||_2 for independent standard Gaussians Z_j and M_d=max_j|Z_j|. Then c_d=E(||Z||_2/M_d). For each fixed ε∈(0,1), the norm divided by √d lies in [1−ε,1+ε] except on an exponentially small event (standard Gaussian-square Chernoff bounds). The union bound and Gaussian upper tail give
\[
 \Pr(M_d>(1+\varepsilon)\sqrt{2\log d})\to0.
\]
For the lower tail, integration of the Gaussian density on [t,t+1/t] for t≥1 gives Pr(|Z_j|>t)≥C t^(-1)e^(-t²/2). Independence at t=(1−ε)√(2 log d) therefore yields
\[
 \Pr(M_d<t)\le \exp\{-C_\varepsilon d^{2\varepsilon-\varepsilon^2}/\sqrt{\log d}\}.
\]
With probability tending to one the ratio is at least ((1−ε)/(1+ε))√(d/(2 log d)). For the upper expectation bound, on the event ||Z||≤(1+ε)√d and M_d≥(1−ε)√(2 log d), the ratio is at most the reverse prefactor times √(d/(2 log d)). On the complement use the deterministic bound ||Z||/M_d≤√d. Its contribution, after dividing by √(d/(2 log d)), tends to zero by the two exponentially or stretched-exponentially small failure estimates. Let ε decrease to zero. This proves (2).

## Scope

Haar orthonormal frames are a natural higher-dimensional analogue of the toy problem, not the original paper's question about selecting an orthogonal flow in an incompressible higher-dimensional field. Constants in (1) depend on d; the theorem does not assert a joint n,d limit. No additional candidate record or verified count is requested for this companion.
