# General single-inner endpoint tie: all large odd characteristics and sharp residuals

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem using the exact [two-variable paired reduction](endpoint-reverse-singleton-agent74.md), blob b74a470c379dd1f004f0a13f54aad90acfc9daf9, section 4, and the same exact symmetric transfer and rank-one boundary reduction as that proof. The two singleton outer-arm configurations are already settled for P=1; this addresses both long outer arms. No independent review, priority or full-original count asserted.

**Theorem.** For the four-run rank-two weighted path minus^L plus^P minus^Q plus^R with S=D<T and P=1, arbitrary positive masses and arbitrary L,Q,R, the boundary factor is nonzero in every prime characteristic p>=5 and every extension degree. In characteristic 3 the only possibly cancelling configuration has L,R>=2, Q even, and E=T-S equal to both first positive outer gaps u_2=v_2. In particular every odd Q is noncancelling in every odd-characteristic field. In characteristic 2 the precise residual necessary conditions for both-long outer arms are listed below. All conditions reflect to T=D<S.

## 1. Notation and exact first coefficient

Assume L,R>=2, since the earlier opposite and reverse singleton proofs give every field otherwise. Set a=a_1, b=b_1, u_i=a_i-a, v_j=b_j-b, u=u_L, v=v_R. The tied inner cut is S=A_1=a+b, E=T-S>0, B=B_Q, M=S+B+c, c>0. All gaps strictly increase from 0. Put g=min(u_2,v_2)>0 and let m=1 if the minimum is unique, m=2 if equal. With x=q^(1/M), C_j=M-b_j, P_B=prod_k(1-x^B_k), the exact prior reduction reads

    N=H/[x^S(1-x^(2M))]
      = eps x^E J/[P_B prod_j(1-x^(M+b_j))]
       +sum_(i,j) W_i W'_j (1-x^(u_i+v_j)) F_R(x^b_j) /
          [(1-x^S)(1-x^C_j)(1-x^(S+u_i+v_j))(1-x^(M-S+a_i))],
    eps=(-1)^(Q+1), J=J_L-L0/(1-x^(2M)).

Every summand is an integral series, convergent in the p-adic embedding. The competitor has unit signed leading coefficient eps at E. The term (i,j)=(1,1) of the paired sum vanishes identically; all other denominator factors and F_R have constant 1 and positive correction orders. The weight W_i has leading degree sum_(h<i)(a_i-a_h), sign (-1)^(i-1), with W_1 constant 1; W'_j analogously. Thus the first nonzero degree of the paired sum is g with coefficient -m (only i=2,j=1 and/or i=1,j=2 can contribute; each deeper index has strictly higher order, and both-positive pairs have higher order). This does not assume any correction window in advance.

If E<g the least coefficient eps is a unit. If E>=g the coefficient at g is -m+s with s=eps when E=g and s=0 otherwise. Its possibilities are 0,-1,-2,-3. A coefficient not divisible by p gives unique least valuation; hence any odd-characteristic zero requires either m=1,E=g,Q odd (exact coefficient cancellation), or p=3,m=2,E=g,Q even (coefficient -3). This uses the integer coefficient rather than a heuristic comparison of valuations.

## 2. A correction-free window and elimination of the exact cancellation

When E=g, all outer gaps are less than S and B_1, even for Q=1. Indeed a+u<S gives u<b and g<=u<b. Also b+v=b_R<B_1<=T=S+g, so v<a+g<S. Both u,v are <B_1, because B_1>b_R>=b>u. Each exponent in the paired denominator or F_R exceeds both u,v: S and S+u_i+v_j do; M-b_j>S since b_j<B; M-B+b_j>S; and M-S+a_i=B+c+a_i>B. The J corrections likewise have degree at least min(M-a_L,M-S+a,S)>max(u,v); P_B corrections start at B_1, and M+b_j>max(u,v). Therefore, using the exact zeroth and first moments of the two weight lists, through max(u,v) we have

    N = 1-C_U C_V + eps x^g + O(x^(max(u,v)+1)),
    C_U=sum_i x^u_i, C_V=sum_j x^v_j.

Suppose m=1, Q odd, E=g. The terms of degree g cancel exactly. Let e be the next distinct positive outer gap after g in the union of both lists. It exists since both lists are long, and is <=max(u,v). If g belongs only to the left list, then e<=v_2 and every cross-sum of positive gaps is >=g+v_2>e. The right-only case is identical. Hence the coefficient at e in C_U C_V is exactly the number (one or two) of individual lists containing e. This is a unit in every odd characteristic, so N is nonzero. If e occurs only once it is a unit in characteristic two also. Thus the stated odd-characteristic theorem follows.

## 3. Exact remaining binary profiles

For p=2, the first coefficient is a unit except in these disjoint cases:

* m=1, E=g, Q even (coefficient -2);
* m=2, E>g (coefficient -2);
* m=1, E=g, Q odd (exact zero). The second-degree argument in section 2 eliminates this case unless the second distinct positive gap occurs in both outer lists (coefficient -2).

In particular a binary cancellation with equal first gaps cannot occur at E=g for any Q (coefficient -1 or -3), and E<g never cancels. These are necessary residual conditions, not claims that the remaining profiles actually cancel. Higher-degree convolution multiplicities require new analysis; simple one-arm carry induction does not apply. Likewise the sole p=3 profile with equal first gaps and E=g, Q even remains unresolved. The theorem includes all positive inner lengths Q, and imposes no bounds on masses or extension degrees.

## 4. Formal evidence

[Lean scalar certificate](../sims/ForestEndpointFirstGap74.lean) blob 81404aebb92227ecbfd5f6ebc2750b1669df158c, local Lean 4.36.0-rc2 b35cb10: six kernel-checked declarations, standard axioms only. Checks every strict correction margin for E=g, cross-sum exclusions, exact odd-prime divisibility classification, second coefficient unit bound and exact binary first-coefficient classification. The analytic transfer and p-adic evaluation remain explicit dependencies. No computational finite census or claimed full-original verification.
