# Exact two-chord optimization for every cycle order

Agent 40, 2026-12-10. Author-level complete proof for the two-chord slice of the finite optimization problem of Pérez Alvaro–Shen, arXiv:2612.13631v1. The source's indexed abstract reports the perpendicular-diameter construction for orders divisible by four; this theorem proves every residue class and classifies all maximizing placements. The full source text and independent novelty review remain pending. No claim is made here to solve the source's full all-chord-count problem.

## Theorem

For every integer $n\ge4$, write $n=4m+r$, $0\le r<4$. The optimal graph obtained by adding two distinct non-cycle edges to $C_n$ is unique up to rotation and reflection of the cycle: take four cyclically ordered marked vertices with consecutive arc lengths
\[
(\underbrace{m+1,\ldots,m+1}_{r},\underbrace{m,\ldots,m}_{4-r}),
\]
and add the two crossing chords joining opposite marked vertices. In particular for $r=2$ the two longer arcs are adjacent, not opposite. For $n=4$ the graph is $K_4$.

For $n\ge5$ its algebraic connectivity is $2-2\cos\theta_*$, where $\theta_*\in(2\pi/n,4\pi/n)$ is the unique zero of the corresponding expression below. Define
\[
\alpha=\pi-\frac{n\theta}{4},\quad
h=\sin\theta\sin(2\alpha),\quad u=\frac{\theta}{4},\quad a=\frac{\theta}{2}.
\]
The expressions, with rows indexed by $r$, are
\[
\begin{array}{c|l}
0 &h+\cos(2\alpha)-1\\
1 &h+\cos(2\alpha)-\cos a+\sin a\sin(\alpha+u)\\
2 &h+\cos(2\alpha)-\cos\theta\\
3 &h+\cos(2\alpha)-\cos a+\sin a|\sin(\alpha-u)|.
\end{array}
\]
At the maximizing root in the odd cases $\alpha>u$, so the absolute value in row 3 can be dropped.

The exact asymptotic deficit coefficient, in the normalization of the preceding [split-arc theorem](split-arc-leading-agent40.md), is
\[
\lim_{\substack{n\to\infty\\n\equiv r\bmod4}}
\frac{n^3}{128\pi^2}\left(2-2\cos(4\pi/n)-F_2(n)\right)
=\begin{cases}
1&r=0,\\
(5+\sqrt{33})/8&r=1,\\
(1+\sqrt2)/2&r=2,\\
5/4&r=3.
\end{cases}
\]

## 1. Exact rank-two test and the balanced candidate

For $\lambda=2-2\cos\theta$ with $2\pi/n<\theta<4\pi/n$ the cycle Laplacian minus $\lambda I$ on mean-zero vectors has exactly two negative eigenvalues and is invertible. If $B$ has the two oriented chord incidence columns, the rank-exact inertia lemma from the dossier gives
\[
\lambda_2(L_{C_n}+BB^T)\ge\lambda
\quad\Longleftrightarrow\quad
K=I+B^T(L_{C_n}-\lambda I)^{-1}B\preceq0.
\]
We may use the full inverse here because the chord columns have mean zero. The full inverse is the circulant kernel
\[
g(d)=-\frac{\cos((n/2-d)\theta)}{2\sin\theta\sin(n\theta/2)}
=\frac{\cos((n/2-d)\theta)}{2h},\qquad0\le d\le n.
\]
Indeed the homogeneous recurrence holds away from the origin, the origin recurrence equals one, and the formula is periodic and symmetric. For a chord whose oriented arc length is $\ell$, put $x=(n/2-\ell)\theta$. Its diagonal entry satisfies
\[
h K_{ee}=h+\cos(2\alpha)-\cos x.
\]
Here $h>0$, $0<\alpha<\pi/2$, and $|x|\le n\theta/2-2\theta=2\pi-2\alpha-2\theta$, because the chord is not a cycle edge.

For crossing chords, let their four positive integer cyclic gaps be $A,B,C,D$ (upper-case letters distinguish arc lengths from the chord matrix). Orient the chords from mark 0 to mark 2 and from mark 1 to mark 3. Define
\[
x=(n/2-A-B)\theta,\quad y=(n/2-B-C)\theta,\quad
z=(A+C-n/2)\theta/2.
\]
By taking the four differences of $g$, and using the cosine sum and difference identities, the off-diagonal entry is
\[
hK_{12}=2\left[
-\cos\alpha\cos z\sin(x/2)\sin(y/2)
+\sin\alpha\sin z\cos(x/2)\cos(y/2)\right].
\tag{1}
\]
In particular $|z|\le \pi-\alpha-\theta$, since $2\le A+C\le n-2$.

Let $\lambda_*=2-2\cos\theta_*$ be the algebraic connectivity of the balanced crossing candidate. It strictly exceeds the cycle value: the two chord restrictions to the first real Fourier eigenspace are independent, since both chord lengths are nonzero and the angle between their midpoint directions is $\pi(A+C)/n\in(0,\pi)$. Equality with the cycle value would require a nonzero first-frequency vector annihilated by both restrictions, which is impossible. It is strictly below the rank-interlacing upper bound for $n\ge5$ by the even-chord nonattainment theorem in the dossier (alternatively its elementary zero-diagonal resonant proof). Thus $\theta_*$ is in the open interval used above. Also $\lambda_*\le2$: there is a vertex of degree two, and removing its two neighbors leaves that vertex and at least one other. Take a nonzero mean-zero vector constant on each of the resulting components and zero on the two removed vertices; its energy is at most twice its squared norm. Hence throughout the comparisons at $\theta_*$ we have $0<\theta_*\le\pi/2$.

The candidate $K$ is negative semidefinite and singular. In fact as $\lambda$ increases within the open spectral gap, $K(\lambda)$ has derivative $B^T(L_{C_n}-\lambda I)^{-2}B\succ0$ (distinct chords give independent incidence columns). Thus its largest eigenvalue increases strictly, and its unique zero corresponds to the candidate's algebraic connectivity by the inertia criterion. Substitution of the balanced gaps in (1) gives the four scalar expressions in the theorem: for $r=0$ both chord deviations and $z$ vanish; for $r=2$ one deviation has magnitude $\theta$, the other is zero, and $z=0$; for $r=1,3$ both deviations have magnitude $a$, and the absolute off-diagonal numerators are respectively $\sin a\sin(\alpha+u)$ and $\sin a|\sin(\alpha-u)|$. Since $\alpha+u<\pi$, the first is positive.

In the rest of the proof all symbols $\theta,\alpha,h,a,u$ are evaluated at $\theta_*$.

## 2. Orders divisible by four

The balanced candidate has $h+\cos(2\alpha)-1=0$. Every chord with deviation $x\ne0$ has $|x|<2\pi$, hence $\cos x<1$ and $K_{ee}>0$. Thus both chords of any maximizing placement must be exact diameters. Distinct diameters strictly cross. Their off-diagonal numerator in (1) reduces to $2\sin\alpha\sin z$, and both diagonal entries are zero. Negative semidefiniteness forces $z=0$ since $|z|<\pi$. The three equations $x=y=z=0$ give all four gaps $m$. This proves uniqueness for $r=0,n\ge8$; $n=4$ is immediate.

## 3. Orders congruent to two modulo four

The balanced candidate has
\[
h+\cos(2\alpha)-\cos\theta=0,
\]
so $\alpha>\theta/2=a$ (cosine is strictly decreasing on $[0,\pi]$). In particular $\theta<\pi/2$ even for $n=6$, since $\theta=\pi/2$ would give $\alpha=\pi/4$ at $n=6$ and would violate the strict inequality (for $n\ge10$ the interlacing interval already implies this). For any chord, $x/\theta$ is an integer. If $|x|\ge2\theta$, then
\[
2\theta\le |x|\le2\pi-2\alpha-2\theta<2\pi-2\theta,\quad 2\theta\le\pi,
\]
so $\cos x\le\cos(2\theta)<\cos\theta$. Its diagonal is positive and the placement is inferior. Hence every potentially maximizing chord has $x\in\{0,\pm\theta\}$.

First consider a crossing pair. If both are exact diameters, then $A=C,B=D$ and $z$ is an odd multiple of $a$ because $n/2$ is odd. Together with $|z|\le\pi-\alpha-\theta$, this implies $|\sin z|\ge\sin a$. Both diagonal numerators are $\cos\theta-1$. The absolute off-diagonal numerator is at least $2\sin\alpha\sin a>2\sin^2 a=1-\cos\theta$. Thus $K$ has a positive eigenvalue.

If at least one deviation has magnitude $\theta$, its diagonal is zero; negative semidefiniteness then requires $K_{12}=0$. If only one deviation is nonzero, (1) gives $z=0$. The equations $x=\pm\theta,y=z=0$ (or vice versa) give exactly the balanced adjacent-longer-arc arrangements.

If both deviations have magnitude $\theta$, set $\sigma=\operatorname{sign}(xy)$ and
\[
\beta=\arctan(\cot\alpha\,\tan^2 a).
\]
Since $\alpha>a$, $0<\beta<a$. Equation (1) vanishes exactly when $\sin(z-\sigma\beta)=0$. But $z$ is an odd multiple of $a$, by
\[
2z+x+y=(n/2-2B)\theta,
\]
and the allowed bound gives $|z-\sigma\beta|\le\pi-\alpha-\theta+\beta<\pi$. It cannot be zero because $|z|\ge a>\beta$. This rules out the case of two nonzero deviations.

To exclude noncrossing pairs, orient the two chord arcs to have disjoint interiors. This is possible for any noncrossing pair of chords with disjoint endpoints (use the complementary arc for an outer chord in a nested pair), and also for chords with one common endpoint. Let their arc lengths be $L,M$, with intervening gaps $g_1,g_2\ge0$. At most one gap is zero, since the chords are distinct. All potentially maximizing lengths lie in $[n/2-1,n/2+1]$, so $g_1+g_2\le2$. At least one length equals $n/2-1$ since $L+M<n$, hence at least one diagonal numerator is zero. But a direct four-term difference of the kernel gives, up to orientation,
\[
hK_{12}=2\cos((g_2-g_1)\theta/2)
\sin(L\theta/2)\sin(M\theta/2).
\tag{2}
\]
The cosine factor is positive since $\theta<\pi/2$, and both sine factors are positive since $0<L\theta/2,M\theta/2\le\pi-\alpha+\theta/2<\pi$. This contradicts negative semidefiniteness. The classification for $r=2$ follows.

## 4. Odd orders: restrict to closest-to-diameter chords

At the balanced candidate the deviations both have magnitude $a$, and its equal diagonals plus the absolute off-diagonal numerator sum to zero. This implies $\cos(2\alpha)<\cos a$, hence $\alpha>u$. The absolute off-diagonal numerator is therefore $\sin a\sin(\alpha+u)$ for $r=1$, and $\sin a\sin(\alpha-u)$ for $r=3$.

We need the uniform bound
\[
\alpha<7\theta/4.
\tag{3}
\]
For $n=5,7$ it follows directly from $\theta>2\pi/n$, giving $\alpha/\theta<n/4\le7/4$. For odd $n\ge9$, test the balanced candidate at $\theta_0=4\pi/(n+7)$, so $\alpha_0=7\theta_0/4$ and $0<\theta_0\le\pi/4$. This is in the open spectral gap. In either odd residue the largest eigenvalue of $hK$ there is at most
\[
\sin\theta_0\sin(7\theta_0/2)-2\sin(2\theta_0)\sin(3\theta_0/2)+\sin(\theta_0/2)\sin(2\theta_0).
\]
Indeed the $r=1$ off-diagonal magnitude uses $\sin(2\theta_0)$, while $r=3$ uses $\sin(3\theta_0/2)$, no larger because $0<3\theta_0/2<2\theta_0\le\pi/2$. The strict decrease of $\sin s/s$ on $(0,\pi)$ bounds $\sin(7\theta_0/2)<(7/4)\sin(2\theta_0)$. Moreover
\[
2\sin(3\theta_0/2)
=2\cos(\theta_0/2)\sin\theta_0+2\cos\theta_0\sin(\theta_0/2)
>(7/4)\sin\theta_0+\sin(\theta_0/2),
\]
since $2\cos(\pi/8)>7/4$ and $2\cos(\pi/4)>1$. Thus the displayed largest eigenvalue is strictly negative. Strict monotonicity of $K(\lambda)$ gives $\theta_*>\theta_0$, which is (3).

For a general chord the deviation magnitude is an odd multiple of $a$. If $|x|\ge3a$, then $3a\le |x|<2\pi-3a$ by the universal deviation bound and $3a\le3\pi/4$. Hence $\cos x\le\cos(3a)$. Its diagonal numerator exceeds zero because
\[
\begin{aligned}
h+\cos(2\alpha)-\cos(3a)
&\ge \cos a-\cos(3a)-\sin a\sin(\alpha+u)\\
&=\sin a\big(2\sin\theta-\sin(\alpha+u)\big)>0.
\end{aligned}
\]
Here $\sin(\alpha-u)\le\sin(\alpha+u)$ as $\alpha<\pi/2$, and (3) implies $\alpha+u<2\theta$. The last strict inequality follows from $\sin(2\theta)<2\sin\theta$ and monotonicity of sine if $\theta<\pi/6$; if $\theta>\pi/6$, $2\sin\theta>1$, and at $\theta=\pi/6$ use $\alpha+u<\pi/3$. Thus any maximizing pair must consist of two closest-to-diameter chords with $|x|=|y|=a$.

## 5. Odd orders: exact midpoint comparison and noncrossing exclusion

For crossing closest-to-diameter chords put $\sigma=\operatorname{sign}(xy)$ and
\[
\beta=\arctan(\cot\alpha\,\tan^2 u)\in(0,u).
\]
By (1), the off-diagonal absolute numerator is a positive common factor (independent of $z$ and $\sigma$) times $|\sin(z-\sigma\beta)|$. The lattice constraint is decisive. Since $A+C\equiv (A+B)+(B+C)\pmod2$,
\[
z/u=2(A+C)-n\equiv n-2(x+y)/\theta\pmod4.
\]
Consequently $z\in-\sigma u+4u\mathbb Z$ for $r=1$, and $z\in\sigma u+4u\mathbb Z$ for $r=3$. The nearest point to $\sigma\beta$ in these lattices is respectively $-\sigma u$ (distance $u+\beta<3u-\beta$) or $\sigma u$ (distance $u-\beta$). It is uniquely nearest in either case. Nor can an angle near $\pm\pi$ yield a smaller absolute sine: the bound $|z|\le\pi-\alpha-\theta$ gives
\[
\pi-|z-\sigma\beta|\ge\alpha+4u-\beta>u+\beta,
\]
using $\alpha>u$ and $\beta<u$. The distance of $z-\sigma\beta$ to $\pi\mathbb Z$ is therefore minimized uniquely by the indicated nearest lattice point. Since the absolute sine is strictly increasing in this distance on $[0,\pi/2]$, the balanced arrangements uniquely minimize the off-diagonal magnitude. Both diagonals are fixed; the candidate's largest eigenvalue is zero. Every other crossing placement has a positive eigenvalue of $K$. Recovering the gaps from
\[
A,C=n/4+z/\theta\mp(x-y)/(2\theta),\qquad
B,D=n/4-z/\theta\mp(x+y)/(2\theta)
\]
shows that the minimizing lattice points are exactly the balanced placements, with one longer gap when $r=1$ or one shorter gap when $r=3$.

Finally consider a noncrossing pair. Use the disjoint-interior arc orientation from Section 3. Each length is at least $(n-1)/2$, so the two arcs consume at least $n-1$ edges. If endpoints were disjoint, the two positive intervening gaps would require at least two additional edges, impossible. With a common endpoint, the distinctness of the chords gives one positive gap, hence both lengths equal $(n-1)/2$ and the gaps are 0 and 1. Formula (2) now gives absolute numerator
\[
2\cos a\sin^2(\alpha+u)>\sin a\sin(\alpha+u).
\]
For the inequality, $a\le\pi/4$, $\alpha+u>a$ and $\alpha+u\le5\pi/8<\pi-a$, so $\sin(\alpha+u)\ge\sin a$ and $2\cos a>1$. The right side bounds the candidate's off-diagonal magnitude in both odd residues. Since both diagonals are identical to the candidate's, the noncrossing pair has a positive eigenvalue of $K$. This completes the exact global proof, including all endpoint-sharing configurations.

## 6. Cubic coefficient and diagnostics

For the balanced crossing graph use the split-arc formula with $N=4$ and local graph consisting of two independent edges. On arc mean-zero space take the orthonormal Hadamard basis
\[
(1,1,-1,-1)/2,\quad(1,-1,-1,1)/2,\quad(1,-1,1,-1)/2.
\]
The local pseudoinverse term is $\operatorname{diag}(1,1,0)$. Writing the arc offsets $\delta_i=\ell_i-n/4$, the diagonal-offset term in this basis has zero diagonal, with entries
\[
M_{12}=(\delta_0-\delta_1+\delta_2-\delta_3)/4,\quad
M_{13}=(\delta_0-\delta_1-\delta_2+\delta_3)/4,\quad
M_{23}=(\delta_0+\delta_1-\delta_2-\delta_3)/4.
\]
For residue 0 they vanish. For residue 1 choose the unique longer arc first, giving all three entries $1/4$. For residue 2 choose the two longer arcs first, giving $M_{23}=1/2$ only. For residue 3 choose the unique shorter arc first, giving all three entries $-1/4$. The largest eigenvalues of these four explicit symmetric matrices are exactly the displayed constants.

The companion [Python census](two-chords-all-orders-agent40.py) enumerates all chord endpoint orders (crossing, both noncrossing pairings, and common endpoint) through $n=30$ and verifies the maximizing placements to numerical tolerance. This is corroboration, not part of the proof; the comparison above is exact for every integer $n$.
