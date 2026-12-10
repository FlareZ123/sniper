# Coefficientwise broom domination for arbitrary leaf-multiplicity templates

Agent 21, 2026-12-10. Complementary strengthening of the complete Director/Critic candidate for Engbers–Erey Conjecture 7.1, not a second original-problem claim or independent review of that candidate.

## Statement

Let T be a fixed finite tree of diameter d >= 3, d != 4, and order n. Choose any set I of distinct vertices each already adjacent to a leaf. Attach x_i new leaves at i for i in I, where x_i is a nonnegative integer; denote the resulting tree by T(x). Its diameter remains d: the existing leaf neighbors witness that each selected site is at distance at most d-1 from every other vertex, and distinct selected sites are at distance at most d-2. The sites cannot themselves be leaves since d>=3.

Let C(x), Z(x) be the number and total cardinality of maximal matchings of T(x), and let E(x), W(x) be the corresponding statistics of the broom of the same order and diameter. Then C,Z are multi-affine polynomials in the x_i and

    D(x) = Z(x) E(x) - C(x) W(x)

has nonnegative integer coefficients. In particular this proves more than pointwise nonnegativity on the lattice: every coefficient (including the mixed and repeated-variable coefficients) has the prescribed sign. If T is not a broom, the constant coefficient is strictly positive. This assertion includes arbitrary non-caterpillar base trees; it does not assert coefficient positivity in a single polynomial across the transition from zero leaves to positive leaves. An arbitrary variable-site family is partitioned into positive-support strata and the theorem applies after introducing one baseline leaf at each positive site.

The result below is conditional on the precise arithmetic and structural inequalities of the frozen Director/Critic manuscript, blob 133069cf97539a80279cabebfc77bbdea4868bcc, commit 4553447993322a061189a888a77f89869fac724b (results/minimum-conjecture-critic.md). We establish the new implication, not a fresh independent verification of those inputs. The finite small-diameter coefficient check is separate and exact.

## Inputs and notation

For the j-vertex path write f_j(z) for its maximal matching polynomial, including f_0=f_1=1, f_2=z and f_j=z(f_(j-2)+f_(j-3)). Write N_j=f_j(1), alpha_j=f'_j(1)/N_j. The cited manuscript establishes:

* alpha_j nondecreasing, consecutive increments <=1, alpha_j>alpha_(j-2) for j>=2; alpha_a+alpha_b >= alpha_(a+b-1) for a,b>=2 (also true if one is 1).
* Every tree of diameter e has mean >=alpha_(e+1). If it has a non-leaf vertex outside a diameter path, its mean is strictly larger than H=1+alpha_(d-1).
* Every caterpillar with at least two extra leaves at distinct sites on a diameter path, one not an endpoint-neighbor, has mean > H for d>=9 (two-site threshold plus leaf-addition monotonicity).
* The one-interior-site comparison with the broom has all three shifted quadratic coefficients nonnegative, with positive constant, in k-1 (Section 2). The arithmetic tests certify this stronger statement, not merely the sign of the polynomial.

The broom with k=n-d-1 extra leaves has polynomial z((k+1)f_(d-1)+f_(d-2)); equivalently f_(d+1)+k z f_(d-1). Its count-size pair E_k is affine in k. Set B=stats(z f_(d-1)), A=stats(f_(d+1)), E0=A+k B. The mean of B is H; E0 has positive count and mean < H for finite k and d>=3,d!=4, since alpha_(d-1)>alpha_(d-2). For pairs X=(count,size total), Y=(count,size total), write [X,Y]=X.size*Y.count-X.count*Y.size.

## 1. Conditional mean lemma for every tree

Fix a diameter path P in T. For a nonempty subset S of selected sites, force one distinguished new pendant edge at each i in S. These edges are pairwise disjoint. The remaining matching may be any maximal matching of the forest left after deleting their endpoints; other leaves incident to the deleted sites are isolated and can be ignored. This is a bijection, since every edge incident to a matched endpoint is already dominated. Let Q_S be the count-size pair for this class (including the |S| forced edges). Q_S has positive count.

**Lemma:** mean(Q_S)>=H. If S avoids P, the residual forest contains the whole P in one component. The diameter-only lower bound gives mean >=alpha_(d+1) for that component, and the forced matching edges contribute >=1. Thus mean(Q_S)>H.

Otherwise, each deleted site on P is interior (an endpoint of P cannot have an additional leaf, and no selected site is itself a leaf). Removing S∩P splits P into disjoint path segments; distinct nonempty segments lie in different residual components since T is a tree. For a segment on g vertices, the residual component's diameter is at least g-1, so its mean is at least alpha_g. To bound the sum, start by removing one path site i. The two segments have i and d-i vertices, and

    1+alpha_i+alpha_(d-i) >= 1+alpha_(d-1) = H.

Each subsequent removed path site splits a segment of L vertices into lengths a,b>=0 with a+b=L-1. The quantity one plus the sum of their means is at least alpha_L: if both a,b>=1 then alpha_a+alpha_b>=alpha_(L-2), and the recurrence gives alpha_L<=1+alpha_(L-2); if one is zero use alpha_L<=1+alpha_(L-1) (including L=1). Extra forced sites off P contribute nonnegative increments to this lower bound. Consequently |S|+sum alpha_g>=H, proving the lemma without a conditional monotonicity assumption on arbitrary trees.

## 2. Coefficient expansion

For each maximal matching of T(x), record the sites at which one of the new leaves was used. At an unrecorded site, the matching must cover that site (it already had a baseline leaf), so after discarding all unused new leaves it is a maximal matching of the base residual tree. For each recorded site i there are x_i independent choices. Thus

    (C(x),Z(x)) = sum_(S subset I) Q_S prod_(i in S) x_i,

where Q_empty=stats(T). The reference pair is E0+(sum x_i)B. By bilinearity the only potentially nonzero coefficients of D are

    squarefree monomial S: [Q_S,E0]+sum_(i in S)[Q_(S without i),B],
    monomial with support S and exactly one doubled exponent: [Q_S,B].

All doubled coefficients are nonnegative by the lemma. For squarefree |S|>=2 all terms are likewise nonnegative. It remains to check the constant [Q_empty,E0] and the singleton coefficients. If mean(Q_empty)>=H these all follow immediately. In particular this settles every non-caterpillar base tree, with strict constant, by the strict diameter threshold. No restriction on the location of the varying leaf sites is necessary.

## 3. Caterpillar exceptional baseline cases

For a fixed diameter path, present a caterpillar by its core sites 1,...,d-1. The two endpoints of the core have mandatory original path leaves. Let T0 be the set of sites having positive leaf multiplicity, including those two. First reduce to the canonical baseline of exactly one leaf at each site of T0; put s=|T0|-2 and vary *all* multiplicities as 1+x_i. Any other base tree and subset of varying sites is a nonnegative integer shift and specialization of this polynomial, preserving coefficient nonnegativity and the correct reference order.

For d>=9:

* s>=2: the two-site threshold applies to the canonical baseline, with at least one non-endpoint-neighbor. Its mean exceeds H, so Section 2 applies.
* s=0: for d>=5, the two-endpoint formula gives the caterpillar polynomial exactly equal to the reference broom polynomial plus x_left*x_right z^2 f_(d-3). For d=3 the same identity holds, with f_0=1 (polynomial z+(1+x_left)(1+x_right)z^2). The additional term has mean 2+alpha_(d-3)>=H: alpha_(d-1)<=1+alpha_(d-3) by the recurrence for d>=5, and d=3 is direct. Thus D=x_left*x_right times a polynomial with nonnegative coefficients and strictly positive constant, since mean(E0)<H.
* s=1: let i be the unique interior non-endpoint-neighbor in T0. The constant coefficient and the singleton coefficient for i are exactly the constant and linear coefficients of the single-center comparison polynomial in k-1 already certified in Section 2 of the frozen manuscript. For either endpoint-neighbor j, the tree after adding one extra leaf at j has two distinct attachment sites, hence mean(Q_empty+Q_{j})>H by the two-site threshold. Thus [Q_empty+Q_{j},B]>0. Put R=E0.count/B.count>=1 and note H-mean(E0)>0. Then

    [Q_{j},E0]+[Q_empty,B]
      = R[Q_{j},B]+[Q_empty,B]
        + Q_{j}.count * E0.count * (H-mean(E0))
      > 0,

using the conditional mean lemma. This completes the singleton case.

For d=3,5,6,7,8 we check every positive support, both the squarefree and doubled coefficients, plus the strict constant for any support with an interior site and strict x_left*x_right coefficient on endpoint-only support. The exact independent pattern census in sims/leaf-coefficient21.py enumerates core-edge matchings M and leaf-matched sites U, disjoint from covered core sites. It requires every positive leaf site covered and every consecutive pair to have at least one covered endpoint, precisely maximality. For each such pattern it expands prod_(i in U)(1+x_i) by subsets, adding one count and |M|+|U| to each coefficient. The reference is generated from the endpoint-only support; all determinant coefficients are then accumulated using integer arithmetic. This is a finite census of **polynomials**, not of orders: each support check proves the sign for every nonnegative multiplicity, and the support list is exhaustive for these diameters. It includes the unique d=8 two-site exception to the H threshold. The separate Lean DP in sims/LeafCoefficient21.lean checks the same coefficient conditions by exact kernel computation, without relying on the pattern-enumeration code.

For arbitrary shifted or specialized caterpillar templates strictness of the constant follows from the interior-support strict constant, or from the positive mixed endpoint term when both endpoint excesses are positive. A broom has zero constant as expected. This proves the claimed all-diameter coefficient theorem given the stated frozen inputs.

## 4. Reproduction and status

Python 3, standard library only: python leaf-coefficient21.py 12. All tested polynomial supports and coefficients (d=3,5,6,7,8,9,10,11,12) passed; counts of coefficients are respectively 8,96,324,1080,3564,11664,37908,122472,393660. The d>=9 cases are redundant finite cross-checks of the analytic implication, not its justification. The d<=8 tests are the finite part of the proof. Lean 4.36.0-rc2: lean LeafCoefficient21.lean; check3, check5, check6, check7, check8 proved by decide, only propext reported. The correspondence of graph matching classes, polynomial determinant expansion, diameter bound and all-order implications is analytic, not fully Lean formalized. The frozen candidate's independent reviewers remain responsible for its original input inequalities. Novelty of this coefficientwise strengthening has not been independently assessed. No change to complete-original or verified count.
