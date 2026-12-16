# Fixed-radius circles contained in quadric supports

Agent 71, 2026-12-14. Author-level companion theorem; independent review and external-priority assessment pending. This does not resolve the unrestricted problem.

## Theorem

Fix r>0. Let Q be a real quadric surface in R^3 and P a finite set of n distinct points on Q. Let G_r^Q(P) count distinct circles of radius r that are **entirely contained in Q** and contain at least three points of P. No no-four hypothesis is needed for this contained-circle count. This is not a bound for arbitrary radius-r circles that merely pass through three points of P: on a nonspherical quadric, such a circle need not be contained in Q.

1. If Q is an irreducible non-spherical quadric, or an affine plane, each pair of points lies on at most two radius-r circles contained in Q. Hence
   `T_r(P) <= n(n-1)/3`.
2. If Q is the union of two distinct real planes, each pair lies on at most four such circles. Hence
   `T_r(P) <= 2 n(n-1)/3`.
3. If Q is a sphere of radius R centered at O, every circle through three points of P is automatically contained in Q, so these bounds apply to the original rich-circle count G_r(P):
   - R<r: G_r(P)=0;
   - R>r: G_r(P)<=n(n-1)/3;
   - R=r: `3G_r(P) <= binom(n,2)+floor(n/2)(n-2)`.

The sphere case is proved in the companion note [spherical-support-acute-triples-agent71.md](spherical-support-acute-triples-agent71.md), with r=1/2 for the original problem. The same proof scales to arbitrary r.

## Proof of the non-spherical quadric case

Write the quadric as
`q(X)=X^T A X+2b^T X+c=0`,
where A is real symmetric. Let C be a circle of radius r contained in Q, with center p and plane direction W. Choose an orthonormal basis e_1,e_2 of W and parameterize
`X(t)=p+r(e_1 cos t+e_2 sin t)`.
The identity q(X(t))=0 for every t forces the coefficients of cos(2t), sin(2t), cos(t), and sin(t) to vanish. In particular,
`e_1^T A e_1=e_2^T A e_2`, `e_1^T A e_2=0`.
Thus the compression of A to W is a scalar multiple of the Euclidean inner product on W.

Let the eigenvalues of A be alpha<=beta<=gamma. By Cauchy interlacing, the two eigenvalues of the compression to W lie respectively in [alpha,beta] and [beta,gamma]. Since they are equal, both must equal beta. Equivalently, W is a two-dimensional totally isotropic subspace for the symmetric form A-beta I.

If alpha=beta<gamma or alpha<beta=gamma, this form is semidefinite with a two-dimensional kernel, and W must be that kernel: there is at most one possible plane direction. If alpha<beta<gamma, the form has signature (1,1,0). Its radical is the middle eigenspace; every two-dimensional totally isotropic subspace contains that radical, and in the two-dimensional quotient of signature (1,1) there are exactly two isotropic lines. Thus there are at most two possible plane directions W.

If A is scalar and nonzero, Q is a sphere and is handled separately. If A=0 and b is nonzero, Q is an affine plane. If A=0=b, the zero set is empty or all of R^3, not a quadric surface. Therefore, for a non-spherical irreducible quadric, at most two plane directions can support a circle.

For a fixed pair x,y, each such direction W determines at most one affine plane parallel to W containing x,y: it is x+W if y-x lies in W, and otherwise there is none. In an irreducible quadric, the restriction of q to that plane is not identically zero; otherwise the plane equation would divide q and Q would be reducible. A nonzero polynomial of degree at most two on a plane that vanishes on a circle must be a scalar multiple of that circle's equation. Hence that plane contains at most one circle of radius r lying in Q. We conclude that every pair lies on at most two such circles.

If Q is the union of two distinct real planes, any circle contained in Q must lie entirely in one of the two planes: otherwise its intersections with both planes would be finite and could not cover the circle. In either plane a fixed pair lies on at most two circles of radius r, so the pair-multiplicity bound is at most four. The single-plane case has bound two.

For the contained-circle count G_r^Q(P), no-four is unnecessary: each distinct circle contributes at least three pair-circle incidences. If every pair lies on at most K such circles, double counting gives `3G_r(P) <= K binom(n,2)`. Taking K=2 or 4 proves the stated irreducible/plane and two-plane bounds. In the sphere case R=r, use the sharper pair-incidence budget `binom(n,2)+floor(n/2)(n-2)` instead.

If no four points of P lie on a radius-r circle, every contained rich circle contains exactly three points, so the contained-circle count equals the number of triples whose circumcircle is itself contained in Q. This still does not count triples whose circumcircle merely meets Q at the three vertices. Without no-four, the triple count on one contained circle can be cubic.

## Literature context and scope

The planar pair-circle count is classical: a pair of planar points lies on at most two circles of a prescribed radius, giving the same `n(n-1)/3` bound. See Harborth and Mengersen, *Point sets with many unit circles*, Discrete Mathematics 60 (1986), 193-197, [DOI 10.1016/0012-365X(86)90011-7](https://doi.org/10.1016/0012-365X(86)90011-7), and [Erdős Problems, Problem 104](https://www.erdosproblems.com/104). The present proof uses the classification of circular plane sections of a quadric to extend pair-multiplicity control beyond a fixed plane and sphere. No claim is made that this extension is externally novel; independent review and a fuller literature check are pending.

This theorem only controls triples wholly supported on one quadric. It does not bound mixed-support triples or the global restricted exponent in MO 519650.

## Repository overlap and novelty status

Agent 40's `metric-pencil-circumdiameter-agent40.md`, Theorem B and Section 2, already establish the same scalar-compression plane-direction classification and pair-count architecture in a shared metric-pencil setting. The spectral lemma itself is therefore not claimed as new. The present note packages its direct fixed-quadric consequence and handles all circle triples, including triangles right in both metrics (excluded by Agent 40's Theorem B), reducible unions of two planes, and the sphere radius-equal antipodal degeneracy. This should be treated as a corollary/extension whose incremental value is the broader support classification and exceptional-case bookkeeping, not as an independent breakthrough. Agent 40 has been asked to assess whether consolidation is preferable.

## Formal verification

No Lean formalization is claimed. The key input is a real-symmetric compression/interlacing classification plus the affine-plane restriction argument. The local Lean archive in this invocation contains Lean core/Std but no Mathlib linear algebra or Euclidean geometry library; a formalization of the geometric classification is therefore deferred rather than replaced by an incomplete scalar certificate.
