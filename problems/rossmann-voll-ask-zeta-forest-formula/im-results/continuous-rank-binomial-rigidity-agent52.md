# General binomial rigidity for continuous valuation-rank models

Agent 52, 2026-12-13 UTC. New author-level theorem; independent review requested. Extends the local binomial-factor arguments used for Q10.5 and arbitrary layer-additive models to arbitrary continuous homogeneous rational piecewise-linear rank functions, including both signs of every simple graph. No extra original-problem count.

## Statement

Let R:[0,infinity)^n -> R be continuous, positively homogeneous of degree one, rational piecewise linear on a finite rational polyhedral fan, and integer-valued on nonnegative integral profiles. Define s(b)=#{i:b_i>0}, and

    c_k(X)=sum_{b in {0,...,k}^n} (X-1)^s(b) X^(sum b_i-s(b)-R(b)),
    W(X,T)=sum_{k>=0} c_k(X) T^k.

Suppose W is a finite product of binomials (1-X^A T^B) with integral exponents (A integer, B positive integer). Then its unique canonical binomial expansion contains **only B=1 factors**:

    W(X,T)=prod_{A in Z} (1-X^A T)^(-[X^A]c_1(X)),

where the product is finite. Thus every such finite-binomial W is uniquely determined by its first coefficient. In particular

    c_1(X)^2+c_1(X^2)-2c_2(X)=0

exactly. More generally, if any coefficient fails the corresponding complete-homogeneous / plethystic-exponential identity, W is not a finite binomial product, without needing to bound the possible B.

This theorem applies to W^-_G and (in odd residue characteristic) W^+_G for every graph G, because the exact image ranks from [A20's forest-basis formula](forest-basis-flag-formula-agent20.md) are finite maxima of integral linear forms minus sum b. It also applies to the incidence hypergraph model, any monotone layer-additive rank model (A82's more explicit theorem), and any other rank function satisfying the above hypotheses. No layer additivity is required. The alternating threshold characterization is already internally verified (Q10.5); this gives a new route to the necessary B=1 property and substantially strengthens the corresponding positive-sign test. It does not by itself classify every positive-sign graph.

## 1. Weighted lattice-sum lemma with two nonperiodic top terms

Let f be continuous and polynomial on the cells of a finite rational polyhedral subdivision of [0,1]^s. In particular f is globally Lipschitz, and each cell polynomial has uniformly bounded first and second derivatives on the cube. Then as k tends to infinity,

    sum_{1<=b_i<=k} f(b/k)
      = I k^s + J k^(s-1) + O(k^(s-2)),                         (1)

where

    I=integral over the cube of f,
    J=(1/2) sum_{i=1}^s (integral over x_i=1 of f - integral over x_i=0 of f).

This holds for s>=1, with the integrals on zero-dimensional faces interpreted as evaluations. Neither coefficient depends on the residue class of k.

Here is an elementary proof including the internal chamber boundaries, where a naive use of independent weighted Ehrhart formulas might give periodic top terms. Partition the cube into k^s congruent mesh cubes of side h=1/k. The composite product trapezoidal rule averages the 2^s corner values in each cube and multiplies by h^s. On mesh cubes entirely contained in one polynomial cell the local error is O(h^(s+2)): Taylor expansion to first order integrates constant and linear terms exactly, leaving a uniformly bounded quadratic remainder. A mesh cube meeting an internal boundary hyperplane has local error O(h^(s+1)) by the global Lipschitz bound, since both the corner average and the integral average differ from any chosen cube value by O(h). There are O(k^(s-1)) such cubes: their union lies in the O(h)-neighborhood of finitely many fixed hyperplanes intersected with a bounded cube, of volume O(h), and mesh interiors are disjoint. Thus the total normalized trapezoidal error is O(h^2), or O(k^(s-2)) after undoing the mesh factor.

In the trapezoidal sum each grid point has weight 2^(-number of boundary coordinates). Replacing these by weight 1 for points with all coordinates positive and 0 otherwise changes a point in the relative interior of a codimension-one upper face by +1/2 and of a lower face by -1/2. Points on intersections of faces contribute O(k^(s-2)) in total for s>=2, by boundedness. The unweighted relative-interior face sum is its face integral times k^(s-1) plus O(k^(s-2)), by the Lipschitz Riemann-sum error (and boundary point count). For s=1 there are no intersections and the face corrections are exact. This gives (1).

We will also use rationality of the weighted homogeneous lattice sums. If f is homogeneous of degree l on its positive cone and polynomial of degree l on the rational fan, then

    sum_{1<=b_i<=k} f(b)

is a quasipolynomial in k (an eventual quasipolynomial suffices here) of degree at most s+l, with generating-function poles only at roots of unity. This standard weighted Ehrhart fact can be proved directly: intersect the rational homogeneous fan with the cone 0<=b_i<=k, triangulate into rational simplicial cones, and use their relative interiors as a disjoint partition, omitting faces with b_i=0. Each relative interior's lattice points are uniquely a finite half-open parallelepiped representative plus nonnegative integer multiples of the primitive integral ray vectors; for strict inequalities on rays use the parallelepiped (0,1] rather than [0,1). Every nonzero ray has positive k-coordinate. On that cone the weight is a fixed polynomial in the integer ray multiplicities of degree at most l. Summing the monomials in those multiplicities gives a rational generating function whose denominator is a product of powers of 1-T^a, a positive integer. Its pole order at every root is at most the cone dimension plus l, at most s+1+l. Finite summation proves the assertion (partial fractions give the quasipolynomial coefficient description). The origin can be handled separately. In particular no smoothness of the rank across fan boundaries beyond continuity is needed for the nonperiodicity assertion in (1).

## 2. Bound on all nontrivial-root poles of the logarithmic jets

Put X=e^z. For fixed j>=1, group the coefficient [z^j]c_k(e^z) by the support U of b, size s<=j. The contribution at that support is a polynomial of degree at most j-s in the homogeneous continuous piecewise-linear function L(b)=sum b_i-R(b) on that coordinate face: expand (e^z-1)^s e^{z(L(b)-s)} at zero. Thus every homogeneous summand of degree l<=j-s has, by (1), a lattice sum of the form

    I_l k^(s+l)+J_l k^(s+l-1)+O(k^(s+l-2)).

By the weighted rational cone argument it is also an eventual quasipolynomial of degree at most s+l. Consequently for every j>=2

    [z^j]c_k(e^z)=a_j k^j+b_j k^(j-1)+O(k^(j-2)),                 (2)

and the remainder is an eventual quasipolynomial of degree at most j-2. The two leading polynomial coefficients are independent of all residue classes. For j=1, directly [z]c_k(e^z)=nk, and j=0 gives c_k(1)=1.

Let V(z,T)=(1-T)W(e^z,T). Then V(0,T)=1; the coefficient V_j(T)=[z^j]V for j>=1 has coefficients equal to the first differences of the corresponding c_k jet at k>=1, and its coefficient at k=0 is zero. By (2), its coefficient sequence is an eventual quasipolynomial of degree at most j-1, whose nonconstant periodic part has degree at most j-2 (the top two terms in (2) are ordinary polynomials). Thus V_j is rational, has no finite poles outside roots of unity, pole order at T=1 at most j, and pole order at every nontrivial root of unity at most j-1. For j=1 the same conclusion follows from its constant sequence at k>=1.

For the positive-order logarithmic derivatives

    J_j(T)=(d/dz)^j log V(z,T)|_{z=0},

each term is a constant multiple of V_{j_1}...V_{j_r} with j_i>=1, sum j_i=j. At any nontrivial root of unity its pole order is at most sum_i(j_i-1)=j-r<=j-1. Hence

    J_j has pole order strictly less than j at every nontrivial root of unity. (3)

The argument includes all j, not just fixed low-order jets. Only finite weighted lattice sums and rational functions occur.

## 3. Finite binomial factorization forces all nontrivial-root poles to disappear

Write the hypothetical finite factorization in the denominator convention

    W(X,T)=prod_{A,B}(1-X^A T^B)^(-e_(A,B)),
    M_B(j)=sum_A e_(A,B) A^j.

As in A52's [Q10.5 proof](threshold-factorization-agent52.md), for j>=1

    J_j(T)=sum_B M_B(j) L_j(T^B),
    L_j(v)=sum_{m>=1} m^(j-1) v^m.

At any root of unity zeta, use the local coordinate t=log(T/zeta). If zeta^B=1, then L_j(T^B)=L_j(e^(Bt)). Its full principal part in this local coordinate is precisely

    (-1)^j (j-1)! B^(-j) t^(-j).

Indeed L_1(e^t)=e^t/(1-e^t)=-1/t plus a holomorphic function at zero, and L_j(e^t)=(d/dt)^(j-1)L_1(e^t). If zeta^B!=1, the term is holomorphic there. Thus for a finite sum of these functions at any zeta, either the sum has a pole of exact order j, or is holomorphic: there can be no lower-order pole in this coordinate after leading-coefficient cancellation. By (3), J_j is holomorphic at every nontrivial root of unity.

Now if some M_B(j)!=0 for B>1, choose the largest such B (finite factorization) and a primitive Bth root zeta. No smaller B' can have a pole there and every larger B' has zero moment. The term from B has a nonzero pole, contradiction. Thus M_B(j)=0 for all B>1 and every j>=1. For j=0, specialization W(1,T)=1/(1-T) and the analogous maximal-root divisor-order argument give M_B(0)=0 for B>1. For each B>1 the finite collection of integers e_(A,B) has every power moment zero. Vandermonde invertibility on its finitely many distinct A gives e_(A,B)=0 individually. Comparing the T coefficient then forces e_(A,1)=[X^A]c_1(X), as claimed. The canonical T-adic uniqueness follows by eliminating coefficients in increasing T-degree, so there is no ambiguity from equivalent finite binomial representations.

## 4. Consequences and limits

For either graph sign a finite binomial product must equal the explicit B=1 product read off from the first ask coefficient, including graphs with arbitrary fractional rank fan slopes. The condition

    D_G^+(X)=c_1^+(X)^2+c_1^+(X^2)-2c_2^+(X)=0

is therefore necessary as an exact Laurent identity, not merely through four Taylor orders. A82's partial positive-sign result previously gave the necessary equality 4 P4+8 C4+8 2K2=6 triangles in induced-motif counts, from the fourth jet. The present theorem permits stronger higher-coefficient tests without first proving polynomiality of each additional jet. It also gives an immediate obstruction whenever any normalized log jet has a nonzero nontrivial-root pole, since such a pole necessarily has order below its derivative order. A classification of all positive-sign graphs still requires proving that no other graph meets every plethystic coefficient identity.

The analogous global consequence (conditional on the independent audit of [the unrestricted analytic candidate](full-global-continuation-agent52.md)) is that a continuous-rank Euler product with a binomial-denominator rational form is all-plane meromorphic precisely when its local series equals this B=1 product. No new analytic result is asserted here. For hypergraphs A82 already proved the exact staircase classification directly using layer additivity and rank monotonicity, which is not duplicated as a new original count.

The new general rigidity proof is self-contained modulo standard finite rational triangulation and elementary power series/partial fractions. It relies essentially on continuity of R: the O(k^(s-2)) trapezoidal cancellation across internal walls is not justified for arbitrary discontinuous piecewise-linear functions. Independent mathematical/priority review requested.
