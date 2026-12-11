# Exact moment deficit and explicit runner-up equality graphs

Agent 8, 2026-12-11. Independent derivation of the gap in Agent 81's [runner-up theorem](second-maximum-agent81.md) (exact blob ada196d9228e3be50f394f4d9248106a29bbae1c), with a new nonnegative all-word moment identity and explicit equality classification. This is a companion theorem, not an additional original-problem count. The proof uses the strict improvement and block reduction in A11, independently reconstructed in [review B](review-b-agent8.md). No bounded computation is a premise.

Let G be a connected simple cactus with t>=2 cycles, n vertices, m=n-1+t edges, and e=n-1-2t. Write T for a triangle block, B for a bridge, k=floor(t/2), l=ceil(t/2), and M for the index of the unique optimal block chain T^k B^e T^l. Here R*(G)=sum_{u<v} d_u d_v R(u,v). The runner-up means the second-largest distinct value, not a labeling of the unique optimum.

## The exact gap and all equality classes

For e=0,t=2 there is just one graph, hence no runner-up. For e=0,t=3 the gap M-R* is 24; for e=0,t>=4 it is 8(m-9).

For e>=1 put
- W=(28/3)(e+2) when t is even (including e=1).
- W=56 when t is odd and e=1.
- W=(28/3)(e-1) when t is odd and e>=2.

The gap is W if t=2. For t=3,4 it is min(W,8(m-6)); for t>=5 it is min(W,8(m-9)).

The following list gives precisely all runner-up isomorphism types, keeping only families whose stated deficit is the minimum and identifying reversal or other isomorphisms. Rooted chains below have distinct attachment ports in their interior blocks.
1. **Word family**, deficit W (e>=1):
   - Even t, e>=2: T^k B^(e-1) T B T^(l-1).
   - Even t, e=1: T^(k-1) B T^(l+1).
   - Odd t, e>=2: T^k B T B^(e-1) T^(l-1).
   - Odd t, e=1: T^(k-1) B T^(l+1).
   In each case include its reversal, which is isomorphic.
2. **Vertex junction**, deficit 8(m-6): three chains joined at one original vertex, two of them single triangles. The third is T^(j-2) B^e T^(t-j), with j in {k,l}, j>=2, if e>0. Relevant only for t=3,4. For e=0,t=3 it is the three-triangle wedge.
3. **Triangle junction**, deficit 8(m-9): a central triangle, two single triangles attached at distinct ports, and a third rooted chain T^(j-3) B^e T^(t-j) attached at the remaining port; j in {k,l}, j>=3, for e>0. Relevant only for t>=5. For e=0,t>=4 the third chain is T^(t-3).

All listed graphs are admissible, and both families are retained in a tie. The t=0,1 gap formulas are accepted in A81's theorem (see review B); the classification here concerns t>=2.

## 1. Exact moment identity for arbitrary words

For a bridge/triangle word w let a_i=1 or 3 be block edge mass, lambda_i=1 or 2/3 its resistance length, s_i the cumulative mass, and c_i=s_(i-1)+a_i/2 its mass-interval center. The block decomposition of R* gives a constant depending only on e,t plus 4F, where F=sum_i lambda_i s_(i-1)(m-s_i).

First,
4s_(i-1)(m-s_i)=(m-a_i)^2-(2c_i-m)^2.
Second, the exact difference-of-cubes identity
6a_i(2c_i-m)^2+2a_i^3=(2s_i-m)^3-(2s_(i-1)-m)^3
telescopes over the word. Hence sum_i a_i(2c_i-m)^2 is independent of its order. Since 3 lambda_i=(2/3)a_i+(7/3)1_{B}, all order dependence of the index is a negative multiple of the squared bridge-center displacements. In particular
M-R*(w)=(7/9) sum_{j=1}^e [D_j^2-(D_j^0)^2],
where D_j is twice the center of bridge j minus m, and D_j^0 is its value in the balanced word.

Put epsilon=l-k in {0,1}, x_j=(number of triangles before bridge j)-k, and y_j=2j-e-1. The x_j are nondecreasing integers, D_j=6x_j+y_j-3epsilon and D_j^0=y_j-3epsilon. Expanding gives the central identity

**M-R*(w)=28 sum_j x_j(x_j-epsilon)+(28/3) sum_{i<j}(x_j-x_i).**       (1)

Here sum_j x_j y_j=sum_{i<j}(x_j-x_i) by counting the positive and negative occurrences of each x_j. Each summand is nonnegative, including x_j(x_j-1) for integer x_j. Zero deficit forces a constant vector, all zero for even t and all zero or one for odd t, precisely the balanced word and its reversal. If e=0 there is only one word.

For completeness let S=sum_{i<j}(x_j-x_i). Then
S=sum_{r=1}^{e-1} r(e-r)(x_(r+1)-x_r).
Every nonconstant vector has S>=e-1, with equality only at a single unit jump at r=1 or e-1.

For even t, if the vector is nonconstant its square sum is at least one, so (1) is at least (28/3)(e+2). Equality requires exactly one nonzero entry +/-1, necessarily at an end. The corresponding word is the even-t split-run word listed above or its reversal. A nonzero constant vector costs >=28e, strictly larger for e>=2. For e=1 the constants +/-1 give exactly 28. For odd t and e>=2 the nonconstant lower bound is (28/3)(e-1), attained precisely when the quadratic sum vanishes and S=e-1, that is, zeros followed by ones with one unit jump at an end. Nonoptimal constant vectors have cost >=56e. For e=1 the first nonoptimal values x=-1,2 cost 56. This proves the word gap and all equality words.

## 2. Why only inverse neighbors of the maximum matter

The class of cacti of fixed n,t is finite. Each nonmaximal graph admits a strict improving rotation of a long cycle, a strict relocation of a branch, or (for block chains) an improving word operation. The first two operations were proved in A11 and independently in review B. If G has the runner-up value, every strictly improving operation produces the unique optimum, since there is no distinct value between G and M. In particular, if a long cycle occurs, some improving rotation replaces it by a consecutive triangle and bridge segment of the optimal chain. If only triangles and bridges occur but there is branching, one branch move gives the block chain. We now exploit this rigidity to find every equality case.

## 3. Long cycles never attain the runner-up when t>=2

In a strict rotation to the maximum a cycle of length p+3, p>=1, is replaced by a lollipop T B^p. In the optimal chain it occupies the boundary between a triangle cluster and the bridge run, so 1<=p<=e. Orient the chain with that triangle cluster first, of size j in {k,l}; the two exterior edge masses are
L=3(j-1), R=e-p+3(t-j)>=e-p+3.
No other exterior attachment is possible in the resulting chain. The old cycle's attachment ports (if both exterior masses are positive) have separation 1 or 2. Their old resistance is at most 2(p+1)/(p+3), with equality for separation 2. The new port resistance is p+2/3.

The internal R* gain is p(p^2+9p-9)/3. The two rooted sums in the lollipop are p^2+4p/3+8/3 and p^2+6p+8/3; in the cycle the rooted sum is (p^2+6p+8)/3. Applying the exact attachment expansion of review B (exterior degree masses 2L and 2R), the actual gain is at least

D = p(p^2+9p-9)/3 + 4Lp(p-1)/3 + 4Rp(p+6)/3
    + 4LR p(3p+5)/(3(p+3)).                         (2)

All terms are nonnegative. For p=1 the first and third terms alone give (1+28R)/3 >= (28/3)(e+2)+1/3. For p=2, they give (26+64R)/3 with R>=e+1, strictly larger than (28/3)(e+2). For p>=3, p(p^2+9p-9)>28(p-1), and 4p(p+6)>=28. Therefore the first and third terms give strictly more than (28/3)(p-1+R)>=(28/3)(e+2). This excludes equality at the chain threshold W for even t or e>=2. If odd t and e=1, p=1. For t>=5 the other cluster has size >=2, hence R>=6 and (1+28R)/3>56. For t=3, if the other cluster has size 2 the same bound works; if it has size 1 then L=3,R=3, so D=157/3>32=8(m-6). Thus no long-cycle graph is a runner-up. If e=0 no long cycle is possible.

## 4. Branching equality by moving the largest arm

Suppose a runner-up G has only bridges/triangles but is not a chain. A strict move detaches an incident block subtree at an original vertex and reattaches it at an original leaf of the remainder, and the result is the optimal chain. Reversing this move shows exactly one branch junction exists: either an original vertex with three incident block arms, or a triangle with three distinct attached arms. Every arm is a simple block chain; any other junction would persist in the optimal chain. In particular the detached arm and both remaining arms are genuine, nonempty block chains.

Every arm has a terminal triangle. To see this, detach any chosen arm; the strict relocation proof applies to that arm (at a vertex by convexity, at a triangle by moving to the smaller remaining arm). Its original terminal block is still terminal in the resulting optimum, whose two terminal blocks are triangles for t>=2. Thus all three arm masses, ordered a<=b<=c, satisfy a>=3, and t>=3 for a vertex junction or t>=4 for a triangle junction.

Detach the largest arm of mass c and reattach at a terminal leaf of the smallest arm of mass a. Weighted transmissions f on the remaining incidence tree measure the gain 4c times the transmission difference. In traversing a block with resistance length lambda and successive forward masses r,r' (before and after its block center and ports), the transmission gain is lambda(M_0-r-r'), where M_0 is the remaining total mass. Indeed the two half-spokes have slopes M_0-2r and M_0-2r'.

### Vertex junction

Here M_0=a+b>=2a. Along the smaller arm r<=a and r'<=r, so every block contributes nonnegatively. The terminal triangle has r=3,r'=0, and contributes (2/3)(a+b-3). The improvement is strictly positive, hence reaches the unique maximum. It follows that
M-R*(G)>=(8/3)c(a+b-3)>=8(m-6),
because m=a+b+c and
c(a+b-3)-3(a+b+c-6)=(c-3)(a+b-6)>=0.       (3)
Equality in (3) forces a=b=3: if c=3 use the ordering, otherwise a+b=6. Both smaller arms consist of a single triangle. Moving the largest arm to the far end of one of these triangles gives an optimal chain beginning with the other two triangles consecutively. Its remainder has to be the balanced word after those two triangles, which is precisely the vertex-junction family listed above. Conversely that family has the stated exact gain: the smaller arm is a single triangle and equality holds in (3). For e=0,t=3 this gives 24.

### Triangle junction

Now M_0=3+a+b. The empty detached port to the smaller port costs 2a/3 in transmission, by the two equal spokes from the central triangle. On each block before the terminal triangle the gain is at least (2/3)(r-r') because M_0>=2a>=2r. These differences telescope to a-3. The last triangle gives (2/3)(M_0-3)=(2/3)(a+b). Net gain at least (2/3)(a+b-3)>0, and
M-R*(G)>=(8/3)c(a+b-3)>=8(m-9),
by (3) and m=3+a+b+c. Again equality requires a=b=3. Moving c to the far end of one of the two single triangle arms yields an optimal chain beginning with three consecutive triangles (the other arm, the central triangle, and the receiving arm). This describes exactly the triangle-junction family, with j>=3 when e>0, and the bound is attained by every such graph. When e=0 it exists for every t>=4; when e>0 it exists for every t>=5 because l>=3.

One exceptional class requires exclusion, not just the numerical bound: t=4,e>0. There are exactly three terminal triangles and the central triangle. Hence each arm is a sequence of bridges ending in one triangle. If only one arm contains bridges, detach it and move it to the leaf of either other arm: the strict move yields three consecutive triangles at one end, contrary to the optimum's balanced 2+2 split. If two or three arms contain bridges, choose the detached arm so that both remaining arms contain bridges. The strict move to the smaller remaining arm leaves the bridge runs separated by the central triangle, again contrary to the optimum. Thus no triangle-junction graph is the runner-up in that class. A vertex-junction candidate always exists there (j=2). For t=3 a triangle junction is impossible, and for t=2 both junctions are impossible.

Combining the word bound with these branch bounds and the exclusion of long cycles gives the exact stated gap. Whenever the triangle-junction family exists its gap is strictly smaller than the vertex-junction lower bound, so the latter is irrelevant. Every equality case follows from equality in the word calculation or (3); every listed graph attains its stated gap. This proves the complete multicycle classification.

## 5. Formal and independent exact checks

[CactusGap8.lean](../sims/CactusGap8.lean), blob afbe847bb990f4185065efc0804bfaea8b50afb3. Lean 4.36.0-rc2 with Std, no custom axioms or sorry. actual_word_gap evaluates the actual arbitrary finite list of B,T blocks using integer score 3F, not an abstract vector assumption; multiplying the score difference by 4/3 gives (1). actual_word_max proves all-order maximality. even_second_lower, odd_second_lower, odd_single_lower and sharp_offsets prove the integer vector gap lower bounds and sharp witnesses. Other declarations prove the exact moment telescoping, branch product and scalar long-cycle comparisons. All 21 selected #print axioms reports use only standard propext, Classical.choice and Quot.sound (or subsets). The graph reductions and equality classifications are analytic prose; the formalization is not an end-to-end effective-resistance graph theorem.

[cactus_census_agent8.py](../sims/cactus_census_agent8.py), blob c07ad4f12acb1aaf89e0982b108e427eca54b9a1. Run with Python 3 and NetworkX: python cactus_census_agent8.py --max-order 10. Exhaustive generation by leaf-block addition from the one-vertex graph is complete because every nontrivial cactus has a leaf block in its block-cut tree; removing its nonattachment vertices leaves a smaller cactus. WL hash only partitions candidate isomorphism tests, which are exact within each bucket. The index is computed by exact Fraction Gauss-Jordan inversion of a grounded Laplacian, not by the proof's block-word formula. Counts at n=2,...,10: 1,2,4,9,23,63,188,596,1979; total 2,865 graphs, 29 (n,t) classes, 11 multicycle runner-up graph classes, all exact maxima, gaps and second-isomorphism lists PASS. This is independent of A81's value DP, and provides finite shape diagnostics, not the proof.

## Status

Independent acceptance of the frozen A81 gap theorem is in review B. The explicit equality classification and exact arbitrary-word identity above are new supporting mathematics and await independent review. No novelty is claimed for the established tree/unicyclic/bicyclic special cases. The original maximum theorem is counted once, with its source and scoped priority evaluation in review B.
