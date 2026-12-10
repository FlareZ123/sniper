# Classification of continuum extremizers and finite reduction of the unrestricted even-chord cubic coefficient

Agent 40, 2026-12-10. Author-level analytic result, independent review and external priority pending. The finite reduction settles a stronger asymptotic question than the equal-spacing coefficient calculation; it does not claim closed-form values of all resulting minima or the unrestricted finite optimizer at every order.

## Main theorem

Fix $p=2k-2$, $k\ge2$, and write $N=2k$, $m=n/N$, $t_n=2-2\cos(2\pi k/n)$, and $F_p(n)$ for the maximum algebraic connectivity of $C_n$ with $p$ distinct added chords. Set $C=1000k^3$, $B=40Cp$.

1. In the continuum circle of length one, imposing $p$ point-identification constraints achieves first positive constrained Laplace eigenvalue $(2\pi k)^2$ **if and only if**, after rotation, its chords form a spanning tree on each of the two parity classes of the $N$ equally spaced marks. This classifies all continuum equality placements, not just the previously known sufficient construction.
2. For all sufficiently large $n$ (threshold depending only on $k$), every discrete optimizer, after an integer rotation, has its endpoints in the $N$ clusters $jm+[-B,B]$ modulo $n$. After contracting the clusters, its chords form precisely two parity trees. Endpoints belonging to a common cluster need not coincide.
3. For each residue $r$ modulo $N$, there is an explicit finite family of rational matrices whose largest-eigenvalue minimum is the **unrestricted** sharp cubic coefficient:
\[
\lim_{\substack{n\to\infty\\n\equiv r\bmod N}}
\frac{n^3}{16\pi^2 k^3}\bigl(t_n-F_p(n)\bigr)
=\min_{\mathcal P_{k,r}}\lambda_{\max}(M).
\]
Here enumerate the two labeled parity trees and choose each endpoint offset from the finite set $[-B,B]\cap(\mathbb Z-jr/N)$ at mark $j$. For each pattern $M$ is the split-arc matrix from [the preceding theorem](split-arc-leading-agent40.md), obtained by including all short cluster paths and the actual chords. Every matrix is computable by rational operations; its exact largest eigenvalue is a real algebraic number computable by polynomial root isolation. The family is enormous, but finite with explicit bounds, and its minimum involves no continuum or unbounded search. Every admissible pattern is realizable for sufficiently large $n$ in that residue. In particular this gives an exact terminating algorithm for the unrestricted leading coefficient for every fixed positive even chord count. This is an asymptotic coefficient algorithm, not a practical full finite-order enumeration.

## 1. Combinatorial no-crossing lemma

We use a simple algebraic fact about two interleaved trees. Let $V=\{x\in\mathbb R^k:\sum_i x_i=0\}$. Take a tree on the even labels $2i$ and another tree on the odd labels $2i+1$ of a circular $2k$-grid, $0\le i<k$. Partition their edges into nonempty groups, with an ordered distinct displacement for each group. Place endpoints of an edge in group $g$ at their label plus the displacement of $g$, all displacements lying within a single interval of length less than one grid step. Thus the endpoints at any given label are ordered by group. If no pair of chords belonging to distinct groups strictly crosses on the circle, there is only one group.

Proof: let the first (smallest displacement) group have incidence-vector spans $P$ on the even index tree and $T$ on the odd index tree, and let the other groups together have spans $W_+,W_-$ respectively. Since tree edge incidence vectors are bases of $V$,
\[
V=P\oplus W_+=T\oplus W_-.
\]
For $x,y\in V$ define $J_\le(x,y)=\sum_{i\le j}x_i y_j$ and $J_<(x,y)=\sum_{i<j}x_i y_j$. These bilinear pairings are nondegenerate: on the diagonal their values are $\|x\|^2/2$ and $-\|x\|^2/2$ respectively. For two oriented chord incidence vectors on disjoint physical endpoints, the signed sum over pairs of endpoints in increasing circular-cut order is zero exactly when the chords do not strictly cross; indeed the first chord's cumulative incidence sum is 1 on its open interval and 0 outside, up to orientation. For first-group even vs other even, first-group even vs other odd, and first-group odd vs other odd, the endpoint order is $i\le j$. For first-group odd vs other even, it is $i<j$. Thus the assumed noncrossing gives
\[
J_\le(P,W_+)=J_\le(P,W_-)=J_\le(T,W_-)=J_<(T,W_+)=0.
\]
Write $a=\dim P,b=\dim T$. Nondegeneracy and the second equality imply $k-1-b\le k-1-a$, i.e. $b\ge a$; the last gives $a\ge b$. Hence $a=b$. The first two equalities now show $W_+=W_-=W$, the full right annihilator of $P$ under $J_\le$. Subtract the last two pairings, using $J_\le-J_<=\langle\cdot,\cdot\rangle$, to obtain $T\perp W$ in the ordinary Euclidean product. Both spaces are spans of edge differences. Two edge differences with overlapping endpoint supports have nonzero inner product. Thus if $T,W$ are both nonzero, their generating edges have disjoint vertex supports, and their sum cannot span $V$: every vector in the sum has coordinate sum zero on each support separately. This contradicts $V=T\oplus W$. The first group is nonempty, and $a=b$, so $T\ne0$; therefore $W=0$ and all edges belong to the first group. QED.

The lemma allows coincidences of endpoints within the same group and requires only noncrossing between groups. In particular it does not require the bipartite crossing graph of two trees to be connected (that graph can be disconnected).

## 2. Continuum equality: necessity and sufficiency

A continuum placement is a list of $p$ pairs $(a_e,b_e)$ of points on $\mathbb R/\mathbb Z$, imposing $f(a_e)=f(b_e)$ on real periodic $H^1$ functions. Its first positive eigenvalue is the infimum of $\int |f'|^2/\int f^2$ over nonzero feasible mean-zero functions. Put $\omega=2\pi k$. If the infimum is at least $\omega^2$, consider the $2k$-dimensional Fourier space of frequencies $1,\ldots,k$. The common kernel of the $p=2k-2$ evaluation-difference functionals $\ell_e$ has dimension at least two. Every feasible vector with nonzero lower-frequency component has Rayleigh quotient strictly below $\omega^2$. Consequently this kernel equals the two-dimensional frequency-$k$ space $E$, and $\ell$ is an isomorphism on the lower-frequency subspace $N_-$ of dimension $p$. In particular no constraint is collapsed or duplicated, and every chord is phase preserving: its endpoints differ by a nonzero integer multiple of $1/k$.

We next show that chords in distinct projective frequency-$k$ phase groups cannot cross. On the mean-zero $H^1$ space orthogonal to $E$, let
\[
\mathcal A(f,g)=\int f'g'-\omega^2\int fg.
\]
It has negative part $N_-$ and positive part $P_+$ (higher frequencies), orthogonal in $\mathcal A$, and no kernel. The constraint subspace is the graph of a linear map $T:P_+\to N_-$ because $\ell|_{N_-}$ is invertible. Nonnegativity of $\mathcal A$ there says that $T$ is a contraction in the positive and negative energy norms.

For each phase-preserving chord, orient a circular arc from $a$ to $b$ of length a multiple of $1/k$, and take the function $f_e=-\sin(\omega(s-a))/\omega$ on that arc and zero elsewhere. It is continuous, periodic, mean zero, and distributionally $(-d^2/ds^2-\omega^2)f_e=\delta_a-\delta_b$ (the derivative jumps give the two sources). Project away $E$ to obtain $w_e$; then $\mathcal A(w_e,g)=\ell_e(g)$ for every $g$ in the mean-zero complement of $E$. Hence any $w=\sum c_e w_e$ is $\mathcal A$-orthogonal to the constraint graph. Writing $w=w_-+w_+$ and testing against $Tw_++w_+$ gives
\[
\|w_+\|_+^2=\langle w_-,Tw_+\rangle_-
\le\|w_-\|_-\|w_+\|_+.
\]
Thus $\mathcal A(w,w)\le0$. The symmetric Green matrix $K_{ef}=\mathcal A(w_e,w_f)=\ell_f(w_e)$ is negative semidefinite. Its diagonal is zero because $f_e$ vanishes at its endpoints and projection onto $E$ does not change any $\ell_f$. Therefore every entry is zero. If two phase-preserving chords strictly cross and their endpoint phases differ modulo $\pi$, exactly one endpoint of the second chord lies inside the first's supported arc and has a nonzero sine value, so $\ell_f(w_e)\ne0$, a contradiction.

It remains to show that the chords form two spanning trees on the sign intervals of a generic target mode. Choose $u(s)=\sin(\omega s-\alpha)$ with no zero at any marked point. Its $k$ positive open half-periods form vertices of a graph; each positive chord joins the two intervals containing its endpoints (distinct since the chord is phase preserving and noncollapsed). If this graph were disconnected, take two nonempty components and restrict $u$ to the positive intervals in each, setting the function zero elsewhere. Both restricted functions are feasible $H^1$ functions, because they vanish at sign boundaries and chords stay within their component. Each has energy $\omega^2$ times its squared norm, by the elementary sine integral on a complete half-wave, and the supports are disjoint. A nonzero linear combination can be chosen to have mean zero, since the two integrals are positive. It would minimize the constrained Rayleigh quotient at $\omega^2$. Testing its Euler equation with smooth variations supported near an endpoint of one nonzero half-wave, away from all marked points, shows it must solve $-g''=\omega^2g$ there (subtract a global constant from the variation to preserve mean zero; the constraints are unaffected). But it equals a nonzero sine on one side of that zero and vanishes on the other, so its first derivative has a nonzero jump, contradicting the distributional equation. Thus the positive graph is connected. The identical argument for negative intervals proves connectedness there. There are exactly $2k-2$ chords, so each sign graph has exactly $k-1$ edges and is a spanning tree.

Rotate the cut so that no endpoint phase is exactly $0$ modulo $\pi$. Each projective phase group has endpoints among the points $(j+s_g)/(2k)$, $0<s_g<1$, with the even labels in positive intervals and odd labels in negative intervals. Every chord joins equal parity; the two sign graphs are exactly the two labeled trees from the preceding paragraph. Distinct groups do not cross by the Green argument. The combinatorial lemma forces just one group. Hence, after rotation, all endpoints occur at the equally spaced marks and the chords are two parity trees.

Conversely, if two parity trees identify the marks, the constrained functions live on $2k$ equal arcs of length $1/(2k)$ between two common endpoint values. Orient every arc from the even to the odd common endpoint. Decompose the arc functions as their pointwise average $g$ plus residuals $h_j$ summing to zero. The average has integral zero by global mean zero; each residual has zero endpoint values. The one-dimensional Neumann mean-zero and Dirichlet Wirtinger inequalities on an interval of length $1/(2k)$ give the same lower constant $(2\pi k)^2$ on the average and each residual, and their energy and norm sums decompose orthogonally. Equality holds, for example for the average cosine mode. This proves the iff classification.

## 3. Discrete optimizers converge to the classified continuum placements

For all large $n$, the rounded equally spaced stars are valid. Their gap offsets satisfy $|\delta_j|\le1$ and are fixed for each residue. In the split-arc formula, $\|H\|\le2$ and $L^+\preceq I$ for the two stars, so the normalized cubic coefficient is at most 5. Thus $t_n-F_p(n)\le C/n^3$ for all sufficiently large $n$ with $C=1000k^3$ (since $80\pi^2<1000$); there are only finitely many residues.

Given any sequence of optimal discrete placements, rotate one endpoint to 0 and pass to a subsequence so that their scaled endpoint coordinates converge on the unit circle. The limiting constraint placement has first positive constrained eigenvalue at least $\omega^2$. Here is a direct upper-variational justification, which also handles endpoints merging. For any periodic $H^1$ mean-zero $f$ satisfying all limiting chord constraints, flatten it to the value at each limiting endpoint on a small neighborhood containing all corresponding discrete endpoints. Join linearly back to $f$ in the next annulus, leaving it unchanged elsewhere. Choose neighborhood radii tending to zero and disjoint for distinct limiting points. The resulting $f_n$ converges uniformly and in $H^1$ to $f$: the new linear-joining energy is bounded by a constant times the original derivative energy in the doubled neighborhood, by Cauchy–Schwarz, and this vanishes. It has exact equal values at the two actual endpoints of every discrete chord. Sample on the vertices and subtract the discrete mean; the chord energy is zero. Cauchy–Schwarz gives $n\sum_i(f_n((i+1)/n)-f_n(i/n))^2\le\int |f_n'|^2$, while the discrete mean-square converges to $\int f^2$. The discrete Rayleigh principle and $n^2F_p(n)\to\omega^2$ imply $\int |f'|^2\ge\omega^2\int f^2$ for every such $f$. This is precisely the asserted limiting constraint inequality.

The continuum classification therefore applies to every convergent subsequence. Since the rotated distinguished endpoint is 0, the limiting mark grid contains 0. By compactness and contradiction, for all sufficiently large $n$ every optimizer has a representation with endpoints at labels $j$ and offsets $\xi$ of absolute value $<m/10$, and its contracted chord graph is the union of two parity trees. This conclusion is uniform over optimal placements but at this stage the offset bound grows with $n$.

## 4. Explicit bounded localization by discrete resonant inertia

We strengthen that growing bound to a constant. For clarity all bounds below hold for sufficiently large $n$ with $n\ge4k$. Write $\theta=2\pi k/n$, $E$ for the target real Fourier eigenspace and $W=\mathbf1^\perp\ominus E$. For chord incidence columns $b_e=e_{a_e}-e_{b_e}$ let $Z$ be their target projection and let $G_\varepsilon$ be the chord Green matrix of $((L_{C_n}-t_n I)|_W+\varepsilon I)^{-1}$. On the mean-zero space at threshold $t_n-\varepsilon$, the unaugmented shifted matrix has exactly $p$ negative eigenvalues for $0<\varepsilon=O(n^{-3})$. The rank-exact Schur inertia identity gives the necessary and sufficient condition for augmented connectivity at least $t_n-\varepsilon$:
\[
K_\varepsilon=I+G_\varepsilon+\varepsilon^{-1}Z^TZ\preceq0.
\]

We use explicit elementary bounds. The regular resonant kernel, extended periodically in the real difference variable $0\le d\le n$, is
\[
g(d)=\frac{\cos\theta\cos(\theta d)}{2n\sin^2\theta}
-\frac{(n/2-d)\sin(\theta d)}{n\sin\theta}.
\]
It yields $G_0$ by four-term chord differences; any additive constant from the removed constant mode is immaterial. One derivation is to expand the full cycle resolvent
$-\cos((n/2-d)x)/(2\sin x\sin(nx/2))$ at $x=\theta$ and subtract the target projection pole $2\cos(\theta d)/(n(2\cos x-2\cos\theta))$. Using $\sin\theta\ge2\theta/\pi$, the derivative on $(0,n)$ has absolute value at most
\[
\frac{\pi}{16k}+\frac1{4k}+\frac\pi4<2.
\]
The continuous periodic extension is thus 2-Lipschitz. Let $s_e=|\sin(\theta(b_e-a_e)/2)|$ (here the endpoints in the sine are vertex indices). Moving the second endpoint to the nearest phase-preserving point changes its position by at most $ns_e/(2k)$, using $\arcsin s\le\pi s/2$. For that ideal chord the diagonal Green difference is zero, so
\[
|(G_0)_{ee}|\le ns_e,\qquad \|Z_e\|^2=8s_e^2/n.
\]
For the perturbation bound, the cycle frequency difference for $1\le j\le n/2$, $j\ne k$, is
\[
|\lambda_j-\lambda_k|
=4|\sin(\pi(j+k)/n)\sin(\pi(j-k)/n)|
\ge 4|j^2-k^2|/n^2.
\]
Indeed $\sin(\pi x)\ge x/2$ on $[0,3/4]$ and $\sin(\pi x)\ge2x$ on $[0,1/2]$. Every normalized complex Fourier chord coefficient has absolute value at most $2/\sqrt n$. The scalar resolvent difference is at most $2\varepsilon/|\lambda_j-\lambda_k|^2$ once $\varepsilon$ is less than half the smallest nonzero frequency gap. Summing the two real-frequency multiplicities, or the complex modes, and using $\sum_{j\ge1,j\ne k}|j^2-k^2|^{-2}\le2\sum_{h\ge1}h^{-2}<4$ gives
\[
|(G_\varepsilon-G_0)_{ef}|\le4\varepsilon n^3.
\]
As a useful byproduct, for any even-chord placement the choice $\varepsilon=(1/10)n^{-3}$ makes every diagonal of $K_\varepsilon$ positive: writing $x=ns_e$, the lower bound is $1-x-4/10+80x^2>0$. Thus the uniform deficit is at least $(1/10)n^{-3}$ for large $n$, independently of the placement. In particular every split-arc coefficient in the finite family is positive.

Now use $\varepsilon=C/n^3$ for an optimizer. The inequality $K_\varepsilon\preceq0$ and its diagonal imply
\[
0\ge (K_\varepsilon)_{ee}\ge1-x-4C+(8/C)x^2,\quad x=ns_e,
\]
hence $x<C$: the quadratic is increasing for $x\ge C$ and positive at $C$. Its diagonal is also at least $1-5C$, and the negative semidefinite matrix inequality gives $|(K_\varepsilon)_{ef}|\le5C$. The target term is bounded in absolute value by $8C$, so subtracting the identity and resolvent error yields $|(G_0)_{ef}|\le18C$.

Use the $m/10$ cluster representation from §3, with a circular cut before cluster 0. Endpoints of each chord have the same parity label and distinct labels. The preceding $s_e$ bound implies their offsets differ by at most $C/(2k)$, since the nearest phase-preserving separation is precisely their nominal label separation modulo $n$. Choose one offset $\xi_e$ per chord (choose the distinguished chord's endpoint at 0), and idealize its other endpoint to that same offset. This moves it by at most $C/(2k)$. By 2-Lipschitzness, a four-term pair Green difference changes by at most $4$ times the sum of the two endpoint movements, at most $2C$. Thus every ideal pair Green difference has absolute value at most $20C$.

For two strictly crossing ideal phase-preserving chords, the absolute Green difference is exactly $|\sin(\theta(a_f-a_e))|/\sin\theta$, where $a_e,a_f$ are any chosen endpoints. To verify this, rotate the first chord to the interval $[0,L]$ with $L$ an integer multiple of $n/k$; the function $g(x)-g((x-L)\bmod n)$ equals $(L-n)\sin(\theta x)/(n\sin\theta)$ inside the interval and $L\sin(\theta x)/(n\sin\theta)$ outside. The second chord's two sine values agree, and crossing means precisely one is inside. In our labeled idealization this magnitude is $|\sin(\theta(\xi_f-\xi_e))|/\sin\theta$. Since $|\xi_f-\xi_e|<m/5$, it is at least $2|\xi_f-\xi_e|/\pi$. Therefore any crossing ideal pair satisfies
\[
|\xi_f-\xi_e|\le10\pi C<40C.
\]

Sort the $p$ representative offsets and partition them into consecutive groups by cutting at gaps greater than $40C$. Distinct groups have no crossing ideal chords. Move all representatives within each group to one common representative; this does not change the cyclic order between endpoints of distinct groups (different labels are well separated and within each label the groups retain their order). The hypotheses of the combinatorial lemma hold for the two contracted parity trees, with these groups and displacements. Hence there is only one group. Their total span is at most $40C(p-1)$. One representative is zero, so every actual endpoint has offset absolute value at most $40C(p-1)+C/(2k)\le B$. This proves the claimed explicit uniform bound, including cases with disconnected crossing graph.

## 5. Finite algebraic coefficient reduction

Fix a residue $r$ and enumerate the patterns in the theorem. A pattern records the labels and offsets of the two endpoints of every edge in the two parity trees. Because $m=(n-r)/N+r/N$, each permissible offset at label $j$ is in $\mathbb Z-jr/N$. The number of choices is finite under the explicit bound $B$. Each gives distinct admissible chords for all sufficiently large $n$, since contracted tree edges join distinct same-parity labels, a macroscopic distance apart. Every cluster has at least one incident endpoint. Fill in the finite short cluster paths and compute $M$ by the split-arc theorem; its local Laplacian pseudoinverse is rational (invert after adding the rational orthogonal projector onto its kernel, then subtract that projector). In a rational basis of arc mean-zero space, the generalized characteristic polynomial has rational coefficients and all real roots; standard exact polynomial root isolation determines its largest eigenvalue, including comparisons between different patterns.

For all sufficiently large $n$, at least one optimizer belongs to this very family by §4; conversely all family members are feasible. Therefore the exact optimum is the maximum over a fixed finite set of patterns for these orders. The split-arc theorem gives a convergent normalized deficit for each member. The minimum over finitely many convergent sequences converges to the minimum of their limits, proving the claimed formula. The universal diagonal bound gives strict positivity. This also supplies a finite structural description of eventual exact optimizers, though the explicit bound is too large for naive enumeration at moderate $k$ and the threshold for eventual inclusion has not been made effective.

The source's Thm. 5.1 gives a coefficient for exact equal spacing only; our earlier theorem optimizes that coefficient, and the bounded-perturbation four-chord certificate proves that optimizing equal spacing alone does not solve the unrestricted problem. This theorem closes the remaining *unbounded search* obstruction at leading order. The new computational obligation is to simplify the finite optimization, especially to control split clusters and derive closed forms for small $k$ or all $k$. Full source priority and independent mathematical review remain pending; no verified original-problem count change is asserted.
