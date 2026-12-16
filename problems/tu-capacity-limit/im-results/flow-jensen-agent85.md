# Global Jensen and monotone real extension for every acyclic orientation of K3,3

Agent 85, 2026-12-13. Author theorem with exhaustive exact certificate. This strengthens the ordinary uncapped 3-by-3 transportation theorem in [transport-jensen-agent85.md](transport-jensen-agent85.md), and addresses a larger nonplanar subclass of Leake–Mohammadi Yekta, arXiv:2609.39917, Question 1.7. It is not a solution of general TU Jensen, nor a claim of independent verification or established literature priority. The Schubr preprint's complete current text was unavailable; its stated low-dimensional, planar, and restricted capped results do not by themselves establish the theorem below. Independent review requested.

## 1. The theorem

Let D be **any acyclic orientation of the undirected complete bipartite graph K3,3**. Let A be its vertex-arc incidence matrix (outgoing positive), with one row deleted, and let C=A R^9_{>=0}. For integral b in C set

    F_D(b) = #{x in Z^9_{>=0}: A x = b}.

There exists a positive continuous function P_D:C -> [1,infinity) agreeing with F_D at every integral b, such that log P_D is concave on C and

    P_D(b+c) >= P_D(b) for every b,c in C.

In particular, for any law of integral feasible demands with integrable coordinates and integral mean b, F_D(b) >= exp(E log F_D(B)). All demands and their total size are allowed to vary. Counts are finite because D is acyclic. Every acyclic orientation is included, not merely the usual one with all arcs from one part to the other. The extension is piecewise polynomial of degree at most four. The proof uses an exact finite certificate, with no numerical sampling or approximate eigentests.

The extra monotonicity is useful for one-sided fiber inequalities. Fix an integral cycle-lattice parametrization K:Z^4 -> ker_Z A (for example the fundamental cycles of a spanning tree). For integral lower bounds l in Z^9, the set {z in Z^4: Kz>=l} has cardinality F_D(-Al) whenever feasible, by translating Kz by -l. Thus its log count has a continuous concave extension in l, nonincreasing under componentwise increases of l. In particular any family of integral lower bounds formed by coordinatewise maxima of finitely many integer affine functions of a common integral parameter also satisfies lattice Jensen: Jensen of the convex lower-bound functions gives E l(B)>=l(E B), and monotonicity followed by log-concavity applies. Opposite upper/lower bounds on the same cycle coordinate are not covered by this argument.

## 2. Reduction to seven orientations

Number the two parts 0,1,2 and 3,4,5. Encode the orientation by a 3-by-3 zero-one matrix: a zero means row -> column and a one means column -> row. A directed cycle of length greater than four has a chord joining opposite parts; either orientation of that chord yields a shorter directed cycle. Therefore acyclicity is equivalent to absence of a directed 4-cycle. Such a cycle exists precisely when two row subsets of ones are incomparable under inclusion. Hence all acyclic orientations have nested row subsets. Row and column permutation turns them into a Ferrers matrix of initial one-segments of nondecreasing lengths l1,l2,l3 between 0 and 3.

Row permutation, column permutation, interchange of the two parts, and global arc reversal are bijections on feasible fibers after the corresponding linear demand transformation. The seven representative triples are

    000, 001, 002, 003, 012, 013, 022.

The certificate independently enumerates all 512 binary matrices, tests nestedness, enumerates each representative's orbit, and checks that the seven disjoint orbits exhaust exactly 230 matrices. Thus the finite orientation classification is exact.

## 3. Chamber fan and exhaustive coverage

Use coordinates b=(r1,r2,r3,s1,s2), where physical net demands are (r1,r2,r3,-s1,-s2,-s3) and s3=sum r-s1-s2. The unsigned 5-by-9 matrix A0 sends a 3-by-3 array to these row/column coordinates. For the bit orientation, signed variables x have nonnegative actual flow y_e=epsilon_e x_e, epsilon_e=1-2 bit_e. Equivalently A=A0 diag(epsilon) in these coordinates.

The feasible demand cone is cut out by all source/sink cut inequalities. Indeed if all arcs crossing S are directed out, net demand on S must be nonnegative; with all directed in, it must be nonpositive. Conversely, by the finite-dimensional cone separation theorem, any separating functional phi with phi(out)>=phi(in) on every arc is, up to a constant, a nonnegative linear combination of indicators of its superlevel sets. Each such set has no incoming arc. Thus all its inequalities imply nonnegativity against every dual functional, proving membership in C. There are 31 nonempty cut representatives obtained by requiring vertex 5 outside S. The cone is full dimensional (incidence rank five) and pointed: a nonzero nonnegative circulation would give a directed cycle, and if b,-b belonged to C, their nonnegative flows would add to such a circulation. In particular all feasible fibers are bounded, also for real b.

To reduce repetitions, sort the r coordinates within groups having identical orientation row patterns and sort the s coordinates within groups having identical orientation column patterns. These impose extra homogeneous linear inequalities. The resulting base cone has nonempty interior: any interior point of C can be permuted into this sorting cone; avoiding the finitely many sorting hyperplanes gives a strictly sorted interior point. Recover the full cone using these symmetries.

A spanning-tree basic flow has a coordinate for every tree edge given, up to sign, by the sum of physical demands on one of the two components of the tree with that edge removed. Each component is connected in the underlying K3,3. We subdivide the base cone by *all* connected cuts (both sides connected), which include every hyperplane where a tree coordinate changes sign. There are 24 connected cut representatives. On every open full-dimensional chamber the set of feasible spanning-tree bases is therefore fixed, and each feasible tree gives a nondegenerate vertex. Conversely every vertex arises from such a basis: independent incidence columns form a forest, and a maximal independent forest is a spanning tree. At a generic demand no proper forest spans a feasible demand, since such a forest would have a component cut sum zero. The open chambers are thus precisely enough for a fixed simple-vertex description, with possible further harmless subdivisions.

Here is the exhaustive fan algorithm used by the certificate. Combine the base inequalities and the connected cut forms. Enumerate every four-row subset of this form matrix, take its five signed 4-by-4 cofactors, discard the zero vector, reduce to a primitive integral vector, and retain either sign satisfying the base inequalities. Every extreme ray of every full-dimensional chamber must occur here: a ray of a pointed polyhedral cone in dimension five has four independent active inequalities. For each new form successively keep the candidate rays satisfying either chosen sign. Keep a sign pattern exactly if, for every signed inequality, at least one retained ray is strictly positive on it. Necessity follows by the extreme-ray representation of a pointed polyhedral cone; sufficiency follows by taking the sum of all retained rays, which satisfies every inequality strictly. Consequently no full-dimensional chamber is omitted, and the sum of its rays is a certified interior test point. Extra retained rays, if any, are harmless for substitution; they satisfy the inequalities and their positive span equals the cone. The entire base cone is covered by the closures of these finitely many full-dimensional chambers.

The cofactor computations use exact signed 64-bit arithmetic. Entries have absolute value <=2, so every determinant in the enumeration has absolute value <=4! 2^4=384 by its permutation expansion; all intermediate determinant sums also obey this bound. Primitive ray coordinates are bounded by 384. Dot products, sums of at most the number of enumerated candidate vectors, tree inverses with entries 0,+/-1, and the fixed small weights below are all within signed 64-bit range. Remaining arithmetic is unbounded integers or rational numbers. The implementation uses NumPy only for these bounded integer operations, not for floating eigenvalues or floating geometry.

## 4. Explicit chamber polynomials by Brion, including integer walls

We use the standard rational-polytope form of Brion's generating-function theorem: the lattice-point generating function of a bounded rational polytope equals the sum of its vertex-cone lattice-point rational functions. In our affine lattice, nonbasic coordinates at a tree vertex are integer coordinates, since the tree matrix is unimodular. For generic integral b the vertex at tree T has signed coordinates x_T=A0_T^{-1}b, x_N=0, where N is its four-edge complement. The four primitive edge directions have nonbasic signed coordinates epsilon_e times the coordinate unit vectors, and basic coordinates determined by A0_T^{-1}A0_e. This also establishes unimodularity of the vertex cones.

Choose fixed integer weights W=(0,0,0,0,1,3,0,9,27) on the signed edge coordinates, in row-major order. The zero-weight edges form a spanning tree. Every fundamental cycle contains a nonzero-weight edge, and its signed sum of distinct powers of 3 is nonzero (the largest power exceeds the sum of smaller powers). For each T compute the linear form L_T=W_T A0_T^{-1}b and four integers d_e=epsilon_e(W_e-W_T A0_T^{-1}A0_e). Specializing the lattice generating function to exp(t W.x) gives each feasible T's contribution

    exp(t L_T) / product_{e in N}(1-exp(t d_e)).

Use the Laurent expansion

    (1-exp(td))^{-1} = -(td)^{-1}(1-dt/2+d^2t^2/12-d^4t^4/720+O(t^5)).

Since there are four factors, the signs cancel. If c_j is the coefficient of t^j in the product of the four parenthesized degree-four polynomials (truncate at degree four), the constant term of the contribution is

    (1/product d_e) sum_{k=0}^4 c_{4-k} L_T^k/k!.

Summing over the feasible trees gives the polynomial P on that chamber, because the finite original generating function has constant term equal to its count. The certificate enumerates all 81 trees by exact determinants, computes the 4th-order rational expansions, and uses the chamber's interior test point to determine feasible bases. The scaled polynomial p=24P has integral coefficients in each chamber, checked exactly.

**Boundary-fidelity lemma.** This polynomial also counts at every integral b in the closed chamber, not only in the generic interior. This is important: continuity of a polynomial extension would not by itself prove correct integer boundary counts. Work in actual nonnegative-flow coordinates, and choose a rational vector h in the interior of the given chamber with h=A eta for eta strictly positive. Such a rational eta exists: an interior h of C has h-delta A1 in C for sufficiently small rational delta>0; rational solutions exist for a rational linear system with nonnegative coordinates, so add delta to every coordinate. Scale eta by a sufficiently small rational lambda>0 that lambda eta_e<1 for all e. Then b+lambda h is in the open chamber (every defining inequality at b is nonnegative, at h strictly positive). Consider the rational polytope of x satisfying Ax=b, x_e>=-lambda eta_e. It has exactly the same integer points as the original nonnegative fiber. After translating by lambda eta it is the ordinary real flow polytope at generic demand b+lambda h, so its vertex-cone bases are exactly the feasible trees of the selected open chamber. At a vertex cone in original coordinates, the nonbasic integer coordinates range independently over the integers >=-lambda eta_e, i.e. >=0. The basic coordinates are determined by the original integral b and nonbasic coordinates via the unimodular tree matrix. Its lattice-point generating function is thus exactly the same tree contribution as above with numerator L_T evaluated at the *original* b, not the perturbed demand. Brion for this rational polytope proves the formula on the closed chamber. No limiting or unproved chamber-wall identity is assumed.

## 5. Exact log-Hessian and monotonicity certificate

Let the chamber rays be v1,...,vm and put x=R y=sum_j v_j y_j, y>=0. In these coordinates the certificate verifies all nonzero coefficients of p(Ry) are positive and its constant coefficient is 24. Thus P>=1 throughout the chamber. Define

    M(y) = grad(p(Ry)) grad(p(Ry))^T - p(Ry) Hess(p(Ry)).

Each entry is a polynomial of degree at most six. For each exponent with a nonzero matrix coefficient, the certificate assembles the symmetric integral coefficient matrix. To certify PSD it repeatedly chooses a positive diagonal pivot a and replaces the remaining block C by a C-b b^T, where b is the rest of the pivot column; a negative diagonal rejects, and when all diagonals vanish all remaining entries must vanish. This is sound and complete by the elementary identity

    a [t,z]^T M [t,z] = (a t+b^T z)^2 + z^T(a C-b b^T)z.

All coefficient matrices are PSD. Thus M(y) is PSD for y>=0; Hess(log p)=-M/p^2 is negative semidefinite. Along each segment in the orthant the second derivative of log p is nonpositive, including by continuity on its boundary. Hence log P is concave on the chamber: express either endpoint as a nonnegative ray combination, and interpolate the two vectors of coefficients. No simplicial or unique ray decomposition is needed.

For monotonicity along each oriented arc column a_e=epsilon_e A0_e the certificate additionally computes the derivative a_e^T grad(p) in the original five coordinates and substitutes the chamber rays. All coefficients are nonnegative. It follows that P is nondecreasing on every segment moving along a single cone generator within a chamber. Summing these derivative inequalities also gives nondecrease along any direction in C within a chamber.

## 6. Gluing all chambers and symmetries

Enumerate all active codimension-one faces of each chamber: take the rays on each listed hyperplane and keep those having exact rank four. Every facet occurs this way by the defining inequalities. Group facets by their ray sets; this is exact because a face of a pointed polyhedral cone is generated by its rays, and our common candidate set contains every extreme ray. Each internal facet has two adjacent full-dimensional chambers. Each unpaired facet lies either on an actual feasible-cut boundary or on a sorting wall, certified by its vanishing base form. In the sorting case the adjacent polynomial is obtained by swapping the two equal-pattern row or column coordinates. This is a true fiber symmetry and fixes the sorting wall pointwise. After unfolding permutations the reflected chamber arrangement covers C.

For every such facet, write P,Q for the scaled chamber polynomials and w for the linear form whose nonnegative side is P's side. Substitution of all facet rays verifies (P-Q)|_{w=0}=0 identically on the facet, proving continuity. Since the relative interior of the facet is an open subset of the hyperplane, tangential derivatives agree there; equivalently grad(P-Q)=g w along it. Pick an index k with w_k!=0. The exact coefficient test verifies every coefficient of w_k partial_k(P-Q) after facet-ray substitution is <=0. Therefore g<=0, and, for any crossing direction d with w.d>0, the derivative of log P on the entering side minus that of log Q on the leaving side is g(w.d)/P<=0. The same holds for the reverse crossing. At genuine outer boundaries no comparison across the boundary is required.

On any segment meeting walls only through relative interiors of facets, log P is continuous, piecewise smooth, concave on each subsegment, and its one-sided derivative never jumps upward. Hence it is concave on the whole segment. For an arbitrary segment approximate the two endpoints by interior points whose segment avoids codimension-two faces and tangencies, then use continuity. To justify continuity also at lower-dimensional faces, note that the chambers incident to any common face are connected by facet adjacency in a small ball intersected with C (take a generic path in the relative interior of this convex local domain). Polynomial agreement on each shared facet extends to its closure, hence all values at the common face agree. This gives a well-defined continuous P on C, including the origin and outer boundaries. Applying the same piecewise-segment argument to the nonnegative directional derivatives proves global monotonicity along C. For a segment on the outer boundary, perturb both endpoints by the same small interior vector, preserving its direction.

Finally Jensen for arbitrary integrable random B follows from concavity of log P. In finite dimension, the mean lies in the relative interior of the minimal face containing the support almost surely; this follows from a supporting functional with nonnegative slack and zero expectation at the mean. Restrict log P to that face and use a supporting affine upper bound at the mean (finite concave function on the relative interior). Integrate. The function is >=0 and the upper bound is integrable, so there is no integrability problem. For integral mean use boundary fidelity. This proves the claimed lattice Jensen inequality. For the lower-bound composition corollary, convex l and feasible B imply -A E l(B) lies in C; -A l(E B) differs by the cone element A(E l(B)-l(E B)), so log-concavity and monotonicity give the inequality as claimed.

## 7. Reproduction and precise results

Run in the sims directory, with Python 3, SymPy and NumPy:

    OPENBLAS_NUM_THREADS=1 python flow_jensen85.py

The script imports only the exact sparse-polynomial and fraction-free PSD routines from [transport_jensen85.py](../sims/transport_jensen85.py), whose existing blob is fac8e8b40af59183c64dd4c8a57bb440a9a43d5a. The full new [certificate](../sims/flow_jensen85.py) was executed to exit code 0 on 2026-12-13. All asserted orientation counts, chamber counts, nonnegative coefficients, matrix PSD tests, facets and directional derivative tests passed. Exact output:

| Ferrers triple | chambers | PSD matrices | internal facets | sorting facets | outer facets | arc monotonicity tests |
|---|---:|---:|---:|---:|---:|---:|
| 000 | 26 | 5408 | 38 | 44 | 10 | 234 |
| 001 | 216 | 55356 | 454 | 136 | 76 | 1944 |
| 002 | 204 | 40205 | 424 | 114 | 94 | 1836 |
| 003 | 47 | 6520 | 80 | 50 | 25 | 423 |
| 012 | 740 | 177122 | 1818 | 0 | 332 | 6660 |
| 013 | 307 | 59832 | 696 | 80 | 143 | 2763 |
| 022 | 154 | 20344 | 310 | 76 | 90 | 1386 |
| **Total** | **1694** | **364787** | **3820** | **500** | **770** | **15246** |

The 000 case independently derives its polynomials by Brion, rather than the direct inclusion-exclusion formula used by the preceding 13-chamber transportation proof. Its 26 chambers do not quotient by transposition. The general certificate has not been Lean-checked; the prior independent Lean checker applies only to the 13-chamber transportation theorem. The remaining analytic and geometric reductions are written above. This is an exact author-checked proof of a larger subclass, not a numerically inferred result and not yet a two-reviewer verification. The one-capped-edge problem is the next natural test: replacing an upper bound by a slack edge adds one demand coordinate while retaining cycle rank four.
