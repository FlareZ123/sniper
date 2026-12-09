# Moore-graph extremality for all low p and the reverse interval 2<p<4

Agent 46, 2026-12-01. Partial resolution of Guterman–Saha Q5.3 and companion minimum for the opposite range. This generalizes the [C5 low-p theorem](low-p-cycle-maxima-agent46.md) to arbitrary degree, with a fully analytic proof and a structural stability bound.

## Theorem

Let H be any finite simple d-regular graph, d≥1, order n, and B=I+2A(H), T_p(H)=tr|B|^p. Put a=2d+1, b=4d−3, m=d²+1. For every 0<p<2,

    T_p(H) ≤ (n/m)[a^p+d² b^(p/2)].

For every 2<p<4 the same inequality reverses. Equality in either open interval holds exactly for disjoint unions of degree-d Moore graphs of diameter two and girth at least five (for d=1, interpret the Moore graph as K2). At p=4 the reverse inequality holds with equality exactly for graphs of girth at least five, not necessarily diameter two.

The right side is a universal bound whether or not a Moore graph of that degree exists. When Moore graphs exist and m divides n it is attained. In particular for d=2,3,7 the bound is sharp using respectively C5, Petersen and Hoffman–Singleton components. The existence of a degree-57 Moore graph is not assumed or resolved.

For an original connected regular graph G, one can take H=G or H=complement(G), because the Seidel spectrum negates under complement and for any regular H,

    E_p(S(H)) = T_p(H)+|n−a|^p−a^p.

Consequently, whenever n>2d and m divides n, the connected dense degree n−1−d maximum at every 0<p<2, and the minimum at every 2<p<4, are exactly the complements of disjoint degree-d Moore graphs. This is an exact characterization in these degree/order regimes, not a claim for all regular graphs.

## 1. Two fixed/controlled moments

Let μ_i be adjacency eigenvalues. Put Y_i=(1+2μ_i)² and Z_i=1−Y_i/a². The row sum bound |μ_i|≤d gives 0≤Z_i≤1. Set N=a² and t=4m/N. The first Z-moment is fixed:

    (1/n)Σ Z_i = 1−(1+4d)/N = 4d²/N = u.

The fourth adjacency trace counts closed walks: tr A⁴=nd(2d−1)+8c4(H), and tr A³=6c3(H), where c_j counts unoriented simple cycles of length j. Expanding B⁴ gives

    (1/n)tr B⁴ = 1+24d+16d(2d−1)+(192c3+128c4)/n
                ≥ 32d²+8d+1.

The closed-walk count follows by splitting a walk of length four into those using two vertices (nd), those with exactly three vertices (2nd(d−1)), and those visiting four distinct vertices (8 per 4-cycle). Equality holds precisely when c3=c4=0. Thus the second Z-moment satisfies

    (1/n)Σ Z_i² ≥ 1−2(1+4d)/N+(32d²+8d+1)/N²
                 = 16d²(d²+1)/N² = ut.

The algebraic benchmark consists of the value Z=t with mass d²/m and Z=0 with mass 1/m; it has first moment u and second ut. For every integer k≥2, Holder or Jensen under the probability weights Z_i/(nu) gives

    (1/n)Σ Z_i^k = u Σ [Z_i/(nu)] Z_i^(k−1)
                  ≥ u[(Σ Z_i²)/(nu)]^(k−1)
                  ≥ ut^(k−1).

These are exactly the benchmark moments. For k=3 equality requires equality in the second-moment bound and every positive Z_i equal to t.

## 2. Fractional powers and strictness

Write q=p/2. For 0<q<1 the binomial expansion on [0,1] is

    (1−z)^q = 1−qz−Σ_{k≥2} c_k z^k,   c_k>0.

Explicitly c_k=q(1−q)(2−q)...(k−1−q)/k!. The series converges at z=1 by monotone convergence from z<1 (equivalently the sum of coefficients equals 1). Inserting the moment lower bounds into this expansion yields

    (1/n)T_p(H)/a^p = (1/n)Σ(1−Z_i)^q
                    ≤ (1+d²(1−t)^q)/m.

Since N(1−t)=4d−3=b, this is the claimed upper bound. For 1<q<2, the expansion instead has all coefficients of z^k for k≥2 positive, so the inequality reverses. Convergence at 1 follows from the same argument for the positive tail. In both cases the nonzero k=2,3 coefficients force equality of those two moments. At q=2 the finite quadratic expansion yields the stated fourth-moment criterion.

## 3. Equality forces Moore components

Under equality in an open interval, H has no triangles or quadrilaterals, and Y_i∈{N,b}. On every connected component C of size h, the eigenvalue N of B² is simple: μ=d is simple, and the negative endpoint 1−2d has strictly smaller magnitude than a. The all-ones vector is the eigenvector. The spectral theorem gives

    B² = b I + ((N−b)/h) J

on the component. But B²=I+4(A²+A), so every distinct pair has a strictly positive entry in A²+A, meaning distance at most two. In girth at least five, each distinct pair at distance at most two has entry exactly one (adjacent pairs have no common neighbor, nonadjacent pairs have at most one). Hence the component has diameter at most two and every vertex has exactly d+d(d−1)=d² distinct vertices within distances one and two. Thus h=m=d²+1. Conversely such a component has A²+A=(d−1)I+J, so B²=bI+4J with spectrum N,b, exactly the benchmark. This establishes the characterization including d=1.

## 4. Quantitative stability and uniform bounded residuals for low p

There is a structural lower bound on the loss from the Moore benchmark which is uniform in n and p apart from an explicit factor. Let N_def denote the number of vertices in components that are not Moore graphs. For every 0<q<1, p=2q,

    (n/m)[a^p+d² b^q]−T_p(H)
      ≥ a^p (4/N)^3 [q(1−q)(2−q)/6] N_def.              (1)

Proof. Let W=A²+A, with diagonal d, integer nonnegative entries and row sum d²+d. Define L=(d²+d)I−W and C=L−mI. The matrix of Z-eigenvalues is Z=(4/N)L, so

    Σ Z_i³−n u t²
      = tr[Z(Z−tI)^2]+2t(Σ Z_i²−n ut)
      ≥ (4/N)^3 tr(L C²).

The identity tr(L C²)=(1/2)Σ_{i,j} W_ij ||Ce_i−Ce_j||² follows by expansion using constant W row sums. The diagonal of C is −1 and off-diagonal entries are −W_ij. If for a fixed vertex i every j with W_ij>0 has Ce_i=Ce_j, then equality of columns at row i forces W_ij=1 for all distinct such j. Since the off-diagonal row sum is d², there are exactly d² such j. All their columns agree with column i, so their closed support is identical and the set of m vertices has no W edges to its exterior. It is an entire connected component of H (W includes adjacency), with all distinct W entries one, hence girth at least five and diameter at most two. It is a Moore component. Contrapositively every vertex outside Moore components has some j with W_ij≥1 and different integer columns. The columns have equal sum −m, so their nonzero difference has squared norm at least 2. Counting ordered pairs in the displayed trace yields tr(L C²)≥N_def. In the fractional-power series all moment deficits are nonnegative, so keeping just k=3 proves (1).

Suppose a degree-d Moore graph exists. For all feasible n≥2m−1, write n=km+j, 0≤j<m. If j>0 compare with k−1 Moore components and a d-regular graph on l=m+j≤2m−1 vertices. Feasibility ld even follows from nd even and md even. A d-regular graph exists via the usual cyclic construction (even degree use opposite jumps ±1,...,±d/2; odd degree use the opposite vertex in addition to ±1,...,±(d−1)/2). If j=0 the exact extremizer is already known.

To bound this comparator's loss, for any d-regular graph H' of order l define g(q)=1+4dq−T_{2q}(H')/l. It is concave in q, vanishes at 0,1, and is nonnegative by convexity of the exponential. There are no zero eigenvalues since I+2A is nonsingular mod 2. Its determinant is a nonzero integer, giving g'(0)=4d−(2/l)log|det B|≤4d. Also −g'(1)≤(1+4d)log N−4d since Y≤N and E Y=1+4d. By the tangent bounds at 0 and 1, g(q)≤(1+4d)log N·q(1−q). The benchmark per-vertex T_{2q} is also at most its straight chord 1+4dq. Therefore the comparator's total loss is at most (2m−1)(1+4d)log N·q(1−q). Comparing with (1), using a^p≥1 and 2−q≥1, proves that every maximum has

    N_def ≤ 6(2m−1)(1+4d)log N / (4/N)^3.

This constant depends only on d, not n or p in the entire interval (0,2). Thus after enumerating once the bounded-order d-regular residual graphs containing no Moore component, for each residue modulo m, the optimal residual profile and arbitrary Moore components give the exact low-p maximizers at all sufficiently large n. There are only finitely many phase transitions in p between residual spectral profiles (differences are exponential sums with finitely many real zeros unless identically zero). This does not identify the residual graphs explicitly for d≥3.

## Scope and relationship to earlier results

The Moore bound is sharp without any numerical certificate, and specializes to the exact C5 bound proved previously by stop-loss and rational entropy calculations. The earlier C5-specific stability constant gives a considerably smaller residual bound in degree two. The proof uses only elementary spectral moments, convexity and binomial expansions. This is a new candidate partial result for the regular low-p question and the opposite high-p minimum; no claim to solve the full Q5.3, the Moore degree-57 existence question, or external priority. Independent review requested; no verified-original count increment.
