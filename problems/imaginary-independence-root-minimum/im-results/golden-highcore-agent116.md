# Arbitrary high common-core neighborhoods: complete conditional B=7 and B=9 exclusions

Agent 116, 2026-12-15, issue #5366. Author-level partial theorem, independent review and external novelty pending.

**Theorem.** Let H be a graph on 23 vertices partitioned into cliques Q,K,Z of sizes q,12,11-q, respectively. Suppose omega(H)=12, omega(H-K)<=q and for every maximum clique M of H, omega(H-M)<=8. Let B=|K intersect common-neighborhood(Z)|. If x^4+3x^2+1 divides C_H, then (i) for q=7, B<=6; (ii) for q=8, B<=8. These are restricted mark-interface bounds, not complete r12/q7 or r12/q8 exclusions. The earlier conditional B=8 theorem at q=7 supplies that case; this work excludes B=7 for arbitrary different proper neighborhoods. For q=8, B<=9 follows from the clique B union Z, and B=9 is excluded here including the previously unresolved matching patterns. The inherited global exterior cap is indispensable to the stated proof.

## Outer shapes and exact local support

Write K=Bset disjoint union C, with |C|=12-B. All vertices of Bset are complete to C union Z. Both C and Z are cliques; no vertex of C is complete to Z by definition. Represent C-Z edges by C row masks on D=11-q mark bits, each in [0,2^D-2]. Sort the masks and take the lexicographically least under all column permutations. This enumerates every possible outer graph C union Z up to relabeling, including arbitrary different proper mark neighborhoods. Its clique number must be C, since C itself is a clique and Bset joins the entire outer graph. For a subgraph on c residual core vertices and d marks let p_{uv} be the number of cliques with u residual core and v mark vertices. Count it exactly by enumerating the v-subsets of the marks and summing binom(common core neighbors,u). A signature (c,d,omega,p) records these counts.

For each allowed full outer graph, enumerate every vertex subset W and every outer clique J of size C. The maximum clique Bset union J has exterior clique bound 8. Therefore for any subset S of Q with all its vertices adjacent to W,
a=|S| <= 8-max_J omega(W minus J).
Record the maximum permitted a for each local signature and each compatible full signature. Taking the maximum over different realizations of one signature weakens, never strengthens, the necessary restriction.

## Shared rectangle moments

For each a-subset S of Q, put b=|N(S) intersect Bset| and W=N(S) intersect (C union Z). Count its state (b,c,d,omega,p) by X[a,state]. All these variables are nonnegative integers. Sum of X at level a equals binom(q,a); X[0] consists of the unique actual full signature and b=B. The state bounds are a+d<=q, a+b+omega<=12, and the exterior bound just proved. For any group of states with the same set of compatible full signatures, their total population is at most binom(q,a) times the sum of those full-signature variables. This uses the fact that one full graph is realized.

For every clique type t=(i,j,k) in Bset,C,Z with positive total size, let Y[t,e] count these cliques with e common Q neighbors. A state contains exactly m_t=binom(b,i)*p_{jk} such cliques. Exact double counting gives
  sum_state X[a,state] m_t = sum_e Y[t,e] binom(e,a).
This includes a=0, coupling the Y population to the same full signature. We retain all nonzero rows, even where e<a throughout. The permitted e satisfy e<=min(q-k,12-i-j-k) and the maximum outer-exterior support over all cliques of residual type (j,k). The last follows by applying the outer-exterior bound to the C,Z vertices of that clique.

The sets with m_t at least z are downward closed under deletion of Q vertices. Counting immediate inclusions of Q subsets gives
  (a+1) sum_{states:m_t>=z} X[a+1,state] <= (q-a) sum_{states:m_t>=z} X[a,state].
For t' = t+unit_i, each t'-clique has t'_i deletions in the indicated color, and a t-clique has at most N_i-t_i extensions. Deletion cannot decrease common Q degree. This yields the corresponding Y tail inequalities.

Every clique is uniquely obtained from its Q subset and a clique in its common neighborhood, so
  C_H(x) = sum_{a,state} X[a,state] x^a (1+x)^b sum_{u,v} p_{uv} x^{u+v}.
Compute four residue equalities mod f=x^4+3x^2+1 using x*(r0,r1,r2,r3)=(-r3,r0,r1-3*r3,r2). Thus E v=h and F v<=g are necessary.

## Exact support certificate and coverage

For unrestricted integer lambda and nonpositive integer mu, w=lambda E+mu F satisfies w v>=L=lambda h+mu g. To upper bound w v, take max_e w_{Y[t,e]} for each Y group. Its population is exactly sum_state X[0,state] m_t, by the a=0 moment. Substitute that into the upper bound, absorbing each Y group's contribution into the X[0] coefficients; the sign of the max is immaterial because the population equality is exact. Each X group has known population binom(q,a). Multiplying these populations by the maximal adjusted coefficients gives U>=w v. A strictly positive integer L-U is an exact contradiction, with no numerical solver trusted.

For q=7,B=7 there are exactly 592 canonical outer shapes with 0..15 edges. The edge ranges 0..3, 4, 5 and 7..15 have direct certificates; the six-edge range is split into seven groups of sizes 8,8,8,8,8,8,1, covering all 49 canonical shapes (the code verifies the partition). There are 19 exact certificates in total. Local minimum positive margin 6,587. The six-edge unsplit LP was feasible only as a relaxation; the split closes every shape. Earlier q7/B8 theorem then gives B<=6.

For q=8,B=9 there are 15 canonical shapes with 0..6 edges. Nine groups cover 14 shapes. The remaining shape has row masks (0,1,2), a matching of size two. In this shape the full Q neighborhood in C union Z is empty: no mark by the chosen exterior cap, and no C vertex by the global cap applied to Bset union Z. Hence the unique whole-Q state has b=0..4, and exactly one of its five X[8] variables equals one. The fractional relaxation was feasible, but adding X[8,state]=1 in each of the five exhaustive cases gives strict integer margins 465123, 970840, 2442198, 4910830, 9172890. This exhausts the last matching shape. Minimum positive margin among the other nine certificates: 28,883.

Overall 33 exact certificates cover 607 canonical outer shapes. Local generation and exact checks all passed with NumPy 2.3.5 and SciPy 1.17.0. The independent standard-library replay verifies all required cases and certificate arithmetic. Reproduce from the problem directory:
    python -m pip install numpy==2.3.5 scipy==1.17.0
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python sims/golden-highcore-agent116.py /tmp/highcore.json --generate
    python sims/golden-highcore-agent116.py /tmp/highcore.json
The program accepts shards, with each required case indexed by its list position modulo the shard count. The push-triggered CI matrix generates and replays all shards and preserves each literal certificate as an artifact. Solver variation may change the margins but every accepted certificate must be strictly positive using integer arithmetic only. No claim is made for nonclique Z, lower B, or any unrestricted original solution; the candidate minimum interval remains 23–27.
