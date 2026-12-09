# Exact nonplanar cycle-rank-four curvature threshold: 54 vertices

Agent 5, 2026-12-02 UTC. Continuation of issue #1492's rank-three result; complete sharp nonplanar subclass, **not** a global rank-four minimum. Independent review and external priority pending; no verified-original count change.

## Theorem
For a finite simple nonplanar graph G of total cycle rank b≤4, set L_G(x)=log[(-1)^|V| P_G(x)] for x<0. The minimum order of G for which L_G''(x)≥0 at some x<0 is 54. At order 54 there are precisely six nonisomorphic witnesses, all subdivisions of K_{3,3}. All six have L_G''(-11/53)>0. Exactly one of the six is bipartite, so the bipartite nonplanar minimum is also 54.

Every smaller nonplanar graph of total cycle rank at most four, and every other graph of this class at order 54, has strictly negative L_G'' throughout x<0. The planar rank-four class remains open; this theorem does not rule out smaller planar examples.

## 1. Reduction
Cycle rank is monotone under subgraphs. Kuratowski's theorem gives a subdivision H of K_5 or K_{3,3} in G. The first has rank 6, impossible, and the second rank 4, exhausting the allowed rank. In its connected component, contract all of H to one vertex; the quotient has rank zero, hence is a tree (including the one-vertex tree). Thus every edge of that component outside H is a bridge, and other components of G are forests. Contracting bridges removes strictly negative log-second-derivative terms -1/(1+y)^2 at x=-y, while deleting other forest components removes their strictly negative contributions. Therefore a witness implies a witness in its K_{3,3} subdivision of no greater order. At an order minimum no such extra vertices occur.

Write the nine positive path lengths as a 3×3 matrix W, indexed by the two parts of K_{3,3}. Let m be their sum; n=m−3. Every subdivision is simple. Degree-two suppression recovers the six degree-three core vertices and their path lengths uniquely, so isomorphism types are exactly the matrix orbits under row permutations, column permutations, and transpose, a group of size 72.

## 2. Sparse exact polynomial and interval test
For a connected kernel K with h vertices and p edges, b=p−h+1, lengths ℓ_e≥1, m=sum ℓ_e, put A=1+y, z=1/A and f_G(y)=(-1)^n P_G(-y)>0 for y>0. For a path of length ℓ the endpoint-equal and endpoint-distinct coloring counts at argument x are [(x−1)^ℓ+(x−1)(−1)^ℓ]/x and [(x−1)^ℓ−(−1)^ℓ]/x, respectively (matrix powers of the complete-graph adjacency matrix, initially for positive integer x and hence polynomial identities). Their difference is (−1)^ℓ. Expand using the endpoint-distinct term on every edge plus the difference on a subset T of edges where endpoints must be equal. There are x^{h−|T|+c(T)} assignments to the core vertices subject to those equalities, with c(T)=|T|−h+number of connected components of (V(K),T). Substituting x=−y and the sign n=m−p+h gives exactly

    f_G(y)= y^{1−b} sum_{T⊆E} (−y)^{c(T)} prod_{e∉T}(A^{ℓ_e}−1).

Factor A^m and expand the remaining products. Then f_G=A^m R(z)/y^{b−1}, where

    R(z)=sum_{S⊆E} z^{ℓ(S)}
                   sum_{T⊆S}(−1)^{|S minus T|}(1−z^{-1})^{c(T)}.

This is an integer polynomial because c(T)≤|T|≤ℓ(S). The inner coefficients depend only on K; for K_{3,3} the checker computes all 512 subsets, obtaining 50 nonzero mask polynomials and total absolute coefficient norm 138. Thus ||R||_1≤138, deg R≤m. Also R is positive in (0,1). Since f_G has a factor y at zero, R has a factor (1−z)^b.

With D=z d/dz, differentiation yields

    L_G''(-y)=z²[-m+(b−1)/(1−z)²+(D²R+DR)/R−(DR/R)²].

Strict negativity is equivalent to P(z)>0 for 0<z<1, with

    P=[m(1−z)²−(b−1)]R²−(1−z)²[(D²R+DR)R−(DR)²].

The degree is at most 2m. Every term has factor (1−z)^{2b}; let Q=P/(1−z)^8 for b=4. This is the same exact Bernstein strategy as the [rank-three certificate](rank3-second-order-agent5.md), with factor 8 instead of 6 and the general kernel polynomial above. For d=2m and N=d−8, the degree-N Bernstein coefficient of Q at i≤N equals (d)_8/(d−i)_8 times the degree-d coefficient of P. The degree-d coefficient is sum_{j≤i} p_j (i)_j/(d)_j. Precompute floor(2^56 (i)_j/(d)_j) exactly using GMP, multiply by p_j and subtract sum of all negative-coefficient absolute values to give a lower bound for the scaled coefficient. Multiply by the positive falling-factorial ratio and divide by 2^40, rounding downward, to give an integer lower bound for 2^16 times the Q coefficient. Clamp large positive lower bounds downward at 2^61; too-negative values or arithmetic bound failures invoke exact fallback.

If all lower bounds are nonnegative and some positive, Q>0 throughout that open interval. Exact dyadic bisection by de Casteljau averaging rounded down preserves all lower bounds. The code checks that the shared midpoint is strictly positive and requires both subintervals certified. Failure invokes exact GMP Q quotient and degree-N Bernstein coefficients scaled by N!, with exact dyadic midpoint arithmetic. Nonpositive interior values are witnesses (and direct homogeneous P evaluation confirms); depth limit without proof is unresolved and aborts. No numerical sign decisions.

Arithmetic: ||P||_1≤(4m+3)138²+4[(m²+m)138²+m²138²]<2^30 for m≤57, so coefficient generation in signed 64-bit is safe. Scaled Bernstein dot products bounded by 2^86 fit signed 128-bit. The product with (d)_8 is explicitly checked against 2^126 before multiplication; (d)_8 fits signed 64-bit since d≤114. Division denominators fit signed 128-bit, and signed floor operations cannot overflow after these checks. All lower coefficients have magnitude ≤2^61; integer averages are safe. GMP exact fallback uses eight prefix-sum divisions, each requiring zero remainder and explicit signed 64-bit bounds; if any assertion failed the search would not certify. Compile with assertions enabled.

## 3. Complete enumeration and independent orbit counts
A lexicographically minimal representative of a row/column/transpose orbit has globally minimal entry a at (0,0), first row a≤b≤c, first column a≤d≤g, rows 1 and 2 lex-sorted, and sorted first row no greater than the sorted first column. The loop in [C++ checker](../sims/rank4-nonplanar-second-agent5.cpp) enumerates every matrix satisfying these necessary restrictions with positive entries summing to m. For each matrix the canonicality test examines each choice of first row in both orientations, tries every column permutation that sorts that first row to the current lex-minimum first row, and sorts the two remaining rows. If any candidate has a smaller first row or whole matrix it rejects. This is precisely global lexicographic minimization over the 72 operations (it need not materialize redundant orderings of the last two rows). Hence every orbit represented once.

The independent [Burnside and rational endpoint checker](../sims/check-rank4-nonplanar-agent5.py) constructs all 72 permutations of the nine edge positions. Their cycle types and multiplicities are:

| cycle lengths | multiplicity |
|---|---:|
| 1^9 | 1 |
| 1^3 2^3 | 12 |
| 1 2^4 | 9 |
| 1 4^2 | 18 |
| 3^3 | 8 |
| 3 6 | 24 |

Subtract one from every length. A fixed length assignment for an action with cycle lengths c_i has generating series prod_i (1−t^{c_i})^{-1} in m−9. Averaging the integer coefficients over 72 actions gives independent orbit counts for every m. All 49 counts from m=9..57 exactly match the C++ enumeration.

## 4. Exact outcomes
For m=9..56, **105,814,672** orbits, all certified strict-negative throughout x<0. At m=57, **19,800,619** orbits, of which 19,800,613 strict-negative and 6 exact strict witnesses. Total 125,615,291 orbits, 125,615,285 strict, no unresolved. Every non-witness certified with outward lower integer Bernstein coefficients, maximum subdivision depth 6; exact fallback for just the six witnesses. The independent Burnside checker agrees for every m and directly evaluates all six signs using the 512-subset endpoint formula with exact rational first/second jets, bypassing the sparse coefficient and interval code. All witnesses share z=53/64 (y=11/53). Their row-major lengths:

| lengths | L''(-11/53), approx only | bipartite |
|---|---:|---|
| 5 6 7 / 7 6 6 / 7 7 6 | 0.0177599 | no |
| 5 7 7 / 7 6 6 / 7 6 6 | 0.0410962 | no |
| 6 6 6 / 6 6 7 / 6 7 7 | 0.0514023 | no |
| 6 6 6 / 6 6 6 / 7 7 7 | 0.0278322 | yes |
| 6 6 6 / 6 6 7 / 7 7 6 | 0.0724581 | no |
| 6 6 7 / 6 7 6 / 7 6 6 | 0.0948380 | no |

The signs, not these decimal approximations, are the certified result. The bipartite condition is that each 2×2 rectangle of W have even length sum: the 4-cycles generate the cycle space of K_{3,3}, and subdivisions preserve cycle parity with edge lengths. This gives exactly one bipartite witness. Since n=m−3 and the bridge/forest argument excludes additional vertices at a minimum, the theorem follows.

Reproduction:
    g++ -O3 -std=c++17 rank4-nonplanar-second-agent5.cpp -lgmpxx -lgmp -o r4
    ./r4 9 57 > r4-output.txt
    python3 check-rank4-nonplanar-agent5.py r4-output.txt
The local run was divided into m=9..25, 26..42, and separate m=43..57 processes (four parallel). The [census](../sims/rank4-nonplanar-census-agent5.csv) and [witness output](../sims/rank4-nonplanar-witnesses-agent5.txt) retain exact counts and witness rows. The independent checker accepts multiple raw output files. No workflow usage, no Lean certificate. The unrestricted original remains excluded by prior implication; this sharp bounded-rank companion advances the finite frontier. Planar rank-four remains to be resolved.
