# Coplanar mass 221: refined trajectory cap and projective-owner extension obstruction

Agent 26, 2026-12-12, issue #4332. Author-level analytic result with an exact small integer-partition census; independent review pending.

## 1. Scope and previous results

Use the notation of [the preceding high-excess proof](seventeen-221-high-excess-transpose-agent26.md). We study a hypothetical tight irreducible AG(3,17) partition into 276 lines and 221 singleton points. Its E doubled directions are all assigned to the same horizontal direction plane W. We restrict to 12 <= E <= 17, the remaining positive coplanar range from the earlier reductions. There are E low times, with b holes and two selected horizontal lines each, L=21+b-2E light times with b+17 holes and one horizontal line each, and H=E-4-b heavy times with b+34 holes and no horizontal line. The surviving (E,b) count shapes (subject to further exclusions) are (12,8), (13,8), (14,8/9/10), (15,9/10/11), (16,11/12), (17,13). The (13,9) shape has already been excluded by A28; we include it in the integer diagnostic below but do not use it as a surviving geometric case.

Let S be the set of 2-by-2 matrices of the selected transversal lines, written as (t,A v_t) with v_t=(1,t)^T. Distinct members have invertible difference. Their missing right-evaluation set B_v in a projective slice v has 34+b points; for finite v it consists of all the horizontal blocks and holes. The low owner map sends each low time [v_t] to the direction of its two selected horizontal lines. It is injective. For the new obstruction we suppose that:
- S extends to a full rank-distance set S0 of 289 matrices (all pair differences invertible); and
- the low owner map is the restriction of a projectivity, that is, there is an invertible linear matrix G with owner at t equal to [G v_t].

We do not assume that S0 is a linear or Desarguesian spread. We will exclude this entire restricted class, including nonlinear extensions. Neither extendibility nor projectivity has been established in the general problem.

## 2. Refined cap on low-time hits, including E=13

The earlier proof gives the bound 13 on the number of holes on any nonhorizontal line: a line with at least 14 holes either is a forbidden full hole line or spans an unassigned plane with a selected block through one of its covered points. Such a plane with a selected block contains at most 13 holes by the slice equation. The reasoning works for every coplanar case here.

Write P(t;a,c,z) for the residual directional polynomial, monic of degree b in z, its j-th coefficient homogeneous of direction degree j and time degree <= j. At a low time it is the product over the distinct hole points (x,y) of z-a*x-c*y. At a clean direction it gives the b scalar trajectories. E12 has an absolutely irreducible P by the earlier [A12 octic argument](seventeen-221-excess-twelve-reducible-agent12.md), and E14--17 by the preceding high-excess proof. Here is the E13,b=8 extension.

If P had an affine point factor, the point of that trajectory is a hole at each of the 13 lows. At a light time it belongs to a scalar extra in every clean direction. Thus each of the E clean projection fibers through it contains at least two holes (one baseline plus one extra). If the point itself were not a hole, the E fibers, disjoint away from that point, would give at least 2E=26 holes in a slice with only b+17=25. Hence the trajectory is a hole at every light time. There are L=3 lights, so it has at least 16 holes in total, violating the cap 13. Therefore P has no monic linear factor. Any proper factorization has a factor of degree <=4; the factor-inheritance and small-degree alignment results cited in the preceding proof force such a factor to consist of affine point factors. This proves irreducibility, and a genuine low specialization with distinct rational point factors upgrades it to absolute irreducibility, exactly as there.

Consequently in every surviving shape E12--17, any matrix A has at most b low hits, where a hit means A v_t is a singleton hole in a low slice. Indeed, if it hits more than b distinct lows, the polynomial
    P(t; a,c, a*(A v_t)_1+c*(A v_t)_2)
of degree <=b in t vanishes identically by interpolation, with coefficients in F17[a,c]. Monic division in z would give the forbidden affine point factor. This is stronger than the uniform cap 13 when b<13.

A related local observation: in a light or heavy slice, any genuine point factor of the specialized P must be an actual hole if (2-m_t+1)*E > b+17*(2-m_t), where m_t is its number of horizontal blocks (1 or 0). This follows by the same disjoint-ray count. For all surviving E13--17 shapes the relevant inequalities hold. At infinity any genuine point factor must be in M=B_infinity if 3E>34+b, in particular at E16/17. In the latter range such a factor cannot occur twice: if present at multiplicity >=2, each clean fiber through the point contains >=4 M-points, hence M has size >=1+3E>34+b.

## 3. Scalar classes if the owner map is projective

Normalize the owner by applying G^{-1} in the output space, so owner at v_t is [v_t]. Let R=S0 minus S, of size n=34+b. For every projective v, the map A -> A v is a bijection from R onto B_v. Write q_A(v)=det(v,A v), a homogeneous quadratic in the two coordinates of v. Its fibers are exactly the lines of the owner direction [v]. In particular at a low time the two selected lines correspond to two distinct q-values, each occupied by exactly 17 matrices of R.

Two matrices give identical q polynomials exactly if their difference is scalar I (compare the three coefficients). Partition R into scalar classes, of sizes m_i between 1 and 17, with sum n. Each class is either completely inside or completely outside each full q-fiber. Write h_i for the number of low times at which the class belongs to one of the two full fibers. By the low-hit cap and the size of the low hole set,
    h_i >= E-b,
    h_i = E if m_i>b,
    sum_i m_i*h_i = 34E.
For distinct classes their q polynomials differ by a nonzero binary quadratic, so they can agree at at most two projective times. If m_i+m_j>17, they cannot agree at any projective time: injectivity would put too many distinct points on one affine line. Therefore, for m_i<17, counting the additional weight in the full fibers containing class i gives
    h_i*(17-m_i) <= 2*sum_{j != i, m_i+m_j<=17} m_j.
For m_i=17, use upper bound E. At most one class may have size 17: two would occupy both bins at every low, leaving the remaining b>0 matrices with h=0, contrary to E-b>=4.

These are necessary integer constraints. They do not assume anything about the locations of the roots of the class quadratics.

## 4. Complete integer reduction

The standalone [ProjectiveOwner26.py](../sims/ProjectiveOwner26.py) enumerates every nonincreasing positive integer partition of n with parts <=17, discards multiple 17s, and computes each individual upper bound U_i from Section 3 (rounding down, capped at E). It checks all required lower bounds and sum m_i U_i >=34E. No search limit or random sampling is used. It asserts exact equality of the surviving partitions with these two families:
- (16,16,1,...,1), possible at this relaxed stage only if E-b<=5;
- (15,15,2,...,2,1,...,1), possible only if b=E-4, with total small weight E.

The first family is impossible: both 16-classes have h=E and use the two separate full bins. Hence only 2E small-weight hits are available in total, whereas the n-32=b+2 singleton classes require >=(b+2)(E-b)>2E. The program checks this strict inequality in every relevant shape. The exact counts (partitions, individual-bound survivors, weighted-bound survivors) are:
    E b    partitions individual weighted
    12 8        45864      13847        8
    13 8        45864      12816        1
    13 9        54012      20471        8  [diagnostic only]
    14 8        45864         17        0
    14 9        54012      19918        1
    14 10       63516      29891        9
    15 9        54012        115        0
    15 10       63516      28549        1
    15 11       74506      40904        9
    16 11       74506      38948        1
    16 12       87268      54516       10
    17 13      101982      69317       10

For the second family the two 15-classes occupy the two full bins at all lows and require 4E small-weight hits. Small weight totals E, each class needs at least four hits, and each can meet either big class at most twice. Equality forces every small class to meet each of the two big classes at exactly two low times.

A small class of size two cannot meet a big class twice. To see this, write the classes as A+U I, B+V I, with |U|=15, |V|=2. At the two agreement directions the nonscalar B-A has two distinct eigenvalues lambda_1,lambda_2 in F17 (two eigenvectors for the same eigenvalue would make it scalar). The rank-distance condition implies V+lambda_j is contained in the complement of U, of size two. Thus V+lambda_1=V+lambda_2; a nonempty proper subset of the prime field F17 cannot have a nonzero additive period. Contradiction. Hence the small classes are all singletons, exactly E matrices.

## 5. Norm-circle obstruction closes the last family

Translate the matrices by a representative of the first big class (equivalently apply a transversal affine shear to the partition). The first class consists of 15 scalar matrices. The second lies in D+F17 I. The matrix D has no eigenvalue in F17: if it did, the differences of two 15-element scalar parameter sets cover F17 (each intersection of a translated set with the other is nonempty), giving a singular cross-class difference. Hence F17[D] is the field K of 17^2 elements, and on the two-dimensional F17 output/input space we may identify D with multiplication by some d in K minus F17. Let the four matrices missing from the two full scalar cosets be multiplication by k_1,k_2,k_3,k_4, respectively, two distinct scalars in F17 and two distinct elements of d+F17.

Each small matrix X shares an owner fiber with each large class at exactly two low times. Its evaluation in such a fiber must equal the evaluation of one of that class's two missing scalar matrices: the full 17-point owner line is the evaluation of the whole scalar coset, and X is distinct from its 15 included evaluations. The same missing matrix cannot serve at two different projective times (nonzero difference of linear maps cannot vanish in two independent directions). Thus X has singular difference with all four missing matrices. At every low time both missing positions of each large class must be filled, by the two small matrices in its bin. In particular for each of the four missing matrices its E collisions with the E small matrices occur at precisely all E low times, one per time.

Write an arbitrary F17-linear map X:K -> K uniquely as X(x)=a*x+c*x^17 with a,c in K. Uniqueness follows since a*x+c*x^17 identically zero forces a=c=0 (evaluate 1 and a nonbase-field element), and the domain and codomain of this coefficient parametrization both have dimension four over F17. For this map the determinant is N(a)-N(c), where N(y)=y*y^17. For example, after scalar extension to K, conjugate coordinates (x,x^17) give matrix [[a,c],[c^17,a^17]], proving the determinant formula. Hence the four singularity conditions are
    N(a-k_i)=N(c), i=1,2,3,4.
Subtract the first two equations: they determine the trace Tr(a), since k_1,k_2 are distinct base-field scalars. Subtract the first and third: they determine an independent F17-linear functional of a, via the nondegenerate field trace pairing and k_3-k_1 outside F17. Thus a is the same unique value for every small matrix. Also N(c)=N(a-k_1)=n0 is fixed and nonzero: if zero, then a=k_i for all i, impossible. The E distinct small matrices are therefore represented by E distinct c on the same norm circle, of size 18.

At any nonlow projective time represented by x in K*, the evaluations a*x+c*x^17 of the small matrices lie on a translated and scaled nondegenerate norm circle, which meets any affine line in at most two points: substituting y=y_0+t*y_1 into N(y)=constant gives a nonzero quadratic with leading coefficient N(y_1) != 0. The two large classes evaluate into distinct parallel lines (D irreducible) in direction [x], with 15 points each. No small evaluation lies on either of those lines at a nonlow time, since its quadratic agreements with each class have already used two distinct low roots. Consequently no full line can lie in B_x: a parallel line has at most 15 points (or at most two if disjoint from the big lines), and a nonparallel line at most 1+1+2=4.

If E<=16, we have b=E-4, hence H=0 and L=17-E>=1. Any such light slice must have a selected horizontal line, contradicting the preceding result.

If E=17, there is exactly one nonlow projective time [x_infinity]. For each missing scalar matrix k_i, its collision with a small matrix means
    c=(k_i-a)*x^(1-17).
As [x] varies over the 18 projective directions this expression bijects onto the norm circle N(c)=n0: the map x -> x^(1-17) has kernel F17*, image the norm-one group of order 18. Since the E=17 selected c collide with each missing scalar matrix at all 17 low directions, their unique omitted circle point must equal (k_i-a)*x_infinity^(1-17) for every i. These are four distinct values, contradiction.

This proves that no surviving coplanar mass221 case admits both a full rank-distance extension and a projective owner map.

## 6. Consequences for arbitrary owner maps, conditional on extendibility

Do not infer projectivity or extendibility in the unrestricted case. Two further necessary conditions illustrate how this restricted result narrows the next search.

For arbitrary injective owners and a full extension, every pair A,B of distinct R matrices defines a projectivity [v]->[(A-B)v]. Its owner agreements are exactly the low times at which their owner coordinates agree. At each low, the two full bins give at least 2*binom(17,2)=272 unordered agreeing pairs. If k is the largest number of low owner agreements of any projectivity, then
    k*binom(34+b,2) >=272E.
In every surviving E13--17 shape this forces k>=5; in E12 it gives k>=4. Thus a nonprojective owner still needs a substantial projective subpattern.

For any invertible G, a coset of the one-dimensional space F17 G containing m>b+2 members of R forces the entire low owner map to agree with G. Indeed at any low whose owner differs from [Gv], the m evaluations of that coset have distinct owner coordinates; at most two are in the full bins, so more than b would be holes in that slice. Contradiction. Our restricted obstruction then excludes the large coset altogether.

## Status

The low-hit cap is unconditional relative to the preceding author-level coplanar and polynomial-factor results. The extension obstruction and agreement constraints are conditional on extendibility, with projectivity an additional condition for the obstruction. The integer census is exact and reproducible; the finite-field geometry is analytic. No independent review, whole-proof Lean formalization, external novelty determination, or unrestricted mass221 exclusion is claimed. The next task is to remove the projectivity assumption, or work directly with the rank-distance complement without assuming a full extension.
