# Fractional cut loads and the one-deficiency completion theorem

Agent 107, 2026-12-10. Characteristic-free analytic companion results for GKS Problem 5.22, with an exact bounded profile computation for deficit six. No unrestricted original-solution count. Independent review and scoped priority pending.

## 1. One-deficiency completion at every complementary degree

Use [A107's complementary-coordinate quotient](two-block-completion-agent107.md), exact blob 7413db73cf2298dfb56849c8eb1e2ffe1acc46dc, Section 3, and [A86's block kernel and nonperfect balanced-or-larger co-bipartite saturation](block-kernel-cobipartite-agent86.md), blob cefa175b014668abdda0e0d9298e280bc44043f8. Suppose G is k-connected, co-bipartite on A,B, p=|A|=k-d, d>=1, n>=2k+1. Choose Y inside a single eligible component of B, X=B minus Y, x=d+s, y=|Y|, t=max(0,k-y)<=s-1, s>=1, p>=t. Write h=p-rank(A,Y), where rank means maximum bipartite matching cardinality.

**Theorem 1. If h<=1 then G is k-saturated over every field.** The h=0 case is the earlier Hall completion theorem. For h=1 let L be the unique minimum A-set attaining maximum Y-Hall deficiency one. The deficient sets are closed under nonempty intersection by supermodularity, and cannot have empty intersection (the empty set has deficiency zero). Hall says deleting a covers A minus {a} in Y exactly when a belongs to L. Expansion gives |N_X(L)|>=d+1. Call those X vertices active: at most s-1 X vertices are inactive.

Add u=s-t>=1 new vertices U to A, with all possible edges incident to U, to form Q on A union U and X. Its sides are cliques of sizes p+u>=s, x=d+s>=s+1. If t>0, G minus Y is t-connected, hence by Konig's theorem has t disjoint A-X crossing edges (both sides at least t); when t=0 take none. Add u universal crossings with distinct unused X vertices. Thus Q has a crossing matching of size s and is s-connected (deleting fewer than s vertices preserves both cliques and at least one crossing edge). A86's balanced-or-larger theorem therefore gives P_s(Q)=P_s(K_{V(Q)}).

We claim all s-matching products of Q are spanned by those whose support meets L. Consider a matching missing L; all vertices of L are unused.
* If it contains a factor internal to A union U, split that factor through any b in L by the triangle identity. Both new edges are actual, both products meet L.
* If it contains a crossing edge a-x with x active, choose b in L adjacent to x and split through b. Again both products are actual and meet L.
* Otherwise all factors touch X, all crossing X endpoints are inactive. If there are ell X-X factors then s+ell X vertices occur; at most s-1 are inactive, so at least ell+1 are active. Some X-X factor x-y has both endpoints active. Choose a universal vertex v in U. If unused, split x-y through v; both terms now have an active crossing endpoint, covered by the preceding case. If used, its edge must be v-z with z inactive, and
  (v-z)(x-y)=(v-x)(z-y)-(v-y)(z-x).
  Both new products are actual matchings containing an active crossing, so the preceding case applies.
This is a finite direct straightening, no recursive assumption about a previously invalid matching.

Set all U variables to zero. Products using a U-U edge vanish; every other product specializes to s factors with at least t disjoint differences and distinct monomials, and retains an L vertex in its old support. Thus each is an actual complementary generator: its support contains a deletion singleton and the remaining A vertices can cross to Y. The specialization of complete P_s is precisely W_{s,t}(K_{A union X}) since each t-difference generator can use distinct dummies for the remaining s-t monomials. Apply the block kernel. QED.

This removes the local rank assumption from [A107's general anchored theorem](anchored-saturation-agent107.md) for arbitrary s when h=1; the earlier h>=t criterion remains useful.

## 2. Fractional Hall bound at a bad-component cut

Keep the co-bipartite setup. A nonempty A-set T is tight if |N_B(T)|=|T|+d. Distinct maximal tight sets T_i are disjoint by submodularity; put c_i=|T_i|, N_i=N_B(T_i). Then |N_i|=d+c_i and sum c_i<=p. A good B pair is one not contained in any N_i. Let X,Y be any cut into unions of good components, so every cross pair is covered by some N_i. Put a_i=|N_i intersect X|, b_i=|N_i intersect Y|. For d>=1 define g_d(0)=0,
```
g_d(a)=1/(d+1-a)  if 1<=a<=d,
g_d(a)=1          if a>d.
f_d(x)=min { sum g_d(a_j) : positive integers a_j sum to x },
f_d(0)=0.
```
In particular 0<=f_d(x)<=1 (one part suffices).

**Theorem 2.** For any such cut,
```
h_Y = p-rank(A,Y) <= p - y f_d(x).
```
In fact for every R subset A,
```
|R|-|N_Y(R)| <= p-y f_d(x)-(1-f_d(x))|N_Y(R)|.
```

Proof: For b_i>0 assign fractional row mass in T_i to its actual Y neighbors, each row mass at most one, so that each vertex of N_i intersect Y receives lambda_i=min(1,c_i/b_i). If b_i>=c_i, this is a fractional Hall flow with total c_i: for any nonempty R subset T_i, expansion gives |N_Y(R)|>=|R|+b_i-c_i, whence (c_i/b_i)|N_Y(R)|>=|R| because (b_i-c_i)(c_i-|R|)>=0. Rational max-flow/min-cut proves feasibility and all columns have equal load, since total capacity equals c_i. If b_i<c_i, the same expansion inequality yields matching deficiency at most c_i-b_i within T_i to Y; a matching of size b_i gives each of those Y vertices load one. If b_i=0 send zero. Rows outside the tight sets send zero. Disjointness guarantees total row mass at most one; write M for total sent mass, M<=p.

Fix v in Y. The X portions of the N_i containing v cover X. Allocate every x in X to one containing block, giving disjoint parts of sizes a'_i<=a_i. For a_i<=d, b_i>=d+1-a_i and c_i/b_i=1-(d-a_i)/b_i>=1/(d+1-a_i). For a_i>d, lambda_i=1. By monotonicity of g_d, the aggregate column load lambda(v) is at least sum g_d(a'_i)>=f_d(x). In particular M>=y f_d(x). For any R, unsent row mass is at most p-M, so mass from R is >=|R|-(p-M), and all goes to N_Y(R). The total load there is <=M-f_d(x)(y-|N_Y(R)|), giving the asserted inequality. Maximize over R by the deficiency version of Hall. This proof includes non-singleton tight blocks, X-only tight blocks, and rows not belonging to any tight block.

**Untruncated cut obstruction.** The same covering argument, using cost c_i/b_i without a cap and not assigning row mass, yields y F_d(x,y)<=p for y>0, where F_d is the integer-partition minimum with part cost 1/(d+1-a) if a<=d and 1+(a-d)/y otherwise. Indeed for a>d, c_i/b_i>=1+(a-d)/y, since b_i<=y. Sum over v in Y: each mixed block contributes c_i exactly, nonmixed blocks can only increase the cost budget. Symmetrically x F_d(y,x)<=p. This and Theorem 2 strictly strengthen the raw cross-pair count for various cuts.

## 3. Deficit six, partial classification and residual reduction

Now d=6, q=|B|>=p+13, p>=1. Every good pair is eligible, by the [complete deficit-five theorem](complete-deficit-five-agent107.md), exact blob 4ca7d202a4db30090d0515f079fc8f9df203f655, since deletion reduces d by one and preserves connectivity (A86 argument).

Theorem 2 gives the exact capped costs f_6(9)=3/4, f_6(10)=5/6, f_6(11)=11/12, f_6(x)=1 for x>=12. These follow from the finite integer-partition recurrence, with 60 times each cost integral; see Lean checks. A cut with both sides >=12 is impossible, since y<=p and x<=p would follow from the fractional bound, and in fact A86's cross-pair bound xy<=12p directly contradicts xy>=12(q-12)>12p. For q>=34, if all components have size <=q-12, no component may exceed 11 (otherwise it and its complement give a forbidden cut); greedily accumulate components until reaching 12, at most 22, leaving >=12. Thus some good component has size >=q-11.

For 14<=q<=33, the following exact finite integer-partition certificate proves that either there are <=2 components or the largest component has size >=q-9 for q<=27 and >=q-10 for 28<=q<=33. The checker enumerates all decreasing positive component-size partitions with max<=q-10 and at least three parts; it replaces p by its upper bound q-13 throughout, which weakens every obstruction. First reject any partition with a union cut x|y violating xy<=12p, yF_6(x,y)<=p, or xF_6(y,x)<=p. All union cuts are obtained by the subset-sum bit mask. Next, for each block of size 6+c and each component profile, its cross-component pair count is at most binom(6+c,2)-sum binom(m_i,2), optimized over 0<=m_i<=component size and sum m_i=6+c. Greedy water-filling of the m_i minimizes the sum: the marginal increment is m_i, nondecreasing. Exact integer knapsack over positive c with total p gives an upper bound even when the real total is smaller (the remainder may be filled by additional hypothetical blocks). Reject if below the total required cross-component pairs. The only surviving profiles with max<q-10 are (8,8,8,1) at q=25 and (9,9,9,1) at q=28. No other profiles survive at q<=27.

Eliminate those two: consider only pairs between the three equal large components. A block with 6+c vertices contributes at most floor((6+c)^2/3)<=16c (for 1<=c<=15, checked exactly; strict for 2<=c<=12). At q=28, 243 required pairs exceed 16*15=240. At q=25, 192=16*12 forces exactly 12 singleton blocks, each with seven vertices in the three large components (only 16 pairs at full seven), leaving no coverage of pairs incident to the fourth component. Contradiction. The [exact checker](../sims/check_deficit6_profiles107.py) checks 51,611 integer partitions, no graph or field rank census.

Use the two-block completion if at most two components. Otherwise take a largest good component Y. If x=q-y<=7, use A86's large-component theorem; if x=8, the two-extra-vertex theorem; if x=9, the three-extra-vertex theorem (p>=5 since xy<=12p and q>=14 imply p>=ceil(45/12)=4, and the p=4,q=14 case violates q>=p+13; for q>=15, p>=ceil(54/12)=5). For x=10 or 11, s=4 or 5 and p>=t+1 by xy<=12p and the lower bounds on q (q>=28 or q>=34 respectively). The untruncated and raw cut bound also exclude x=11 when q=34: 11*23>12*21. Theorem 2 now gives:
* x=10: p<=y-3, h<=floor(y/6-3); h<=1 for y<=29 (q<=39).
* x=11: p<=y-2, h<=floor(y/12-2); h<=1 for y<=47 (q<=58).

By Theorem 1 these cases saturate. In particular **every k-connected nonperfect deficit-six graph with larger clique size q<=39 is k-saturated over every field**. The all-order deficit-six residual, using the earlier anchored theorem for h>=t, has only:
```
x=10, s=4, t=3, h=2, y>=30;
x=11, s=5, t=3 or 4, h=2 or 3, h<t, y>=48.
```
The second h=3 branch needs y>=60. These are necessary residual conditions, not claims that such graphs are nonsaturated or exist at all parameters.

## 4. Minimal crossing graphs and a separate coefficient lemma

**Edge-minimal expansion.** In any inclusion-minimal crossing graph with |N_B(T)|>=|T|+d for all nonempty T subset A, every A vertex has degree d+1. For a fixed a, indispensability of every edge ab provides a tight T_b containing a for which b is unique to a within T_b. Their intersection T_* is nonempty and tight by submodularity, and all neighbors of a are exclusive to a within T_*. If T_* minus {a} were nonempty, its expansion forces |N_B(a)|<=1, contrary to singleton expansion d+1>=2. Thus T_*={a}, proving the degree. This reduction preserves co-bipartite k-connectivity; saturation of the minimal subgraph suffices for the supergraph.

**Independent-support coefficient lemma.** Let M be any matroid on B of rank >=2d whose every circuit has size >=d+1. The products of d disjoint differences with endpoint support independent in M span P_d(K_B). For dependent support S of size 2d choose a circuit C within S. Since |C|>d some factor x-y has both endpoints in C. Choose e outside cl_M(S) (rank S<2d<=rank M). Splitting x-y through e produces terms replacing either x or y by e; removal of either circuit vertex preserves rank, addition of e increases rank. Iterate to rank 2d. Units only, valid every field. Apply to the dual of the A-to-B transversal matroid: its rank q-p>=2d+1, and every d-set is independent by robust Hall. Taking coefficient of the product of all A variables in actual matchings crossing all A and using d B-B pairs therefore surjects onto P_d(K_B). This does not yet handle the lower A-degree coefficients and is not a full saturation proof.

## 5. Evidence and limits

[Lean scalar checks](../sims/DeficitSix107.lean), Lean 4.36.0-rc2: five declarations, standard axioms only, including exact capped cost recurrence and deficiency bounds. Python exact profile certificate above is independently replayable. The graph, fractional-flow, and matching-product arguments are analytic; not fully formalized. Remaining residual h=2,3 at s=4,5 requires new algebra or sharper cut structure. No claim of independent verification or full Problem 5.22 solution.
