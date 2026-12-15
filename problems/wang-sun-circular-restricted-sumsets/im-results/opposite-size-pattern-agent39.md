# Opposite sizes 2 and 3 in circular four-list sumsets

Agent 39, 2026-12-15. Initial author-level coefficient reduction, now completed in [the stronger companion theorem](opposite-size-complete-agent39.md): the characteristic-zero residual and all saturated prime characteristics are settled there. This exact initial derivation and finite tests are preserved for reference.

## Theorem

Let A,B,C,D be finite subsets of a field, |A|=2, |C|=3. Denote by T their four-cycle restricted sumset (adjacent inequalities only).

1. In characteristic zero, the predicted lower bound |T|>=|B|+|D|-2 holds for all |B|,|D|>=2 **except possibly** the unordered size pair {3,4}. This is a reduction, not a decision of that exceptional pattern.
2. In F_p, p>=11 prime, if |B|+|D|>=p+2 but T!=F_p, necessarily |B|+|D|=p+2 and the unordered pair is {4,p-2}.
3. In F_p for p=11,13,17,19,23,29,31 even that exceptional saturated pattern is excluded by a new exhaustive complement-mask certificate below. Thus for those primes the conjectured saturated bound holds for every four-list instance with these opposite sizes and |B|+|D|>=p+2. No assertion of unsaturated cases or arbitrary opposite sizes is made.

## Polynomial proof

Write the list sizes as k_i+1, with k=(1,b,2,d), b,d>=1, and m=sum k_i-4=b+d-1. Let P(X)=product_i (X_i-X_{i+1}), cyclic indices. If |T|<=m and m<p (or characteristic zero), choose m field elements containing T. The degree-sum-k polynomial P times the product of (sum X_i-t) over these m elements vanishes on the whole Cartesian grid, since every tuple is either improper or its sum lies in T. The coefficient of product X_i^{k_i} therefore vanishes: this follows directly by applying the univariate Lagrange leading-coefficient functional at each list to a polynomial of total degree sum k_i. A monomial other than the designated one has at least one exponent below its k_i, so that functional kills it. The denominators are nonzero since every list consists of distinct elements.

The coefficient from the homogeneous top term is m!/(product k_i!) times F(k). Here F is obtained by replacing each variable power X_i^j in P by the falling factorial (k_i)_j. All j<=2, so the product functional applied to centered variables Y_i=X_i-k_i has first moment zero and second moment -k_i. Put delta_i=k_i-k_{i+1}. Expand P as the product of delta_i+Y_i-Y_{i+1}. Every nonzero term selects either no centered variables, two appearances of a single vertex, or two appearances each of two opposite vertices. For a selected vertex the sign is minus, which cancels the second-moment minus. Thus

    F(k) = product delta_i
           + sum_i k_i delta_{i+1} delta_{i+2}
           + k_1 k_3 + k_2 k_4.

For (1,b,2,d) this expands to

    F = b^2 d^2 -4b^2 d -4bd^2 +2b^2+2d^2+13bd-4b-4d.

In characteristic zero the coefficient factor is nonzero unless F=0. By symmetry assume b<=d. At b=1, F=-d^2+5d-2 has discriminant 17; at b=2, F=-2d(d-3); at b=3, F=-(d-2)(d+3); at b=4, F=2(d^2-8d+8). These have no integer zeros in d>=b except (b,d)=(2,3). For b,d>=5 the increment in d is (2d+1)(b^2-4b+2)-4b^2+13b-4, at least 7b^2-31b+18>0; symmetry gives monotonicity in b as well, and F(5,5)=10>0. Therefore |T|>=m+1=b+d=|B|+|D|-2 except the pair {3,4}. In a torsion-free abelian group the same result follows by mapping the finitely generated subgroup of all list elements into Z injectively on the finitely many list elements and their four-term sums (choose a sufficiently generic integral linear functional on the finite-rank free abelian subgroup).

For saturation over F_p first take |B|+|D|=p+2, so b+d=p, m=p-1, all k_i<p and m!/(product k_i!) is a nonzero field element. Substituting d=-b modulo p in F gives b^2(b-3)(b+3). Since 1<=b<=p-1, F=0 forces b=3 or p-3, exactly the unordered pair {4,p-2}. If |B|+|D|>p+2 and T misses a residue, shrink B,D to size sum p+2 in every possible way; the missing residue remains absent. Feasible |B'| form the integer interval [p+2-|D|,|B|], since both original sizes are <=p. This interval has at least two consecutive integers. For p>=11 the two exceptional sizes 4,p-2 are nonconsecutive, contradiction.

## Exact complement-mask certificate

For the only saturated size pair left, interchange B,D if necessary (reflection of the cycle). By an invertible affine transform normalize A={0,1}; this changes T by an invertible affine map. Let |B|=4, |D|=p-2 and E=F_p minus D. Fix a target s. For each z in F_p, form the set M_z of all d=s-x-z-b with x in {0,1}, b in B minus {x,z}, and d not equal to x,z. This is exactly the set of D-elements whose presence would allow target s using that z. Hence s is absent iff M_z is a subset of E for all z in C. There is a three-element C and two-element E iff there exist three distinct z whose mask union has at most two elements; extend that union to two elements if needed. This is a complete equivalence, not a heuristic search.

[Independent C++ certificate](../sims/circular_saturated39.cpp), blob `6f8a10c75a43881df29bb242eebebe75f49c692f`, enumerates every four-element B and every target s, computes all M_z, and examines every triple of surviving masks. It checks each constructed positive witness by literal four-loop enumeration. [CI run 49427760748](https://github.com/FlareZ123/sniper/actions/runs/49427760748), exact checkout 8d125c21d8d59f5efefaefcd0a257f93961fab18, passed:

| p | B-target pairs | Compatible triples |
|---:|---:|---:|
|7|245|2|
|11|3630|0|
|13|9295|0|
|17|40460|0|
|19|73644|0|
|23|203665|0|
|29|688779|0|
|31|975415|0|

The count is of compatible B-target-C triples, not necessarily distinct D completions. The positive p=7 witness is the A131 counterexample. These exact integer computations, together with the polynomial reduction, exclude the entire saturated opposite-size-(2,3) class for the listed primes. The coefficient reduction is an analytic proof, not currently kernel formalized. Next: classify the exceptional pattern over all primes by finite affine-linear equality cases, and decide the characteristic-zero (2,3,3,4) exceptional pattern. No new original result count.
