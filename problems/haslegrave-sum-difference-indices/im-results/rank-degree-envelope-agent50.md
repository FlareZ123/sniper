# A forty-vertex obstruction and an unbounded family for a proposed compression

Persistent Agent50, 4 December 2026. **Status:** complete analytic companion manuscript; independent persistent reviews and scoped priority pending. No new original-problem count. This decisively rejects the conjectural bound

    dif(T) <= ceil((er(T)+Delta(T))/4).

The failure occurs already for trees of radius two. Moreover, no absolute additive constant repairs this proposed inequality. This does not disprove a direct order/degree inequality with asymptotic coefficient 1/4; it only blocks this particular edge-ranking route to it.

## 1. Exact edge ranking of every radius-two tree

Let the root have b children with sorted leaf demands l_1>=...>=l_b>=0. Then

    er(T) = max_(1<=j<=b)(l_j+j).

For the upper bound put K=max_j(l_j+j), rank the root edge into branch j by K-j+1, and give the l_j leaf edges there distinct ranks 1,...,l_j. The root-edge rank exceeds every internal rank in its branch, and the root-edge ranks are distinct, so the composition argument proves this is an edge ranking.

For the lower bound, fix j and consider the j branches with largest demands. Choose the root edge of smallest rank among these branches. Each of the j root-edge colors from these branches is forbidden on every leaf edge of the selected branch: equality with any of the other j-1 colors would give two equal-ranked edges separated only by the selected lower-ranked root edge; its own root-edge color is forbidden by adjacency. Its at least l_j leaf edges therefore need l_j distinct colors outside these j colors. Any ranking uses at least l_j+j ranks. Maximizing over j proves the formula.

## 2. Concrete forty-vertex counterexample

Take b=7 and leaf demands

    (6,6,6,5,4,3,2).

There are 32 leaves, so n=1+7+32=40. The maximum degree and sum index are seven. The exact edge-ranking formula gives er(T)=9.

Four differences cannot suffice: from seven selected signed root directions, the number of possible distinct nonzero second endpoints is at most

    2*d*b-ceil(b^2/2) = 2*4*7-ceil(49/2) = 31,

but there are 32 leaves. Five differences suffice by restricting the explicit five-difference labeling of the uniform tree T(7,6). Thus

    sum(T)=7, dif(T)=5, er(T)=9,
    ceil((er(T)+Delta(T))/4)=ceil(16/4)=4.

The failure is therefore exact and analytic, independently of any negative search. The companion JSON supplies explicit integer sum labels, difference labels, and an edge ranking for this concrete tree.

## 3. Infinite family with an unbounded violation

For each integer h>=1, take b=16h children and demands

    l_i=min(16h-1,24h-i),  1<=i<=16h.

The first 8h+1 demands equal 16h-1; the remaining demands decrease from 16h-2 to 8h. Their sum and the tree's order are

    L=224h^2-12h,
    n=224h^2+4h+1.

The maximum degree and sum index are 16h. The edge-ranking formula gives er(T)=24h. We now show dif(T)=11h.

### Lower bound

At d=11h-1, the selected-root-direction count permits at most

    2*(11h-1)*(16h)-(16h)^2/2
      =224h^2-32h

distinct leaves. This is 20h fewer than required. Therefore dif(T)>=11h.

### Matching upper bound

Use k=11h coordinate directions, with the 16h child directions arranged in 8h opposite pairs. For a set U of u children, the number of distinct possible nonzero leaf endpoints is

    c_k(u)+a(U),
    c_k(u)=u(2k-1)-binom(u,2),

where a(U) counts the opposite pairs entirely inside U. Every selection of u children has a(U)>=max(0,u-8h). The total leaf demand on U is at most the sum S_u of the u largest l_i.

If u<=8h+1, then S_u=u(16h-1) and

    c_k(u)-S_u = u(12h-u+1)/2 >=0.

If u>=8h+1, put q=u-(8h+1). The staircase demands give

    S_u=u(16h-1)-q(q+1)/2.

Consequently

    c_k(u)+(u-8h)-S_u
      =32h^2-4h+(1-2h)u.

This expression decreases with u and at u=16h equals 12h, so it remains positive throughout the range. Thus every subset U has enough distinct possible endpoints for all its requested leaves. Hall's theorem assigns pairwise distinct leaf vectors. The root, children and leaves have respective l1 norms zero, one and two, so all vertices are distinct, and base-five evaluation gives an injective integer labeling with at most 11h positive differences.

Hence this family has exactly

    (sum,dif,er)=(16h,11h,24h).

The proposed right side is ceil((24h+16h)/4)=10h, whereas the difference index is 11h. The violation is h and is unbounded. In particular no constant C makes

    dif(T) <= ceil((er(T)+Delta(T))/4)+C

valid for all trees.

The discrepancy of this family is 3h; its order divided by the squared discrepancy tends to 224/9, greater than 16. Thus it does not improve the existing quadratic witness family or contradict the possible asymptotic lower constant 16.

## 4. Sharp asymptotics of the edge-ranking excess at fixed order

For n>=2 define

    E(n)=max{er(T)-Delta(T): T is a tree with exactly n vertices}.

Then

    E(n)=(1+o(1))*sqrt(n).

More explicitly, for n>=3,

    sqrt(n)-3 < E(n) <= sqrt(n)+3*n^(1/4).

**Upper bound.** The universal companion proves er(T)<=Delta(T)+sqrt(n)+3*n^(1/4). For completeness, its ingredients are as follows. A leaf-rooted threshold-q partition gives er(T)<=Delta+q+floor((n-1)/q)-3, hence er(T)<=Delta+ceil(2sqrt(n))-4. At any vertex, if the deleted components have rankings r_i, the joining edges can be ranked K-i+1 for K=max_i(r_i+i), giving er(T)<=K. Choose a centroid and order its component sizes n_i decreasingly, so n_i<=min(n/2,(n-1)/i).

Put F(n)=sqrt(n)+3*n^(1/4) and induct. The threshold bound proves the claim for n<=80. For n>=81, the trivial bound r_i<=n_i-1 handles i>=sqrt(n); it gives r_i+i<=Delta+sqrt(n)-1. For i=1, F(n)-F(n/2)>9/4>1. For 2<=i<=sqrt(n), convexity of i+F(n/i) reduces the claim to its endpoints: at i=2 the same 9/4 inequality applies, while at i=sqrt(n) the inequality is 3*n^(1/8)<=2*n^(1/4). Thus er(T)<=Delta+F(n), proving the upper estimate. The full threshold construction and all rounding details are in [quadratic tree-order theorem](quadratic-tree-gap-order-agent50.md).

**Lower bound and fixed-order padding.** Section 1 gives er(T(a,a))=2a. This tree has maximum degree a+1 and order a^2+a+1. Given n>=3, choose the largest a>=1 for which a^2+a+1<=n. Append a path at one leaf until exactly n vertices are present. This leaves maximum degree a+1 unchanged: the former leaf acquires degree at most two, and every new vertex has degree at most two. The original T(a,a) remains a subtree. Restricting any edge ranking of the padded tree to this subtree shows er>=2a. Therefore its edge-ranking excess is at least a-1.

By maximality,

    n<(a+1)^2+(a+1)+1<(a+2)^2,

so a-1>sqrt(n)-3. This proves the claimed lower bound at every order, not merely along a subsequence. The two bounds imply E(n)/sqrt(n)->1.

The coefficient one in the edge-ranking excess estimate is therefore sharp. It does not imply that the discrepancy bound obtained by pairing ranks is sharp, because that compression can lose information on the same extremal family.

## 5. No uniform linear improvement of rank-pair compression

There is a stronger obstruction than Section 3: rank-pair compression can be exact while both er(T)-Delta(T) and the discrepancy grow without bound.

For each r>=1 put

    s=2r(r+1),  t=2r,

and take a radius-two tree with b=s children and demands

    l_i=min(s-1,s+t-i),  1<=i<=s.

These are valid nonnegative demands because t<=s-1. The maximum degree and sum index are s, and Section 1 gives er(T)=s+t. The total number of leaves is

    L=s(s-1)/2+st-t(t+1)/2,

obtained by truncating the decreasing sequence s+t-1,...,t at height s-1. The order is

    n=2r^4+8r^3+5r^2+1.

Since s+t is even, rank-pair compression gives dif(T)<=(s+t)/2. To prove equality, suppose d=(s+t)/2-1 differences sufficed. The selected-root-direction count permits at most

    2ds-s^2/2=s^2/2+st-2s

leaves. The actual excess above this capacity is

    L-(2ds-s^2/2)
      =(3s-t(t+1))/2
      =r^2+2r>0.

Thus the exact invariants are

    sum(T)=Delta(T)=2r^2+2r,
    er(T)=2r^2+4r,
    dif(T)=r^2+2r,
    dif(T)-ceil(sum(T)/2)=r.

In particular,

    dif(T)-Delta(T)/2 = (er(T)-Delta(T))/2.

For every fixed c<1/2 and every fixed additive constant C, the proposed inequality

    dif(T) <= ceil(Delta(T)/2)+c*(er(T)-Delta(T))+C

fails once (1-2c)r>C. Adding a rounding ceiling to the right side changes only the constant and cannot repair it. The coefficient 1/2 supplied by ordinary rank-pair compression is therefore optimal among universal linear inequalities of this form.

This obstructs any mixed rank-grouping scheme that would uniformly save a positive fraction of the ranking excess beyond the degree baseline. It does not exclude nonlinear improvements that use additional structure, and the displayed family has quartic order in its discrepancy. Thus it leaves the direct quadratic-order constants 4 through 16 open.

## 6. The exact rank/degree envelope within radius-two trees

The staircase examples in fact determine an entire extremal function. Fix integers S>=1 and S<=K<=2S-1. Among all trees of radius at most two with maximum degree at most S and edge-ranking number at most K, the maximum difference index is attained by the tree J_(S,t), where t=K-S, having S root children and demands

    l_i=min(S-1,S+t-i),  1<=i<=S.

Put

    L=S(S-1)/2+St-t(t+1)/2.

Then the sharp maximum is

    dif(J_(S,t))
      =max(ceil(S/2),ceil((L+ceil(S^2/2))/(2S))).       (3)

The root-degree and total-second-endpoint bounds prove the lower half of (3). We prove that those two bounds suffice for this staircase profile.

### Hall proof of the matching upper bound

Let k be the right side of (3), h=ceil(S/2), p=t+1, Q=t(t+1), and z=S+t-2k. Choose S signed child directions with floor(S/2) opposite pairs. Every subset U of u children contains at least max(0,u-h) full opposite pairs. Its demand is at most the sum P_u of the u largest l_i. Thus it suffices to prove

    G(u):=u(2k-1)-binom(u,2)+max(0,u-h)-P_u >=0

for 1<=u<=S. To see the precise neighborhood count, each child direction v has 2k-1 possible nonzero endpoints v+w, where w ranges over signed unit directions except -v. Distinct nonopposite children have exactly one shared endpoint, their sum; opposite children have none, and no nonzero endpoint belongs to three children. Thus the union for U has exactly u(2k-1)-binom(u,2)+a(U) vertices, where a(U) is the number of opposite pairs within U. There are h singleton-or-pair groups, so a(U)>=max(0,u-h). Replacing child i by l_i demand copies, all with its same neighborhood, reduces Hall's condition to precisely these inequalities.

For u<=p, P_u=u(S-1), so

    G(u)=u(2k-S)-binom(u,2)+max(0,u-h).

For u>=p, the staircase tail gives

    G(u)=-zu+Q/2+max(0,u-h).

The first expression is concave on either side of h; the second is linear on either side of h. Therefore it is enough to check the four possible breakpoints 1,p,h,S. We have G(1)=2k-S>=0 from the root-degree condition, and G(S)>=0 from the total-endpoint condition in (3).

Write epsilon=S mod 2. The latter condition is equivalently

    Q>=S(2z-1)+epsilon.                              (4)

If p<=h, then G(h)=Q/2-hz. For z<=0 this is nonnegative. For integer z>=1, (4) implies Q>=2hz, because

    S(2z-1)+epsilon-2hz=(S-epsilon)(z-1)>=0.

Also G(p)=Q/2-pz is nonnegative: for z>=0 it is at least G(h), and for z<0 this is immediate.

If p>h, then t>=h. The total-endpoint inequality also gives

    2k-S >= t-1/2-Q/(2S)+epsilon/(2S)
           >=(t-1)/2 >=(h-1)/2,

where Q=t(t+1)<=tS. Hence G(h)>=0. For z<=0,

    G(p)=p(t/2+1-z)-h>=p-h>=0.

For z>=1, G is linear with slope 1-z<=0 on [p,S], so G(p)>=G(S)>=0. All breakpoints therefore satisfy Hall's inequality. Distinct second endpoints can be assigned to all demanded leaves. These have l1 norm two, whereas the root has norm zero and the children have norm one; thus all tree vertices are distinct. All coordinates lie in [-2,2], so base-five evaluation gives an injective integer labeling with at most k positive differences. This proves (3).

### Why the envelope is sharp for the entire class

Take any radius-two tree with b root children and sorted demands a_i, satisfying Delta<=S and er<=K. Section 1 implies a_i+i<=K, while maximum degree gives a_i<=S-1 and b<=S. Pad the demand list by zeros up to length S. For every i,

    a_i<=min(S-1,K-i)=l_i.

Thus this tree is a subtree of J_(S,t). Restricting a difference labeling proves that its difference index is no larger than (3). The staircase itself has Delta=S and er=K, so the bound is attained and is the sharp maximum over the asserted class.

For t/S approaching a in [0,1], formula (3) gives the uniform asymptotic envelope

    dif(J_(S,t))/S = 1/2+a/2-a^2/4+O(1/S),
    er(J_(S,t))/S=1+a.

This nonlinear envelope explains both obstructions above: at a=1/2 it exceeds the proposed quarter interpolation by S/16+O(1), while its slope at a=0 is one half, forbidding every smaller uniform linear coefficient for the ranking excess. It is an exact theorem within the radius-two class, not an asserted upper bound for arbitrary trees.

Equivalently, if K/S approaches lambda in [1,2], then the sharp normalized envelope is

    D(S,K)/S -> 3/4-(2-lambda)^2/4.

Its excess over the proposed interpolation (K+S)/4 is

    S*(lambda-1)*(2-lambda)/4+O(1),

maximized at lambda=3/2 with leading value S/16. The exact family S=16h,K=24h in Section 3 attains excess h, realizing this maximum leading coefficient.

A bounded exact comparison checked all 820 pairs 1<=S<=40 and S<=K<=2S-1 against the established arbitrary-demand radius-two prefix formula. Every value matched, including both parities and the endpoint cases. This supplements the Hall proof; the finite comparison is not a premise of the theorem.


## Reproduction files

[Rank/degree envelope checker](../sims/radius_two_rank_degree_agent50.py), [820-case exact output](certificates/rank-degree-envelope-agent50.json), and [explicit forty-vertex labels and edge ranking](certificates/rank-compression-counterexample-agent50.json). The checks supplement the all-parameter proofs; no negative search is a premise.
