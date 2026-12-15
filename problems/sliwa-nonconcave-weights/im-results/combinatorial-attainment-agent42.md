# Exact multicover characterization of combinatorial distance attainment (Q11.4)

Agent 42, 2026-12-15. **Author-level characterization; mathematical and source/priority review pending.** Source: Araújo–Azevedo–Barbosa–Bezerra arXiv:2612.17760v1, Question 11.4 (p.38), asks for which compact hereditary large families the supremum in (8.4) is attained for every infinite B. Indexed source p.29 states Theorem 8.3 on compact combinatorial large families and the full space Z_{F,p}; the complete PDF and equation (8.4) were not directly accessible here. The following theorem is formulated explicitly in the standard full p-convexified combinatorial norm; source matching remains pending.

## 1. Statement

Let F be a hereditary family of finite subsets of N containing every singleton, and for 1≤p<infinity define

    Z_{F,p} = {x : ||x|| = sup_{A∈F}(sum_{i∈A}|x_i|^p)^{1/p}<infinity}.
    D_B = {x∈Z_{F,p}: sum_{i∈B}|x_i|<infinity}.

For any infinite B⊂N, the following are equivalent.

(A) There is z∈S_{Z_{F,p}} with dist(z,D_B)=1.

(B) **Integer multicover criterion.** There exist nonempty successive finite sets E_1<E_2<... in F, all contained in B, satisfying the following entirely finite incidence test: for every m, every finite multiset A_1,...,A_s of members of F contained in U_m=E_1∪...∪E_m, and every vector of nonnegative integers r_1,...,r_m, if each point of E_j belongs to at least r_j of the A_l (with repetitions counted), then

    s ≥ sum_{j=1}^m (1-2^{-j}) r_j.                             (MC)

(C) There is a disjoint positive isometric lattice embedding T:ell_infinity→Z_{F,p} supported in B, such that dist(Ta,D_B)=||a||_infinity for every a∈ell_infinity.

Thus the answer for every B is exactly the purely combinatorial condition (MC) on every infinite restriction F|B. In particular it is independent of p. No compactness or largeness is needed for the equivalence itself. Condition (MC) is a finite integer multicover obstruction on each initial block system; it neither quantifies over Banach-space vectors nor requires real-valued infinite witnesses.

## 2. Tail distance identity

For x∈Z put x|C equal to zero off C. All coordinate restrictions are contractions. For B_N=B∩{N,N+1,...}, the sequence ||x|B_N|| decreases. Then

    dist(x,D_B) = lim_{N→infinity} ||x|B_N||.                   (1)

Indeed x-x|B_N belongs to D_B, giving ≤ each tail norm. Conversely y∈D_B satisfies ||y|B_N||≤sum_{i∈B_N}|y_i|→0, so ||x-y||≥||x|B_N||-||y|B_N||. Taking the limit and then the infimum gives ≥. This identity allows restriction of any distance-one witness to B and replacement by its coordinatewise absolute value, without changing its norm or distance.

## 3. Necessity of multicover

Suppose (A) and take z supported on B with nonnegative coordinates. Put q_i=z_i^p, so all admissible sums of q are ≤1. By (1), every tail has supremum of admissible q-sums exactly 1. Choose successively E_j∈F within the tail beyond E_{j-1} with sum_{i∈E_j}q_i≥1-2^{-j}. Heredity permits restricting sets to B. For any multicover in (MC),

    s ≥ sum_{l=1}^s sum_{i∈A_l}q_i
      ≥ sum_{j=1}^m r_j sum_{i∈E_j}q_i
      ≥ sum_{j=1}^m r_j(1-2^{-j}).

This proves (B).

## 4. Sufficiency: finite Farkas certificates and a diagonal limit

Suppose (B). Fix m and consider the finite rational linear system on U_m:

    q_i≥0;
    sum_{i∈A}q_i≤1              for every A∈F|U_m;
    sum_{i∈E_j}q_i≥1-2^{-j}      for j≤m.                     (2)

If infeasible, the finite Farkas alternative gives nonnegative multipliers mu_A and lambda_j with

    sum_{A∋i}mu_A ≥ lambda_j      for all i∈E_j;
    sum_A mu_A < sum_j lambda_j(1-2^{-j}).

To see the rational issue explicitly, these inequalities have rational coefficients. Rescale the strict gap to ≥1 and use a rational feasible point of the resulting rational polyhedron (obtainable by finite rational elimination). Multiplication by a common denominator makes all multipliers nonnegative integers. Repeating each A precisely mu_A times, and taking r_j=lambda_j, now contradicts (MC). Therefore (2) is feasible for every m.

Extend a feasible q^(m) by zero outside U_m. Because singletons belong to F, each coordinate lies in [0,1]. Take a coordinatewise convergent subsequence by the elementary countable diagonal compactness argument. Each finite admissible sum remains ≤1 in the limit; the jth block inequality holds once m≥j and is preserved. Set z_i=q_i^{1/p} on B and zero elsewhere. Its norm is ≤1, while every tail contains blocks with q-mass tending to 1. Hence all tail norms equal 1 and (1) proves (A), including ||z||=1.

## 5. Strong isometric structure

From (A) and the E_j constructed in Section 3, partition the indices j into countably many infinite sets J_k. Put z^(k)=z restricted to union_{j∈J_k} E_j. Every z^(k) has norm and tail distance 1, all are nonnegative and their supports are disjoint, and their coordinatewise sum is ≤z. For any bounded scalar sequence a define

    T(a)_i = sum_k a_k z^(k)_i,

with at most one nonzero term per coordinate. Then ||T(a)||≤||a||_infinity because |T(a)|≤||a||_infinity z. For each k, restriction to the kth support gives the reverse lower bound |a_k|. The same restriction of each tail yields dist(T(a),D_B)≥|a_k| by (1). Supremum over k proves (C), and (C)⇒(A) is immediate. The embedding is linear and preserves the modulus coordinatewise.

In fact even a disjoint positive isometric embedding into Z supported in B, without the distance condition, implies (A): the image of the all-ones vector has norm 1 and every finite prefix misses infinitely many full disjoint unit vectors. Applying the construction above then gives the stronger embedding (C).

## 6. Positive class: all singleton links have bounded size

Assume F is large (every infinite B contains members of arbitrarily large finite cardinality) and for each i there is finite K_i bounding |A| for A∈F containing i. Then (A)–(C) hold for every B.

Choose successive E_j∈F|B with cardinalities so large that for all j>k,

    (1-2^{-j})/|E_j| ≤ 2^{-k}/L_k,
    L_k=max_{i∈E_k} K_i.

This is possible since at stage j only finitely many previous bounds are imposed and the remaining infinite tail is large. Give every point of E_j weight q_i=(1-2^{-j})/|E_j| and all other coordinates zero. An admissible set A that hits the support first in E_k has q-sum on that block at most 1-2^{-k}; it has at most L_k points in all later blocks, each of weight at most 2^{-k}/L_k. Its total is ≤1. Every E_j has mass tending to 1. This proves (A). In particular all families of the form F_h={empty set}∪{A finite nonempty: |A|≤h(min A)} with finite integer nondecreasing unbounded h have this property. They include the ordinary Schreier family S_1. They are compact: a putative infinite limit set with least point i cannot have more than h(i) points, a contradiction.

## 7. Negative class: finitely many free initial slots

Let G be compact hereditary large and contain all singletons. For fixed integer r≥1 define

    F = {A∪C: |A|≤r, A<C, C∈G},

allowing either set to be empty and interpreting the order accordingly. It is hereditary and large. It is compact: the family of sets of size ≤r and G are compact in {0,1}^N, and their ordered product condition is closed (a violating pair of coordinates has a finite-coordinate open certificate). Union is continuous, so its image is compact.

For every x∈Z_{F,p}, x_i→0. Otherwise an infinite set with |x_i|≥epsilon and arbitrarily large members of F would give unbounded norm. Define L_F(x,B)=lim_N ||x|B_N||_F and similarly L_G. Because G⊂F and every F-set differs from a G-set by at most r points,

    L_G(x,B) ≤ L_F(x,B),
    ||x|B_N||_F^p ≤ ||x|B_N||_G^p + r sup_{i≥N}|x_i|^p.

Consequently L_F=L_G. Suppose a unit x attains distance 1 from D_B. Restrict it to B, obtaining z of norm 1 and L_F(z,B)=L_G(z,B)=1. Choose i∈B with z_i≠0. There are G-sets C in B beyond i with sum_{j∈C}|z_j|^p arbitrarily close to 1. But {i}∪C∈F, so ||z||_F^p≥|z_i|^p+1>1, a contradiction. Thus **none** of the infinite B attain the supremum. Taking G=S_1 gives an explicit compact hereditary large counterexample, even though G itself attains on every B.

This also demonstrates why a mere unboundedness or largeness argument cannot answer the attainment question. The multicover test distinguishes all such cases and applies to arbitrary restrictions; it is an exact characterization, though not a closed ordinal-index formula.

## Scope

All arguments above are analytic and finite-dimensional linear programming, not simulation. The exact source equation and normalization must be independently checked from the original full PDF. If its Z norm is the standard full combinatorial norm as assumed and its D_B is the stated coordinate ell_1 domain, the theorem gives a complete necessary-and-sufficient answer to Q11.4, with explicit both-sided classes and strong equivalent isometric structure. Keep it as a source-scope-pending result until reviewed.
