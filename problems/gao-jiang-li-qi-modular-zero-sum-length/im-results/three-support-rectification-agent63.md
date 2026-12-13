# Three-support theorem via rectification and nested intervals

Agent 63, 2026-12-13. Author-level proof; independent review and literature priority pending.

**Theorem.** Let G be cyclic of order n, let k>=2 with k not dividing n, and let S be a sequence with at most three distinct values such that every nonempty zero-sum subsequence has length divisible by k. If its support generates a subgroup of order m, then

    |S| <= m-1+floor((m-1)/(k-1)).

The bound at n is sharp by the classical two-value construction in the dossier. The proof in fact gives a dimension-free sufficient condition for arbitrary finite abelian groups.

## 1. Rectification criterion and nested interval bound

Write S with distinct values a_i and positive multiplicities h_i, i=1,...,d. Let B=product [0,h_i], L be the kernel of Z^d -> G taking e_i to a_i, and H={x in L : k divides sum x_i}. Let V be the real span of L intersect B. Badness is exactly L intersect B contained in H.

Suppose no coordinate vector e_i belongs to V. For each i, the equation c_i=0 defines a proper subspace of V-perp. A real vector space is not a finite union of proper linear subspaces, so choose c in V-perp with all c_i nonzero. Order the terms of S with positive weights c_i first, negative weights second. Write N=|S|, s_j for the group prefix sums and w_j for the real prefix sums of weights (0<=j<=N). If s_i=s_j for i<j, the intervening segment is an admissible relation, so w_i=w_j. The real prefix weights strictly increase to their maximum and then strictly decrease, allowing an empty phase.

Consequently any group value occurs at most twice among the N+1 prefixes. Every repeated value gives one interval (i,j] straddling the maximum; its endpoints have equal real weight. The intervals for distinct repeated values are strictly nested: if i<i' then w_i<w_i', whence j>j' by strict decrease. Each interval is a nonempty zero sum and each difference of successive nested intervals is a nonempty zero sum. Their lengths are divisible by k. Therefore the largest interval has length at least k r, where r is the number of repeated values. In particular r<=floor(N/k). Since all prefixes lie in the subgroup of order m,

    N+1-r <= m,   hence (k-1)N <= k(m-1).

This proves the bound for any rectifiable sequence, regardless of support size or cyclicity. In the following, "rectifiable" means precisely the no-coordinate-vector condition above, not a stronger statement about lifting all group relations.

## 2. Three-dimensional rounding

**Lemma.** Let p_1,p_2,p_3 belong to the box B=product_{r=1}^3 [0,h_r]. For every alpha in [0,1]^3 there is epsilon in {0,1}^3 for which sum_i (alpha_i-epsilon_i)p_i belongs to B or -B.

**Proof.** Set beta_i=1-alpha_i, t=sum alpha_i p_i, u=sum beta_i p_i. If t or u is in B, done. Otherwise some row of t exceeds its bound h. For each row abbreviate its entries as P_i in [0,h], T=sum alpha_i P_i, U=sum beta_i P_i. The candidate t-p_i is automatically bounded above coordinatewise by h whenever the sum of the two alpha_j with j!=i is <=1. In that case the only way a row can block it is P_i>T. Likewise u-p_i is automatically bounded above if the sum of the two other beta_j is <=1, and is then blocked only by P_i>U. Either kind of successful candidate proves the lemma (negate the latter).

Auxiliary row fact: if alpha_i+alpha_j<=1 for both j!=i and T>h, then U>=P_i. When alpha_i=0 this follows directly from beta_i=1. Otherwise use alpha_i alpha_j<=beta_i beta_j to obtain

    alpha_i(T-P_i) <= beta_i(U-P_i),

by expanding both sides; the terms -alpha_i beta_i P_i agree. The left side is positive, so U>=P_i. Also in any row with T>h, the candidate u-p_i=P_j+P_l-T is strictly less than h, for every i.

**Case A:** all three alpha-pair sums <=1. All three t-p_i candidates have automatic upper bounds. If none succeeds, each index is blocked by a row. A row with T>h blocks none, so the two other rows must together block all three indices. No row blocks all three: since t is outside B, sum alpha_i>1, and P_i>T for every i would contradict T=sum alpha_i P_i (if T=0, some alpha_i>0 gives the same contradiction). Thus a row R blocks two indices i,j, and the other row S blocks the remaining index l. In row R, P_i,P_j>T and P_l<=T. Either u-p_i or u-p_j is in [0,h] there: for instance u-p_i=P_j+P_l-T>0 and <=P_j<=h, and the symmetric argument holds. In row S, P_l>T and at least one of P_i,P_j<=T. Choose the upper candidate excluding the other index among i,j. Its value in row S is P_l+P_small-T, which is positive and <=P_l<=h. In the row with T>h, every upper candidate is in [0,h] by the auxiliary fact and upper bound above. Thus this same choice succeeds in all three rows.

**Case B:** all three alpha-pair sums >=1. Apply Case A to beta, interchanging t,u.

**Case C:** neither A nor B. After replacing alpha by beta if necessary and permuting indices, alpha_1+alpha_2>1, alpha_1+alpha_3<=1, alpha_2+alpha_3<=1. Consider t-p_1, t-p_2, u-p_3. They all have automatic upper bounds. If all fail, they have three distinct blocking rows: a row cannot block both lower candidates because P_1,P_2>T and alpha_1+alpha_2>1 contradict the definition of T. It cannot block a lower and the upper candidate because P_i>T and P_3>U imply P_i+P_3>T+U=P_1+P_2+P_3. Thus the row with T>h must block u-p_3, since neither lower can fail there. But the auxiliary fact implies U>=P_3, a contradiction. QED.

The same lemma applies to any box of dimension <=3 by padding zero coordinates. It does NOT extend as stated to four rows: take columns (1,0,0,1), (0,1,0,1), (0,0,1,1) in the unit four-box and alpha=(1/2,1/2,1/2). Uniform sign in the first three coordinates requires all rounding choices identical, yielding fourth coordinate +3/2 or -3/2.

## 3. Application to zero-sum lattices

In support dimension 3, if V had dimension 3, choose independent p_1,p_2,p_3 in L intersect B. For any w in L, express it in this real basis and subtract the integer parts of its coefficients times the p_i to get a remainder z=sum alpha_i p_i in L. The rounding lemma subtracts more integer combinations to obtain z' in B or -B. Badness and the subgroup property imply z' in H, and then w in H. This would give L=H. But ord(a_i)e_i is in L and not H, since ord(a_i) divides n and k does not divide n. Contradiction.

Thus V has dimension at most two (for support dimension two, the analogous conclusion is also obtained directly below). Whenever V is spanned by two independent p,q in L intersect B, the reflection argument shows L intersect V contained in H: reduce the real coefficients of any lattice point to [0,1), and use that either the point or p+q minus the point lies in the triangle with vertices 0,p,q. Every such triangle point lies in B, so the lattice point is in H. It follows that V contains no e_i, since ord(a_i)e_i would be in L intersect V but outside H. This reflection argument is valid in arbitrary support dimension. When V has dimension one, if it contained e_i, a nonzero admissible vector on the axis would contain a pure subsequence of length ord(a_i), impossible. Dimension zero is trivial. Applying the criterion in Section 1 proves the theorem, including all smaller support sizes.

## 4. General research direction

The rectification criterion makes the conjectural sharp bound an exact consequence of a linear-algebraic condition: no admissible zero-sum span contains a coordinate axis. This may hold more widely than dimension three, but it is not asserted here. For dimension <=2 of the relation span the argument is already dimension-free. The four-row rounding counterexample shows why unconstrained higher-dimensional box rounding alone is insufficient. The special arithmetic of a cyclic kernel and the length congruence, or a near-extremal inverse theorem, must enter a general proof.
