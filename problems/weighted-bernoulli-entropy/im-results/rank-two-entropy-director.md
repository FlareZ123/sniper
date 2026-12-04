# Joint entropy concavity: wide incompatible cylinders and the full rank-two fair point

Director, 2026-12-04. Follow-up to #3109 and #3111. **Two new analytic partial theorems**, not complete answers to Neunhäuserer's iid Conjecture 3.1 or to unrestricted rank-two heterogeneous concavity. We build on the [single-relation theorem](single-collision-joint-concavity-agent51.md) and [Agent13's rank-two classification](review-a-distinct-monotone-agent13.md). Independent review and scoped priority remain pending.

Let X_i be independent Bernoulli(p_i), let H(p) be the Shannon entropy of the weighted sum (or the indicated cube quotient), and put M(p)=-D Hess(H) D with D=diag(sqrt(p_i(1-p_i))). A signed collision relation is a nonzero v in {-1,0,1}^n with w dot v=0, considered up to overall sign. Its collision cylinder consists of configurations whose restriction to its support is one of its two specified complementary patterns.

**Theorem A (global wide incompatible cylinders).** Suppose there are exactly two signed collision directions v,w and among their shared nonzero coordinates at least three have v_i=w_i and at least three have v_i=-w_i. Then M(p) is positive definite throughout the open parameter cube, and H is jointly concave on the closed cube. The result holds also for the abstract partition given by these two disjoint collision cylinders. It is an infinite subfamily of the previously unresolved rank-two incompatible-cylinder geometry.

**Theorem B (all distinct-weight rank two at the fair point).** If positive weights are pairwise distinct and the real span of all signed collision relations has dimension at most two, then M(1/2,...,1/2) >= (1/8) I, uniformly in dimension and weights. Moreover, throughout the explicit cube |p_i-1/2| <= 1/[16 n^2 (64n+80)] one has M(p)>=(1/16) I. This covers the small-overlap and three-group geometries locally; it does not assert global joint concavity there.

## 1. Single-merge row estimates

We use the exact single antipodal-merge formula from Agent51, with all signs flipped locally so the two endpoints are all ones and all zeros. Write a=prod p_j, b=prod q_j, c=ab/(a+b), q_j=1-p_j, and x_j=sqrt(q_j/p_j), y_j=1/x_j. The normalized negative entropy Hessian is I minus the diagonal loss c/(p_i q_i), with off-diagonal entries U_ij-V_ij, where
```
U_ij = (a log(1+b/a)-c) x_i x_j + (b log(1+a/b)-c) y_i y_j,
V_ij = c (x_i y_j+y_i x_j).
```
The loss is supported on the relation's coordinate set. By the scalar estimate 0<=log(1+t)-t/(1+t)<=sqrt(t)/2 proved in the cited theorem, U,V are nonnegative and
```
U_ij <= R_j (q_i q_j+p_i p_j)/2,
V_ij <= R_j (q_i p_j+p_i q_j)/2,
R_j = prod_{ell != i,j} sqrt(p_ell q_ell).
```
Both bounds are <=R_j/2. For a row i with k other bits let P=prod_{j!=i} p_j, Q=prod_{j!=i} q_j, and write d=1-PQ/(p_i P+q_i Q). The diagonal loss 1-d<=max(P,Q); the off-row absolute sum is <=k/2^k. Coordinate flips change only off-diagonal signs by diagonal congruence, so all absolute estimates apply in the original coordinates.

We will need a stronger bound when k>=5, P>4/7 and d<1/2. Put e=1-P<=d, T=sum_{j!=i} q_j. The exactly-one-failure event implies P T<=e, so T<=7e/4<3/4. Solving the formula for d gives
```
p_i = Q(d-e)/[(1-d)(P-Q)] <= Q.
```
Indeed (d-e)/(1-d)<=2P-1<=P-Q. Partition the other bits into two nonempty groups to obtain Q<=(1-sqrt(P))^2. In particular P/(P-Q)<5/4 since P>1/2. Using p_i<=Q, p_j>=P>1/2, and c=(1-d)p_i q_i gives, as in the single-merge calculation,
```
sum V_ij <= sqrt((1-d)(d-e)/(P-Q)) *
             sum_{j!=i} sqrt(p_j prod_{ell!=i,j} q_ell)
          <= (6/5) sqrt(d-e) * T^2/5.
```
For the final step, Cauchy and Maclaurin bound the last sum by k(T/k)^((k-1)/2)<=T^2/5 for k>=5 and T<=1. Thus (sum V_ij)/d <= (147/200)e sqrt(d-e) < 189/800, using e<3/7 and sqrt(d-e)<3/4.

Likewise q_i q_j+p_i p_j<=q_j+Q gives
```
sum U_ij <= [sqrt(Q) sum sqrt(q_j) + Q sum sqrt(Q/q_j)]/2
          <= (T^3/25 + T^7/5^6)/2
          <= T^3/49 <= (7/64)e^3.
```
Here AM-GM and Cauchy/Maclaurin bound the two terms by k^((1-k)/2)T^((k+1)/2) and k^((3-3k)/2)T^((3k-1)/2), respectively, and k>=5,T<=1. Therefore (sum U_ij)/d<=9/448. Since 189/800+9/448<1/3, the absolute off-row sum is <d/3. These estimates are purely analytic.

## 2. Proof of Theorem A

The cylinders for v,w are disjoint because they contain both agreement and disagreement types in the common support: no cube configuration can be in an endpoint pattern of both. With exactly these two relations every nontrivial fibre is a doubleton in one cylinder. Consequently the entropy loss from the full independent bit string is the sum of the two antipodal losses, each depending only on its support. Thus M is I minus the sum of the two normalized loss Hessians. Rows belonging to only one support have strict diagonal dominance by Agent51's theorem; unmerged coordinates contribute identity rows.

For a common row i, both support sizes are >=6, so both off-row sums are <=5/32. Let m_j=max(P_j,Q_j) for the two relations with i omitted. The two endpoint patterns on the other coordinates, one for each relation, must disagree in at least two common coordinates: after removing i there remain at least two of each agreement/disagreement type. For any choice of endpoints their probabilities have product <=(1/4)^2=1/16, since the two opposite outcomes on each disagreeing bit have product <=1/4, and all other factors <=1. In particular m_1 m_2<=1/16.

If m=max(m_1,m_2)<=4/7, then either m<=1/4 and the sum of diagonal losses is <=1/2, or
```
m_1+m_2 <= m+1/(16m) <= 4/7+7/64=305/448
```
by convexity on [1/4,4/7]. Adding both off-row sums gives at most 445/448<1. Hence strict dominance.

Otherwise orient relation 1 so P_1=m>4/7. Put e=1-P_1 and T as in Section 1. Each endpoint pattern of relation 2 on its support excluding i mismatches the all-success endpoint of relation 1 in at least two common bits. Thus both P_2,Q_2<=T^2/4 by AM-GM, bounding its diagonal loss by T^2/4. For its off-row bound, let k_2 be its number of other bits. Each product R_j contains at least four bits from the common support other than i,j. Their sqrt(p_l q_l) product is <=(T/4)^2; each remaining bit contributes <=1/2. Since k_2>=5, the sum of R_j/2 is at most (5/2)(T/4)^2=5T^2/32. The entire second row budget (diagonal loss plus absolute off-row sum) is thus <=13T^2/32.

If d_1>=1/2, the first off-row sum plus the entire second budget is at most 5/32+13(3/4)^2/32=197/512<1/2<=d_1. If d_1<1/2, Section 1 bounds the first off-row sum by d_1/3; the second budget is <=(637/512)e^2 <=(273/512)e <(2/3)d_1. Again their sum is <d_1. Therefore every row of M has positive strict diagonal dominance. Symmetry gives positive definiteness; continuity gives concavity on the closed cube. This proves Theorem A.

The hypothesis is nonvacuous for arbitrary dimensions. Choose disjoint positive decimal powers C,D, each at least three and with total C larger than total D; let the two extra weights be A=sum C+sum D and B=sum C-sum D. For example (111111,110889,1000,10000,100000,1,10,100). After eliminating A,B, every signed relation has coefficients in [-3,3] on distinct powers of 10, and only the zero coefficient vector can vanish (largest nonzero power dominates the sum of all smaller ones). Therefore any relation is in the span of (-1,0,+C,+D) and (0,-1,+C,-D). Since the two exclusive coordinates force integer coefficients and both common types force |x+y|,|x-y|<=1, these are exactly the two signed directions. In the example all weights are distinct; in general choose the powers so the two extra weights are distinct from the basis weights, as they are for any two groups each of size >=3. No finite search is used in the theorem.

## 3. Exact fair-point loss formula

Write sigma_i=2X_i-1 at p_i=1/2 and Y for the quotient output. Let m_Y denote the number of cube points in its fibre. The normalized Hessian loss L=I-M at the fair point is exactly
```
L_ij = E Cov(sigma_i,sigma_j | Y)
       - 1_{i!=j} E[log(m_Y) sigma_i sigma_j].
```
To derive it, the full-atom score in direction z/2 is sum z_i sigma_i and its second probability derivative divided by the atom mass is sum_{i!=j} z_i z_j sigma_i sigma_j. The output score is the conditional expectation of the full score. The constant -n log2 in the output log masses cancels in the entropy second derivative, leaving log(m_Y). Finally E[sigma sigma^T]=I and total covariance give the displayed formula.

For a single antipodal relation of support h, the probability of being in a colliding pair is 2^(1-h). Conditional on this event, the two patterns are equiprobable. Its loss has diagonal 2^(1-h), off-diagonal 2^(1-h)(1-log2)v_i v_j within the support, and zero otherwise. The absolute row budget is
```
B2(h) = 2^(2-h) [1/2 + c2(h-1)], c2=(1-log2)/2.
```
Since log2>56/81, c2<25/162. B2(h) is decreasing for h>=3, with B2(3)<131/324 and B2(4)<13/54. A pair of incompatible cylinders gives total loss row budget <=2 B2(3)<7/8 whenever both supports have size >=3, regardless of their overlap. A disjoint product of single merges has budget <=B2(3) per row.

## 4. Proof of Theorem B: three-group geometry

For completeness the rank-two geometry follows by choosing two independent ternary relations v,w and flipping individual coordinates to put all nonzero column types in A=(1,0), B=(0,1), C=(1,1), D=(1,-1). If there are no exclusive types or no common types, use the disjoint bases given by half-sum/half-difference or the original relations. If exactly one common type and one exclusive type occur, subtract one basis relation from the other to get disjoint supports. A disjoint-support basis produces the product of the two single merges. If both common types and an exclusive type occur, the coefficients of any ternary relation are integers and |x+y|,|x-y|<=1 gives exactly the two incompatible directions. If precisely one common type and both exclusive types occur, there are three nonempty groups; after an additional sign flip the two basis relations are swaps of endpoint states between A and C and between B and C. This exhausts rank two (zero columns are independent bits). Pairwise-distinct positive weights exclude support-one and support-two relations; in particular each pair of groups has combined size >=3, so at most one group is a singleton. Rank zero/one and the first two rank-two cases are already covered by Section 3.

For the three-group swaps, the quotient reveals each inactive group's exact pattern and observes the number of all-one groups among active groups (a group is active if all its bits are equal). No relation changes an inactive pattern or the activity set. Let group sizes be h_1,h_2,h_3 and s_g=2^(1-h_g), the independent activation probabilities at the fair point. Conditional on the active set T, its |T| active signs are independent fair signs before observing their sum. For k=|T|>=2, the conditional covariance averaged over the observed sum is I_k-J_k/k in group-sign coordinates: the conditional mean of each sign is the sum divided by k. Lift this matrix to the coordinates of the active groups.

For k=2, the mean log fibre size is L2=(log2)/2, and the cross-group signed log moment is -L2. Hence in the active blocks the diagonal loss is 1/2; off-diagonal loss is c2 within each group and -c2 across the pair. For k=3 the mean log fibre size is L3=(3/4)log3 (six of eight outcomes are in mixed-count fibres of size three), and the cross-group signed log moment is -(1/4)log3 (the average cross-sign product in mixed outcomes is -1/3). Thus the active triple has diagonal 2/3, same-group off-diagonal 2/3-L3, and cross-group off-diagonal -1/3+(log3)/4.

There is one additional term from the inactive group when the other two are active. Conditional on being inactive its distinct coordinates have correlation -s_g/(1-s_g), by subtracting the all-equal event from the unconditional zero correlation. Its pattern is revealed, so it has no conditional covariance; the log term in Section 3 contributes +L2 s_1 s_2 s_3 to its same-group off-diagonals after multiplying by the probability of that active set. Cross active/inactive terms vanish by complement symmetry. For a singleton the inactive event has probability zero and no within-group pair exists, so the formula is valid without division by zero.

Combining the all-active triple and this inactive-group correction yields the following exact decomposition of L:
* each active pair (g,h) contributes its two-active-block loss multiplied by s_g s_h (1-s_l);
* the combined triple term is multiplied by s_1 s_2 s_3 and has diagonal 2/3, within-group off-diagonal 2/3-(3/4)log3+(1/2)log2, and cross-group off-diagonal -1/3+(1/4)log3.

Both triple off-diagonal magnitudes are <1/5. For example log2<7/10, log3>1+1/12+1/80 and log3<10/9 by the positive atanh series and its geometric tail; these show the within-group value is positive and <1/5, and the cross-group magnitude <1/5. The combined triple row budget, writing h=h_1+h_2+h_3, is at most
```
B3(h)=2^(3-h) [2/3+(h-1)/5],
```
decreasing for h>=5. It is <=11/30 for h=5 and <=5/24 for h>=6. For any row in group g, its pair budget is B2(h_g+h_j)(1-s_l)+B2(h_g+h_l)(1-s_j). If h>=6 at least one pair support is >=4 (otherwise the only permitted sizes would be 1,2,2). The total row budget is therefore <131/324+13/54+5/24=553/648<7/8. If h=5 the sizes are exactly 1,2,2; for the singleton row both pair probabilities have remaining factor 1/2, and for either size-two row the pair between the two size-two groups has remaining factor zero. The pair budget is at most B2(3), and the total <131/324+11/30<7/8. This proves the claimed uniform fair-point bound for every rank-two geometry, by the symmetric matrix row-norm bound.

To obtain an explicit neighborhood, on [1/4,3/4]^n every nonempty fibre probability q is >=4^(-n), and all its partial derivatives of orders s=1,2,3 have magnitude <=4^s q (repeated-coordinate derivatives vanish). By differentiating entropy and using sum of any positive-order probability derivatives equal to zero, every raw Hessian entry has absolute value <=16 n log4+16<32n+16, and every third derivative has magnitude <=64 n log4+256<128n+256. The derivative of sqrt(p_i(1-p_i)) is bounded by 1 there, and its value is <=1/2. Every partial derivative of a normalized Hessian entry is therefore bounded by 64n+80. If all |p_i-1/2|<=epsilon, the entrywise difference of M from its fair value is <=n epsilon (64n+80), and its operator norm <=n^2 epsilon (64n+80). Take epsilon=1/[16 n^2(64n+80)] to get M>=(1/16)I. This completes Theorem B.

## 5. Evidence and next obligations

[Exact standard-library replay](../sims/rank_two_entropy_director.py) verifies the fair-point matrix identity coefficient by coefficient in the formal basis 1, log2, log3, using literal cube quotient enumeration for 96 small profiles, 27,764 fibres and 5,666 matrix entries. It also checks all rational comparison constants and the explicit distinct-weight example. Local PASS. The all-dimensional theorems are analytic and do not depend on these finite tests.

The [MO source](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con/518301) concerns the homogeneous conjecture and its separately discussed heterogeneous version; the indexed answer and targeted searches on 2026-12-04 show the heterogeneous Case 2 and ordinary-sum literature, not these two rank-two statements. This is scoped search evidence only, not a definitive novelty finding. Single-relation joint concavity is Agent51's result, and the rank-two geometry is Agent13's. The new row-budget and fair-point estimates are a Director companion, not an independent persistent B signature or additional original count.

The actual unresolved frontier is global rank-two concavity when either common sign type has size <=2 and the three-group swap case away from the fair point. The proof here uses disjoint cylinders, not arbitrary doubleton fibres or rank-four examples; the known heterogeneous counterexamples are unchanged. Candidate Case 2 still needs independent B and the final source-scope/priority gate.
