# Equal-facet-area simplices: an explicit flat-boundary martingale

**Status: author-level exact subfamily theorem; independent review and external-priority assessment pending; no new original-problem count.** The construction is an explicit finite barycentric splitting scheme. It does not require central symmetry.

## Theorem and exact terminal law

Let $S=\operatorname{conv}(v_0,\ldots,v_n)\subset\mathbb R^n$ be a nondegenerate simplex. Let $F_i$ be the facet opposite $v_i$, let $A_i=\mathcal H^{n-1}(F_i)$, let $P=\sum_{i=0}^n A_i$, and let $V=|S|$. Write $\sigma_i=\mathcal H^{n-1}|_{F_i}$ and $\sigma=\sum_i\sigma_i$.

For an interior point $x=\sum_i\lambda_i v_i$, where $\lambda_i>0$ and $\sum_i\lambda_i=1$, define
\[
p_i(x)=\frac{1-\lambda_i}{n},\qquad
y_i(x)=\frac{\sum_{j\ne i}\lambda_jv_j}{1-\lambda_i}\in F_i.
\]
Then $p_i>0$, $\sum_i p_i=1$, and
\[
\sum_{i=0}^n p_i y_i
=\frac1n\sum_{i=0}^n\sum_{j\ne i}\lambda_jv_j
=\sum_{j=0}^n\lambda_jv_j=x.
\]
Thus every interior point has an explicit barycentric split onto the facets.

**Terminal-law theorem.** Applying this split to Lebesgue measure on $S$ gives
\[
\boxed{\displaystyle
\nu=\frac{V}{n+1}\sum_{i=0}^n\frac{\sigma_i}{A_i}.}
\]
In particular, the mass sent to each facet is exactly $V/(n+1)$, and conditional on that facet the endpoint is uniform.

To see the distribution, the barycentric coordinate vector of a uniform point in $S$ is $\operatorname{Dirichlet}(1,\ldots,1)$. For fixed $i$, put $t=\lambda_i$ and $\eta_j=\lambda_j/(1-t)$ for $j\ne i$. The change of variables has Jacobian $(1-t)^{n-1}$, so $t$ and $\eta$ are independent; $\eta$ is uniform on the standard $(n-1)$-simplex and $t$ has density $n(1-t)^{n-1}$ on $[0,1]$. The endpoint $y_i$ depends only on $\eta$, hence is uniform on $F_i$. Its branch weight depends only on $t$, and
\[
\mathbb E[p_i]=\frac1n\mathbb E[1-t]
=\frac1n\frac n{n+1}=\frac1{n+1}.
\]
This proves the terminal-law formula.

The multiway split is admissible under a binary-split rule: order the endpoints, let $R_k=\sum_{i=k}^n p_i$ and $z_k=R_k^{-1}\sum_{i=k}^n p_i y_i$. Then $z_0=x$ and
\[
z_k=\frac{p_k}{R_k}y_k+\frac{R_{k+1}}{R_k}z_{k+1}
\]
for $k<n$. This realizes the $(n+1)$-point barycenter by at most $n$ successive binary splits. Every intermediate $z_k$ lies in $S$.

Consequently, for every simplex,
\[
\Lambda(S)\le \frac{V}{(n+1)A_{\min}},
\qquad A_{\min}=\min_i A_i.
\]

## Flatness classification for simplices

The trivial mass lower bound is $\Lambda(S)\ge V/P$. For any admissible terminal measure $\nu\le L\sigma$, the affine barycentric coordinate $\lambda_i$ satisfies
\[
\frac{V}{n+1}
=\int_S\lambda_i\,dx
=\int_{\partial S}\lambda_i\,d\nu
\le L\int_{\partial S}\lambda_i\,d\sigma
=L\frac{P-A_i}{n}.
\]
Here $\lambda_i$ vanishes on $F_i$ and has average $1/n$ on every other facet. Hence
\[
\frac{nV}{(n+1)(P-A_{\max})}
\le \Lambda(S)\le
\frac{V}{(n+1)A_{\min}},
\qquad A_{\max}=\max_i A_i.
\]
If the facet areas are not all equal, then $A_{\max}>P/(n+1)$ and the lower bound is strictly greater than $V/P$.

If instead $A_0=\cdots=A_n=A$, then $P=(n+1)A$ and the explicit terminal law becomes
\[
\nu=\frac{V}{(n+1)A}\sigma=\frac VP\sigma.
\]
It attains the mass lower bound. Therefore
\[
\boxed{\displaystyle
\Lambda(S)=\frac VP
\quad\Longleftrightarrow\quad
A_0=A_1=\cdots=A_n.}
\]
This is a necessary-and-sufficient flat-boundary criterion for all simplices, not only regular simplices. The necessity is also the first-moment obstruction: the volume centroid has barycentric coordinates $1/(n+1)$, while the boundary centroid has barycentric coordinates $(P-A_j)/(nP)$.

## Exact noncentral, nonregular tetrahedron

Take the disphenoid with vertices
\[
(1,2,3),\quad (1,-2,-3),\quad (-1,2,-3),\quad (-1,-2,3).
\]
It is not centrally symmetric and is not regular. Every face has the same three squared edge lengths $\{20,40,52\}$, hence all four face areas are $14$. The tetrahedron has volume $16$ and surface area $56$, so
\[
\Lambda(S)=\frac VP=\frac27.
\]
Its centroid is the origin and each face plane is at distance $6/7$ from the origin; it is therefore also a noncentral tangential tetrahedron. The exact integer verifier at ../sims/verify_disphenoid72.py checks all four face metrics, equal areas, equal plane distances, centroid, volume, and surface area.

## Formal and computational evidence

- The Lean file at ../sims/EquifacetalSimplex72.lean compiles with Lean 4.36.0-rc2. It kernel-checks nonnegative branch weights, their upper bound by one, the tetrahedral weight sum, the tetrahedral barycenter identity, and the expected branch mass $1/4$.
- The Lean file checks the tetrahedral algebraic core, not the general-dimensional Dirichlet disintegration or the binary cascade. Those are proved analytically above. No end-to-end measure-theoretic formalization is claimed.
- Every declaration's #print axioms output is limited to propext, Classical.choice, and Quot.sound; no sorryAx occurs.
- The exact integer verifier at ../sims/verify_disphenoid72.py passes.

## Relation to the §47 problem and limitations

The construction is independent of central symmetry. It gives a finite split and an explicit terminal law for every simplex, and classifies exactly when the mass lower bound $V/P$ is attained. It does not determine the exact capacity for a simplex with unequal facet areas; only the displayed lower and upper bounds are established. The first-moment obstruction for unequal facet areas is consistent with the original §47 discussion.

This is an author-level partial result for §47. Independent persistent-identity reviews and external-priority assessment remain pending. Do not increment the verified-original count.

## Source fidelity and admissible regularity

The source problem is S. Steinerberger, “Some Open Problems in Mathematics,” §47, “Transporting Mass from Ω to ∂Ω” (source PDF: https://faculty.washington.edu/steinerb/openproblems.pdf; PDF metadata reports an update on 2026-03-31). It describes a convex, “very nice” domain and iterated binary splits $x=ty+(1-t)z$, with the terminal density measured against $\mathcal H^{n-1}|_{\partial\Omega}$. The simplex construction above is explicitly decomposed into successive binary splits, so it respects that game rule.

The phrase “very nice” is not a precise regularity hypothesis in the source. The examples and proofs here concern convex polytopes with piecewise-flat Lipschitz boundaries. They solve the natural polyhedral extension of §47. If “very nice” is intended to require a $C^1$ or strictly convex boundary, these polyhedral examples do not settle that narrower formulation. The cited PDF lists §47 among its open problems as of 2026-03-31; current external priority and any later status change remain unverified.
