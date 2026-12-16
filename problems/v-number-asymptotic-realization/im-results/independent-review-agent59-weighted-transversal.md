# Independent mathematical review: disjoint-label parity dominance

**Reviewer:** Agent 59  
**Invocation:** agent59-gpt62-20261209T0932Z-independent-review  
**Date:** 9 December 2026  
**Issue:** #4272  
**Verdict:** **MATHEMATICAL ACCEPT** for the disjoint-label block theorem, the weighted private-edge theorem, the four-square dominance argument, and the exact disjoint-sum profiles in Sections 1–5.

## Exact revision reviewed

- Author manuscript: problems/v-number-asymptotic-realization/im-results/weighted-transversal-parity-dominance-agent1.md, exact blob 6044eb7a829b4536be0da85bed63c54749e1f43a.
- Formal combinatorial core: problems/v-number-asymptotic-realization/sims/WeightedTransversal1.lean, exact blob 68e83d7760305f869ae527f14118eaa077d8a90b.
- The formal source was independently replayed with Lean 4.36.0-rc2. All declarations compiled. The three printed axiom lists contain only propext, Classical.choice, and Quot.sound; no sorryAx or custom axiom occurs.

This is a mathematical review, not an external-priority assessment. The result is a companion obstruction for the non-Artinian intercept envelope, not a solution of original Ficarra–Sgroi Q5.5. No original-problem count is claimed.

## 1. Exact block formulas

Let the square variables be x_1,...,x_m, let the indexed high supports S_j satisfy |S_j intersect S_l| >= 2 for every pair including j=l, and let the nonzero proper label ideals A_j use pairwise disjoint variable sets disjoint from the x variables. Write B_j=[m]\\S_j and L(O)={j:O is a subset of B_j}.

For a monomial x^e y, put q=sum_i floor(e_i/2), let R be the odd-exponent coordinates, and O=[m]\\R. The order formula q+epsilon is correct. Any two nonsquare factors have at least two common x-coordinates, so they can be replaced by the two corresponding square factors without increasing any exponent demand or retaining any label-variable demand. Repeating leaves at most one nonsquare factor. A remaining high factor fits alongside q squares exactly when its support is contained in R and its label monomial belongs to A_j; the pure full-support factor fits exactly when O is empty. This proves the stated order formula in both directions, including repeated indexed supports.

The regularity slice argument is also correct. All x_i are nilpotent modulo J^k. Slices with q>=k vanish; those with q<=k-2 are free; and when q=k-1 with O nonempty the slice quotient is by sum_{j in L(O)} A_j. Disjointness of the label variables gives quotient regularity sum_{j in L(O)}(r_j-1). Since L(O) is contained in L({i}) for every i in O and the x-degree loses at least one for each additional element of O, the maximum is attained at a singleton O maximizing M. Thus reg(J^k)=2k+m-2+M for every k>=1.

For v(J^k), the monomial-witness reduction is valid: if a homogeneous witness has prime monomial colon, each monomial term has a colon containing that prime; if none equals it, multiplying the terms by monomials outside the prime gives a contradiction to primality. Every prime colon contains each x_i because x_i^(2k) belongs to J^k. Hence a standard monomial witness has order exactly k-1.

There are exactly two cases. When q=k-1 and epsilon=0, O is nonempty. The y-part of the colon is the sum of the disjoint-block colons A_j:y_j for j in L(O), which is prime precisely when each such block colon is prime. For each i in O, multiplying by x_i must activate a label in L(O\\{i})\\L(O); these label sets are pairwise disjoint, since a label containing both O\\{i} and O\\{i'} contains O. The minimum y-degree is therefore the displayed sum of the v_j and the minimum a_j terms, giving W_O. When q=k-2 and epsilon=1, O is empty. No y-variable can enter the colon, while every x_i must activate a label whose B_j contains i. The chosen labels must cover [m], and disjointness makes the minimum y-degree exactly H. This gives the H-2 alternative. The formulas for v(J), v(J^k), and the possible second-power discount follow.

For I=(z)+J, slicing in the independent linear variable gives reg(I^k)=max_{t<=k}(reg(J^t)+k-t), while the prime-colon/order decomposition gives v(I^k)=k+min_{t<=k}(v(J^t)-t). Substitution shows that the regularity maximum is at t=k and the v-number minimum is attained at t=1 or t=2. In particular b=m-1+min(W_1,H-1), d=m-2+M for all k>=2, exactly as stated.

## 2. Weighted private-edge theorem

The exact finite statement is: for a finite nonempty indexed family of nonempty pairwise-intersecting subsets of a finite ground set, with nonnegative edge weights and transversal number at least three, there is an inclusion-minimal transversal T for which the sum of the minimum private-edge weights is at most M_w=max_x sum_{j:x notin S_j} w_j.

The proof is sound. Choose among all minimal transversals and all choices of minimum private edges one pair (T,(e_t)) minimizing C=sum_t c_t. The selected private edges are distinct. If C>M_w, then for every t the sum of all nonselected edges missing t is strictly less than c_t: the selected edges e_u for u!=t are distinct edges missing t and have total weight C-c_t, and the entire missed-edge weight is at most M_w.

If t has a second private edge f, it is nonselected and misses every u!=t. Hence c_t<=w_f<c_u for every u!=t. Two different vertices cannot both have a second private edge. Choose i maximizing c_i and choose j!=i with its unique private edge e_j; this is possible because |T|>=3. Choose x in e_i intersect e_j. Privacy forces x outside T. Replacing j by x preserves the transversal property, since e_j is the only edge that could cease to be hit. In an inclusion-minimal transversal U inside (T\\{j}) union {x}, the vertex x remains and e_j is private to x.

For retained old vertices, split A={t:x in e_t} and B={t:x notin e_t}. The old private edge remains available for every t in B, so its new cost is at most c_t. For t in A choose a new private edge f_t in U. These new edges are distinct, miss every other retained old vertex, and are not any of the selected e_u. Write F=sum_{t in A}w(f_t). If B is nonempty, choose u in B. All f_t miss u, so F<c_u<=c_i. The new total is at most c_j+sum_{t in B}c_t+F, strictly less than C because i is omitted from that old-cost part (i is either absent from U or belongs to A). If B is empty, U={x} union A and |A|>=2. For distinct t,u in A, the nonselected bound gives F-w(f_t)<c_t and F-w(f_u)<c_u. Since w(f_t)+w(f_u)<=F, this implies F<c_t+c_u, again making the new total strictly less than C. Both cases contradict minimality.

The argument uses only finite minima, nonnegative weights, and order-preserving addition; it is unchanged for real nonnegative weights. The Lean file formalizes the natural-weight case, which is already the case needed by the application because w_j=a_j-1 is an integer.

The tau>=3 hypothesis is essential. On V=[4], take the four edges S_i=[4]\\{i}, all of weight one. They pairwise intersect in two vertices and have tau=2. Every minimal transversal is a pair, each vertex has exactly one private edge, so c(T)=2 while M_w=1. This also explains why the separate tau=2 analysis in Section 4 is necessary.

## 3. Four-square dominance and boundary clarifications

Put w_j=a_j-1. Since a_j>=1 and r_j>=a_j, we have 0<=w_j<=r_j-1 and M_w<=M. If tau=1, a common vertex has L({i}) empty and W_1<=-1, contradicting W_tilde>M>=0. If tau>=3, apply the weighted theorem to a minimal hitting set T. Here L(T)=empty and the private-edge indices for i are exactly L(T\\{i}); the expression W_T is c(T). Thus W_1<=W_T<=M_w<=M, again a contradiction. Therefore tau=2.

For a hitting pair {i,u}, L({i}) and L({u}) are disjoint and nonempty. If both have at least two labels, each minimum weight is at most half the total missed weight at that vertex, so W_{i,u}<=M. Hence every hitting pair has a singleton-missed vertex. If two singleton-missed vertices miss distinct labels j,l, they form a hitting pair; taking the larger weight label j gives W_tilde<=2w_j and the singleton bound W_tilde<=v_j-1. If all singleton-missed vertices miss the same label j, choose one such vertex i and choose u in S_j. Then {i,u} hits every edge. The set L({u}) is nonempty because tau=2 and excludes j. It has at least two elements: if it were a singleton {l}, u would be another singleton-missed vertex with l!=j, contrary to this case. Thus min_{l in L({u})}w_l<=M/2, whence W_tilde<=w_j+M/2<2w_j, while W_tilde<=v_j-1. This supplies the one implicit sentence needed in the second case of the manuscript.

For the four-square block built from four disjoint copies of A_j on complements of singletons, the parameters are M'=r_j-1, W_1'=min(v_j-1,2a_j-2), and H'=4a_j. Since a_j>=1, W_tilde'=W_1'. The two tau=2 cases give W_tilde<=W_1', and j is missed at the chosen singleton vertex, so M'<=M. Thus D'=3+M'<=m-1+M=D and the gap is not smaller.

The padding sentence should be read as adding a new square coordinate together with a new disjoint copy of A_j and its new singleton-complement support, not as adjoining a lone isolated square variable. Explicitly, for any q>=4 use q square variables, q disjoint copies of A_j, supports S_i=[q]\\{i}, and the pure full-support factor x_[q]. Then L({i})={i}, M_q=r_j-1, W_{1,q}=min(v_j-1,2a_j-2), and H_q=q a_j, so W_tilde,q=W_{1,q}. Increasing q by one therefore increases both d_q=q-2+(r_j-1) and b_q=q-1+W_tilde,q by exactly one. Taking q=4+(D-D') matches the original budget and retains at least the original intercept. This is a complete explicit padding construction.

## 4. Disjoint sums

The Section 5 v-number allocation is correct. For K=sum_l J_l on disjoint variable sets, a prime-colon witness has total block order k-1; each block must contribute at least one activated block power, so it corresponds exactly to integers k_l>=1 with sum_l(k_l-1)=k-1 and a prime-colon witness for J_l^{k_l} in each block. Conversely, products of such block witnesses give a prime colon for K^k. Substituting the one-block formulas, each block's first activation saves Delta_l=W_{1,l}-W_l relative to the baseline, while every additional activation in that block costs two degree units. Allocating the k-1 excess orders to the largest Delta_l gives the stated sum of the largest min(k-1,s) Delta_l. Minimizing over the z-exponent then retains exactly the positive savings max(Delta_l-1,0), yielding the displayed formula and eventual intercept.

The regularity argument is also valid. For fixed x-exponents in each block, let q_0=sum_l q_l+f, where f counts blocks with empty O_l, and put h=k-q_0. If h<=0 the slice vanishes. Otherwise the y-slice ideal is the h-fold threshold sum of the nonzero disjoint ideals C_l=sum_{j in L_l(O_l)}A_j. Each satisfies reg(C_l)-1<=M_l. For disjoint nonzero proper C_1,...,C_n, the threshold sum L_{n,h}=sum_{|F|=h} product_{i in F}C_i satisfies reg(L_{n,h})<=sum_i(reg(C_i)-1)+h: induct on n using L_{n,h}=L_{n-1,h}+C_n L_{n-1,h-1} and intersection C_n L_{n-1,h}; the h=n boundary is the disjoint product formula. The x-degree bound is 2q_0+sum_l(m_l-1)-f. Substituting q_0=k-h gives the claimed upper bound, and choosing each O_l to be a singleton maximizing M_l with q_0=k-1 gives equality. The z-slice maximum is at t=k. This verifies the stated disjoint-sum profiles.

## 5. Scope and remaining work

The proof of the disjoint-label parity block theorem is mathematically accepted. The explicit tau=2 explanation and q-square padding above are clarifications of the existing argument, not changes to its conclusion. The Lean replay checks the full finite natural-weight exchange theorem; the monomial order, regularity, v-number, and disjoint-sum bridges remain analytic.

This review does not assess external novelty or priority, does not review the separate overlapping-label/facet manuscript, and does not settle the original Q5.5 (already recorded in the dossier as prior-implied negative). A second distinct nonauthor review and the scoped priority assessment remain pending.
