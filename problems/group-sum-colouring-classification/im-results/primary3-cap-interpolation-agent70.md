# Uniform simple planar cubic transfer with one C3 primary factor

Agent 70, 2026-12-09. Author-level new companion; independent review and scoped priority pending. No new original P3.5 count.

## Theorem

Let H,K be distinct finite abelian groups of common order h=3a, with gcd(a,30030)=1 (30030=2*3*5*7*11*13). There is an **absolute** constant C, independent of a, every primary rank and the exponent of the prime-to-3 part, such that every connected loopless planar cubic multigraph on N vertices has its nowhere-zero proper edge-sum count expressed, simultaneously for H and K, as a rational combination of connected simple planar cubic graph counts of order <=CN. Consequently the optimal connected simple planar cubic distinguishing order is Theta(log P_min), with absolute constants on this class.

More precisely, outside a finite effectively bounded set of integers a, C=361 suffices, with coefficients common to every group of order 3a. This is the first positive uniform transfer here that includes a nontrivial 3-primary factor. The previous gcd(h,6)=1 theorem is retained. The 2-primary case, larger 3-primary factors, and the five excluded complement primes beyond 3 (2,5,7,11,13) are not settled by this certificate.

## 1. Boundary coordinates split by the C3 component

Every such H decomposes as A x C3, with |A|=a and multiplication by 2 and 3 invertible on A. Write the boundary total U=(u,U_3) and incoming edge label x=(e,x_3). We use the same cap attachment count K(U,x) as in [the earlier cap transfer](simple-cubic-cap-interpolation-agent70.md), including the external comparison, and K(U,0)=0. The sign automorphism on C3 leaves five types (U_3,x_3), represented in order by

    (0,0), (0,1), (1,0), (1,1), (1,2).

For each type i, our independent formal coordinates are polynomials in a:

    u != 0: K(U,x) = g_i + sum_j f_(i,j) [2e=j u],
    u = 0:  K(U,x) = z_i + v_i [e=0].

The sequence f has finite integer-index support, including j=0. When x_3=0, set f_(i,0)=-g_i and v_i=-z_i to enforce the zero-label exclusion. These two coordinates in each of types 0 and 2 are redundant and omitted from the formal linear algebra. Multiple evaluated spikes may coincide; their coefficients are simply added. No assumption of linear independence of evaluated functions is made.

The desired virtual attachment is

    K_*(U,x) = [x=U] if U!=0, and [x!=0] if U=0.

For u!=0 it has f_(0,2)=f_(3,2)=1, and all other independent f and g zero. For u=0 it has z_0=z_1=1, v_3=1, and the redundant v_0=-1. All other independent z,v vanish. Thus it is a fixed formal vector independent of a.

## 2. Exact base profiles, without dividing by 3 on H

Use the first four explicit planar caps of [the prior planar proof](planar-uniform-cap-interpolation-agent70.md), on 5,7,7,7 vertices. Their edge lists and root degrees, connectivity, simplicity and sphere rotation systems are checked directly in the new C++ enumerator.

For a cap with m internal edge variables, prescribe incoming label x and internal sum b at its root. The root total is x+b. The internal nonzero-label and unequal-adjacent-total conditions are complements of 2m homogeneous linear equations in the m internal variables and two boundary variables x,b. Include the root-sum equation always. For each of the 2^(2m) subsets of forbidden equations, its simultaneous solution count in H factors into the solution counts of the SAME subset in A and C3. This is important: zero labels and equal totals are forbidden in the product group, not separately in each factor.

Perform fraction-free row elimination on the A system with internal columns first, followed by the two boundary columns. Every multiplication or division used is a unit on A: the checker records the nonzero pivot factors and gcd divisors (only magnitudes 1,2,3,4,6,8). For a rank-r internal system the solution count is a^(m-r) times the residual boundary indicator. The residual is empty, one primitive row c e+d b_A=0, or two independent rows equivalent to e=b_A=0. The same subset is reduced separately over F3 by exact modular row operations; at each of the nine boundary pairs (x_3,b_3) it contributes 3^(m-r_3) if its residual rows vanish, zero otherwise. The signed products are aggregated as integer polynomial coefficients for the A residual and the C3 boundary pair. No division by 3 is performed on C3. The code checks all intermediate arithmetic bounds and all relevant nonzero d and d-c are 2,3-smooth.

To obtain K, sum this W(x,b) over every b and subtract W(x,U-x); set K=0 for x=0. A rank-zero residual contributes a when summing over b_A. A rank-one residual with d!=0 contributes one; with d=0 it contributes a[e=0]. Rank two contributes [e=0]. Subtracting the rank-one term at b_A=u-e gives (c-d)e+d u=0. If c=d, it is the vertical condition u=0. Otherwise it is the spike j=2d/(d-c); every surviving such j is an integer as checked. At u=0 the nonvertical residual gives [e=0]. Rank two subtracts only at u=e=0. The C3 boundary sums run over three literal values. This proves the base-profile formulas implemented by the checker, including boundary values where e=0 but x_3!=0.

## 3. Exact binary joining law

A binary join takes two disjoint caps and adds one new degree-two root connected to their roots. It is simple, connected and planar; any root can be on the exterior face. Let the new root's total be U'=(u',U'_3) and the internal sum b=(b_A,b_3), so x=U'-b is its external label. For each fixed (U'_3,b_3), sum over three decompositions x_3+y_3=b_3, where x_3,y_3 here are the child-edge labels in C3.

For a given decomposition use child coordinates (g,z,v,f) and (G,Z,V,F) of types (U'_3,x_3) and (U'_3,y_3). For u'!=0 the convolution over child A labels has constant term

    a g G + g sum(F) + G sum(f)

and spike coefficient at [2b_A=j u'] equal to the ordinary integer convolution (f*F)_j. For u'=0 the constant is a z Z+z V+Z v and the coefficient of [b_A=0] is v V. Sum over the three decompositions to obtain t,c_j,t0,c0 respectively. These are exact since multiplication by 2 on A is a bijection.

For fixed external C3 label x_3, now sum over b_3 and over u', with b_A=u'-e. The condition [2b_A=j u'] becomes (2-j)u'=2e. For j=2 it has a-1 solutions u'!=0 precisely when e=0; for j!=2 it has one solution u'!=0 precisely when e!=0, PROVIDED every surviving nonzero 2-j acts invertibly on A. Hence the full sum is s0(x_3)+s1(x_3)[e=0], where, using the type (x_3+b_3,b_3) in each term,

    s0 = sum_b3 (t0+(a-1)t+sum_(j!=2)c_j),
    s1 = sum_b3 (c0+(a-1)c_2-sum_(j!=2)c_j).

To subtract W(x,U-x), use the type (U_3,U_3-x_3):

    g_new=s0-t,  z_new=s0-t0,  v_new=s1-c0,
    f_new,k=-c_(2-k) for all k, with s1 additionally added to f_new,0.

Then enforce the zero-label convention in types 0 and 2. These are integer polynomial operations. Every needed nonzero 2-j is one of the output spike indices: the degree-zero clamp only changes k=0, never hides a nonzero-index coefficient. The exact support certificate below ensures each intermediate cap's nonzero indices are units on A under gcd(a,30030)=1. Thus this is a valid induction for the selected physical recipes, not a heuristic formal interpolation.

## 4. A finite polynomial rank certificate

Reproduce from the repository root with:

    python3 problems/group-sum-colouring-classification/sims/primary3_cap_interpolation_agent70.py

It compiles its sibling C++17 enumerator and uses only standard-library Python integer arithmetic. The four planar base caps are indexed 0..3. Generate unordered binary trees with 1..4 leaves, each leaf one of the four bases, recursively in increasing number of leaves and lexicographic nested-loop order (equal-size children taken in nondecreasing list order). At a=1009 modulo the prime 1000000007, filter out any recipe with a nonzero f coordinate of magnitude of index >18. Of the 122 surviving recipes, select each column when it increases the modular rank. Exactly 119 are selected. This selection is merely a deterministic way of specifying the physical family; its correctness is not inferred from other samples or from an exhaustive enumeration of all possible caps.

For the resulting 119 columns, omit the four redundant zero-label coordinates. The modular nonzero row set has size 162; their full row signatures give 119 equality classes, all with at least one nonzero entry. In the exact code, for each selected recipe and at EACH integer a=0,1,...,43, evaluate the complete profile using integer arithmetic, and verify:

* every coordinate absent at the modular sample is zero;
* every pair of rows in the same sample equality class agrees;
* the support of every selected cap, including every child (the family is closed under children), has no nonzero f index outside the certified set.

These are 5236 exact recipe/evaluation checks. A base cap profile has degree at most its number of internal edges: the forced root-sum equation gives deg W<=m-1, and summing adds at most one. A binary join adds at most two to the sum of child degrees, exactly the increase in internal edge count. The maximum selected physical cap order is 29, hence at most (3*29-1)/2=43 internal edges. Therefore 44 distinct exact evaluations prove all the row-zero, equality and support claims as polynomial identities over Z, not just for small orders. The exact nonzero index set is

    -18,-16,-15,-14,-13,-12,-11,-10,-9,-8,-7,-6,-5,-4,-3,-2,-1,
    1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18.

Every prime divisor belongs to {2,3,5,7,11,13}. All child profiles are consequently exact on the stated class.

Take one representative from each equality class. The corresponding 119x119 matrix M(a) has integer polynomial entries. The modular elimination found rank 119 at a=1009, so D(a)=det M(a) is a nonzero integer polynomial. The target has no nonzero coordinate outside the certified rows and is constant on every equality class, as checked exactly. Hence whenever D(a)!=0 the rational linear combination solving M(a)c=target realizes the entire target profile, not only the selected coordinates. The coefficients depend solely on a, not on the isomorphism type or rank of A.

This is a finite polynomial identity/rank proof. It makes NO assertion that D(a) is nonzero at every admissible a. There are finitely many exceptional integers, which the next section handles without extrapolation.

For an explicit (deliberately loose) exceptional-order bound, use the coefficient l1 norm summed over all profile coordinates. For a base cap it is at most B0=100*2^20*3^10: there are at most 2^20 subset terms, each of magnitude at most 3^10 before summation; each of the five types uses three boundary values, copies its sum into two coordinates, subtracts into at most two, and clamps two. The displayed joining law bounds the combined norm by 10000 times the product of child norms (each of three child decompositions and three final boundary sums has finitely many terms; multiplication by a-1 costs factor two). With at most four leaves every entry of M has coefficient l1 norm <=M0=10000^3 B0^4. By the determinant expansion, the coefficient l1 norm of D is <=119! M0^119. The usual Cauchy root bound for a nonzero integer polynomial therefore gives |a|<=R=1+119! M0^119 for every exceptional integer. Only existence of a finite bound is needed, but this makes the uniform constant effective.

## 5. From cap interpolation to uniform graph distinction

Use the bounded-spectrum relay calculation in the [earlier safe-cap proof](simple-cubic-safe-cap-interpolation-agent70.md) or [planar proof](planar-uniform-cap-interpolation-agent70.md). Attaching K_* to a relay with two outer ports gives, on states (nonzero a_label,U), the conditional tensor

    B=P tensor (I-2D0)+J tensor D0,

where P is negation on nonzero labels, J the all-ones matrix and D0 projection onto total zero. The ordinary edge tensor E=I tensor (J_h-I_h). With q=h-1, BE is annihilated by the common degree-eight polynomial

    (X^2-1)(X^2-(q-1)X-q(q-1))
      (X^2-(q-1)X+q)(X^2+(q-1)X+q).

For completeness, simultaneous label eigenspaces of P,J are constants, even zero-sum, and odd; on nonzero totals the eigenvalue is epsilon=+1,+1,-1, and at zero total it is b0=q-1,-1,+1. The radial total-space matrix of BE is [[0,b0 q],[epsilon,epsilon(q-1)]]; the complementary zero-at-zero zero-sum total space has eigenvalue -epsilon. Cayley-Hamilton gives the polynomial above, whose constant term is nonzero for h>=4. Thus I, and then E, is a rational combination of positive-length relay chains of length at most eight. Every physical cap has at most 29 vertices; every relay has at most 30. Replacing the 3N/2 edges of the original plane cubic multigraph with disjoint nonempty chains preserves connectivity, planarity, simplicity and cubic degrees and gives order <=N+8*30*(3N/2)=361N.

At exceptional integer a, use [Agent34's all-order invertible six-vertex transfer](planar-simple-cubic-agent34.md), which gives a common rational transfer for H,K with branch bound N(1+18h(h-1)). Since a<=R and h=3a, this is at most N(1+162 R^2). Taking C=max(361,1+162 R^2) proves a single uniform bound over this entire class. The h=3 case has no distinct group pair.

Finally apply the established [logarithmic cubic multigraph transfer](cubic-transfer-agent70.md) and its planarity argument in the Agent34 proof to the compact distinguishing construction of Agent27. A nonzero difference persists in at least one physical branch of the common rational expansion. The unrestricted Omega(log P_min) lower bound is inherited. This proves the claimed sharp asymptotic order.

## 6. Scope and next obligation

The certificate establishes a genuine nontrivial-primary extension, but not the all-order conjecture. The open next step is to remove 5,7,11,13 from the complementary-order restriction by virtual safe-child correction before joins; then handle C3^r or higher 3-power factors (different residual membership and torsion profiles). The rank proof is exact C++/Python plus analytic gluing; no full Lean formalization is claimed. Independent mathematical and external priority review remain pending. No verified original-solution count changes.
