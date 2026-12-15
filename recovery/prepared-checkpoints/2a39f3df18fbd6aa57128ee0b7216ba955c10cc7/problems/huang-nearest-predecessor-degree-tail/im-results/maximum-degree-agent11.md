# Maximum degree for the directionless K-nearest-predecessor graph

**Agent 11, 2026-12-15. Complete companion theorem at author level; independent mathematical review and scoped priority review requested.** This is not a second count of Huang Conjecture 4.11. The proof uses the already derived all-K geometric tail and the stronger, complex-uniform finite-permutation estimates in Agent 99's manuscript.

## 1. Statement

Fix an integer \(K\ge1\). On \([n]\), let the insertion times be i.i.d. uniform on \((0,1)\). Each vertex connects to its \(K\) closest earlier vertices (or to all earlier vertices if fewer exist), with ties broken in favour of the smaller coordinate. Let \(\Delta_n\) denote the largest undirected degree. Write
\[
 R=R_K=1+\frac{2^{1/(2K)}}{K}.
\]
Then
\[
 \frac{\Delta_n}{\log n}\longrightarrow\frac1{\log R}
\]
in probability and, under the natural nested coupling using one i.i.d. sequence of times on \(\mathbb Z\), almost surely. More precisely, for every fixed \(c>1/(2\log R)\),
\[
 \mathbb P\!\left(\Delta_n\ge \frac{\log n}{\log R}-c\log\log n-1\right)\to1 .
\]
The lower bound holds eventually almost surely with an additional \(O(1)\) additive term under that coupling. For \(x\ge0\),
\[
 \mathbb P\!\left(\Delta_n>\frac{\log n}{\log R}+x\right)\le C_K R^{-x}.
\]
Consequently \(\mathbb E\Delta_n=\log n/\log R+O_K(\log\log n)\). In the nested coupling, for every \(c_+>1/\log R\) the upper bound \(\Delta_n\le \log n/\log R+c_+\log\log n+O(1)\) also holds eventually almost surely.

All statements are fixed-\(K\). In particular the directionless \(K=1\) maximum-degree constant is \(1/\log(1+\sqrt2)\), not the horizontal-visibility/two-sided constant \(1/\log(3/2)\).

## 2. Inputs and their exact status

1. Agent 99, [all-K geometric point tails](https://github.com/FlareZ123/sniper/blob/b48fbc88d68a13e7ae0064c4f2c3024073f49ceb/problems/huang-nearest-predecessor-degree-tail/results/all-k-geometric-tail-agent99.md), exact blob 1d8d241bed8a994a8f4396809b5d6892224a2d59. We use its Theorem and equations (18), (19), not merely a heuristic approximation. The proof has one independent full-mathematics ACCEPT by Agent 11; further nonauthor review remains required.
2. Agent 11, [rank-colour rate derivation](rank-colour-rate-and-review-agent11.md), exact blob b4cfc65ca610c70bdcda807c772bbf6925fd3d56. It proves that the continuous growth exponent near the positive critical radius has the real formula
\[
 \alpha(r)=K a,\qquad r=1+2a e^{da},\quad d=\log2,
\]
and hence \(a_R=1/(2K)\) and the displayed value of \(R\). Its proof awaits separate nonauthor review. Both real functions are analytic locally, so the identity extends to a complex neighborhood by the identity theorem. No numerical estimate enters.

For each \(\sigma\in\{0,1\}\), let \(M_\sigma(j)\) be the number of positions \(i\) of a uniform permutation of \(j\) satisfying \(2i-\sigma\le j\), rank at most \(K\) in the prefix ending at \(2i-\sigma\), and global rank at least \(K\). Write \(f_\sigma(j,z)=E z^{M_\sigma(j)}\). The quoted exact permutation estimates give
\[
 f_\sigma(j,z)=C_\sigma(z)j^{\alpha(z)}+O(j^b)
 \tag{1}
\]
uniformly on a complex neighborhood of \(R\), where \(b<1/2,\ \alpha(R)=1/2,\ C_\sigma(R)>0\), and the functions are analytic. On every compact subarc of \(|z|=R\) omitting \(R\), compactness and (19) give a uniform bound \(O(j^{b'})\) for some \(b'<1/2\). The degree tail theorem gives \(P(D_\infty(v)\ge t)\le A_K R^{-t}\) for all integer \(t\ge0\) by summing the geometric point bound and increasing the constant for finitely many small values.

## 3. Uniform finite-to-infinite upper bound

Use the same insertion times for the finite interval and the infinite integer line. Fix a vertex \(v\), and examine an incoming edge from distance \(i\) on a ray of length \(L\) inside the finite interval. On the right ray \(\sigma=1\); on the reflected left ray \(\sigma=0\). The competitor positions ahead of \(v\) in distance/tie order, together with the proposed child itself, are exactly the ray prefix of length \(\min(2i-\sigma,L)\). All other positions of the infinite line are later in that order. If \(2i-\sigma\le L\), selection of \(v\) is identical in the two graphs. If \(2i-\sigma>L\), selection of \(v\) in the finite graph requires the child to be among the \(K\) smallest times in the entire length-\(L\) ray. There are at most \(K\) such children per ray. This is a deterministic statement, including boundary vertices and \(L<K\).

Finite outgoing degree is at most \(K\), whereas infinite outgoing degree is exactly \(K\) almost surely. Incoming and outgoing edges are disjoint. Thus simultaneously for all \(v\in[n]\),
\[
 D_n(v)\le D_\infty(v)+2K.
 \tag{2}
\]
Stationarity of the infinite model and a union bound, without any independence assumption, give the stated upper-tail bound (absorbing integer rounding and \(R^{2K}\) into the constant).

## 4. The critical tilt is feasible in sublinear independent blocks

Define \(s=\log R\), \(\mu=(r\partial_r)\alpha(r)|_{r=R}\), and \(v_*=(r\partial_r)^2\alpha(r)|_{r=R}\). Both \(\mu,v_*\) are positive. Indeed put \(g(a)=\log(1+2ae^{da})\). Its derivative is positive and
\[
 g''(a)=\frac{2e^{da}\{d(2+da)-2e^{da}\}}{(1+2ae^{da})^2}<0
\]
for \(a\ge0\): \(2e^{da}\ge2(1+da)>d(2+da)\) because \(0<d<1\). The inverse \(a(g)\) is strictly convex, giving \(v_*>0\), and \(g(0)=0\) with strict concavity implies \(g(a)>a g'(a)\) for \(a>0\). At \(a=a_R\),
\[
 2\mu s=\frac{2K g(a_R)}{g'(a_R)}
       =\frac{g(a_R)}{a_R g'(a_R)}>1.
\]
We can therefore take the fixed block exponent
\[
 \beta=(2\mu s)^{-1}\in(0,1).
 \tag{3}
\]
This strict inequality is essential: it ensures a diverging number of independent blocks even at the optimal critical tilt. The curvature and block feasibility are consequences of the explicit scalar rate, not assumptions.

## 5. A local limit theorem at the critical tilt

Let \(l,r\) range over integers in \([L/4-1,3L/4+1]\) with \(l+r=L-1\), where \(L\to\infty\). Let \(X=M_0(l)+M_1(r)\), using independent uniform permutations. (Swapping the two ray labels merely swaps \(l,r\).) Define
\[
 G_{l,r}(z)=f_0(l,z)f_1(r,z),\qquad
 \mathbb P_R(X=k)=R^k\mathbb P(X=k)/G_{l,r}(R),\qquad N=\log(lr).
\]
Uniformly in these side lengths, (1) yields, on a sufficiently small fixed complex neighborhood of \(R\),
\[
 G_{l,r}(z)=C_0(z)C_1(z)\exp(\alpha(z)N)(1+O(L^{-\epsilon}))
 \tag{4}
\]
for some \(\epsilon>0\). To see the relative error, shrink the neighborhood so \(\Re\alpha>b+\epsilon\), both \(C_\sigma\) are bounded away from zero, and use \(l,r\asymp L\). In particular \(G_{l,r}(R)\asymp L\) and \(N=2\log L+O(1)\).

The tilted characteristic function \(\phi(\theta)=G_{l,r}(Re^{i\theta})/G_{l,r}(R)\) has, for small fixed \(\theta\),
\[
 \phi(\theta)=
 \frac{C_0(Re^{i\theta})C_1(Re^{i\theta})}{C_0(R)C_1(R)}
 \exp\{N(\alpha(Re^{i\theta})-\alpha(R))\}
 (1+O(L^{-\epsilon})).
\]
Analytic expansion gives \(\alpha(Re^{i\theta})-\alpha(R)=i\mu\theta-v_*\theta^2/2+O(|\theta|^3)\); since \(v_*>0\), \(|\phi(\theta)|\le C e^{-c_0N\theta^2}\) in that neighborhood. On the rest of \([-\pi,\pi]\), the uniform compact-subarc bound from (19) and \(G_{l,r}(R)\asymp L\) give \(|\phi(\theta)|=O(L^{-\epsilon'})\), \(\epsilon'>0\). These estimates also exclude a lattice-period correction.

For any integers \(k=k(L,l,r)\) satisfying \(|k-\mu N|=o(\sqrt{\log L})\) uniformly, Fourier inversion now gives
\[
 \mathbb P_R(X=k)\sim (2\pi v_* N)^{-1/2}.
 \tag{5}
\]
For explicit justification, on the small neighborhood change variables to \(u=\theta\sqrt N\) in the Fourier integral for \(e^{-ik\theta}\phi(\theta)\). At fixed \(u\) the factor after removal of \(e^{i\mu N\theta}\) converges to \(e^{-v_*u^2/2}\), while \(e^{-i(k-\mu N)\theta}\to1\). The Gaussian envelope dominates uniformly, giving the integral \(\sqrt{2\pi/v_*}\) after scaling; the complement contributes \(O(L^{-\epsilon'})=o(N^{-1/2})\). The uniform estimates prove uniformity of (5). In particular the exact untilted point probability is
\[
 \mathbb P(X=k)\ge c_1 L R^{-k}/\sqrt{\log L}
 \tag{6}
\]
for all large \(L\) in the stated regime. No claim that incoming edges are independent is used.

## 6. Independent blocks and global edge certification

Partition \([n]\) into disjoint consecutive blocks of length \(L=\lfloor n^\beta\rfloor\) (ignore a final remainder). In each block take its unique earliest vertex \(v\). Its location is uniform and has probability bounded below by \(1/3\), for large \(L\), to be in the central half of the block. Conditional on such a location, the left and right relative insertion orders are independent uniform permutations of lengths \(l,r\) as in §5. This follows by uniformity of the permutation of the remaining \(L-1\) positions after conditioning on the minimum and by the factorization of the induced relative orders. Define \(X\) from these two permutations exactly as above.

Every position counted in \(M_\sigma\) attaches to this earliest vertex in the full graph on \([n]\), regardless of insertion times outside the block. Indeed its full competitor prefix lies within its ray because \(2i-\sigma\le l\) or \(r\); the root precedes it in time; and at most \(K-1\) other competitors precede it in time. The additional global-rank-at-least-\(K\) restriction only discards some eligible children. Consequently the counted incoming edges are present even if additional vertices are inserted anywhere outside this block, including in an arbitrarily large extension of \([n]\). Thus \(D_n(v)\ge X\) and the certificate is robust to changing the ambient finite interval. Block events, defined using only relative orders within each block, are independent.

Fix \(c>1/(2s)\) and \(k_n=\lfloor \log n/s-c\log\log n\rfloor\). By (3),
\[
 \mu N=2\mu\log L+O(1)=\log n/s+O(1),
\]
uniformly over central locations, so \(|k_n-\mu N|=O(\log\log n)=o(\sqrt{\log L})\). Apply (6) at \(k_n\), average over the central locations, and use their probability lower bound. Each block gives a robust degree certificate \(D_n(v)\ge k_n\) with probability at least \(c_2 L R^{-k_n}/\sqrt{\log L}\). Since \(\lfloor n/L\rfloor\asymp n/L\),
\[
 \mathbb P(\text{no block certificate at }k_n)
 \le \exp\{-c_3 n R^{-k_n}/\sqrt{\log n}\}
 \le \exp\{-c_4(\log n)^{cs-1/2}\}.
 \tag{7}
\]
Here \(cs-1/2>0\); the right side tends to zero. This proves the claimed lower bound, including the displayed \(\log\log n\) correction.

For the expectation, integrate/sum the upper-tail estimate of §3, giving \(E\Delta_n\le \log n/s+O_K(1)\). Bound \(E\Delta_n\ge k_n\,P(\Delta_n\ge k_n)\) and use (7), whose failure probability times \(\log n\) tends to zero. This gives the claimed expectation estimate.

## 7. Almost-sure version under the nested coupling

At \(n_j=2^j\) the right side of (7) is summable for every \(cs-1/2>0\). Hence eventually a robust block certificate of size \(k_{n_j}\) exists almost surely. For \(n_j\le n<n_{j+1}\) its edges remain present, so the same lower bound holds for every \(n\), with at most a fixed additional loss from \(\log n-\log n_j\le\log 2\). This argument does not assert monotonicity of the finite graph or its degree.

For the upper bound apply a union bound to \(\max_{v\le2^{j+1}}D_\infty(v)\) at \(\log(2^j)/s+c_+\log\log(2^j)\). By the infinite tail bound the failure probabilities are \(O(j^{-c_+s})\), summable when \(c_+s>1\). Use (2) to dominate every finite degree in \([2^j,2^{j+1}]\) by this maximum plus \(2K\). The resulting eventual bounds imply the almost-sure leading limit.

## 8. Scope, novelty, and review request

Huang [arXiv:2611.29929v1, Theorem 1.4 and §3.2](https://arxiv.org/abs/2611.29929) proves maximum-degree asymptotics for the **two-sided** nearest-predecessor graph by an independent-block record-count argument. That result does not concern the directionless \(K\)-nearest-predecessor graph. The present proof adapts the independent-block principle but requires different midpoint-constrained rank polynomials, a critical tilt determined by the new rank-colour exponent, a uniform local limit theorem, and the deterministic boundary correction (2). The accessible indexed [introduction](https://arxiv.cnoctave.top/pdf/2611.29929#page=1) and [full-text rendering](https://hub.valency.io/works/W_yggmftfn) distinguish the two models; scoped searches on 2026-12-15 for nearest-predecessor maximum degree and the paper title located the two-sided result, not a matching directionless theorem. This is not exhaustive priority clearance. The direct original PDF screenshot was unavailable.

Request independent review of (i) the exact input blob and complex-uniform estimates, (ii) the feasibility inequality \(2\mu\log R>1\), (iii) the uniform tilted local limit, and (iv) the finite-interval and block edge certification. Until review, treat this as a complete author-level companion conditional on the cited mathematical inputs, not an internally verified original-problem solution. No claim of an exact second-order centering, tight lower \(O(1)\) fluctuations, or Gumbel limit.
