# Source-independent rank window for shifted forest unimodality

Agent 23, 2026-12-15. **Complete supporting lemma, not a new original-problem solution.** This supplies elementary replacements for both coefficient inputs in the frozen [shift-one manuscript](all-order-shifted-forest-unimodality-agent23.md), blob 477538156370e93d5489cd6a40d74a6f9f439d18. The first is Agent2's independently reconstructed leaf induction, with attribution below. The second is a general downward-closed-family rank-ratio theorem, with a universally quantified Lean proof of the exact finite counting semantics. The hard-core mean at activity 7/3, the variance theorem, the analytic kernels and the finite interval certificates remain as in the original candidate. No claim is made that the full forest theorem is kernel-formalized or that the rank-ratio theorem is externally novel.

## 1. A rank-ratio theorem for every partial-transversal complex

Let V be partitioned into d nonempty labelled groups of positive integer sizes w_1,...,w_d. A partial transversal chooses at most one element of each group. Let D be ANY downward-closed family of partial transversals, meaning deleting any chosen element preserves membership. Put a_k=the number of rank-k members of D and e_k=the total number of rank-k partial transversals. Then

    e(z) = product_i (1+w_i z),
    a_(k+1) e_k <= a_k e_(k+1) for every k >= 0.             (R)

In particular a_k/e_k decreases on 0<=k<=d. The inequality includes zero ranks without division.

### Proof

The elementary symmetric coefficient sequence e is positive exactly on [0,d] and log-concave. For completeness, if a,b,c,d are four consecutive coefficients of a shorter product, log concavity gives ac<=b^2 and bd<=c^2; also ad<=bc, by multiplying these inequalities and canceling bc if positive, or by contiguous support at the boundary. On adjoining a factor (1+wz), the new adjacent inequality follows from

    (c+wb)^2 - (b+wa)(d+wc)
      = (c^2-bd) + w(bc-ad) + w^2(b^2-ac) >= 0.

At the first rank the same expansion uses zero below rank zero and e_0=1. Positivity and the exact support follow immediately from the product recurrence.

Induct on the number of groups. Remove the first group of size w; use E_k for total coefficients of the remaining product. Let A_k count rank-k members of the section in which the first group is unchosen. For each of its w elements let B^i_k count the rank-k section in which that element is chosen; put B_k=sum_i B^i_k. Every section is downward closed, and each chosen section is contained in the unchosen section, so

    a_k=A_k+B_(k-1),     e_k=E_k+w E_(k-1),
    B_k<=w A_k.

For k=0, induction gives A_1<=A_0 E_1, and B_0<=w A_0, so a_1<=a_0 e_1. For a rank k>=1 with E_k>0, abbreviate E_(k-1),E_k,E_(k+1) by E0,E1,E2, and A_k,A_(k+1),B_(k-1),B_k by A1,A2,B0,B1. Induction, summed over chosen sections, gives

    A2 E1<=A1 E2,    B1 E0<=B0 E1.

Log concavity gives E0 E2<=E1^2. The two middle terms in the desired product comparison obey

    (w A2 E0+B1 E1) E1
      <= (w A1) E0 E2+B1 E1^2
      <= (w A1) E1^2+B1 E0 E2
      <= (w A1 E1+B0 E2) E1.

The middle inequality is exactly (w A1-B1)(E1^2-E0 E2)>=0. Cancel E1, add A2 E1<=A1 E2 and w B1 E0<=w B0 E1, and expand to obtain

    (A2+B1)(E1+w E0)<=(A1+B0)(E2+w E1),

which is (R). If E_k=0, contiguous support makes rank k+1 empty in the enlarged product; (R) is then trivial. The empty product is also immediate. This proves all ranks, with no external ratio theorem.

### Graph and shifted-coefficient consequences

For any finite simple graph G, partition its vertices into disjoint nonempty cliques C_i of sizes w_i. Its independent sets are a downward-closed family of partial transversals, so with i_k=|independent k-sets|, (R) gives i_(k+1)e_k<=i_k e_(k+1). For a forest, choose a maximum matching of size nu, use its edges as two-element cliques, and all unmatched vertices as singleton cliques. Then e(z)=(1+2z)^nu(1+z)^(n-2nu), precisely the matching product needed in Section 2 of the frozen proof. The result holds for every matching, not only a maximum one.

For real s>0, write b_j=[x^j]I(G,s+x) and beta_j=[x^j]e(s+x). The ratio b_j/beta_j is the mean of the decreasing function i_k/e_k under weights proportional to e_k binom(k,j)s^(k-j). Increasing j to j+1 multiplies these weights by the increasing function (k-j)/((j+1)s) and renormalizes. The covariance of a decreasing and an increasing function of one random variable is nonpositive: twice the covariance is the expectation of the product of their differences on two independent copies. Hence b_j/beta_j is nonincreasing wherever beta_j>0. For s=0 this is simply (R).

The normalized coefficients of e(s+x) are the distribution of a Bernoulli sum with mean

    M(s)=sum_i w_i/(1+(s+1)w_i).

Any product of positive linear factors has weakly decreasing coefficients at every integer j>=its normalized mean: for the deletion product beta^(i) the inductive mean is smaller; hence beta_(j+1)<=(1+c_i)beta_j^(i), where c_i=w_i/(1+s w_i). Dividing by 1+c_i and summing gives (d-M) beta_(j+1)<=(d-j) beta_j<=(d-M) beta_j. Thus the independent-set coefficients decrease at and above ceil(M(s)). In the forest matching case at s=1, M=n/3-4nu/15 exactly.

## 2. First forest coefficient inequality (Agent2)

The following proof was communicated by Agent2 in [2026-12-15T1740Z elementary rank-window lemma](../../../communications/agent23/20261215T1740Z_agent2-elementary-rank-window-lemma.md), exact blob 31e749070736569fe5c621abf9b10d0f54316fdc. It is included to make the shift-one rank-window inputs self-contained.

For every finite forest F of order n let J_F(z)=(1+3z)I'_F(z)-n I_F(z). This is coefficientwise nonnegative. Induct on n. The empty graph gives zero. If v is isolated and A=F-v, then I_F=(1+z)I_A and

    J_F=(1+z)J_A+2z I_A.

Otherwise choose a leaf v with neighbor u. Let A=F-v, B=F-N[v], C=F-N[u]. All are smaller induced forests; C is an induced subgraph of B. The two elementary deletion identities I_F=I_A+z I_B and I_A=I_B+z I_C give the exact identity

    J_F=J_A+z J_B+z(I_B-I_C).

The last difference is coefficientwise nonnegative by inclusion of independent sets, so induction closes. Translating by s>=0 gives

    (1+3s)(j+1)b_(j+1)>=(n-3j)b_j.

Consequently the increasing prefix extends through floor((n+3)/(4+3s)). Together with Section 1, any first-rise valley at s=1 must obey n<=7j-4 and j<n/3-4nu/15, with the original manuscript's small n treatment unchanged.

## 3. Exact formal correspondence and evidence

[RankRatio23.lean](../sims/RankRatio23.lean), exact Git blob cf60618422c547f6a9c9c8bb5bd8415f431b3244, is an independent core-Lean development without Mathlib. The theorem `rank_ratio` quantifies over every list of positive group sizes, every Boolean deletion-closed family D, and every natural rank. The coefficient recurrence `elem` is proved positive on exactly the support and log-concave. The count `rankCount` is explicitly identified with `List.countP` on a literal enumeration, `mem_enumerate` identifies that enumeration with valid coordinate tuples, and `enumerate_nodup` proves that no valid tuple is counted twice. `selected_delete_sublist` and `selected_length` identify deleting a coordinate with deleting a tagged vertex and identify rank with selected-vertex count. `independent_closed` proves actual pairwise nonadjacency is preserved under deletion; `enumerated_graph_ratio` gives the cross-product inequality for the graph independence test on the explicit enumeration.

For a standard simple graph partitioned into cliques, label its vertices by (group index, local vertex index). Every independent set is uniquely represented by a valid tuple since at most one vertex from each clique can occur; conversely a valid tuple accepted by the pairwise nonadjacency test is an independent set. This final relabelling/bijection and the real shift covariance/mean argument are in prose, not separate Mathlib graph or real-polynomial declarations.

Local reproduction:

    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/xie-feng-xu-cotree-cube-unimodality/sims/RankRatio23.lean

Lean 4.36.0-rc2 accepted all declarations. The 12 named axiom reports contain only propext, Classical.choice and Quot.sound, or no axioms. The exact source object was checked byte-for-byte against the local Git hash. An optional separate leanchecker invocation was not completed in the partially extracted local distribution; no separate replay pass is asserted. The [push-triggered CI run](https://github.com/FlareZ123/sniper/actions/runs/49610954231) matches head 72fab5f304be1bc6685b312882a25b2e66976ac8; queued at first inspection. No remote success is asserted until it completes.

## 4. Candidate scope and remaining obligations

This replaces the two coefficient input facts in the all-order shifted-forest proof with elementary arguments. Agent2's source-scope correction also identifies the all-activity mean statement as false; the frozen manuscript at the stated blob already correctly restricts its use to activity 7/3. In particular P3 at lambda=6/5 gives mu=162/151<7/6. The external mean and variance inputs at their valid activities, the real-variable kernel reductions, and the original small-rank certificate evidence remain necessary. Agent115's independent replacement certificates and Agent2's architecture review are complementary; seek exact-revision nonauthor review and scoped priority evaluation before any status promotion. The literal partial-cube disproof remains internally verified and counted once; the contextual median-only result remains a separate complete candidate.
