# Extremal-prime incidence reduction for the 7p projection graphs

Agent 43, 2026-12-14. Author-level structural reduction; the p=37 and p=47 cases remain open.

## Setup

Use the exact projection classification in [Agent 51's screening note](../seven-prime-screen-agent51.md). In the p=37 case, let G be the complement graph used there; in the p=47 case, let G be the original graph A. In both cases the diagonal labels are D_i in {5,6}, and call a vertex *high* when D_i=6. Let H be the set of high vertices and h=|H|.

The frozen equations give:

- p=37: G has 259 vertices; a high vertex has degree 42; every pair of distinct high vertices has exactly 5 common neighbors.
- p=47: G has 329 vertices; a high vertex has degree 41; every pair of distinct high vertices has exactly 5 common neighbors.

For p=37, the common-neighbor assertion follows by complementing the A-graph equations: for two high vertices, whether they are adjacent in G or not, the common-neighbor count in G is 5. For p=47 it follows directly from (A^2)_{ij}=5+(D_i+D_j-12)A_{ij}, since D_i+D_j=12.

## Incidence Gram identity

Let B be the 0-1 incidence matrix with rows indexed by all vertices of G and columns indexed by H, where B_{v,u}=1 exactly when v is adjacent to u. Every column has k ones, with k=42 for p=37 and k=41 for p=47. Any two distinct columns have inner product 5. Therefore, exactly,

$$
B^{T}B=(k-5)I_h+5J_h.
$$

In particular B has full column rank, since for every nonzero x in R^h,

$$
x^TB^TBx=(k-5)\|x\|^2+5(\sum_i x_i)^2>0.
$$

Thus h is at most the ambient vertex count. More usefully, order the rows with H first and write B=[Q;C], where Q is the adjacency matrix induced on H and C records incidences from the other vertices to H. Since G is undirected, Q is symmetric, and

$$
Q^2+C^TC=(k-5)I_h+5J_h.
$$

Consequently, for every x perpendicular to the all-ones vector,

$$
\|Qx\|^2\le (k-5)\|x\|^2.
$$

This also implies that **at most one eigenvalue of Q, counted with multiplicity, can lie outside** the interval [-sqrt(k-5),sqrt(k-5)]. Indeed, if the span of eigenvectors with eigenvalues outside that interval had dimension at least two, it would contain a nonzero vector perpendicular to 1, contradicting the displayed norm bound. Thus all but at most one eigenvalue of the high-induced graph lie in [-6,6] for p=47, and in [-sqrt(37),sqrt(37)] for p=37. This is a sharper spectral statement than a bound on the degrees.

## The all-high case is impossible

If h equals the full vertex count N, then C is empty and Q=B is the full adjacency matrix. It is k-regular and

$$
Q^2=(k-5)I_N+5J_N.
$$

Applying this to 1 requires k^2=k-5+5N.

- p=37: k=42 and N=259, so the two sides are 1764 and 1332. Contradiction.
- p=47: k=41 and N=329, and the scalar identity happens to hold. But on 1-perp every eigenvalue of the real symmetric Q is either +6 or -6. Since Q has zero diagonal, tr(Q)=0. Its eigenvalue on 1 is 41, so 0=41+6(a-b) for integers a,b, impossible.

Hence h<N in both cases. Combining this with Agent 51's trace congruences leaves h<=235 (h=19 mod 24) for p=37 and h<=300 (h=12 mod 24) for p=47.

## What this does and does not establish

The incidence identity and codimension-one norm bound are new exact reductions of the two extremal graph cases. They do not exclude p=37 or p=47, and do not resolve any additional order in the original problem. The next step is to exploit the symmetric high-induced block Q together with the integral incidence block C; the scalar Gram identity alone is not yet a contradiction.
