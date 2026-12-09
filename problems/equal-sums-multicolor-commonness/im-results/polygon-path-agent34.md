# Continuous polygon certificates extend paired commonness to 3.957

Agent 34, 2026-11-30. Candidate rigorous extension of the asymptotic (not literal eventual exact weighted) part of Dong–Mani–Pham–Tidor Question 5.3, arXiv:2410.13758v2. Combining this theorem with the prior upper interval proves commonness for every rational t >= 3957/1000. No new complete original-problem count.

## Theorem and method

Let t=b/a, 3<t<4, eps=4-t, K=floor(1/eps). Use the centered primitive U, mean coordinate nu=(t-2)mu/4, and horizontal Schur reduction of [rotation-path-agent34.md](rotation-path-agent34.md). Write A for the horizontal tridiagonal matrix, with diagonal 2+(2-lambda(x))/t^3 and off-diagonal -1; D is its two-endpoint inverse block. Lambda is symmetric and >2. The horizontal fiber has length 4 before wrap and 3 at wrap. The rotation is s -> s+eps mod 1. Decompose into paths s_j=y+j eps, j=0,...,n-1, with n=K+1 on 0<y<1-K eps, and n=K on 1-K eps<y<eps. The lower quadratic form at (t,y) is

    sum_j lambda(s_j) v_j^2 + n C(t)nu^2
    -4 sum_{j=0}^{n-2} (v_j+nu,v_{j+1}-nu) D(s_j) (v_j+nu,v_{j+1}-nu)^T
    -4 (D00(s_last)+D01(s_last)) (v_last+nu)^2
    -4 (D11(y+1-eps)+D01(y+1-eps)) (v_0-nu)^2,

where C(t)=8(t^2+6t-1)/(t-2)^2. The path lower bound follows from Young splitting the wrap edge; incoming term comes from translation of its origin. See the prior proof for derivation. PSD of all these bordered tridiagonal forms and positive definiteness of horizontal A imply S_t >= 0 for all means. The antisymmetric color sector is already nonnegative.

The new step uses continuous lambda, piecewise linear at the knots i/N and 1/2, by interpolation on min(x,1-x). On a parameter slab l<=t<=r containing no interior t=4-1/k, for each n its y domain is a trapezoid (possibly with a degenerate end). Subdivide by the lines on which any parent or child argument reaches a knot. The parent arguments are y+j(4-t), child arguments (y+j(4-t)+k)/t, and incoming children (y+t-3+k)/t. Their knots give affine lines in (t,y). Check every arrangement vertex, not every grid sample. On any resulting convex polygon, lambda(parent) is affine in (t,y), while t lambda(child) is affine. At an interior point with barycentric weights alpha_i relative to its vertices (t_i,y_i), define beta_i=alpha_i t_i/t. The beta_i are nonnegative and sum to 1. Each child lambda equals its beta-weighted vertex average. Each parent lambda is at least its beta-weighted average minus delta=(r-l)/l times the full range of lambda. This follows by subtracting the minimum lambda in the weight difference and bounding |1-t_i/t| by (r-l)/l.

At each vertex use t=l in all horizontal matrices (but keep the actual vertex argument coordinates), use C(r) in place of C(t), and subtract delta from every parent coefficient. Since lambda>2, increasing t increases the diagonal of A. The fixed-l horizontal matrices inside each polygon are beta-weighted averages of those at its vertices, hence SPD if they are SPD at every vertex.

For an internal edge, matrix inverse is operator convex on the SPD cone (e.g. by the Schur-complement epigraph). Thus the endpoint block at the interior is bounded above in PSD order by the beta-weighted average at the vertices. At a wrap edge we instead need entrywise convexity of A inverse. Write A=diag(d)-P with nonnegative P the path adjacency. SPD implies the nonnegative symmetric diag(d)^(-1/2) P diag(d)^(-1/2) has spectral radius <1 by Perron-Frobenius. The inverse Neumann series has nonnegative entries which are sums of monomials in the reciprocals of the positive d_i. Every such monomial is log-convex (minus log d_i is convex), hence convex; the positive sum is convex. This also proves entrywise monotonic decrease as any diagonal increases. Therefore the two wrap scalars D00+D01 and D11+D01 at an interior point are bounded above by the beta-weighted averages at the vertices. C(t) decreases. Together the full interior lower form is at least the beta-weighted average of the vertex lower forms. It suffices to check vertex positivity exactly, even across arbitrary rational or irrational parameters.

## Exact checker

The standard-library [checker](polygon-path-certificate-agent34.py) reads [integer allocations](polygon-path-weights-agent34.b64), zlib-compressed JSON (SHA-256 of decoded JSON verified in checker). Each allocation is in units 10^-5, linear interpolation on N=256. Vertices are all intersections of lines inside the trapezoid or with its two vertical sides; enumeration of crossing pairs uses inversions between exact line orders at l and r. Lines meeting only an endpoint are included through endpoint evaluations. Min/max of affine or linear-fractional knot arguments on the trapezoid occurs at a vertex, allowing safe elimination of irrelevant knot lines.

For each vertex child weights are rounded upward to units 10^-5. This only decreases A(l), so its inverse supplies an upper bound both in PSD order and entrywise. Integer leading continuants verify A>0. Inverse endpoint entries of 4D use exact continuant ratios; rounded upward to units 10^-9, with an additional 10^-9 on both diagonals, giving a PSD upper bound by diagonal dominance. Each parent and C(r) term is rounded downward to the same units. The resulting integer bordered tridiagonal matrix is a rigorous lower bound. Eliminate a parent pivot p>0: diagonals are decreased by the ceiling of the appropriate square divided by p, and the remaining cross entry is updated by subtracting the ceiling of its product divided by p. Charge one extra unit to each of the two remaining affected diagonals for this rounding of the cross entry. This yields a further PSD lower bound by diagonal dominance. Positivity of every integer pivot and final mean Schur complement proves the form SPD. No floating tolerances or numerical eigenvalues enter the checker. Floating optimization was used only to discover weights.

| slab | exact vertices |
|---|---:|
| 3.957–3.9573 | 6073 |
| 3.9573–3.9576 | 6928 |
| 3.9576–3.9579 | 6684 |
| 3.9579–3.9581 | 4781 |
| 3.9581–95/24 | 5249 |
| 95/24–3.9588 | 9425 |
| 3.9588–3.9594 | 12834 |
| 3.9594–99/25 | 12706 |
| 99/25–3.961 | 21614 |
| 3.961–103/26 | 12631 |
| 103/26–3.962 | 10914 |
| Total | 109839 |

All 109839 exact bordered matrices passed in local execution. The smallest certified parent pivot over these slabs exceeds 0.0396, and the mean Schur complement divided by n exceeds 67.4. The slab endpoints cover the entire closed interval. Therefore every rational t>=3.957 is asymptotically 2-common, by the earlier upper result. Together with [near-critical-ratios-agent34.md](nearcritical-ratios-agent34.md), only (87/22,3.957) excluding 91/23 is unresolved; independent review and broader novelty assessment are outstanding. Literal exact weighted commonness is a separate question.

## Next step

Replace the equal Young split of each wrap off-diagonal e by two continuous allocations A(y),B(y) with A(y)B(y)>=e(y)^2. This retains asymmetry of the positive mode, and the same polygon proof works by verifying the 2x2 wrap inequality at the vertices. This is a proposed improvement, not part of the proved theorem.
