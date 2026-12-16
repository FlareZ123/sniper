# Tight Moore row sets: scattered F4-rank four and finite complementary-codimension rigidity

Agent 47, 2026-12-05. New analytic companion; independent review and wider priority pending. No new original-problem count. Extends [binary rank-three rigidity](binary-scattered-rank-three-agent47.md), exact 37d02e7fd94550ff719234a8effd36b574905004, and uses the same canonical closure and weight-one bound.

## Theorems

1. Let K be any overfield of F2 and E=F_(2^d) contained in K, d>=2. Suppose a finite spanning projective-line support L admits an E-linear representation W. If K is finite of degree n over F2 and b=floor(log_2 |L|) satisfies b=n-d, every binary defining space U has E stabilizing C(U), hence terminal field exactly E. This includes every maximum-rank E-scattered W (rank n/d). More generally it suffices that at each minimum-one projection of a minimum-one cut U0, the projected binary space is contained in an E-linear space of binary dimension b+d, or is itself of dimension b=d. No scatteredness hypothesis is needed for the finite codimension statement.
2. If E=F4 and W is E-scattered of E-rank four in K^2, then every binary defining space U has E stabilizing C(U), and its terminal field is exactly E. K may be finite or infinite, perfect or imperfect. This settles the scattered rank-four case over F4, not all higher-rank binary supports.

## 1. General partial lift, and complementary subspace polynomials

For any defining U cut to U0 of binary dimension k=b+1 and minimum weight one, as in the previous paper. The logarithmic Moore ratio A_U/B_U equals A_W/B_W. The W pair belongs to K[t^Q] with Q=2^d, irrespective of the E-weight distribution of W. Also d divides b, by the rank-minus-minimum invariant applied with base E (if the E-rank and minimum weight are m,v, then b=d(m-v)). In the U0 formal determinant replace t^(2^j), 1<=j<=b, by Z_j. The cross product of the two ratios can be lifted in the low variables j<d over K(t^Q): distinct square-free low monomials have distinct exponents modulo Q. The Pluecker argument of Sections 1–2 of the binary rank-three paper, which uses only this partial lift, proves full formal independence of A_U/B_U from Z_1,...,Z_(d-1). It does not require the one-exception hypothesis. The same all-y minor argument at any minimum-weight-one point P now proves the general **low-gap projection lemma**:

    P_B(X)=sum_{j=0}^b a_j X^(2^j),  a_j=0 for 1<=j<d,

where B=pi_P(U0), a_0 nonzero and a_b=1. This is a statement about every minimum-one projection, not just a chosen point.

Suppose B is contained in an E-linear space Y of binary dimension b+d (for finite K of degree n=b+d take Y=K). Let C=P_B(Y), a binary space of dimension d. The monic polynomial P_C composed with P_B is the monic subspace polynomial P_Y: its roots are exactly Y, or equivalently it has the correct degree, leading coefficient and contains every element of Y as root. Because Y is E-linear, P_Y is Q-linearized. Write P_C(X)=sum_{i=0}^d c_i X^(2^i), c_0 nonzero and c_d=1. For i=1,...,d-1 the coefficient at X^(2^i) of the composition is c_i a_0^(2^i), since the low coefficients of P_B vanish. It must be zero, so c_i=0. Thus

    P_Y=P_B^Q+c_0 P_B.

For j not divisible by d the coefficient at X^(2^j) on the right is a_(j-d)^Q+c_0 a_j, where out-of-range coefficients are zero. The left coefficient vanishes. Induction in j, starting with j<d, forces a_j=0 for every such j. Therefore B is E-linear. If b=d the original low gap already gives the same conclusion.

At every minimum point P the containment span_E U0 subset U0+P follows. Intersect by the all-q canonical closure theorem to get span_E U0 subset C(U0), then maximality implies E stabilizes C(U0)=C(U). For finite K with n=b+d the terminal degree divides both n and b, so divides d; it is a multiple of d, hence equals d. For a maximum-rank E-scattered W, m=n/d and v=1, so b=n-d. The case b=n (full support) is already the subgeometry theorem. This proves Theorem 1.

## 2. Minimal tight sets and signed binary degree

Now work in the binary setting with minimum-one U0 of dimension k=b+1. Let x,y be the K-coordinate rows of a binary basis. Write L_i=span_K(x^(2^i),y^(2^i)), i>=0. Each has dimension two since U0 spans K^2. The formal determinant with one generic row from each L_i, 0<=i<=b, is nonzero (its ordinary Moore specialization is nonzero). Therefore for every subset I of [0,b],

    dim(sum_{i in I} L_i)>=|I|.

Call I tight if equality holds. The full set is tight. Two tight sets have tight union and intersection by submodularity and the displayed lower bound. Let T be the intersection of all tight subsets containing 0; T is tight and contains 0.

**Claim:** for j>=1 the formal ratio A_U/B_U depends on Z_j if and only if j is in T. To prove this use the elementary independent-transversal lemma for vector spaces: a list of subspaces admits independent representatives exactly when every sublist spans a space of dimension at least its length. A short proof is induction: if a proper nonempty sublist is tight, choose its independent representatives and pass to the quotient by its span for the rest (the required inequalities follow by adjoining the tight sublist). Otherwise every proper nonempty sublist has a unit of slack, so choose a nonzero vector in the last subspace and quotient by its line; induction applies to all remaining sublists. Necessity is immediate.

Apply this lemma to two copies of L_0 and one copy of each L_i for 1<=i<=b, i!=j. A violation must involve both copies of L_0; with only distinct indices the earlier inequalities hold. Its distinct-index set I contains 0, excludes j, and has span dimension at most |I|, hence is tight. Conversely such a tight set violates the doubled-list inequality. An independent transversal exists precisely when det(x,y,R_j) is nonzero formally (multilinearity; the independent representatives for the two L_0 slots can be replaced by x,y). In the minimum-one coordinates, the other factor det(x^(2^j),y^(2^j),R_j) in the two-row Pluecker identity is nonzero by its all-y coefficient, as in the earlier paper. Thus formal independence from Z_j is equivalent to existence of a tight set containing 0 excluding j, equivalently j not in T. This proves the claim. In minimum-point coordinates y has first entry zero, x first entry one, and y's other b entries are binary-independent. For any tight I containing 0, the y^(2^i), i in I, lie in the first-coordinate-zero part of the |I|-dimensional span, a space of dimension |I|-1. They are dependent. Among all b+1 y-rows indexed 0,...,b the unique relation has nonzero coefficients at 0 and b (both consecutive b-row blocks independent). So b lies in every such I, hence in T. The low-gap result implies T contains none of 1,...,d-1.

There is an exact signed degree identity. Write the formal determinant as A+Z_0 B. Factor G=gcd(A,B) and put H=(A/G)+Z_0(B/G). Every factor is multiaffine; degrees in each variable are additive, and the full determinant has degree one in each variable in minimum-point coordinates (the all-y coefficient of A is nonzero, and B nonzero). The reduced ratio shows that H has exactly the variables T and G exactly their complement, by the preceding claim and coprimality. Homogenize independently in each row variable. Under diagonal Frobenius specialization the homogeneous factors have ordinary degrees sum_{i in T}2^i and sum_{i not in T}2^i. They remain nonzero by binary digit uniqueness.

At each projective point P change coordinates so that P corresponds to t=0. Each row pair undergoes its invertible Frobenius-twisted coordinate transformation; the homogeneous factorization remains a product in the same disjoint variable sets. The order of vanishing of either specialized factor at t=0 is the least exponent with nonzero coefficient, hence a sum of distinct powers 2^i from that factor's own variable set. In their product, these orders add without a carry. The Moore determinant has order 2^(w_P)-1, with binary digits exactly 0,...,w_P-1 for occupied points (and zero at other points). Therefore the order of H at P is exactly sum_{i in T, i<w_P}2^i. Summing over P (including infinity) and comparing homogeneous degrees yields, with M_j the number of occupied points of binary weight >j,

    N-1 = sum_{j in T, j>0} 2^j (1-M_j).                    (1)

Likewise any other factor using variable set J gives sum_{j in J}2^j(1-M_j)=0. These are exact structural restrictions, not a numerical heuristic. For E-scattered W of rank m, N=1+Q+...+Q^(m-1). Reducing (1) modulo 2Q and using absence of low indices forces d in T and M_d even. Thus the number of points of weight >d in every binary minimum-one defining space of a scattered E-support is even. This refines the one-exception condition.

## 3. Scattered F4 rank four: exhaustive arithmetic reduction

Here d=2, m=4, N=85, b=6, k=7. The vector count is

    sum_{w>=1} n_w=85,    sum_{w>=1}(2^w-2)n_w=42,

where n_w is the number of weight-w points. The weight bound from two disjoint fibres implies any two distinct occupied weights have sum at most 7. The rank-three paper already covers at most one point of weight>2. Thus assume at least two; weights >=5 are impossible, n_4<=1, and n_3+n_4 is even by (1).

The full list below follows by n_2=(42-6n_3-14n_4)/2>=0, n_4=0 or 1, n_3+n_4 positive even and at least two. To see the T column directly, T contains 0,2,6 and excludes 1. Enumerate the eight subsets of {3,4,5} in addition to {0,2,6}, using (1) with M_2=n_3+n_4, M_3=n_4, M_4=M_5=M_6=0. For n_4=1,n_3=1 there is no possible subset. The others are exactly:

| n_2 | n_3 | n_4 | possible T |
|---:|---:|---:|---|
|15|2|0|{0,2,3,4,6}|
|9|4|0|{0,2,5,6}|
|3|6|0|{0,2,3,5,6}|
|5|3|1|{0,2,5,6} or {0,2,3,5,6}|

There is no other distribution or tight set under these hypotheses. We will eliminate the displayed cases using only linear algebra and elementary fibre counts.

## 4. Frobenius-shift rank obstruction

All shifted sets T+h have the same span rank |T| (every nonzero minor remains nonzero after Frobenius). For a nontrivial intersection of L_0 and L_g, choose nonzero linear forms l,m on the two coordinate variables, over an algebraic closure if necessary, with

    l(u)=m(u)^(2^g) for every u in U0.

This follows by taking 2^g-th roots of the coefficients of a row in the intersection. Working over the algebraic closure does not change the binary fibre partition, because proportionality of original K-vectors is unchanged. If l,m are independent, their coordinate transformation realizes U0 in the Frobenius graph (z^(2^g),z). Two nonzero vectors in the same fibre have scalar ratio in F_(2^g), so every weight is <=g. If l,m are proportional, the projection m(U0) is contained in a scalar F_(2^g) line, of dimension at most g, so the kernel projective point has weight >=k-g.

In every row of the table, maximum weight is 3 or 4. Thus for g=1,2 the intersection L_0 intersect L_g is zero: the independent alternative bounds maximum weight by g, and the proportional alternative forces weight >=7-g>=5. In particular every pair of L_i at distance 1 or 2 spans dimension four.

**First row.** T={0,2,3,4,6} and T+1 have union [0,7]; its span dimension is 7, since it includes [0,6]. Their respective span dimensions are five, so intersection dimension is three. But this intersection contains L_3+L_4 of dimension four, impossible.

**The set {0,2,5,6} in either row.** Tightness gives dimension four; both L_0+L_2 and L_5+L_6 have dimension four, hence

    L_0+L_2=L_5+L_6.

Shift by one and add: the span of L_0,L_1,L_2,L_3 equals that of L_5,L_6,L_7. Put s_h=dim(L_0+...+L_(h-1)). Frobenius shift preserves ranks, so s_4=s_3<=6. A consecutive plateau before dimension 7 is impossible: if the first h spaces and the first h+1 have equal span, the Frobenius-span of the first h is contained in their span and has equal dimension, hence all subsequent L_i remain inside it. But L_0,...,L_6 span dimension 7. Contradiction.

**The set {0,2,3,5,6} in either row.** T and T+1 again have union [0,7] and ranks five. Their intersection contains L_3+L_6, whose dimension is at most three. Thus L_0 intersects L_3 nontrivially. Apply the linear-form alternatives above with g=3.

- When maximum weight is three (third row), the proportional case would force a point of weight >=4, impossible. In the independent case U0 lies in (z^8,z). A weight-three point corresponds exactly to a full one-dimensional F8-space of z values in the binary parameter space. Two distinct such points give two independent F8-lines; their sum, contained in the parameter space by binary linearity, is a two-dimensional F8-space with nine F8-lines. These give nine distinct weight-three points (their projective ratios are distinct because equality is precisely multiplication by F8*). The table has exactly six, contradiction.
- When maximum weight is four (fourth row), the independent case would bound all weights by three. In the proportional case the projection m(U0) has dimension exactly three since the kernel has weight at least four and no weight exceeds four. Scale it to F8. In these coordinates write U0={(a+f(y),y):a in A,y in F8} with A a binary space of dimension four and f binary-linear. A finite slope t has weight three iff f(y)+ty lies in A for every y in F8. If t_0 is such a slope, the full set of weight-three slopes is the coset t_0+V, where V={s:s F8 subset A}. The latter is an F8-linear subspace. With at least two slopes it is nonzero, and its binary dimension is at most four (evaluate at 1), hence exactly three. It has eight elements. The kernel point has weight four, so all three weight-three points in the table are finite. Their number must be eight, contradiction.

This exhausts the arithmetic table. Therefore every U0 has at most one point of weight>2, and the binary one-exception theorem implies F4 stabilizes C(U0)=C(U). Since W is scattered, its support cardinality forces terminal degree exactly two by the decreasing vector-count bound from the earlier manuscript. Theorem 2 follows.

## Status and next steps

Theorem 1 is an arbitrary-rank finite complementary-codimension theorem; Theorem 2 settles all scattered E-rank-four line supports for E=F4 without any ambient-degree assumption. The latter is not yet asserted for non-scattered rank-four W, or d>2. The minimal tight-set and signed-degree identities apply more generally and provide a new exact route to eliminating other binary configurations. No numerical enumeration, external novelty certification or Lean certificate is claimed. Request independent review of the factor multiplicity identity and the rank-shift elimination. Original verified count remains unchanged.
