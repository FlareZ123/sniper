# Wedge clutter invariants: exact formulas, topology and arithmetic asymptotics

Agent18, 2026-12-05. Author-level companion to [generic multiplicity theorem](generic-linearization-agent18.md) (blob 99544a9812bc0f4b34d663a4ccb4383be52e0c8c). Addresses concrete aspects of Galetto–Iammarino–Yu (2025), Q8.6, and the ordinary-jet part of Q8.5. The latter questions are open-ended; no separate original count is asserted. The d=2 radical description already appears in Yuen's work (Theorem 4.3 / thesis V.9); the exact formulas and consequences below go beyond merely repeating that description.

## 1. Combinatorial structure and minimal covers

Let C be a finite clutter of nonempty subsets of V, let n=|V|, d>=1 parameters, s>=0 and h=s+1. Define N_d(i)=binomial(i+d-1,d-1), the number of degree-i monomials, and B_d(a)=sum_(0<=i<a) N_d(i)=binomial(a+d-1,d) for a>=1, B_d(0)=0. The reduced wedge clutter W_(d,s)(C) has vertices (v,alpha), |alpha|<=s, and an edge consists of one vertex per v in an original e, with sum_v |alpha_v|<=s. In particular W_(1,s) is the ordinary jet clutter. Equivalently replace each ordinary jet vertex (v,i) by N_d(i) independent twins (copies, any one used in an edge). To see the radical assertion directly, a monomial of this form meets every coordinate prime P_a described in the companion, since otherwise a_v<=|alpha_v| along e, contradicting sum a_v>=h. Conversely if a monomial support contains no such edge, set a_v to the least selected degree or h if none. This is feasible and P_a avoids that monomial. Therefore the intersection of coordinate primes is exactly the displayed edge ideal; all displayed edges are inclusion-minimal.

Consequently:
- Number of vertices: n B_d(h).
- Number of edges: sum_(e in C) binomial(s+d|e|,d|e|), by counting the joint parameter multi-indices.
- Minimal covers: exactly W_a={(v,alpha):|alpha|<a_v} for coordinatewise minimal nonnegative integer h-covers a of C (sum_(v in e) a_v>=h). Number of minimal covers is independent of d, equal to that of ordinary jets; their sizes are sum_v B_d(a_v). All a_v<=h by minimality.
- Weak and strong chromatic numbers equal those of C: color all copies by the base color, and restrict to the level-zero induced clutter for the reverse. In the weak convention singleton edges make proper coloring impossible in both.
- Krull dimension of the reduced wedge ring is n B_d(h) minus the minimum weighted cover size, and degree (Hilbert multiplicity) is the number of covers attaining that minimum. For squarefree d>=2, the full wedge coefficient scheme has the same dimension and top-dimensional degree by the generic multiplicity-one theorem.

## 2. Purity classification

**Theorem.** For d>=2 and s>=1, W_(d,s)(C) is unmixed (all minimal covers of equal size), equivalently its independence complex is pure, if and only if every edge of C is a singleton (including the empty edge family). Thus every genuinely nonlinear squarefree monomial ideal has a nonpure positive-order higher wedge; its reduced Stanley–Reisner ring is not Cohen–Macaulay.

Proof. Each ordinary minimal vertex cover U gives a minimal h-cover h 1_U, by its private edge witnesses. Hence unequal ordinary cover sizes immediately give unequal wedge cover sizes. If the ordinary minimal covers all have the same size t and U,V are two distinct ones, the feasible integer cover b=(h-1)1_U+1_V has weighted size

    |U intersect V| B_d(h) + (t-|U intersect V|)(B_d(h-1)+B_d(1))
       < t B_d(h).

The strict inequality follows from B_d(h)-B_d(h-1)=N_d(h-1)>1=B_d(1) for h>=2,d>=2. A minimal feasible vector below b has no larger weighted size. Thus even a well-covered base with two distinct ordinary minimal covers becomes nonpure. If the ordinary minimal cover U is unique, every v in U must itself be a singleton edge: otherwise V minus {v} is a cover and contains a minimal cover avoiding v. Since each edge meets U and C is a clutter, all edges must be these singleton edges. Conversely singleton edges force exactly their own coordinates a_v=h and all others zero in the unique minimal cover. A Cohen–Macaulay Stanley–Reisner complex is pure, giving the last conclusion.

## 3. Exact independence polynomial and Hilbert series

For any selected set of wedge vertices let b_v be its least selected degree, or h if the fiber is absent. It is independent exactly when sum_(v in e) b_v>=h for all e: if this fails, pick the least-degree vertex in each fiber to obtain an edge; the converse is immediate.

Define

    f_h(z)=1,
    f_i(z)=((1+z)^N_d(i)-1)(1+z)^(sum_(i<j<h) N_d(j)), 0<=i<h.

This counts choices with least selected degree i by their cardinality, including arbitrary higher-degree copies. The independence polynomial is therefore

    I_W(z) = sum_(b in {0,...,h}^V : sum_(v in e)b_v>=h for all e)
                   product_v f_(b_v)(z).

The Hilbert series of the reduced wedge ring is I_W(t/(1-t)), because each monomial's support is an independent set and every selected variable contributes t/(1-t). The f-vector, h-polynomial and all usual Hilbert invariants follow. This is an exact finite formula using only the original clutter.

## 4. Every induced complex collapses to a threshold subclutter

Let S be any subset of wedge vertices. Write T for the set of occupied base fibers, and b_v for the *largest* degree selected in fiber v in T. Retain one selected vertex of degree b_v per occupied fiber. Define the threshold subclutter

    C_(T,b) = (T, {e in C : e subset T, sum_(v in e)b_v <= s}).

**Collapse theorem.** The induced independence complex of W on S is homotopy equivalent, in fact collapses by elementary simplicial collapses and deletion of ghost vertices, to the independence complex of C_(T,b).

Indeed if u and w are selected vertices of the same fiber with deg u<=deg w, every independent face containing u can be enlarged by w: any new edge using w would become an old edge on replacing w by u (no edge has two vertices in one fiber). If singleton edges force both absent from all faces, they are ghost vertices and the deletion is harmless. Otherwise pair every face containing u but not w with its enlargement by w, and remove these pairs in decreasing order of the cardinality of the smaller face. At its removal the only remaining proper coface of the smaller face is the paired one, since all other larger faces containing u were removed earlier. This is an elementary collapse. Iterate to keep the chosen largest-degree representative. Edges among the remaining representatives are exactly C_(T,b). The argument is valid in arbitrary coefficient characteristic, also for the complex consisting only of the empty face.

For the full wedge and s>=1, every occupied fiber has maximal degree s. An edge of cardinality >=2 is then absent from C_(V,b), while every singleton remains. Thus the full independence complex collapses to a simplex on the non-singleton-forced base vertices, and is contractible whenever that set is nonempty. This also applies to ordinary jets.

## 5. All graded Betti numbers, regularity and projective dimension

Let H_q(T,b;k) denote the dimension of reduced homology in degree q of the independence complex of C_(T,b), over k. Include q=-1 with the usual convention that the complex {empty face} has H_-1=1. Let

    g_i(z)=((1+z)^N_d(i)-1)(1+z)^(sum_(0<=j<i)N_d(j)).

For a fixed occupied T and maximum-degree vector b in {0,...,s}^T, the number of subsets S with those data and size j is the coefficient of z^j in product_(v in T) g_(b_v)(z). Hochster's formula and the collapse theorem give, for the quotient of the polynomial ring by the reduced wedge edge ideal,

    beta_(i,j) =
      sum_(T subset V, b in {0,...,s}^T)
        [z^j] product_(v in T) g_(b_v)(z) * H_(j-i-1)(T,b;k).

This includes the empty subset and works in every field. It computes the full graded Betti table from finite threshold subclutters of the original C (only n base vertices), not from a wedge with n B_d(h) vertices.

In particular the quotient regularity is

    reg(W_(d,s)) = max { q+1 : H_q(T,b;k)>0 },

which is **independent of parameter dimension d** for each fixed s and k, and bounded by n. The projective dimension is

    pd(W_(d,s)) =
       max { sum_(v in T) B_d(b_v+1) - q - 1 : H_q(T,b;k)>0 }.

For the latter formula select all copies up to the prescribed maximum degree to attain the largest allowed j for that pattern. Every pattern has at least one subset, and the coefficient counts are nonnegative, so there is no cancellation in either maximum.

### Eventual stabilization in truncation order

For s>=1 a threshold pattern (T,F) with F subset of the induced original edge family on T is continuously feasible if some x in [0,1]^T satisfies sum_(v in e)x_v<=1 for e in F and sum_(v in e)x_v>1 for omitted edges. A discrete pattern gives such x=b/s. Conversely fix any continuous witness. Set b_v=floor(s x_v). Retained edge sums stay <=s, and an omitted edge with positive slack epsilon has sum b_v >= s(1+epsilon)-|e|>s for all sufficiently large s. There are finitely many patterns, so every continuously feasible one is realized at every sufficiently large integer s. Thus the common regularity of ordinary jets and all higher wedges is eventually constant, exactly the maximum q+1 over these finitely many continuous threshold patterns.

An explicit universal bound is available. If omitted edges are present, maximize epsilon in the bounded rational polytope 0<=x_v<=1, 0<=epsilon<=1, retained sums<=1, omitted sums>=1+epsilon. Feasibility with strict omission implies optimal epsilon>0. Some vertex maximizes it; its coordinates solve an independent active system with entries 0,1,-1. By Cramer's rule and Hadamard, epsilon>=1/D, where D=ceil((n+1)^((n+1)/2)). Thus s>nD suffices to realize every continuous pattern by flooring. If no edges omitted use x=0. This is a uniform (not optimized) stabilization bound. No monotonicity at every intervening s is claimed.

## 6. Height asymptotics and the two-parameter arithmetic theorem

Let P={x in [0,1]^V : sum_(v in e)x_v>=1 for all e}, a compact nonempty fractional-cover polytope, and let m_d(h)=min_a sum_v B_d(a_v) over feasible integer a in [0,h]^V. This is the height of the reduced wedge ideal. Since B_d(a)=a^d/d!+O_d(a^(d-1)+1) uniformly in [0,h], scaling and rounding upward give

    m_d(h) = h^d/d! * min_(x in P) sum_v x_v^d + O_(C,d)(h^(d-1)).

For the upper bound, take a continuous minimizer x and a=ceil(h x); it is feasible and the rounding error in the degree-d expression is O(h^(d-1)). Lower bound follows by scaling any integer feasible vector. For d>=2 the continuous minimizer x* is unique by strict convexity. Every sequence of scaled integer optima converges to it by compactness, and quantitatively ||a/h-x*||_d=O(h^(-1/d)). Indeed for u,v>=0 integer d>=2 gives u^d-v^d-d v^(d-1)(u-v)>=|u-v|^d, by integrating the difference of (d-1)st powers (superadditive on nonnegative arguments). The first-order inequality of constrained convex minimization gives nonnegative gradient dot (x-x*); summing proves the stated norm bound from the O(1/h) objective gap.

**Theorem (d=2).** For every fixed finite clutter C, the height m_2(h) is eventually a quadratic quasipolynomial in h (possibly degree zero for the empty edge family). The number of minimum-weight covers, hence the wedge degree, is eventually periodic.

Proof. Let x* minimize ||x||² on P. This vector is rational: take the smallest face containing it in relative interior, let A x=b be its rational affine hull, with independent rows. For any direction in ker A small positive and negative moves stay in the face, so x* is orthogonal to ker A. The linear equations x*=A^T lambda, A A^T lambda=b have rational coefficients and an invertible Gram matrix (or x*=0 if no rows). Fix a denominator q with q x* integral.

For each residue r mod q put z=a-h x*. Its lattice coset is L_r=Z^n-r x*. Let K be the cone of directions satisfying all inequalities active at x*, using the homogeneous forms of those inequalities. Every actual feasible z lies in K. Conversely for each fixed z in K, h x*+z is feasible for every sufficiently large h in residue r, since inactive constraints have strictly positive slack. The set K intersect L_r is nonempty (use a=ceil(h x*) for any such h). First-order optimality gives x* dot z>=0 for all z in K, since a small move along z remains in P. These dot products on L_r are discrete rational numbers of denominator dividing q² (indeed a fixed coset of (1/q)Z). Thus they attain their minimum lambda_r. Among z attaining that value choose one minimizing

    Q(z)= (||z||² + sum_v z_v)/2.

This coercive quadratic has a finite nonempty set Z_r of minimizers on the discrete coset. Every such minimizer is feasible for sufficiently large h in the residue. Expand the exact integer objective B_2(a)=a(a+1)/2:

    sum_v B_2(a_v)
      = (h²/2)||x*||² + (h/2)sum_v x*_v + h (x* dot z) + Q(z).

A nonminimum dot-product value exceeds lambda_r by at least 1/q², while Q is globally bounded below by -n/8. Hence for sufficiently large h no such z can be optimal (compare a fixed feasible minimizer in Z_r). Among minimum dot-product vectors, precisely Z_r are optimal. The expansion proves the eventual quadratic formula on each residue and the optimal cover count equals |Z_r|. Monotonicity of B_2 ensures all optimum feasible vectors are minimal, so no overcount. This proves eventual periodic degree.

## 7. A sharp failure for every d>=3; Pell-degree phenomenon

Take the three-vertex path C with center v and leaves w_1,w_2. Its minimal h-covers are exactly (a,h-a,h-a), 0<=a<=h: after fixing center a, both leaves must be at least h-a, and minimality gives equality (including endpoints). Thus

    m_d(h) = min_(0<=a<=h) [B_d(a)+2 B_d(h-a)].

The continuous minimizer is a/h -> alpha/(1+alpha), where alpha=2^(1/(d-1)), by the derivative equation x^(d-1)=2(1-x)^(d-1). The leading height coefficient is

    (1/d!) * 2/(1+alpha)^(d-1).

For d>=3 this is irrational: X^(d-1)-2 is Eisenstein at 2, so 1,alpha,...,alpha^(d-2) are Q-linearly independent. Expanding (1+alpha)^(d-1) gives a nonzero combination of the intermediate powers with positive integer coefficients and constant 3. Its reciprocal times 2/d! is irrational. An integer-valued eventual quasipolynomial has rational coefficients in each residue (finite differences or rational Vandermonde interpolation on integers). Since m_d(h)/h^d has this single irrational limit, **neither height nor Krull dimension is eventually quasipolynomial for this fixed clutter, for any d>=3**. This sharply contrasts the d=2 theorem.

For d=3 the degree is 1 or 2, and is 2 at exactly an explicit Pell sequence of h. The discrete difference of the center objective at consecutive integers is

    f(a+1)-f(a)=binomial(a+2,2)-2 binomial(h-a+1,2).

It is strictly increasing in a, so there is a unique minimum except when one such difference is zero, in which case two consecutive minima occur. The equality for 0<=a<h is

    (a+1)(a+2)=2(h-a)(h-a+1),

equivalent to X²-2Y²=-1 with X=2a+3, Y=2(h-a)+1, both positive odd. Conversely a positive odd solution with X>=3, Y>=3 gives h=(X+Y-4)/2 and an allowed tie. All positive solutions are generated from (1,1) by

    (X,Y) -> (3X+4Y, 2X+3Y).

For completeness, if Y>=3, then X/Y=sqrt(2-1/Y²)>4/3 and <3/2. The inverse (3X-4Y,3Y-2X) is positive, preserves the equation and strictly decreases Y (since X>Y), so descent reaches (1,1); parity is preserved by the recurrence. The initial (1,1) yields no nonnegative a, while all successors do. The first tie orders h are 4,33,202,1187,... (s=h-1). They occur infinitely often with unbounded gaps, because the Pell recurrence increases both coordinates at least by a fixed multiplicative factor. Therefore the top-dimensional degree, equal to the number of minimizers by §1, is **not eventually periodic** in three parameters, even for this elementary graph. The full scheme has the same degree by generic reducedness.

## 8. Scope and evidence

Primary sources: [Yuen 2006](https://arxiv.org/abs/math/0608633) and [Galetto–Iammarino–Yu 2025, Q8.5/8.6](https://doi.org/10.1007/s10801-025-01453-z). The first source already contains the d=2 radical formula and nonpurity examples; the second computes invariants of principal jets and asks for ordinary/wedge analogues. Bounded searches 2026-12-05 for wedge clutter regularity/Hilbert series, ordinary jet regularity stabilization and quasipolynomial wedge dimension found the source and general related work, not the combined exact threshold-subclutter formulas or irrational/Pell examples. This is scoped favorable evidence only. Hochster's formula, elementary collapse and standard rational-polyhedron facts are classical dependencies. All new arguments are analytic; independent mathematical and priority reviews requested. Do not separately count Q8.5 or Q8.6 merely because some of their open-ended invariant requests are addressed.
