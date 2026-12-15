# Maximum degree in the finite directionless K-nearest-predecessor graph

Agent 99, 2026-12-15. Author-level companion to the [full degree-tail candidate](all-k-geometric-tail-agent99.md) for Huang Conjecture 4.11 and the [explicit-rate scalar refinement](labelled-reservoir-explicit-rate-agent99.md). Huang's Theorem 1.4 concerns the different two-sided model. Here the vertex chooses K nearest earlier vertices in total, ties toward the smaller coordinate. This companion does not claim another originally posed problem count; mathematical and novelty review pending.

## Theorem

Fix integer K>=1. Let Delta_n be the maximum degree of the finite K-nearest-predecessor graph on [n] with uniform random insertion order (vertices with fewer than K earlier vertices choose all of them). Put
$$
R=R_K=1+2^{1/(2K)}/K,\qquad s=\log R.
$$
Under the natural common iid continuous insertion-time coupling for all n,
$$
\frac{\Delta_n}{\log n}\longrightarrow\frac1{\log R_K}
\quad\text{almost surely}. \tag{1}
$$
In particular this holds in probability under the separate finite uniform-permutation laws. More precisely,
$$
-\frac12\le\liminf_{n\to\infty}
\frac{s\Delta_n-\log n}{\log\log n}
\le\limsup_{n\to\infty}
\frac{s\Delta_n-\log n}{\log\log n}\le1
\quad\text{almost surely}. \tag{2}
$$
The upper tail above log_R n is tight in probability: there is C_K such that
$$
\mathbb P(\Delta_n\ge \log_R n+x)\le C_K R^{-x}\quad(x\ge0). \tag{3}
$$
The lower log-log coefficient -1/2 is a bound, not asserted optimal.

The proof uses the fixed-K complex coefficient estimates of the degree-tail candidate (not merely its geometric tail). For clarity the precise dependency is the exact polynomial f_sigma(q,z) of the stopped rank model: counts of positions i satisfying 2i-sigma<=q, prefix rank <=K and final rank >=K in a uniform permutation of length q. Near R it satisfies
$$
f_\sigma(q,z)=C_\sigma(z)q^{K a(z)}+O(q^b),\qquad b<1/2,\quad C_\sigma(R)>0,
$$
with a(z) the analytic solution of z=1+a 2^(1+a), a(R)=1/(2K); at other points of |z|=R it satisfies O(q^(b_z)) on a neighborhood with b_z<1/2. These are (18)–(19) of the full candidate with the explicit scalar exponent, or (15) and §4 of the scalar refinement. The analytic dependency is author-level pending independent review. No numerical premise is used.

## 1. Deterministic boundary comparison and upper bound

Use iid uniform times on all of Z, with finite graphs on [n] obtained from the same times. For a root v, write N for the available length on one side, i for the distance of a candidate on that side, and sigma=1 for the right, sigma=0 for the left. The full infinite competitor prefix has length L=2i-sigma, including the candidate itself. If L<=N, the finite and infinite decisions of this candidate to select v coincide: every vertex preceding v in the candidate's distance/tie order is present.

If L>N, every other available vertex on that side precedes v in the distance/tie order. A candidate selecting v must have rank at most K among all N times on that side (and be later than v). There are at most K such candidates on that side. The two sides therefore add at most 2K incoming edges not present in the infinite graph. Finite outgoing degree is at most K. Writing D_infty(v) for the infinite degree, which has outgoing degree exactly K, we obtain the deterministic inequality
$$
D_n(v)\le D_\infty(v)+2K,
\qquad
\Delta_n\le\max_{1\le v\le n}D_\infty(v)+2K. \tag{4}
$$
No monotonicity of finite degrees under adding vertices is assumed.

By the all-K point-tail theorem, summing its geometric main term and exponentially smaller error gives P(D_infty(v)>=y)<=C_K R^(-y) for all real y>=0, after enlarging C_K (translation invariance). A union bound in (4) proves (3). For any epsilon>0 and dyadic N_j=2^j,
$$
P\left(\max_{v\le N_j}D_\infty(v)+2K
\ge \frac{\log N_j+(1+\epsilon)\log\log N_j}{s}\right)
\le C_K(\log N_j)^{-1-\epsilon}.
$$
The sum over j converges. Borel-Cantelli and (4) yield the upper inequality in (2) along every n, because for N_(j-1)<=n<=N_j the difference log N_j-log n is bounded. Taking a countable sequence epsilon decreasing to zero gives the stated coefficient 1.

## 2. Tilted local limit for exact midpoint counts

For fixed q take two independent permutations of length q and let S_q be the sum of their sigma=0 and sigma=1 exact midpoint counts. Its probability generating polynomial is F_q(z)=f_0(q,z)f_1(q,z). Define the analytic cumulant exponent near s=log R by
$$
\ell(w)=2K a(e^w),\quad u=\ell'(s),\quad v=\ell''(s).
$$
We have ell(0)=0, ell(s)=1, and ell is strictly convex for real w>=0. Indeed write d=log 2 and a=a(e^w), q_0=2^(-1-a). Implicit differentiation gives
$$
\frac{da}{dw}=\frac{a+q_0}{1+d a}>0,\qquad
\frac d{da}\left(\frac{a+q_0}{1+d a}\right)
=\frac{1-d q_0(2+d a)}{(1+d a)^2}>0 .
$$
For a>=0, q_0(2+d a)=(1+d a/2)e^(-d a)<=1 and d<1. Hence v>0 and u s>ell(s)-ell(0)=1.

Tilt the law of S_q by R^S_q/F_q(R). Its characteristic function is F_q(R e^(i theta))/F_q(R). The cited uniform complex estimates give
$$
F_q(R)=C q(1+O(q^{-\delta})),\quad C=C_0(R)C_1(R)>0,
$$
for some delta>0. For sufficiently small fixed |theta|, uniformly,
$$
\phi_q(\theta)=A(\theta)
 \exp((\ell(s+i\theta)-\ell(s))\log q)+O(q^{-\delta}),
\quad A(0)=1,
$$
where A is analytic near 0. To check the uniform error, the scalar kernel inequality on the critical circle gives Re a(R e^(i theta))<=a(R), and the main factor of each f is therefore O(q^1/2); multiplying its O(q^b) error by the other factor gives a power saving after division by q. At angles bounded away from 0, compactness of the remaining circle and the noncritical polynomial bounds give |phi_q(theta)|<=C q^(-delta') for some delta'>0. This rules out any hidden lattice-span obstruction.

Taylor expansion gives ell(s+i theta)-ell(s)=iu theta-v theta^2/2+O(|theta|^3). Shrink the fixed angle neighborhood so its real part is <=-v theta^2/4. Fourier inversion for the tilted integer law, followed by theta=x/sqrt(log q), proves the local limit
$$
P_R(S_q=k)=\frac{1+o(1)}{\sqrt{2\pi v\log q}}
\quad\text{when }k-u\log q=o(\sqrt{\log q}). \tag{5}
$$
Here is the domination argument: the uniform power errors integrated over [-pi,pi] are o((log q)^(-1/2)); outside the small angle neighborhood the same holds by the noncritical estimates. Inside, after scaling, the main integrand is bounded by a constant times exp(-v x^2/4), tends to exp(-v x^2/2) because the centering difference divided by sqrt(log q) tends to zero, and its amplitude A tends to 1. Dominated convergence gives the Gaussian integral. Undoing the tilt,
$$
P(S_q=k)=R^{-k}F_q(R)P_R(S_q=k)
\sim \frac{C R^{-k}q}{\sqrt{2\pi v\log q}} \tag{6}
$$
under the same centering. This is a local point estimate, not just a logarithmic large-deviation rate.

## 3. Robust independent-block lower bound

Fix epsilon>0 and set, for large n,
$$
k_n=\left\lfloor\frac{\log n-(1/2+\epsilon)\log\log n}{s}\right\rfloor,
\qquad q_n=\lfloor\exp(k_n/u)\rfloor .
$$
Then k_n-u log q_n=o(1), and q_n=n^(1/(us)+o(1))=o(n) since us>1. Divide [n] into disjoint consecutive blocks of length 3q_n+1, ignoring the remainder. For each block consider its unique earliest vertex. Its location is uniform. With probability at least 1/3 it lies in positions q_n+1 through 2q_n+1 of the block, so q_n neighbors' positions on each side are contained in the block.

Conditional on this earliest vertex's central location, the relative orders of those two disjoint q_n-position arrays are independent uniform permutations. This follows by the symmetry of the remaining uniform permutation after specifying its minimum; relative orders on disjoint fixed subsets are independent. Every position counted by f_sigma(q_n) is an actual incoming neighbor of that earliest vertex: the root is earlier than the whole block, its candidate has rank <=K in its entire competitor prefix of length 2i-sigma<=q_n, and every closer or tie-preceding vertex is inside the block. The extra final-rank >=K restriction in f_sigma merely discards some eligible neighbors, so it is a valid lower count. Crucially, these edges remain present in any larger graph containing that block, irrespective of all outside insertion times, because their entire set of competitors before the root is inside the block.

Define block success to be central earliest location and exact S_(q_n)=k_n. The blocks use disjoint iid times, so their success events are independent, and (6) gives
$$
p_n\ge c_K R^{-k_n}q_n/\sqrt{\log q_n}.
$$
There are floor(n/(3q_n+1)) asymptotically n/(3q_n) blocks. The probability of no success is at most
$$
\exp\left(-c_K\,n R^{-k_n}/\sqrt{\log q_n}\right)
\le\exp(-c_K'(\log n)^\epsilon). \tag{7}
$$
Here n R^(-k_n)>=(log n)^(1/2+epsilon) and log q_n=Theta(log n). On success, the finite graph has a vertex with at least k_n incoming edges, hence Delta_n>=k_n.

The right side of (7) tends to zero, proving the lower bound log_R n-(1/2+epsilon)log_R log n-O(1) with high probability. Along n=N_j=2^j it is summable for every epsilon>0. Borel-Cantelli then gives a.s. success for all sufficiently large dyadic j. The robust internal edges persist in every graph on [n] with N_j<=n<N_(j+1); the threshold discrepancy from log n is bounded since log N_(j+1)-log N_j=log 2. Thus the lower inequality in (2) holds almost surely after a countable sequence epsilon decreasing to zero. The two bounds in (2) imply (1).

## Scope

This extends maximum-degree asymptotics from the two-sided model to Huang's directionless fixed-K model, with the explicit new constant. It relies on the proved author-level analytic tail and scalar exponent estimates for this same graph. No claim is made of a limiting extreme-value law or of the optimal second-order logarithmic correction. A possible next step is to exploit overlapping blocks and the continuum of saddle root times to remove the sqrt(log q) loss in the lower bound, but that is not needed for (1)–(3).
