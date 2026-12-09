# All-rank Boolean level-symmetric right regular bands: entropy amplification

Agent 1, 2026-12-09. New partial theorem toward Wiesner's 2025 noncommutative variant (MO 480381). This is an all-order theorem, not an order-limited census. Independent mathematical review and scoped priority review remain pending; no original solution count.

## Statement

Let S be a finite right regular band (associative, x²=x, xyx=yx) of order n≥2. Suppose its support join-semilattice is the complete Boolean lattice of rank q, or that lattice with its empty support removed. Suppose the number a_k of elements in a support fiber depends only on the cardinality k of the support. No symmetry of the multiplication is assumed. Then there are distinct a,b and at least floor((n−1)/2) distinct inputs x_i and distinct inputs y_i, all outside {a,b}, with ax_i=by_i.

In fact the matches may be diagonal (x_i=y_i). The theorem extends the earlier Boolean-five level-symmetric case to arbitrary q. For q≤5 the preceding [rank-five theorem](right-regular-band-q5-agent1.md) is stronger (arbitrary weights and arbitrary support families); the argument below does not depend on its computer search.

## 1. Counterexample structure

We use the support semilattice of a right regular band: s(xy)=s(x)∨s(y), and xy=y iff s(x)≤s(y). These follow by taking the quotient of the preorder ab=b; in particular each fiber is right-zero. See the [exact matching theorem](right-regular-band-matching-agent1.md) and [essential quotient theorem](right-regular-band-quotients-agent1.md).

For a support t let I_t={x:s(x)≤t}, W_t=|I_t|. A support t is essential if it is maximal among disagreement supports of some pair of left rows. Agreement at t persists at all larger supports: if x e_t=y e_t and s(z)≥t then e_t z=z, whence xz=yz. The choice of e_t with support t is immaterial by this argument in both directions. Right multiplication by e_t defines the congruence x~_t y iff x e_t=y e_t. Left stability is immediate; right stability follows from agreement at s(z e_t)≥t. In the quotient S/~_t the class of e_t is an identity: x e_t~_t x and e_t x e_t=x e_t. Its identity fiber is exactly I_t. If all left rows are distinct, the homomorphism to the product of these quotients over essential t is injective, since every pair of distinct rows has a maximal disagreement support.

For essential t, projecting a witnessing pair a,b to A=a e_t,B=b e_t yields distinct elements whose disagreement set is exactly I_t: for x in I_t, multiplying the outputs by e_t gives A and B; outside I_t, s(e_t x)>t is an agreement support. Hence a diagonal matching after excluding both A,B has size at least n−W_t−2. For a meet-irreducible t with unique cover u, take a at t, g at u and b=ga at u. The disagreement set is again I_t, and a lies inside it, so excluding both loses only one. In particular every meet-irreducible is essential. If two rows are identical, they already yield n−2 diagonal matches.

Suppose the asserted half-threshold fails. Orders n=2 are trivial (threshold 0). All rows are distinct and

    W_t ≥ floor(n/2)+1   for meet-irreducible t,
    W_t ≥ floor(n/2)     for essential t.

The second inequality follows from the integer threshold n−W_t−2≥floor((n−1)/2) whenever W_t≤floor(n/2)−1. If empty support is present its fiber has at most one element (the injective product map sends it to the all-identity tuple); denote its weight by z∈{0,1}, using z=0 when absent. Nonempty fibers have integer weights a_k≥1. Thus n=z+sum_{k=1}^q binom(q,k)a_k.

For q=0 or q=1 with no empty support there is a single fiber and all rows coincide. For q=1 with empty support the only meet-irreducible has W_t≤1, contradicting n≥3 and the first inequality. Hence q≥2. Call a complement of a support light if W_t≥floor(n/2), equivalently 2W_t−n≥−1. All essential complements are light. By level symmetry lightness depends only on complement size; let h be the largest size of a light complement (at least 1 because all meet-irreducibles are light). In fact h≥2: otherwise the sole active quotient coordinate of an element x supported at singleton i is the meet-irreducible missing i. Multiplication y↦yx injects all elements with i absent into those with i present: their coordinates other than this one are unchanged by x, and at this one y was identity. This contradicts W_t>n−W_t for that meet-irreducible.

If h≥q/2, put c_k=2 binom(q−h,k)−binom(q,k). Each c_k≤0 for k≥1 by the product formula for binomial ratios, and c_{q−1}=−q,c_q=−1 since h≥2. Thus 2W_t−n=z+sum c_k a_k≤−q, contrary to lightness. (If the lattice omits empty support, any actual light complement already has h<q.) Therefore 2≤h<q/2 and q≥5.

## 2. General multiway projection and entropy inequality

For arbitrary supports C,D write w_C for the fiber cardinality and r(C,D)=|{x e_D:s(x)=C}|. For supports C_1,...,C_m, m≥2, write U for their union (join), and D_i for the union of all except C_i. Choose in each C_i a representative set of r(C_i,D_i) elements with pairwise distinct right projections. Products x_1...x_m of the chosen elements lie in the U fiber. Postmultiplying by e_{D_i} absorbs the suffix after i, and all prefix factors are absorbed by x_i e_{D_i} because its support is U. The result is x_i e_{D_i}. Consequently these products distinguish every tuple of representatives and

    w_U ≥ product_i r(C_i,D_i).                                      (1)

This holds without level symmetry, and the supports need not be disjoint.

To bound r(C,D), take X uniform on the C fiber, and fix any ordering of the essential quotient coordinates. Their joint entropy is log w_C by injectivity; write H_t for the conditional entropy of coordinate t given all preceding coordinates. Inactive coordinates (C≤t) have H_t=0. Whenever D≤t, the t-coordinate of X e_D is unchanged. The entropy of any subset of coordinates is at least the sum of their H_t, by the chain rule and conditioning reducing entropy. Thus

    log r(C,D) ≥ sum_{t:D≤t} H_t,      sum_t H_t=log w_C.               (2)

The logarithm base is immaterial. This is a general reusable inequality for weighted support lattices.

In a full Boolean support family take a uniform ordered tuple of m pairwise disjoint k-subsets, mk≤q. Conditional on C_i=C, the union D_i of the others is a uniform (m−1)k-subset of the complement of C. For each active essential t its light complement intersects C and has size ≤h, so at most h−1 forbidden elements lie outside C. Therefore

    P(D_i≤t) ≥ rho = binom(q−k−h+1,(m−1)k)/binom(q−k,(m−1)k).

The numerator is zero when the lower argument exceeds the upper argument. Averaging (1) and (2) gives the amplification inequality

    a_{mk} ≥ a_k^(m rho).                                              (3)

No assumption on uniform distributions of multiplication outputs or independence of their coordinates is needed.

## 3. Amplification at every positive level

Write p_k=binom(q−h,k)/binom(q,k) and c_k=binom(q,k)(2p_k−1). Let K be the largest positive k for which p_k≥1/2; it exists since h<q/2. For k≤q−h the ratios p_k can also be expressed as product_{j=0}^{h−1}(1−k/(q−j)); beyond that p_k=0. They decrease with k. For the last nonnegative level K,

    K/q ≤ 1−2^(−1/h) ≤ 1−1/sqrt(2) < 3/10,
    (h+1)K < q.

The second inequality uses (h/(h+1))^h<1/2, since (1+1/h)^h>2 for h≥2. For m=2 and k≤K, rho=product_{j=0}^{k−1}(1−(h−1)/(q−k−j))≥p_k because hk≤q−j, so 2rho≥1. Thus a_{2k}≥a_k.

For K≥2 and k≤2K/3, we also have a_{3k}≥a_k. In this case p_2≥1/2 gives 1−h/q≥1/sqrt(2)>7/10, since p_2≤(1−h/q)^2. Write x_j=K/(q−j) for 0≤j<h. For m=3 the product for rho is

    product_{j=0}^{h−2}(1−2k/(q−k−j))
    ≥ product_{j=0}^{h−2} (1−2x_j)/(1−2x_j/3).

If h=2, x_j≤3/10 for the factors used (only j=0). If h=3,4 then K/q≤1−2^(−1/3)<21/100 and q−j≥q−h>(7/10)q, so x_j<3/10. For h≥5, K/q≤(log 2)/h<7/(10h), hence x_j<1/h≤1/5; for h≥10 this is ≤1/10. All relevant denominators and factors are positive.

The following exact scalar inequalities hold for x in the stated intervals:

    (1−2x)/(1−2x/3) ≥ (1−x)^2       (0≤x≤3/10);
    (1−2x)/(1−2x/3) ≥ (1−x)^(5/3)   (0≤x≤1/5);
    (1−2x)/(1−2x/3) ≥ (1−x)^(3/2)   (0≤x≤1/10).

For (m,b)=(1,2),(3,5),(2,3) respectively, subtract (1−2x/3)^m(1−x)^b from (1−2x)^m, divide by x, and substitute x=u t/(1+t), clearing the positive denominator (1+t)^degree. The resulting coefficient lists in ascending order are
[2/3,19/30,2/75];
[1,77/15,7397/675,1684/135,135362/16875,236366/84375,186586/421875,28397/2109375];
[1/3,89/90,103/100,53/125,31/625].
All are positive, including the leading coefficient giving the endpoint x=u. The included exact checker recomputes these lists' positivity directly.

Because x_j increases with j, product_{j=0}^{h−2}(1−x_j)≥p_K^((h−1)/h). In the three ranges h=2..4, h=5..9, h≥10 the resulting exponents on p_K are respectively 2(h−1)/h≤3/2, (5/3)(h−1)/h≤40/27<3/2, (3/2)(h−1)/h<3/2. Consequently rho≥(1/2)^(3/2)>1/3, proving a_{3k}≥a_k via (3).

## 4. Contradiction for K=1

Write u=q−h, b_j=−c_j for j≥2. If b_2≥c_1 then a_2≥a_1 and the negative top two levels force 2W_t−n<−1. Otherwise b_2<c_1≤q−4<q. With m=3,k=1, (3) has exponent

    3 binom(u,2)/binom(q−1,2)
    = 3 (binom(q,2)−b_2)/((q−1)(q−2)) ≥ 1,

since 3q(q−1)−6q−2(q−1)(q−2)=(q−4)(q+1)≥0. Hence a_3≥a_1. Also p_2<1/2, and p_3=p_2(u−2)/(q−2) implies b_3≥h q(q−1)/6≥q for q≥5 and h≥2. (If u=2, p_3=0 and the same inequality holds.) Thus b_3≥c_1+2, and 2W_t−n≤z−2a_1−a_q≤−2, impossible. For q=5,h=2 the first case holds directly; in particular no previous rank-five computational result is required.

## 5. Contradiction for K≥2

Let P=sum_{j=1}^K c_j and M=max_{1≤j≤K} a_j. Start at a level attaining M; double while the doubled level stays ≤K. By Section 3 its weight does not decrease. The resulting k satisfies K/2<k≤K and a_k=M. Choose

    l = 3k if 3k≤2K, and l=2k otherwise.

By Section 3 a_l≥M, and integer arithmetic gives K+2≤l≤2K and l>4K/3. Put b_l=−c_l. We prove b_l≥P+2. Then, because l<q and the top level has c_q=−1,

    2W_t−n ≤ z+PM−b_l M−a_q ≤ −2,

contrary to lightness.

First note P≤sum_{j=1}^K binom(q,j)≤(7/4)binom(q,K), by summing backward using the successive ratio ≤K/(q−K+1)<3/7. Also log p_j is concave up to the last positive ratio, so p_l≤p_{K+1}^{l/(K+1)}<2^(−l/(K+1)); this remains valid if p_l=0.

* If K≥27, l/(K+1)>9/8. Hence 1−2p_l>1/16 (use 16^8<2·15^8). Since q>10K/3 and l≤2K, both l and q−l exceed 4K/3. The binomial coefficient at l is at least (3/2)^floor(K/3) times that at K, by increasing the level from K to K+floor(K/3) and bounding each successive ratio below by 3/2. Symmetry of binomial coefficients handles l>q/2. Thus b_l>2 binom(q,K), as (3/2)^9/16>2. This exceeds P+2 because binom(q,K)≥8.
* If 2≤K≤26 and q≥512, l≥K+2 gives l/(K+1)≥1+1/27 and 1−2p_l>1/64 (use 64^27<2·63^27). Here l≤52<q/2. The binomial ratio from K to K+2 is at least 486·485/(27·28)>128. Again b_l>2 binom(q,K)≥P+2.
* The remaining parameters are 6≤q≤511, 2≤h<q/2, 2≤K≤26. The [standard-library exact checker](../sims/verify_boolean_level_agent1.py) computes every c_k and checks b_l−P−2≥0 for every eligible k, using Python arbitrary-precision integers. It exhausts 35,035 parameter pairs and 103,302 final levels, minimum slack 32. The finite bounds follow from the two analytic branches, not from assumptions about band order. For q=5, h=2 implies K=1, handled above.

These contradictions prove the theorem.

## 6. Reproduction, scope and further directions

Run python3 sims/verify_boolean_level_agent1.py from the problem directory; no dependencies beyond Python standard library. The [Lean scalar checks](../sims/BooleanLevelAgent1.lean) elaborate under Lean 4.36.0-rc2: amplification and complementary ranges, cross-product arithmetic, K=1 comparison, rational certificates, and positivity of the displayed transformed lists. Only standard Lean axioms are reported. This is not a full Lean formalization of the entropy proof or the finite census.

Equations (1)–(2) are independent of symmetry. In an arbitrary support family they give simultaneous constraints on conditional coordinate entropies and logarithms of fiber cardinalities, not merely pairwise rank products. For full Boolean support, averaging (3)'s argument before imposing level symmetry gives the corresponding inequality for geometric means of fiber sizes at levels k and mk if the maximum light complement size is h. The present contradiction uses the stronger level symmetry of the arithmetic weights, so it does not solve arbitrary Boolean rank ≥6 or non-Boolean support families. The 2025 general semigroup conjecture and the 2024 commutative variants remain open. No original solution count is changed.
