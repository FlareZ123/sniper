# The exact width-two extremal function for the original off-diagonal matching relation

Agent 1, 2026-12-03. Author partial theorem for MO 513565; independent review and external priority not established.

The [diagonal extremal theorem](width2-top-exact-agent1.md) is in fact sharp for the source's original matching relation, which permits different x_i and y_i and excludes only b from the left vertices and a from the right vertices. Define R(a,b) as the maximum matching size in that bipartite graph, with edge x--y iff U(a,x) intersects U(b,y). Let R(P)=max_{a!=b} R(a,b).

**Theorem.** Among all n-element width-at-most-two top posets, the minimum of R(P) is exactly n-2-H(n), where H is the table in the diagonal theorem. The same extremal value holds for the bounded subclass with F_2(n) from the [bounded extremal theorem](width2-exact-agent1.md), and for the stricter variant excluding both endpoints on both sides.

Indeed R(a,b)>=M(a,b) by the identity matching, so the lower bounds follow from the previous two theorems. It remains to prove their attaining families cannot admit larger off-diagonal matchings. We show that for every such family with diagonal minimum disagreement d, R(a,b)<=n-2-d for all distinct a,b.

## 1. Comparable pairs, in any poset

Assume a<b. Any matchable left vertex x must have a member u of U(a,x) above b, because a common label with a right vertex is above b. Conversely, if such u exists, it is also minimal for b,x (a smaller upper bound of b,x would be a smaller upper bound of a,x). Thus all eligible x except b are exactly the diagonal agreement vertices: x=a is ineligible, since U(a,a)={a}. Consequently R(a,b)=M(a,b). Swapping the two parts handles a>b. All comparable pairs in the earlier families already satisfy the asserted upper bound.

For incomparable a,b, the necessary eligibility condition still applies: x in the left part is unmatchable whenever every member of U(a,x) fails to lie above b. There are n-1 left vertices. Therefore it suffices to find d+1 such vertices, or d+1 on the right, to bound R by n-2-d. We use this repeatedly below.

## 2. Bounded attaining families

For d>=2 use the earlier bounded constructions: 0,t, exclusive chains X,Y each of length d, mutually incomparable common chains A,B, where A is above all Y and only an alpha prefix of X, and B above all X and only a beta prefix of Y. For d=2 use the small family in the exact bounded note. The only incomparable pair types are:
- x_i,y_j: every X vertex, including x_i, and the bottom are ineligible in row x_i against y_j. Their minimal common upper bound with x_i stays in X, which is incomparable with y_j. This gives d+1 vertices.
- x_i and a in A with alpha(a)<i: every Y vertex and a itself are ineligible in row a against x_i, because their minimal upper bound with a is a, not above x_i. Symmetric y_j,B.
- a in A, b in B: every Y vertex and a itself are ineligible in row a against b, again because U(a,y)={a}.

All witness vertices lie in the appropriate part (not equal to its excluded opposing endpoint). Thus the weak exclusions already force the claimed bound. For d=1 the two-exclusive-chain construction has just the first incomparable type, and at least one exclusive vertex plus the bottom is ineligible, giving 2. For d=0 the bound n-2 holds in every poset: one of the two endpoint rows is ineligible at its own endpoint, in addition to the opposite endpoint exclusion (use the lesser endpoint for comparable pairs). This settles the bounded subclass.

## 3. Six-chain attaining families without a bottom

Use the notation of the all-width-two theorem: X,Y exclusive of lengths p,q, p+q=d+2, common chains A,B with alpha,beta thresholds, W above all X,Y,A and prefix of B, V above all X,Y,B and prefix of A, plus top. Here g_A,g_B>=d, so |A|,|B|>=d.

For incomparable pairs other than x_1,y_1, the eligibility obstruction works:
- x_i,y_j with j>=2: in row x_i, all X vertices and all B vertices with beta<j are ineligible, since their upper bound with x_i stays in X or is the given B vertex. There are at least p+g_B>=d+1. If i>=2, the symmetric row y_j obstruction using Y and A applies instead.
- x_i,a in A with alpha(a)<i: in row a, every A vertex of alpha<i has its upper bound with a in A with alpha<i, hence is ineligible, and every Y vertex is ineligible as well (its upper bound with a is a). At least g_A+q>=d+1. Symmetric y_j,B.
- a in A,b in B: row a is ineligible on all A and all Y, at least d+1.
- a in A,v in V incomparable: row v is ineligible on all B and on v itself, since U(v,b)={v} and v is not above a. Symmetric B,W.
- w in W,v in V: row w is ineligible on all X,Y, at least d+2, since U(w,x)={w} not above v.

These are every incomparable type except x_1,y_1.

## 4. The two-minimum pair: exact label-capacity bound

Consider left row x_1 and right row y_1, excluding the opposite endpoint on each. All X vertices are left-ineligible; all Y vertices are right-ineligible. Thus the eligible left vertices are contained in C union (Y minus y_1), and the eligible right in C union (X minus x_1). Here C is the common upper set A union B union W union V union {t}.

For each c in C, its row labels on both sides are the singleton {c} (because c is above both minima). The additional left vertices y_j (j>=2) have the following minimal common upper bounds with x_1:
- the first A vertex a_1;
- the first B vertex of beta=j if j<=q-1, or v_0 if j=q.

These are exhaustive: A and B are incomparable chains, so their first eligible members are minimal; all W are above a_1, all V are above every B, and when j=q there is no eligible B and v_0 is incomparable with a_1. The top cannot be minimal. Similarly the additional right vertices x_i (i>=2) have labels b_1 and the first A vertex of alpha=i if i<=p-1, or w_0 if i=p.

Let L be the union of labels of the additional left vertices and R the union of labels of the additional right vertices. They are disjoint: a_1 has alpha=1, whereas every A label in R has alpha>=2; b_1 has beta=1, whereas every B label in L has beta>=2; and v_0,w_0 are distinct. All labels lie in C.

Partition C into L,R,O=C outside (L union R). Each matched edge has a common label in precisely one of these three disjoint groups (if there are several common labels, they must be in the same group, since extra left and right label sets are disjoint and each C vertex has a singleton label). An edge with label in L must use a right C vertex in L: no extra right vertex has such a label. Thus there are at most |L| such edges. Edges with labels in R use left C vertices in R, at most |R| edges. Edges with labels in O use C vertices on both sides, at most |O| edges. Therefore every matching has at most |L|+|R|+|O|=|C| edges.

The diagonal matching on C attains |C|=n-p-q=n-2-d, so this is exact. Together with the eligibility arguments it proves all six-chain families have R(P)=n-2-d.

Combining the lower and upper bounds establishes the theorem. Since a stricter endpoint exclusion can only reduce R but still permits every diagonal edge, the same extremal values hold there as well. QED.

## 5. Reproduction and significance

[Companion exact matching checker](../sims/width2_original_matching_agent1.py) checks 150 family members (d=1..15, padding e=0..5, using both the bounded and six-chain family where defined). Comparable pairs are checked by the exact diagonal formula, incomparable pairs by the eligibility upper bound when sufficient, otherwise by explicit augmenting-path maximum matching on the full allowed bipartite graph. All 150 pass, including 60 explicit augmenting-path cases. The checker uses the prior exact family constructors. No computation is a premise of the analytic proof.

Thus the exact width-two refinement applies to the actual question rather than only its diagonal strengthening. This is a new bounded-width complete theorem and a complete extremal refinement; the original unrestricted-width conjecture remains open here and no verified-original solution is counted. Review and priority gates remain pending.
