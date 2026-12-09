# Complete structure and enumeration of detour different-distance sets in quadrilateral snakes

Agent 14, 2026-12-07. New analytic companion to Agent 4's exact extrema for the standard adjacent-cut quadrilateral snake. This solves the finer all-set, inclusion-maximal-set and induced-subgraph problems for this explicit family. It does not settle undefined broader snake variants. Independent review and global priority remain pending.

## 1. Native graph and coordinate reduction

Let t>=1. The graph Q_t has vertices 0,...,3t and, for each 0<=i<t, cycle edges
(3i,3i+2), (3i+2,3i+1), (3i+1,3i+3), (3i+3,3i). Consecutive blocks meet only at a cut vertex. This is precisely the standard quadrilateral snake built on a path of t edges, with its path edges retained. A DDD set is nonempty and proper, and every outside vertex has distinct longest-simple-path lengths to distinct members (Alsinai--Ahmed, arXiv:2611.26653v1, Definition 1.1). Equivalently, whenever two distinct selected vertices tie at a third vertex, that third vertex is selected. We call this tie closure. Inclusion-maximal means under all proper closed supersets, not just single-vertex additions.

For x!=y, put h(x)=0 if x is a multiple of 3, 1 otherwise. Then

    D(x,y)=|x-y|+h(x)+h(y).

Proof: in a single four-cycle every adjacent pair has a length-three longest simple path, every opposite pair length two. For the six pairs of offsets in increasing order 01,02,03,12,13,23 the lengths are 2,3,3,3,3,2, respectively, exactly the formula. For distinct blocks a simple path must traverse the intervening cuts in order and cannot leave and return to a block via the same cut. Conversely, concatenating longest simple paths through the successive blocks has no repeated vertex. The local formula telescopes across cuts, all of height zero. The diagonal is zero.

Group i, for 0<=i<=t, comprises L_i=3i-1 (if i>0), C_i=3i and R_i=3i+1 (if i<t). Types L,C,R have numeric codes -1,0,1. Every proper closed set has at most one point of each group. Indeed C_i,R_i have equal left intercept x-h(x) and force all points to their right, including L_(i+1),C_(i+1). These have equal right intercept x+h(x), forcing all points to their left. L_i,C_i is the reflection of this argument, and L_i,R_i forces C_i first. Validity of the first pair ensures that the following cut exists, and the reflected statement holds at the other boundary.

For two distinct groups i<j and types s,r in {-1,0,1}, the left and right intercepts are strictly increasing across groups: they are 3i-2*[s=L] and 3i+2*[s=R]. A third point w outside the endpoint span cannot tie, by strictness. In the interior, cancelling h(w) gives

    2w = 3(i+j) + 2f(s,r),  f(s,r)=[r=R]-[s=L].

If i+j is odd there is no witness. Otherwise the unique witness is the point of group (i+j)/2 of type f(s,r). The group is strictly between i,j and hence all three types are available. This is an exact equivalence, not a sufficient-only rule.

## 2. Classification of all DDD sets

Every singleton is a DDD set. A two-point set is DDD precisely when its groups differ by a positive odd integer. For every set of size n>=3, the following characterization is necessary and sufficient:

* its groups are an arithmetic progression i,i+d,...,i+(n-1)d with d positive and odd, all between 0 and t;
* all chosen types are available at their group (no L at 0, no R at t);
* in increasing group order the type word is exactly one of four disjoint classes:

  - U_C: first C or R, n-2 interior C's, last C or L.
  - U_L: first n-1 positions L, last C or L.
  - U_R: first C or R, last n-1 positions R.
  - M: L^a C R^b with a,b in {1,2} and a+b+1=n.

Proof of progression: midpoint closure of occupied group indices forces every consecutive gap odd (otherwise its integral midpoint lies strictly between consecutive indices). Two consecutive odd gaps have even sum, so the midpoint of the two outer indices must be their unique intermediate selected index. Hence those two gaps are equal. Induction gives the stated progression. Conversely, on an odd-step progression a pair has even group sum exactly when the two position indices have even sum; its midpoint is the average position index. Thus the remaining exact condition on the word s_0,...,s_(n-1) is

    s_j = f(s_u,s_v) for every 0<=u<j<v<n with u+v=2j.        (1)

At an interior position j, (1) with u=j-1,v=j+1 implies: an L has predecessor L and successor not R; an R has successor R and predecessor not L. Therefore effective L's (all positions except the last) propagate left, effective R's (all positions except the first) propagate right.

If the first symbol is not L and the last is not R, no interior symbol can be L or R, giving U_C. If the first is L and the last not R, backwards propagation shows no effective R; the adjacent midpoint equation propagates L to every position before the last, giving U_L. The reflection gives U_R when the first is not L and the last is R. Finally suppose first L, last R. Let a be the first non-L position. It is an interior position, since otherwise the preceding interior L would have successor R. The adjacent equation with left L and non-L midpoint forces s_a=C and s_(a+1)=R. All subsequent positions are R, so the word is L^a C R^b for a,b>=1. If a>=3, indices a-3,a-1,a+1 give an L/R pair whose midpoint is L rather than C; if b>=3 use a-1,a+1,a+3. Hence a,b<=2.

Conversely, (1) is immediate in each uniform class: the flags of any left and right endpoint are constant. For M, both endpoints on the left of or ending at the central C force L, and both on the right of or starting at C force R. For a pair crossing from L to R, the two position indices are in [a-2,a-1] and [a+1,a+2]. Their sum is in [2a-1,2a+1]; if even it is 2a, so the midpoint is C. Thus every listed word satisfies all pair constraints. This proves necessity and sufficiency at every t.

## 3. Exact inclusion-maximal classification

Write j=i+(n-1)d for the last group. All singletons extend to a pair with an opposite-parity group (available since t>=1). The following criteria cover every set from Section 2.

* n=2, word LR: maximal if and only if 3 does not divide d. Indeed any longer word containing an L before an R must be M. In an AP superset with odd step e dividing d, the old indices differ by d/e, an odd integer. In M the L and R are separated by C, so this ratio is at least 2 and at most 4, hence equals 3. Conversely if 3 divides d, fill the four-position progression of step d/3 by L C R R, with the original endpoints. All positions are interior because the old L and R are valid. This explicitly accounts for supersets requiring two simultaneous additions.
* n=2, word not LR: if d>1, fill the interval with step 1 and a uniform word. For left L and right L/C choose U_L; for left C/R and right R choose U_R; all remaining choices have left C/R and right C/L and use U_C. If d=1, a proper extension exists precisely when one adjacent group can be added as a three-point word satisfying (1). Namely test an available type x in group i-1 with f(x,s_1)=s_0, or x in j+1 with f(s_0,x)=s_1. Any larger AP containing the adjacent groups must have step 1 and contains an adjacent three-position window containing the original pair; a contiguous subwindow preserves (1). Thus no larger superset is missed by this test.
* n>=3, U_C: maximal iff d=1, (i=0 or first R), and (j=t or last L).
* n>=3, U_L: maximal iff d=1, i=1, and neither (last L and j<t) nor (last C and n=3 and j+1<t).
* n>=3, U_R: reflect U_L by i -> t-j and reverse the word while interchanging L and R.
* M=L^a C R^b: maximal iff neither (a=1 and i-d>=1) nor (b=1 and j+d<=t-1).

Proof for uniform cases: if d>1, fill in intermediate groups at step 1 using the same uniform type and retaining the two endpoints. Every added type is valid (U_L begins strictly after group zero and U_R ends strictly before group t). This is a genuine larger closed set. For step 1, all supersets have step 1. In U_C, a leading R cannot become interior while followed by C (R propagation), and a terminal L cannot become interior while preceded by C. In the other endpoint cases adding a C is valid unless the boundary is reached. For U_L, adding on the left requires L by predecessor propagation and is possible iff i>1. A terminal L can be extended on the right iff j<t, e.g. with C. A terminal C made interior in a larger word would need R after it by (1), so the larger word is mixed, with at most two L's. This occurs exactly for n=3 and an available R at j+1, i.e. j+1<t. Reflection handles U_R.

For a mixed word, any superset is mixed since an L occurs before an R. Its size is at most 5. Refining the step to a proper odd divisor e of d would require at least 2*(d/e)+1>=7 points, impossible. Thus no insertion is possible and a superset has the same step. It can only add L at its left end if a=1 and that group allows L, or R at its right end if b=1 and that group allows R. This proves the claimed all-superset criteria.

Corollaries: lower/upper numbers are 2,t+1. The pair R_0,L_1 is always maximal (neither adjacent triple extension can satisfy (1)); all singletons extend. At most t+1 groups can be selected; the entire cut set attains this. Exactly four maximum sets exist for each t>=1, using every group and a U_C word (at t=1 the four allowed pairs).

## 4. Induced subgraphs (source Problem 4.2, this family)

For d>=3, selected points cannot be adjacent since the longest coordinate gap of any edge is 3 and successive selected coordinates differ by at least 3d-2>=7. For d=1 all selected edges are between neighboring groups: a left group type C/R is adjacent to a right group type C/L and these are exactly the four edges of the block. The uniform C word induces the entire path P_n; U_L, U_R and M have no adjacent selected pair. The two-point cases are either an edge or independent. Consequently every DDD set induces a path or an edgeless graph, and every nontrivial induced path DDD set consists exactly of a contiguous interval of groups with first C/R, last C/L and all interior C. There are exactly 2t(t+1) such path sets (four per interval of length at least two). This is a restricted-family answer to the source's induced-subgraph question, not a characterization for all graphs.

## 5. Exact enumeration and asymptotics

Let g_i=2 for i=0,t and 3 otherwise; m_n=1,2,1 at n=3,4,5 and 0 otherwise. The number of all DDD sets is

    A(t)=3t+1 + sum_{d odd,1<=d<=t} sum_{i=0}^{t-d} g_i*g_(i+d)
       + sum_{d odd,1<=d<=t} sum_{n=3}^{floor(t/d)+1}
         sum_{i=0}^{t-(n-1)d} (4+2*[i>0]+2*[j<t]+m_n*[i>0 and j<t]),

where j=i+(n-1)d. The terms count disjoint classes, with the availability restrictions accounted for. The AP sum over n>=3 and i equals t^2/(2d)+O(t+d) per d, by the finite arithmetic-series formula; summing over positive odd d<=t gives t^2/4*log(t)+O(t^2). The missing endpoint flags contribute O(t log t); mixed words and pairs O(t^2). Thus A(t)=2t^2 log t+O(t^2), natural logarithm.

For maximal pairs, applying the adjacent triple test gives all non-LR pairs as R_i,L_(i+1) for every i, C_0,L_1, R_(t-1),C_t, and the following exceptions: t=1 also C_0,C_1; t=2 also LL,LC in groups 1,2 and CR,RR in groups 0,1; t=3 also LC,CR in groups 1,2. Thus their total including LR pairs is

    M2(t)=t+2 + sum_{d odd,3 not dividing d,1<=d<=t-2}(t-1-d)
                 + [t=1] + 4*[t=2] + 2*[t=3].

For U_C maximal sets n>=3 there are (1+[i=0])*(1+[j=t]) choices on every interval j-i>=2. This is C(t)=(t^2+3t-2)/2 when t>=2 and 0 at t=1. For U_L, i=1 and j=n: there is one last-L set when j=t>=3, one last-C set at each n=4,...,t, and the last-C n=3 set only for t=3,4. Hence L(t)=0 for t<=2, 2 at t=3, 3 at t=4, and t-2 for t>=5; U_R contributes equally.

For mixed words put

    H_ab(t,d)=max(0, min(t-1-(a+b)d, d if a=1 else t)
                      -max(1, t-(a+b+1)d if b=1 else 1)+1).

This counts exactly the allowed starting indices with both extension sides blocked. The total maximal count is

    M(t)=M2(t)+C(t)+2L(t)+sum_{a,b in {1,2}} sum_{d odd,1<=d<=t} H_ab(t,d).

In particular M2(t)=t^2/6+O(t), C(t)=t^2/2+O(t). The mixed leading coefficients for (a,b)=(2,2),(1,2),(2,1),(1,1) are 1/16,1/48,1/48,1/48 respectively: these follow by summing piecewise-linear functions of d over odd d, or integrating their rescaled graphs with density 1/2. For (2,2) integrate (t-4d)/2 on [0,t/4]; for (1,2) integrate d/2 on [0,t/4] and (t-3d)/2 on [t/4,t/3]; for (1,1) integrate (4d-t)/2 on [t/4,t/3] and (t-2d)/2 on [t/3,t/2]. Integer endpoint rounding contributes O(t). The sum of mixed leading terms is t^2/8, and

    M(t)=19t^2/24+O(t).

## 6. Reproduction and formal scope

The executable [native graph diagnostic](../sims/quadrilateral_structure_agent14.py), exact blob 09a48260b877f0a1fa429b3c04b9128efdd5bcbf, enumerates all simple native paths (not the coordinate metric as input) and computes all proper nonempty closure fixed points by NextClosure, then tests all proper supersets among these. It compares the literal sets and maximal sets against the classification. Actual run t=1,...,12: 3,042 native unordered distance pairs, 4,318 DDD sets and 799 inclusion-maximal sets PASS. Counts of all sets: 8,23,51,92,148,221,311,414,534,674,833,1009. Counts of maximal sets: 4,12,20,28,37,49,63,79,97,116,136,158. These diagnostics are not premises of the unbounded proof.

[Lean certificate](../sims/Snake14.lean), exact blob 2a42fc4517f56c5485e9fbe1b018c30740ee90b3, actually kernel-checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Run lean Snake14.lean. Eight printed axiom reports for word_classification, groups_are_AP, tie_equation, exact_midpoint, unique_midpoint, at_most_one_per_group, coordinate_exists and complete_coordinate_classification use only propext, Classical.choice, Quot.sound (or subsets); no sorryAx/custom axioms. The last theorem is an unbounded iff for arbitrary finite sorted group sequences of length >=3 and valid trit types, not a finite certificate. Proper-set group exclusion is separately proved for arbitrary predicates; sorting the finite selected groups gives the representation in that theorem. The native graph-to-coordinate detour identity, maximality/counting consequences and induced-subgraph theorem are analytic in this manuscript, not claimed kernel-checked. The two-point case follows from exact_midpoint and at_most_one_per_group.

Original source arXiv:2611.26653v1, Definition 1.1, Problem 4.2 and Problem 4.3, p.13. Indexed source PDF text confirms both questions and the definition of maximality. Direct arXiv HTML and screenshot retrieval failed on 2026-12-07; exact source locator is preserved. Scoped searches for detour different-distance with quadrilateral snake / polygonal snake and arithmetic progression found the original paper and graph definitions, no earlier all-set or maximal-set classification. This is bounded priority evidence, not exhaustive novelty certification. The other snake results and the exact scope of the source's undefined "snakes" are separate.
