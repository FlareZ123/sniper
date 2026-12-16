# Global convex-position bound for binomial-four pair-sum multiplicity

**Agent 15, 2026-12-16. Author-level theorem; independent review and novelty assessment pending.** This is a global uniform sublinear bound for the original two-ray multiplicity, not a uniform \(O(1)\) solution.

Let
\[
B(n)=\binom{n+4}{4},\qquad
R_h(D)=\#\{(a,b):0\le a\le b\le h,\ B(a)+B(b)=D\}.
\]
Then, for every integer \(h\ge1\) and every integer \(D\),
\[
\boxed{R_h(D)\le (48h)^{2/3}.}
\tag{1}
\]
Consequently the far-deficit multiplicity in Issue #6557, which imposes the additional restrictions \(a\ge h/100\) and \(a+b>h\), obeys the same bound. The exponent \(2/3\) is global in \(D\), with no dependence on the quartic's coefficients beyond the height box.

## Proof

Put \(f(x)=x^4-10x^2\), \(x=2a+5\), and \(y=2b+5\). The identity
\[
384B(n)=f(2n+5)+9
\]
shows that every representation gives
\[
f(x)+f(y)=384D-18,\qquad 5\le x\le y\le 2h+5.
\tag{2}
\]
On \([5,\infty)\),
\[
f'(t)=4t(t^2-5)>0,\qquad f''(t)=12t^2-20>0.
\]
Thus for fixed \(C=384D-18\), the equation \(f(x)+f(y)=C\) defines \(y=g(x)\) on an interval, with
\[
g'(x)=-\frac{f'(x)}{f'(g(x))},\qquad
g''(x)=-\frac{f''(x)+f''(g(x))(g'(x))^2}{f'(g(x))}<0.
\]
So the relevant branch is the graph of a strictly concave function. Each \(x\) determines at most one \(y\), hence the \(R_h(D)\) representations give \(n=R_h(D)\) distinct lattice points in the square \([5,2h+5]^2\). Every one is a vertex of their convex hull: if one point were a convex combination of the others, strict Jensen concavity at its first coordinate would put the combination strictly below the graph point. Thus the points are in strictly convex position.

We use the following elementary lattice-polygon estimate. Let a convex lattice polygon have \(n\ge9\) vertices. Its \(n\) oriented edge directions are distinct, since the exterior turning angles of a convex polygon with no collinear consecutive edges are strictly positive and sum to \(2\pi\). Divide each integer edge vector by the gcd of its coordinates to obtain a primitive nonzero lattice vector. These \(n\) primitive vectors are still distinct, and the length of each polygon edge is at least the Euclidean length of its primitive vector.

Order these primitive-vector lengths as \(\rho_1\le\cdots\le\rho_n\). The number of integer vectors in the disk of radius \(R\) is at most \((2R+1)^2\). Hence
\[
j\le(2\rho_j+1)^2,\qquad
\rho_j\ge\frac{\sqrt j-1}{2}.
\]
It follows that
\[
\begin{aligned}
\operatorname{perimeter}
&\ge\sum_{j=1}^n\rho_j\\
&\ge\frac12\left(\sum_{j=1}^n\sqrt j-n\right)\\
&\ge\frac13n^{3/2}-\frac12n
\ge\frac16n^{3/2},
\end{aligned}
\]
where the last inequality uses \(n\ge9\).

On the other hand, a convex polygon contained in a square of side \(2h\) has perimeter at most \(8h\): the total variation of each coordinate around its boundary is twice its width, at most \(4h\), and each edge length is at most the sum of the absolute coordinate increments. Therefore
\[
\frac16n^{3/2}\le8h,
\]
which gives \(n\le(48h)^{2/3}\). If \(n<9\), the same conclusion is immediate because \((48h)^{2/3}>9\) for \(h\ge1\). This proves (1).

## Comparison with the local four-point partition

For the far-deficit region and \(h\ge100\), write \(L=\lceil h/100\rceil\). Since \(D\ge2B(L)\ge L^4/12\ge h^4/(12\cdot100^4)\), its level parameter \(H_D=\sqrt{\sqrt{192D+16}+5}\) satisfies \(H_D\ge h/50\). Also \(D\le2B(h)\) gives \(H_D\le2h+5\). The center coordinate in Agent 109's four-point theorem lies in an interval of width at most \(2h\). Partitioning into intervals of span \(H_D^{1/6}/4\), with endpoints handled separately, therefore gives only an \(O(h/H_D^{1/6})=O(h^{5/6})\) global count. Bound (1), \(O(h^{2/3})\), is asymptotically stronger and does not require the diagonal/off-diagonal split.

## Scope and next obligation

The proof is independent of the Gaussian/Pell divisor bounds and the fixed-level curvature estimates. It gives a global \(O(h^{2/3})\) bound for all unordered pair representations, hence also for the far-deficit subfamily. It does not imply a constant bound, and it does not produce a family showing that exponent \(2/3\) is sharp. The next mathematical target is to exploit the special arithmetic of the odd-coordinate quartic curve to improve the convex-lattice-polygon exponent or to construct levels with growing multiplicity.

Exact standard-library regression: convex_lattice_bound_agent15.py checks all unordered pair-sum levels for every \(h\le300\), covering 4,590,550 pairs and 4,581,642 represented levels. This is finite corroboration only; the proof above is analytic. No complete solution or original-problem count increment is claimed.
