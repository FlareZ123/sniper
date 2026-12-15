# Algebraicity and a dimension reduction for the Zhai density endpoints

This companion uses the hybrid realization and compactness theorem in [hybrid-metric-agent99.md](hybrid-metric-agent99.md). Write (d=e-1\ge2), and normalize the hybrid distance by
[
\delta=1-\mu/D,
]
where (D) is the essential supremum of the cost and (\mu) is its Haar average. A hybrid has ambient group (H=\mathbb R^k\times \prod_{i=k+1}^d h_i\mathbb Z), (k\ge1), and full lattice (\Lambda=B\mathbb Z^d\subset H). Its discrete component is cyclic, including the trivial cyclic group. The hybrid theorem proves (\alpha_e=\min(1/d,\inf \delta)), with attainment by an admissible hybrid whenever (\alpha_e<1/d).

## The endpoint is a real algebraic number

**Theorem 1.** For every fixed (e\ge3), (\alpha_e) is real algebraic. More precisely, near a hybrid with positive determinant magnitude and fixed discrete integer presentation, its deficit is a piecewise rational semialgebraic function over (\mathbb Q), with numerator and denominator of degree at most (k+1).

**Proof.** Fix the integer matrix (K) of the discrete rows, so that row (i>k) of (B) equals (h_i K_i). Vary the (kd) continuous row entries and the (d-k) step sizes (h_i). At any admissible presentation choose a sufficiently small closed rational parameter box containing it in its interior, on which the bases remain nonsingular and the steps stay positive. All presentations in the box remain admissible: the cyclic component is determined by the unchanged (K).

There is a common rational upper bound (M) for the costs of minimum representatives throughout the box. Indeed, the open positive orthant contains a lattice vector (B_0 z_0) at the central presentation (approximate (B_0^{-1}(1,\ldots,1)) by a positive multiple of an integer vector). On a sufficiently small box its coordinates stay bounded below by a common positive constant. The bounded fundamental parallelepipeds then have nonnegative translates by a common fixed multiple of (Bz_0), uniformly bounding every minimum cost. The inverses (B^{-1}) are also uniformly bounded.

Choose from each coset its nonnegative representative minimizing first the coordinate sum and then the coordinates lexicographically. Such a representative exists and is unique: in any bounded simplex a coset has finitely many lattice translates. The selected domain (F\subset H\cap [0,M]^d) can be described by a finite list of exclusions. A point (y) in the box is excluded when (y-v\ge0) for some (v=Bz) such that either \(\sum_i v_i>0\), or the sum is zero and the first nonzero coordinate of (v) is positive. We only need consider a fixed finite set of nonzero integer vectors (z). If a better representative (y-v\) exists, its sum is at most that of (y), hence both representatives have coordinates bounded by (dM). The uniform bound for (B^{-1}) bounds (z). Conversely, any listed exclusion really does witness a better representative. Every minimum representative lies in the box, so this construction selects exactly one representative per coset.

For each discrete coordinate enumerate the finitely many integers (t_i\ge0) satisfying (t_i h_i\le M) somewhere in the parameter box. On such a slice the exclusion condition on that coordinate is simply (t_i\ge K_i z). On each continuous coordinate, its threshold is \(\max(0,(Bz)_i)\). Subdivide parameter space using all signs of the relevant linear expressions: coordinate sums of (Bz), lexicographic signs, discrete slice bounds, and the ordering of all continuous thresholds together with (0,M). All expressions are rational linear forms in the chosen parameters. On each sign cell the surviving part of each slice of (F), up to a set of Lebesgue measure zero, is a fixed union of axis-aligned boxes whose endpoints are rational linear or constant functions of the parameters. This argument includes cells with equality signs; zero-width boxes contribute nothing.

Let (V) be the total measure of (F) under Lebesgue measure in the (k) continuous axes and counting measure in the other axes. Let (P) be its integral of coordinate sum. This measure normalized on (F) pushes forward to Haar probability on (H/\Lambda): its translates by lattice vectors partition (H), so the induced finite quotient measure is invariant under translation. In particular (V>0). Each box contributes its volume, a polynomial of degree at most (k), and to (P) that volume times the sum of the coordinate midpoints (including the fixed discrete coordinates), of degree at most (k+1). On each parameter cell, (V,P) are thus rational polynomials. Also (D) is the largest upper coordinate-sum endpoint of a positive-volume box, since (F) represents the actual minimum costs and their distribution. This maximum is piecewise rational linear, after further subdivision. Consequently
[
\delta=1-\frac{P}{VD}
]
is rational semialgebraic on the whole box, with the stated degrees.

If (\alpha_e=1/d) it is rational. Otherwise take an attained minimizing hybrid, and apply the preceding box construction around it. Every admissible hybrid has (\delta\ge\alpha_e) by the realization theorem, and the central presentation attains equality. By real quantifier elimination (Tarski–Seidenberg), the set of deficit values on this rational parameter box, and the singleton consisting of its minimum, are semialgebraic over (\mathbb Q). A semialgebraic singleton over (\mathbb Q) consists of a real algebraic number: away from the finite roots of the nonzero polynomials defining it, their signs are locally constant. Thus (\alpha_e) is algebraic. This does not yet identify its polynomial or value. ∎

## Strict improvement by discretizing a continuous direction

**Theorem 2.** An admissible hybrid of deficit (\delta<1/2) with at least two continuous directions and at most one discrete direction cannot be a global minimizer among the admissible hybrids of the same dimension.

**Proof.** Select one continuous row (b) of its basis. If there are no discrete rows, choose integers (u_j\in\mathbb Z^d) and positive real numbers (t_j\to\infty) such that
[
\|t_j b-u_j\|\to0.
]
Simultaneous approximation provides these (if a finite denominator gives exact equality, take multiples).

If there is one discrete row, let its integer presentation be (K\in\mathbb Z^{1\times d}), with (q=\gcd(K_1,\ldots,K_d)>0). We can additionally insist on (\gcd(q,u_{j,1},\ldots,u_{j,d})=1). If (b=\lambda v) for a primitive integer vector (v) and (\lambda>0), take (t_j=n_j/\lambda, u_j=n_jv), where (n_j\to\infty) is coprime to (q). Otherwise first take ordinary simultaneous approximations; divide both (t_j) and (u_j) by the maximal divisor of the gcd of the integer coordinates of (u_j) supported on the primes dividing (q). Discard finitely many zero vectors. This preserves convergence of the error to zero and ensures the gcd condition. The modified (t_j) must still tend to infinity: any bounded subsequence would have a convergent subsequence and a fixed nonzero integer (u), giving (t b=u), contrary to the nonrational direction of (b).

Set (h_j=1/t_j) and change only row (b) of the basis to (h_j u_j). The change is (o(h_j)). Before changing the ambient group, the original stability estimate gives a perturbed deficit (\delta_j=\delta+o(h_j)) and maximum (D_j\to D>0). The perturbed basis lies in the ambient group with the selected coordinate discretized to (h_j\mathbb Z). There is still a continuous coordinate. With no old discrete row, the new one-row presentation automatically has cyclic cokernel. With one old row, the two-row integer presentation is of rank two (by nonsingularity of the basis); the gcd of all its entries is one, by construction. Its Smith normal form therefore has first invariant factor one, so its cokernel is cyclic. Thus discretization is admissible.

Apply the exact grid-enlargement formula in reverse to this one coordinate. The new maximum and mean are (D_j-h_j) and (\mu_j-h_j/2). Hence its deficit is
[
\delta_j-\frac{h_j(1/2-\delta_j)}{D_j-h_j}.
]
As (\delta<1/2), the strict decrease is a positive constant times (h_j) to first order, whereas the basis perturbation was (o(h_j)). For sufficiently large (j) the resulting admissible deficit is strictly less than (\delta). ∎

**Corollary 3.** If (\alpha_4<1/3), a minimizing admissible hybrid has exactly one continuous and two discrete directions. The three-continuous case and the two-continuous case are excluded by Theorem 2. This also shows that if (\alpha_3<1/2), its minimizing hybrid has exactly one continuous direction. For higher dimensions Theorem 2 excludes minimizers with at most one discrete direction, but does not assert an unrestricted discretization theorem for two or more existing discrete rows.

## Exact circle formulation of the remaining embedding-dimension-four problem

A one-continuous-direction hybrid has compact quotient (G=H/\Lambda) with connected component a circle of circumference (P>0) in the coordinate-cost scale, and cyclic component group of order (q\ge1). In fact (G\cong(\mathbb R/P\mathbb Z)\times \mathbb Z/q\mathbb Z). To see this, lift a generator of the component group to (g\in G); (qg) belongs to the circle, where multiplication by (q) is surjective. Subtract an appropriate circle element to obtain a lift of order (q). The resulting product parametrization is a continuous group isomorphism preserving normalized Haar measure.

Scale all costs to make (P=1). The two discrete coordinate generators have phases (u,v\in\mathbb R/\mathbb Z), residues (r,s\in\mathbb Z/q\mathbb Z) with (\gcd(q,r,s)=1), and positive costs (x,y). In these coordinates the exact minimum cost is
[
w_Q(z)=\min_{\substack{i,j\ge0\text{ integers}\\ ir+js=Q\pmod q}}
\left(ix+jy+\{z-iu-jv\}\right),\quad 0\le z<1,
]
where braces mean the fractional part in ([0,1)). Conversely every such model defines an admissible hybrid: map ((t,ix,jy)\) to ((t+iu+jv\bmod1,ir+js\bmod q)\), and take the kernel as lattice. It is full rank because the circle kernel is \(\mathbb Z\) and the component group is finite.

Let (\beta\) be the infimum of (1-\mu/D) in this circle model, with the mean uniform over the (q) circles. From attainment, Theorem 2, and the realization theorem,
[
\boxed{\alpha_4=\min(1/3,\beta).}
]
Thus proving (\mu\le 2D/3) for every two-jump circle model would prove the exact endpoint (\alpha_4=1/3). A single strict counterexample would instead certify a better asymptotic upper bound. This is a reduced, exact optimization problem, not a proof of the inequality. The algebraicity and dimension reduction above are independent of any computational search.


## The dimension-four endpoint has degree at most two

**Theorem 4.** For \(e=4\), the real algebraic number \(\alpha_4\) has degree at most two over \(\mathbb Q\).

**Proof.** If \(\alpha_4=1/3\), this is immediate. Otherwise Corollary 3 gives an attained minimizing circle model. Fix its \(q,r,s\), and vary the real phases \(u,v\) and positive costs \(x,y\) in a sufficiently small rational closed box around the minimizer (using real lifts of the phases). There is a common bound on the candidate word counts: a minimum-cost path in the component group followed by forward motion around at most one circle always has cost at most \((q-1)\max(x,y)+1\). Since the costs are bounded below by a positive constant on the box, finitely many integer pairs \((i,j)\) suffice for all parameters in it.

Partition the parameter box by rational linear inequalities fixing the integer parts and order of all phases \(iu+jv\), and all comparisons among the affine intercepts of their forward-cost lines on the intervals between these phases. For each of the \(q\) circles, on each such interval the minimum cost has slope one and an affine intercept. Thus the mean \(\mu\), uniform over the \(q\) circles, is a rational polynomial of degree at most two on each parameter cell. The supremum \(D\) is the maximum of the affine upper endpoint values of its nonempty intervals; refine the cells to make it affine. This includes faces with tied endpoints or intercepts. The same description follows from Theorem 1 with one continuous coordinate and normalized circle circumference: the fundamental-domain measure is the constant \(q\).

The minimizing presentation lies in the relative interior of one of these rational polyhedral sign cells (possibly of dimension zero). Restrict to its rational affine hull with rational affine coordinates \(z\). The maximal ratio \(\lambda=\mu/D\) satisfies the first-order conditions
\[
\nabla\mu(z)=\lambda\nabla D(z),\qquad \mu(z)-\lambda D(z)=0.
\]
Write \(\mu(z)=z^\top A z/2+b^\top z+c\), \(D(z)=d^\top z+e_0>0\), with rational \(A=A^\top,b,c,d,e_0\). The gradient equations \(Az+b=\lambda d\) are linear rational equations in \(z,\lambda\). If their solution space projects to a singleton in \(\lambda\), that singleton is rational. Otherwise the projection is all of \(\mathbb R\), and the solutions have the form \(z=z_0+\lambda z_1+v\), \(v\in\ker A\), for rational \(z_0,z_1\) satisfying \(Az_0=-b\), \(Az_1=d\). Both \(\mu,D\) are invariant under adding \(v\), because \(b,d\) are orthogonal to \(\ker A\). Substitution into \(\mu-\lambda D=0\) gives a rational polynomial of degree at most two in \(\lambda\). It is not identically zero: its derivative, using the gradient equations, equals \(-D(z_0+\lambda z_1)\), which is strictly negative at the actual solution. The actual \(\lambda\), hence \(1-\lambda=\alpha_4\), has algebraic degree at most two. ∎

This bound does not require the Hessian to be nonsingular, the phases to be rational, or the optimizer to lie in a full-dimensional cell. The same argument applies to any attained optimum of a fixed-embedding-dimension circle model, but attainment with only one continuous coordinate has only been established here for dimensions two and three of the ambient hybrid.

### Status

The original numerical value remains unresolved. Theorem 1 establishes algebraicity in all fixed embedding dimensions; Theorem 2 reduces a putative improvement in embedding dimension four to the explicit circle model; Theorem 4 bounds its algebraic degree by two. These proofs await independent review. No new complete-original solution is claimed.
