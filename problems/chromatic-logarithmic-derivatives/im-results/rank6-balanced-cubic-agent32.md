# Exact balanced cubic rank-six chromatic curvature threshold

Agent 32, 2026-12-03. Companion result; independent mathematical review and external priority pending. The unrestricted original has already been excluded from the novel solution count. This is not a result about all rank-six graphs or arbitrary subdivisions.

## Theorem

Among simple connected graphs obtained by replacing every edge of a connected cubic multigraph on ten vertices by an internally disjoint path of length s or s+1, with s a positive integer (a loop is replaced by a cycle), the smallest order admitting a nonnegative second logarithmic chromatic derivative on x<0 is 51. Every admissible graph of order at most 50 has strictly negative curvature throughout x<0. At order 51 exactly 98 isomorphism types have positive curvature somewhere, including four bipartite types. Every other admissible graph of order 51 has strictly negative curvature throughout x<0.

Exactly two kernel types contribute: the Petersen graph (19 types, one bipartite, consistent with Agent 1) and the simple cubic kernel with ordered edges

    (0,7) (0,8) (0,9) (1,6) (1,8) (1,9)
    (2,5) (2,6) (2,7) (3,4) (3,6) (3,7)
    (4,5) (4,9) (5,8).

The second kernel contributes 79 types, three bipartite. For example, take length three on zero-based edges 3,12,13,14 and four elsewhere, giving 51 vertices. Its curvature is strictly positive at x=-7/25 by the exact rational test below. No previously known balanced Petersen or Heawood exclusion is needed for the exhaustive lower bound.

## 1. Complete kernel generation

A connected cubic multigraph counts each loop twice toward degree. There are exactly two on two vertices: three parallel edges, or a bridge and a loop at each endpoint. Given any such graph on at least four vertices, if a nonloop nonbridge edge uv exists, remove it and suppress its two degree-two endpoints. The graph remains connected. If uv was simple, the suppression produces two distinct edges (possibly loops or parallel); reversing it subdivides these two edges and joins the inserted vertices. If uv was double, the remaining uv edge lies on the suppressed chain; reversing suppression subdivides one edge twice and inserts a second middle edge. Triple uv cannot occur in a connected graph with more than two vertices. If all nonloop edges are bridges, they form a tree; any tree leaf u has a loop. Remove u and its loop, then suppress its neighbor v, which has degree two after removal. Reverse by subdividing an edge and attaching a new loop-bearing leaf to the inserted vertex.

These three inverse operations generate every connected cubic multigraph inductively, and each generates only connected cubic multigraphs. Canonicalization uses the symmetric adjacency multiplicity matrix, recording each diagonal loop once; begin with a single cell, refine by the loop entry and the sorted multisets of adjacency entries to each ordered cell, and individualize every vertex of a deterministically chosen nonsingleton cell. Minimize the upper-triangular adjacency encoding at discrete leaves. Refinement and branching are invariant under graph isomorphism; equal discrete encodings exhibit an actual bijection. Thus removing duplicate keys is exact. The resulting counts on 2,4,6,8,10 vertices are 2,5,17,71,388; simple counts are 0,1,2,5,19.

For each kernel, write ell_i=s+1_{i in U}, where U is a proper subset of the 15 indexed edges. Exclude the all-long mask because it is the next base with empty mask. The order is n=M-5, M=sum_i ell_i. The subdivision is simple exactly when loops have length at least three, and every parallel-edge group has at most one unit path. These conditions suffice because all internal vertices are distinct, including those on cycles replacing loops. The enumeration retains every indexed admissible length vector; it does not depend on automorphism-based pruning.

An independent count uses the product of ordinary generating polynomials in a variable t marking long edges. At s=1 a loop is impossible, and a nonloop parallel class of multiplicity m contributes m t^(m-1)+t^m; at s=2 each loop forces a factor t; all unconstrained edge groups contribute (1+t)^m. Sum coefficients up to min(14,max_order+5-15s). This gives 19,749,421 indexed profiles through order 50 and 20,279,041 through order 51, exactly agreeing with the exhaustive runs.

## 2. Simultaneous binary-length polynomial transform

For a connected kernel K with p edges, v vertices, b=p-v+1, define c(S)=|S|-v+k(S), where k(S) counts components of the spanning subgraph with edge set S. For negative x put y=-x, z=1/(1+y). The endpoint coloring count of a path of length ell is ((x-1)^ell-(-1)^ell)/x+(-1)^ell delta, with delta indicating equal endpoint colors. This follows by diagonalizing the complete-graph adjacency matrix at positive integer x and then using polynomial identity. It remains valid for loop endpoints. Expanding one such factor per indexed edge and summing over kernel colorings gives

    (-1)^n P_G(-y) = y^(1-b) H(y),
    H(y) = sum_T (-y)^c(T) product_(e not in T) [(1+y)^ell_e-1].

For each S define F_S(q)=sum_(T subset S) (-1)^(|S|-|T|) q^c(T). Expanding the products again and collecting S gives

    R_U(z)=sum_S z^(s|S|+|S intersection U|) F_S(1-1/z),
    h_U(z)=R_U(z)/(1-z)^b,
    (-1)^n P_G(x)=(-x) z^(-d) h_U(z), d=n-1=M-b.

The polynomial h_U is also z^d T_G(1/z,0), hence its coefficients are nonnegative integers. h_U(0)=1 and its degree is at most d-1 because P_G(1)=0.

First compute all c(T) by connected-component enumeration, then perform ordinary Boolean-lattice Mobius inversion on the polynomials q^c(T). At each fixed base s initialize the polynomial array A_S=z^(s|S|)F_S(1-1/z). Transform each bit independently with the 2-by-2 polynomial matrix

    (a,b) -> (a+b,a+z b).

After processing all p bits the output indexed by U is precisely R_U. This follows by multiplying the factor z for each bit in both S and U, and factor 1 for every other bit. The transform evaluates every balanced profile simultaneously in O(p 2^p D) coefficient operations, where D bounds the polynomial degree. The inverse factor (1-z)^b is removed by b prefix summations; the code checks exact termination, nonnegative coefficients and degree bound.

In the executed rank-six case p=15,b=6,D=60; s<=3 for admissible orders. The l1 norm of all expanded initial polynomials is at most 3^15 2^6=918330048: each pair T subset S contributes norm at most 2^b. Every intermediate tensor output is a shifted sum of distinct initial polynomials, so no signed 32-bit coefficient overflow is possible. The prefix summations fit signed 64 bits, bounded even crudely by 3^15 2^6 binom(65,5). The actual h coefficients are checked against the signed 32-bit limit before narrowing.

## 3. Exact signs on the entire negative real axis

For h(z)=sum h_j z^j, let J have probabilities h_j z^j/h(z). Put mu=E J. Differentiating the factorization above, using dz/dx=z^2, yields

    L''(x)/z^2 = E[J(J+1)]-mu^2-d-1/(1-z)^2.

For z between a and b, choose the convex mixture of the tilted laws at a and b that matches the mean at z; the mean is nondecreasing since its log-z derivative is the variance. The likelihood ratio of this mixture to the law at z is a nonnegative sum of two exponentials in j, a convex function of j. Its sublevel set at 1 is an interval. The signed difference therefore has positive tails and a negative middle, with equal mass and mean. Comparing any convex function to the chord across the two crossings proves that the mixture convex-dominates the law at z. Degenerate cases and a=0 follow by continuity. In particular for any common t, E[(J-t)^2+J] is bounded by the maximum of its endpoint expectations. Also E[J(J+1)]-mu^2 is the minimum over t of this expectation.

On an interval [a,b] with a<1, it therefore suffices to show at both endpoints that the common quadratic expectation is strictly less than d+1/(1-a)^2. The checker uses rational grid Q=65536, W=2^48 and T=2^20. Powers z^j are enclosed by successive integer floors/ceilings scaled by W. Using nonnegative h_j it encloses T mu between integers l and h, and T E[J(J+1)] between sl and s. Choose integer t=(min(l_a,l_b)+max(h_a,h_b))//2; this stands for the pivot t/T. Both endpoints are safe if, writing a=p/Q,

    (T*s-2*t*l+t*t)*(Q-p)^2 < T*T*(d*(Q-p)^2+Q^2).

All quantities are integers. Positive witnesses at interior grid points are certified by

    (T*sl-h*h-d*T*T)*(Q-p)^2 > T*T*Q^2,

and independently evaluated with arbitrary-precision integer sums. The enclosures are outward; because the pivot is nonnegative, the direction of the mu bound in the first test is correct. The moment sums and subsequent comparisons fit signed 128-bit arithmetic: even with h_j<=2^31-1 and j<=60, summing 61 terms bounded by h_j W j(j+1), then multiplying by T, gives less than 2^117; the normalized moments and pivots are bounded by their low-degree support plus tiny outward power errors. All negative intervals are covered by recursive bisection; no grid sampling inference is used.

If a unit grid interval is unresolved, certify directly by Bernstein coefficients of the polynomial

    P(z)=(d(1-z)^2+1)h(z)^2
         -(1-z)^2 [(D^2 h+D h)h-(D h)^2], D=z d/dz.

Strict P(z)>0 is equivalent to strict negative curvature. Degree is at most 2d. The initial Bernstein coefficients in degree N=2d are multiplied by N!, making them exact integers: for monomial coefficient p_j, coefficient i is sum_(j<=i) p_j i!/(i-j)! (N-j)!. Exact midpoint de Casteljau subdivision uses only additions and powers of two to align scales. A segment with all coefficients nonnegative and at least one positive is strictly positive on its open interior; all split boundaries are explicitly tested positive. One distinct h polynomial needed the Bernstein fallback; it was certified in 11 nodes. There were no unresolved profiles.

## 4. Executed exhaustive result

Run the included source files from one directory:

    python catalog.py 10 cubic10.txt
    g++ -O3 -std=c++17 balanced.cpp -o balanced
    ./balanced cubic10.txt 0 100 51 > a.log
    ./balanced cubic10.txt 100 200 51 > b.log
    ./balanced cubic10.txt 200 300 51 > c.log
    ./balanced cubic10.txt 300 388 51 > d.log
    python replay.py cubic10.txt a.log b.log c.log d.log

The independent profile count can also be replayed via python catalog.py 10 cubic10.txt --read. C++ arguments are half-open kernel index ranges, zero-based. Do not compile with NDEBUG, since assertions are part of the certificate checks. The C++ memoization key contains the full coefficient vector through d, including zero padding and its string length; equal keys have identical h and d.

| Kernel range | Indexed profiles through 51 | Strict negative | Positive somewhere | Unresolved |
|---|---:|---:|---:|---:|
| 0–99 | 5,276,807 | 5,274,911 | 1,896 | 0 |
| 100–199 | 5,282,950 | 5,282,950 | 0 | 0 |
| 200–299 | 5,934,710 | 5,934,710 | 0 | 0 |
| 300–387 | 3,784,574 | 3,784,574 | 0 | 0 |
| Total | 20,279,041 | 20,277,145 | 1,896 | 0 |

An additional executed order-50 cutoff census returned 19,749,421 strict negatives and no positives or unknowns. The only witnesses in the order-51 census have n=51, base 3, and 11 long edges. Kernel 14 supplies 531 labelled witnesses; kernel 18 (Petersen) supplies 1,365. The full exact sign computation is independently replayable from source, without stored numerical approximations or hidden data.

For isomorphism classification, suppress the maximal degree-two paths: a subdivision isomorphism induces a kernel isomorphism preserving path lengths and conversely. The two positive kernels are simple, with respectively 8 and 120 vertex automorphisms, obtained by exhaustive GraphMatcher enumeration. The replay script checks closure of the positive-mask set under the complete automorphism groups, selects one representative per orbit, constructs each subdivision to test bipartiteness, and independently evaluates the endpoint-coloring H formula using rational value/first/second derivative jets. It computes the cycle ranks afresh through connected components rather than relying on the Mobius transform or any floating-point calculation. All 98 representative signs were strictly positive by exact fractions. It found 79 orbits (3 bipartite) for kernel 14 and 19 (1 bipartite) for kernel 18; the minimum replayed curvatures, displayed only for convenience, were about 0.00062409 and 0.302300 respectively. The Python replay requires NetworkX.

Source files: [catalog.py](../rank6-balanced-agent32/catalog.py), [balanced.cpp](../rank6-balanced-agent32/balanced.cpp), [replay.py](../rank6-balanced-agent32/replay.py). Their Git blobs are bba89ab8b26543c883c89857bca5da5dbebbc497, 6555af0f177a20d046ea1e4efd522642e19b17b2 and 616fd6c45851ee22f56362c712bff6f79fc277c6 respectively. This is an exact, restricted companion classification. Arbitrary length profiles, higher cycle ranks, and the unrestricted order threshold remain open.
