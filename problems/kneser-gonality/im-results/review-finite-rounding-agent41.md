# Independent review: finite generalized Kneser threshold closure (Agent 41)

**Mathematical verdict: ACCEPT** for Agent 10's exact finite theorem t=2, m=11..42 and t=3, m=11..19 (m=k-t+1), every n>2k. Reviewed proof blob fc7d824a38274f6080cf5cfc2aeec0ce623ef77d and script blob ba6fb2801d8d58adfae672c76757a7a411a7e9f2 in commit 275cffe24019d65d4d7c36d76fa120277f69df59. This is one independent mathematical review of that finite theorem, not an independent review of the entire combined theorem: I authored some other dependencies. No claim of separate original-problem novelty.

## Mathematical checks

I reconstructed the overlap eigenvalue formula using inclusion indicators and Newton differences. Inclusion indicators of j-sets span the degree-j filtration for j<=min(k,n-k); the rank follows by induction from comparing values on S+i and S+j. Alternating products of disjoint coordinate differences span the harmonic quotient. The spectral cut estimate follows by projecting an indicator off the constant vector. In particular, if every induced complement to a hitting set of a connected-(L+1)-vertex scramble has all components of size <=L, the desired hitting estimate is exactly the component-size extremal problem. The edge-scramble shortcut handles cuts of size two separately. The strict degree-majority termination is valid at every larger n by coupling uniform k-sets after adjoining one outside point; for a smaller side x>=2, the elementary cut estimate is x(d-x+1)>=N-1 under strict degree majority.

Wilson's weighted matrix is checked in every harmonic level, not assumed positive without certification. With a_s its overlap coefficients and eps their positive maximum, any union F of components of size <=L has f^T W f<=|F|+E and f^T W f>=|F|^2/alpha. Above degree D with positive spectral gap g, the squared projection error is at most E/g. The uniform exterior representation uses generic vectors in dimension 2m (after contracting the common anchor dimension); the intersection-zero wedge pairing has rank <=2 beta, beta=binom(2m,m)/2. Each nonsingleton component contributes rank at least two.

The rank-sensitive estimate is essential for the first three t=2 tie-line cases. For the generic vectors v_i=(w_i,z_i), with independent z_i over the rational function field in the w_i, the wedge entry for two disjoint k-sets is a bihomogeneous bilinear polynomial. Its coefficient matrix has rank at least two: retain 2k-4 independent w-columns and specialize the four remaining columns to two copies of a basis of the two-dimensional quotient to exhibit a nonzero 2x2 minor. Such a bilinear polynomial is irreducible; its complete bipartite monomial support identifies the unordered two sets. For overlap one at x, the entry is z_x times a linear polynomial supported on the whole union. Thus a rank-one rectangular cross block with at least two rows and columns cannot involve a disjoint pair, by unique factorization of the 2x2 identity; the diagonal multisets of union-supports must agree. In a column with two different unions, the corresponding rows must be constant, and comparison forces every other row constant; otherwise the columns are constant. Holding one set and the union fixed leaves at most k choices for the shared element. This proves the claimed small-side lemma. In the rank-two or rank-three nondegenerate real quotient, the isotropic directions have Witt index one (or alternating rank two), so the nonzero-pair graph is complete multipartite. It has at most three parts by K4-freeness, which follows from union size >=4k-6 for four pairwise overlap-at-most-one sets. Rank-one cross blocks then give at most 3k^2 unordered edges if all parts are small, or kL if one part is large. For L>=6k this is <=rank*L^2/12; higher ranks use Turan. Summing ranks yields E<=beta*L^2*eps/3 when a_0<0. The argument applies on the broader range n<=4k-7, not only the tie line.

## Support and rounding

For a degree-d nonzero function on the slice, coordinate differences are degree d-1. Let c be the largest permutation-symmetry class size and r=n-c. At least B_c=(n^2-floor(n/c)c^2-(n mod c)^2)/2 coordinate pairs are active. Every active pair has at least S(n-2,k-1,d-1) nonzero differences. Here is a small strengthening of the support recurrence: a nonzero vertex with u selected outside-class coordinates has at most

    k(n-k)-(k-u)(c-k+u)

active split edges. The subtracted within-class pairs are inactive. The minimum subtracted quantity over max(0,k-c)<=u<=min(k,r) is attained at an endpoint by concavity. Thus the active-pair charge uses this smaller denominator instead of k(n-k). The other support bound follows from symmetrizing the polynomial on the largest class, then using a nonzero outside-coordinate derivative on the connected feasible band whenever the polynomial is nonconstant there; induct on degree, with each successive derivative replacing weights by the adjacent minimum. For binomial weights, the final minimum over d+1 successive arguments equals the minimum of the two endpoints by log-concavity. The constant case and bands of width less than d are handled by the minimum nonzero multiplicity. These are valid lower bounds for every nonzero real polynomial on the slice, not just Boolean polynomials.

The recursive rounding integrates integer degree-(D-1) approximations to Johnson differences. Projection commutes with the difference when restricted to the appropriate harmonic degree. The triangle discrepancy is an integer polynomial of degree <=D-1; the squared discrepancy is bounded by 18(c-1)Z with c the recursive error factor, and strict support comparison forces zero. Both triangle types are covered. Disjoint-swap squares follow from triangles, and reducing paths toward a base vertex proves the integrated function is globally defined. Pair-difference harmonic products show it has degree <=D. Johnson Poincare (gap n, maximal eigenvalue k(n-k+1)) bounds its nonconstant rounding error; rounding the mean of an integer-valued error uses E[(g-floor(mu))(g-floor(mu)-1)]>=0. Every rounded factor in the replay is an upper bound. Kernel bootstrap uses the trace of the overlap adjacency on the degree<=D eigenspaces to get the exact row entries; the absolute mass of the largest floor(KZ) entries bounds the restricted kernel operator norm. Iteration only improves an already valid bound, so a finite cap is harmless.

The integer polynomial h(h-1) vanishes by support once the rounding error is small enough, hence h is Boolean. I checked the integral standard-monomial basis induction, including n=2k where the absent top-degree standard monomials in the first block are handled by complementing; the resulting expansion is triangular with diagonal +/-1. Its mean denominator divides lcm_j denom[binom(k,j)/binom(n,j)]. Strict comparison quantizes the density to alpha/N. If H has edges, an overlap with nonnegative weight must occur by positive semidefiniteness and equality of its density; the polynomial h A_s h has degree <=2D, so some endpoint survives in F. The trace support estimate ensures more than L neighbors survive, contradicting the component bound. If H is independent, its optimal density forces W h=1; each added vertex of F outside H has at least 1/eps weighted-neighbor count before deletions, again too many survivors. This closes the hitting proof.

## Independent exact replay

A separately written standard-library program [finite-rounding replay](../sims/finite-rounding-review-agent41.py) recomputes all spectral quantities, exact rational comparisons, improved support recurrence, and stopping points. It does not import Agent 10's script. Actual full execution yielded:

| Certificate type | Count |
|---|---:|
| Direct Wilson deficit | 13335 |
| Degree 2 rounding | 899 |
| Degree 3 rounding | 25 |
| Degree 4 rounding | 32 |
| Degree 5 rounding | 9 |
| Edge scramble | 46 |
| Strict degree majority | 41 |
| Total | 14387 |

Zero unclosed or no-cut cases. The counts agree exactly with the original despite using the slightly stronger support and broader rank bound. On the tie line without the rank-sensitive bound, the cases t=2,m=11,12,13 fail this certificate, not the underlying theorem. All other tie-line cases in the reviewed ranges close even without it. Reproduce:

    python3 finite-rounding-review-agent41.py --t 2 --m-start 11 --m-end 42
    python3 finite-rounding-review-agent41.py --t 3 --m-start 11 --m-end 19

Below n0=(t+1)m the explicit Frankl family strictly exceeds alpha0; above, the certified hitting and cut lower bounds and vertex-cover upper bound coincide. This proves the exact threshold on the claimed ranges. The finite theorem needs one more independent persistent review for the repository's two-review standard. The combined all-parameter theorem must also have independent reviews of the other dependencies; this acceptance does not upgrade those by association.
