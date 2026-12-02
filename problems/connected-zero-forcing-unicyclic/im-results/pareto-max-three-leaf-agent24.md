# Shallow terminal-parent reduction and exact three-leaf maximal frontier

Agent 24, 2026-12-02, issue #1589. Companion to the historical Mukherjee–Ray v1 extrema question. The existing all-p minimal and p=2 maximal frontiers are in [Agent13's minimal theorem](pareto-min-agent13.md) and [two-leaf theorem](pareto-max-two-leaf-agent13.md). This is an analytic all-order theorem for p=3 and a general structural reduction for arbitrary p; independent review and external priority are pending. No new original-problem count.

## Statements

Let G be a simple connected unicyclic graph on n vertices with p>0 leaves. Write F_G(x) for the polynomial in the number of initially white vertices of a connected zero-forcing set. All comparisons are coefficientwise at fixed n,p.

**General shallow reduction.** Every F_G is dominated by that of a graph of the same n,p and same cycle length c in which every cycle attachment consists of direct terminal paths and satellites. A satellite is a single off-cycle vertex adjacent to its cycle root and bearing at least two terminal paths. There are no other off-cycle nonterminal vertices. At every terminal parent (cycle root or satellite), its positive terminal path lengths differ by at most one. There are at most floor(p/2) satellites. This is a bounded topology family at fixed p (not a bounded number of polynomials independent of n). All cycle gaps between occupied roots and total path lengths at distinct terminal parents remain parameters.

**Exact three-leaf frontier.** For n>=6 and each 3<=c<=n-3 let s=n-c, a=floor(s/3), b=floor((s-a)/2), d=s-a-b, so a<=b<=d<=a+1. Define:

* F_c: three paths of lengths a,b,d attached to one cycle root;
* D_c: paths of lengths b,d at one root, length a at its adjacent root;
* S_c: three singleton paths of lengths a,b,d on three consecutive cycle roots, allowing either distinct length at the middle (at most two choices up to reflection).

The maximal polynomial values of ALL unicyclic n-vertex three-leaf graphs are exactly the maximal values among these at most 4(n-5) explicitly computable polynomials. Thus this is a finite linear-size candidate description valid at every order, not an empirical family or a claim that every candidate survives. The coefficientwise comparison step can be implemented in O(n^3) integer coefficient operations after computing the candidates. We classify polynomial values rather than all attaining graph isomorphism types. For n>=10 the surviving templates are exactly the following, with 3<=c<=n-3 throughout:

| Template | Survives iff |
|---|---|
| F_c | c>=ceil((n+6)/4) |
| D_c | c>=ceil((n+7)/4) |
| S_c^0 (shortest middle path) | c>=ceil((n+10)/4), or c=3 |
| S_c^1 (longest middle path, distinct length) | c>=ceil((n+13)/4) and 3 does not divide n-c |

The listed polynomials are distinct and pairwise incomparable. At n=6,7,8,9 the lists are respectively (F3,D3,S3), (F4,D4,S3,S4), (F5,D5,S3,S5), (F5,F6,D6,S3,S5^0,S6). In particular if n=4k+r>=10 (0<=r<=3), the number of maximal polynomials is respectively 11k-16, 11k-13, 11k-10, 11k-8 for r=0,1,2,3. We classify polynomial values rather than all attaining graph isomorphism types.

## 1. Suffix rule and general reduction

Use U_l=1+x+...+x^l for l>=0. By the connected forcing gap criterion (independently reconstructed in [review A](independent-review-and-coefficient-envelope-agent13.md)), the blue cycle portion is either the whole cycle or a connected arc of at least two vertices. Outside the cycle, every vertex with at least two descendant leaves must initially be blue: if omitted then connectivity makes its entire descendant subtree white; on reaching a branching vertex with at least two white children, forcing stalls. This includes mandatory stems upstream of branching. Every remaining off-cycle vertex lies on a terminal path starting at a mandatory off-cycle vertex or a cycle root, with one leaf. Any suffix of such a path may be white, but at a terminal parent at most one entire path may be white. A cycle root with multiple descendant leaves is mandatory. A singleton root may be omitted only if its whole terminal path is white. When a nonempty white cycle gap has length m<=c-2, form its closed linear interval of m+2 vertices including its two blue endpoints. Mark every root with a whole omitted terminal path appearing on this interval (this includes any omitted nonbare singleton root). Forcing succeeds exactly when the marked positions fit into two consecutive positions. Indeed the two advancing cycle fronts stop at the first marked positions seen from the two ends; separated marks leave an unenterable white interval, whereas coincident or consecutive marks leave no such interval. Remaining white terminal paths then clear. Whole-cycle selections have no additional mark restriction.

For each off-cycle mandatory vertex, count the terminal paths starting at it. Flatten the mandatory core of each attachment: retain each parent bearing at least two terminal paths, connect it directly to the original cycle root, and preserve its terminal paths. An off-cycle mandatory parent bearing exactly one terminal path is removed and its vertex becomes an additional vertex on that path, now directly attached to the original cycle root. Every remaining removed mandatory vertex (bearing no terminal path) is assigned to extend any terminal path of the same component. Existing direct paths at the cycle root retain their anchor. The number of vertices, leaves, cycle length, and number of descendant leaves at each root are unchanged. Map old white sets to the same white suffix lengths at the new terminal paths, and the same white cycle gap. Newly transferred single-arm paths are never wholly white in the image because of their additional vertex. Lengthening other paths can only remove an old full-path mark. At each retained terminal parent there are no new entirely omitted paths in the image; cycle-root mandatory status is unchanged. Therefore this is an injection preserving white cardinality, and the suffix rule proves the claimed dominance. If any mandatory vertex was removed, the extension creates at least one new full-cycle white-set choice outside the image, so dominance is strict. The bound on satellites follows from their disjoint groups of at least two leaves.

For a group of q terminal paths of lengths l_i, let A=product U_(l_i-1) be the polynomial for no full path and B=sum_i x^l_i product_(j!=i) U_(l_j-1) that for exactly one full path. The whole attachment factor at this parent is P=A+B. Balancing two lengths a,b with b>=a+2 increases their A-factor by D=x^a U_(b-a-2). Their B-factor changes by -(1-x)D, so their P-factor increases by xD. Including the remaining paths, the total changes in A and P are nonnegative (P increases by xD times the other A-factor plus D times the other B-factor). For an off-cycle parent only P is used. At a cycle parent with >=2 descendant leaves and >=2 direct paths, the global polynomial has form A C0+B C1 with C0>=C1>=0 coefficientwise: removing its mark cannot hurt any admissible gap and does not change mandatory status. Thus write P C1+A(C0-C1). Balancing increases this polynomial, strictly through the whole-cycle contribution. This proves the general reduction, including all leaf counts.

## 2. Three leaves: remove satellites and reduce the two-root cases

After Section 1 there is at most one satellite when p=3. If all leaves are attached in the same cycle component with root r, promote its satellite u to a cycle vertex by inserting it into one of the two cycle edges at r (retain ru as a cycle edge, delete the chosen old cycle edge rv and add uv). The old white cycle gap avoids r, since r has >=2 descendants. It remains a valid gap of the same length after insertion. Its closed interval cannot contain both r,u: such a gap would include all c-1 other old cycle vertices, but m<=c-2. All other roots are bare, so the possible new marks cannot obstruct. Whole-cycle selections extend with the new cycle vertex blue. This gives a white-size preserving injection, whether r becomes bare or retains a single direct path.

If the satellite has two leaves at r and the third is a separate path at s, first make r,s adjacent without decreasing the polynomial. Here r is mandatory and unmarked. When the path at s is not wholly white, the number of m-gaps avoiding both roots, at distances d,c-d, is (d-m)_+ + (c-d-m)_+, maximized at d=1. When it is wholly white, only r is mandatory and only s can be marked: all c-m gaps avoiding r are admissible, independently of distance. Now insert u into edge rs, with the old r still blue. The marks at u and s, if both on the new closed interval, are consecutive: its length is at most the old c, less than the new cycle length c+1, so it cannot traverse their long arc. This again injects all old choices. These cases exhaust satellites. We are left with three terminal paths directly on the cycle, at one, two or three roots.

For one root the three arms balance by Section 1, giving F_c. In the two-root case the two-arm root r is mandatory. If the singleton s is not fully white, the gap counts avoiding both are again maximized at adjacency. If s is fully white and r is unmarked, the counts are c-m, independent of distance. If both are marked, adjacent roots allow all those gaps except one at m=c-2 (the long arc between the two adjacent blue endpoints). For nonadjacent roots both of the two length-(c-2) gaps avoiding r are invalid: r is an endpoint, s is a nonadjacent interior mark. For smaller m the adjacent case already attains the upper bound c-m. Hence adjacency dominates for each suffix-choice state.

Balance the two fork arms first. To balance against the singleton, use the following exact reversal at degree n-3. Define
J_c=1+2x+...+(c-2)x^(c-3)+x^(c-2), K=U_(c-3), W=(U_a U_b-1)/x.
Here a,b are the two fork arms and t the singleton. The reversed polynomial is
Drev = J_c U_t W + K W - U_(a-1)-U_(b-1).
Indeed the gap counts with singleton partial are J_c after reversal at c-2; singleton full gives J_c+K, except the single bad maximal gap when the fork is marked. The reversed fork P is W, and the reversed mark factor is U_(a-1)+U_(b-1).

Equivalently, writing J=J_c,
x Drev = J(U_a U_b U_t-U_t)+K(U_a U_b-1)-U_a-U_b+2.
If t>=a+1, transfer one unit from t to a. The triple product weakly increases (equal when t=a+1), the -J U_t term gains J x^t, and the last affected terms gain x^(a+1)(K U_b-1)>=0. This is strict. If a>=t+2, transfer from a to t. With k=a-t-2, the change in x Drev divided by x^(t+1) is
J(U_b U_k-1)-x^(k+1)(K U_b-1).
It is nonnegative: U_b U_k-1 >= x^k(U_b-1) and J(U_b-1) >= x(K U_b-1). For the latter, divide by x and use (J-K) U_(b-1) >= x^b K, from J-K>=xK and the last term of U_(b-1). The difference even has a positive constant after this division. Thus these transfers strictly improve. Repeatedly balance lengths differing by at least two (the sum of squares decreases) and, when all differ by <=1, move an extra unit from a larger singleton to a smaller fork arm if needed. The result is D_c with singleton shortest.

## 3. Three distinct roots: compression to consecutive roots

This is the principal placement lemma. Fix positive path lengths a_i at the three labeled roots. For each mask S of roots whose paths are wholly white, the other roots are mandatory blue. Let C_S(m) count m-cycle gaps passing the suffix criterion; C_S(0)=1 for every mask. Compress the three roots into three consecutive positions, preserving every old adjacent pair (possible: if two old adjacency edges already exist the roots are already consecutive). Write Delta_S(m) for compressed minus original counts.

For S empty, the gaps are contained in the bare runs, with counts sum_i (d_i-m)_+ for cyclic consecutive-root distances d_i>=1 summing to c. Concentrating the bare run maximizes every such count. For |S|=1 the two nonfull roots must be avoided, and the count (d-m)_+ +(c-d-m)_+ is decreasing in their smaller cyclic distance until the midpoint. Their compressed cyclic distance is at most two and is one if the old pair was adjacent. Thus Delta>=0.

For |S|=2, cut the cycle at the unique mandatory root, leaving positions 1,...,c-1. The two full roots are marked. If adjacent within this linear interval, every gap is valid; preserved adjacency causes no loss. The only other compressed case is the two marks at positions 1,c-1 (mandatory root between the two outer roots), which has precisely one bad gap at m=c-3 and two at m=c-2, and none otherwise. For any two original nonadjacent marks there are at least these many bad gaps: at m=c-3 the middle possible closed interval covers positions 1,...,c-1, and at m=c-2 both possible closed intervals do. So Delta>=0 also here.

Only the all-full mask can lose counts. For c>=4 the compressed full-mask counts are c-m for 1<=m<=c-4, two at m=c-3, zero at m=c-2. To see this, count good intervals in the compressed arrangement by the number of marks: zero-mark intervals number (c-3-m-1)_+; one-mark intervals number 2 if m+1<=c-3 and zero otherwise; two-adjacent-mark intervals number 2 if m<=c-3 and zero otherwise. The sum gives the formula above, including the boundary cases. For m=c-3 in any arrangement the complement is a singleton, so the good count is the number of adjacent pairs, at most two unless c=3. For m=c-2 it is zero.

We prove the loss for 1<=m<=c-4 is compensated by the three one-full masks at gap size m+2. Put r=m+2, h=c-r, so r>=3 and h>=2. For a pair of roots whose cyclic distance in one orientation is d, define
g(d)=min(r,d)+min(r,c-d)-r-1=min(d-1,c-d-1,r-1,h-1).
The gap count avoiding that pair at gap size r is (d-r)_++(c-d-r)_+. The gain when their compressed distance is one is g(d); when two, it is g(d)-1. Thus the sum of the three one-full-mask gains at gap size r is sum_i g(d_i)-1. Let B be the number of bad all-full closed intervals of length r in the original arrangement (c possible cyclic starts). The compressed bad count is m, so it suffices to show
sum_i g(d_i)+B >= r-1.   (1)

If r<=c/2 and the largest gap d exceeds c-r, let D=c-d<r. Then g(d)=D-1. At least r-D length-r intervals contain the entire oriented span of the other two gaps (including all three marked roots), hence are bad. This proves (1). Otherwise c-d_i>=r for each i, so g(d_i)=min(d_i-1,r-1). If any d_i>=r, its gain alone is r-1; if none, the sum is c-3>=r-1. Again (1).

If r>=c/2, let h=c-r<=c/2. Equivalently (1) asserts that the good all-full count G=c-B is at most h+1+sum_i g(d_i). With no adjacent roots, a good interval must have a complement of length h containing at least two of the three roots. The number of such intervals is
sum_i(h-d_i)_+ - sum_i(h-d_i-d_(i+1))_+ <= h,
where indices are cyclic. Indeed count consecutive pairs in the complement, subtract once for each occurrence of all three. If zero or one positive term in the first sum this is immediate; if two, their sum minus the triple correction is <=h; if three, the first sum is 3h-c<=h. With exactly one adjacent pair A,B, and third root C, good intervals correspond exactly to complements containing C, or containing both A,B but not C. The first count is h. Write the other two distances u,v>=2, u+v=c-1. If max(u,v)<=c-h, then it is >=h and its g is h-1, which bounds the second count (at most h-1). If max(u,v)>c-h, let w=min(u,v)<h-1. Of the h-1 complements containing A,B, at least h-(w+1) also contain C, by spanning the short arc of length w+1. Hence the second count is at most w, and g(max)=w. This proves (1) in all cases; two adjacent pairs are already consecutive.

Finally put s=sum a_i. In the original polynomial the all-full weight is x^s. For each one-full mask S, the weight is x^(a_i) U_(a_j-1) U_(a_k-1), which includes x^(s-2) with coefficient one. Multiplying its nonnegative gain at gap r=m+2 gives a contribution at degree s+m. Inequality (1) exactly compensates any negative all-full difference there, simultaneously for every m. Other masks have no negative coefficients. Thus the whole polynomial increases coefficientwise under compression, for arbitrary lengths, even though the full-mask count alone need not increase. If the old roots were not consecutive, the no-full-mask count at m=2 strictly increases (there were at least two positive bare runs). No negative all-full contribution occurs at degree two, so this dominance is strict.

## 4. Balance the three consecutive singleton paths

Let a,b,d be the outer, middle, outer lengths and put A=U_a, B=U_b, D=U_d. For c>=4 use J=J_c, K=U_(c-3), Q=U_(c-4), X=x^(c-3), R=J-K, V=2+x. Reverse at n-2. Directly from the mask counts in Section 3,
Srev = R ABD + (K B+Q)(A+D) + X AD - V B - (K+Q).
For clarity, the reversed cycle polynomials by partial-mask size are: none partial H-V (H=J+K); exactly one partial H if outer and H-V if middle; exactly two partial J if the remaining full root is outer and J-Q if middle; all partial J-K. Multiplying each by the corresponding factors (U_l-1), meaning U_l minus the constant 1, i.e. x U_(l-1), and expanding gives the displayed formula.

Balancing outer lengths a,d with d>=a+2 increases Srev by x^(a+1) U_(d-a-2) times
R B+X+(1-x)(K B+Q)=B(R+1-x^(c-2))+1 >=0,
strictly. For middle longer b>=a+2, transferring one unit from b to outer a changes Srev by x^(a+1) times
(R D+K) U_k+X D+Q-x^(k+1)(K D-V), k=b-a-2.
Here R>=xK, so the negative term is covered; the remainder is nonnegative and nonzero. For outer longer a>=b+2, transfer from a to middle b. The change is x^(b+1) times
(R D+K) U_k+K D-V-x^(k+1)(X D+Q), k=a-b-2.
Use R>=xX and K U_k>=1+x^(k+1)Q. The remaining 1+KD-V is nonnegative and nonzero because K,D>=1+x. Thus balancing any pair is a strict improvement, keeping their positions fixed. Repeat until all lengths differ by at most one. On a triangle c=3, all positions are symmetric and Srev=x ABD+AB+AD+BD-3. A transfer from d to a increases this by x^(a+1) U_(d-a-2)(1+B), again positive. This finishes the candidate reduction.

## 5. Exact computation and scope

For each candidate compute F by the suffix-mask formula: for every subset of marked roots, multiply its parent factors A or B and the finite gap-count polynomial. The latter is defined by the exact linear-interval rule, with no simulation or asymptotic assumption. Alternatively F_c=(1+sum_{m=1}^{c-2}(c-m)x^m)(product of three U_(l-1)+sum_i x^l_i product_(j!=i)U_(l_j-1)); D_c and S_c use the reverse formulas above. These give O(n^2) coefficient operations per candidate by direct convolution, and O(n^3) pairwise comparison across O(n) candidates. As the candidates are realizable and upward-cofinal, the maximal elements among them are exactly the global maximal polynomial values. This proves the candidate reduction; Section 6 determines exactly which candidates survive.

The dependency-free polynomial code in [replay](../sims/pareto_max_three_leaf_agent24.py) and NetworkX direct-forcing diagnostics checked 7,722 path-placement comparisons through n=15 (also exact reversed formula identities), all 14 three-leaf unicyclic atlas graphs, and 243 seeded random three-leaf graphs at n<=11 by direct subset/forcing enumeration. All passed locally. The first 20 exact frontier counts for n=6..25 are 3,4,4,6,12,14,17,20,23,25,28,31,34,36,39,42,45,47,50,53. These are diagnostics, not the proof. The all-p shallow reduction is rigorous but does not yet classify all p>=4 maximal polynomial values into a linear-size list; for four or more distinct roots, the all-full-mask compensation argument needs a new multiroot inequality. Further work should test whether satellites are always unnecessary and whether occupied roots can always be made consecutive. Neither is asserted here.

## 6. Closed-form cutoffs and exact frontier size

All notation from Sections 2–4 is retained. Reverse all three types at degree n-2 for comparisons across types; this adds a factor x^2 to the natural F reversal and x to the natural D reversal. At fixed n write s=n-c=3q+r, r=0,1,2, with balanced lengths a<=b<=d. For D use a as the singleton. For S^0 use a shortest middle length, and for S^1 a longest middle length (when distinct). Increasing c by one decreases the total arm length by one.

### Within F

In the natural reversal at n-4 let A=U_(a-1), B=U_(b-1), Z=xAB+A+B. When d is decreased by one, set E=U_(d-2), Wnew=EZ+AB, Wold-Wnew=x^(d-1)Z. Thus

Frev(c+1)-Frev(c) = x^(c-2)(c-1+x)Wnew - x^(d-1)H_c Z.

If d>=c-1, the coefficientwise inequality (c-1+x)E >= x^(d-c+1)H_c follows from the supports, the bound c-1 on the nonfinal coefficients of H_c, and its final coefficient 1. This gives strict dominance (the coefficient for one white vertex increases). If d<=c-2, there is a strict loss at reversed degree d-1<c-2. At that degree H_c does not change on any further cycle increase, while balanced arms shrink coordinatewise and the arm factor is monotone. No larger cycle can dominate. A smaller cycle cannot dominate either: its one-white coefficient is c+2, strictly increasing with c. Hence the within-type cutoff is d<=c-2, i.e. s<=3c-6.

### Within D

Use the natural reversal from Section 3, (J_c U_t+K)W-U_(a-1)-U_(b-1), where t is the shortest singleton, a,b are the fork lengths in this formula only, and W=(U_a U_b-1)/x. The balanced successor for s divisible by three shrinks the singleton t=q; otherwise shrink the longest fork b=d. In the latter case the change is

x^(c-2)[(c-2+x)U_t+1]Wnew - x^(b-1)[(J_c U_t+K)U_a-1].

For b>=c-1 set k=b-c+1. Since Wnew=U_a U_(b-2)+U_(a-1), the inequalities (c-2+x)U_(b-2)>=x^k J_c and U_(b-2)>=x^k K give dominance, strict in the one-white coefficient. If b<=c-2 the loss at degree b-1 is strict and lies below c-2. For the singleton shrink the change is

W {x^(c-2)[(c-2+x)U_(t-1)+1]-x^t J_c}.

This is nonnegative for t>=c-2 by comparing the coefficients and supports of (c-2+x)U_(t-1) and x^(t-c+2)J_c; otherwise the loss at degree t is strict. The fixed-cycle D expression is nondecreasing in every arm length, by the same formulas without cycle growth. Consequently a strict loss below c-2 cannot be recovered by any further cycle growth, since the cycle-dependent factors are unchanged through that degree. The one-white coefficient c+1 excludes smaller cycles. These two cases give precisely s<=3c-7.

### Within S

For c>=4 write the Section 4 formula with A=U_a, B=U_b, D=U_d in outer-middle-outer order. Exchanging a shorter middle length q with an outer length q+1, the other outer factor being D, changes S^0 to S^1 by

x^(q+1)[Q(D-1)-V].

This has a negative coefficient at q+1 and a positive coefficient at q+3 for c>=5 (since Q and D-1 both contain x). Thus different middle choices at surviving cycle lengths are incomparable. Shrinking an outer length a changes the polynomial by a loss x^a L_outer, where L_outer=RBD+KB+Q+XD has constant 2. Shrinking a middle length b loses x^b L_mid, where L_mid=RAD+K(A+D)-V has constant zero and a positive linear coefficient. Both L factors are coefficientwise nonnegative.

At the new lengths the cycle increase gives x^(c-2)C, with

C=(c-3+x)ABD+B(A+D)+AD-1-(A-1)(D-1)/x.

The identity AD-(A-1)(D-1)/x=U_(a+d) will be useful. For an outer shrink of old length a>=c-2 (and a>=2), write k=a-c+2, so the new factor is A=U_(a-1). The coefficientwise bounds (c-3+x)A>=x^k R and A>=x^k K handle the first two summands of the loss x^k L_outer. The residual U_(a+d-1)-1=x^(a-1)D+U_(a-2)-1 covers x^k XD and x^k Q, except a possible constant 1 at k=0, supplied by the unused BD. Thus this shrink dominates.

For a middle shrink of old length b>=c-3 with b>=2, let k=b-c+3; now B=U_(b-1), and the unchanged balanced outer lengths a,d satisfy a,d>=b-1. We need C>=x^k L_mid/x. In fact

L_mid/x=(R/x)AD+Q(A+D)+U_(a-1)+U_(d-1)-1.

Here (c-3+x)B>=x^k R/x, with a surplus of at least 1 in the constant term (if k=0 then c>=5; if k>=1 the shifted right side has zero constant). Also B>=x^k Q. The surplus AD covers x^k(U_(a-1)+U_(d-1)-1): k<=min(a,d), all interior coefficients of AD are at least 2, and the endpoints require at most 1. The unused U_(a+d)-1 is nonnegative. Both dominance moves are strict by the increase in the one-white coefficient.

Now S^0 with q>=c-3 is eliminated: when r=0 shrink the middle, otherwise shrink a longer outer path. S^1 with q>=c-4 is eliminated by shrinking its middle q+1 to obtain S^0 at the next cycle. These moves are used only when s>3. Conversely for S^0 with q<=c-4 the losses to any balanced successor at c+1 are at degrees below c-2: for r=0 the loss to S^0 is at q+1, and to S^1 at q; for r=1 the outer shrink loses at q+1; for r=2 the outer shrink loses at q+1 and the additional exchange to S^1 also loses there. For S^1 with q<=c-5, when r=1 the middle shrink loses at q+2, and when r=2 the middle shrink to S^0 loses at q+2 or the outer shrink to S^1 loses at q+1. For any further cycle increase the shorter balanced lengths, at their chosen middle position, can be augmented coordinatewise to a balanced triple of total s-1 (with that position either shortest or longest, or equal). Fixed-cycle monotonicity and the fact that cycle changes affect no degree below c-2 prove non-dominance by all larger cycles. Smaller cycles have smaller one-white coefficient c. The exceptional c=3 singleton template has coefficient 7 in common reversed degree 1, whereas every S with c>=4 has 6 there, every D has 2 and F has 0. Hence S3 always survives, and cannot dominate any template of larger one-white coefficient. This gives S^0 cutoff s<=3c-10 and S^1 cutoff s<=3c-13, except the triangle and the final s=3 which is covered by the stated rules for n>=10. Small orders are treated exactly below.

### Cross-type comparisons

F cannot dominate D or S, and D cannot dominate S, by the common-reversal degrees 0 and 1. In the other direction the one-white coefficients require c'>=c+1 for D_c' versus F_c, c'>=c+2 for S_c' versus F_c, and c'>=c+1 for S_c' versus D_c.

For the surviving F use witness index j=c-1, so j>=d+1. For D use j=c-2>=q+1>=d. Work at common reversal n-2 and set J=(1-x)^(-2), K=(1-x)^(-1), H=J+K as formal series. Writing A,B,D for U_a,U_b,U_d with a shortest, the F witness coefficient agrees with

H(ABD-A-B-D+2),

because the multiplied factor starts at degree 2. The D witness agrees with

J(ABD-A)+K(BD-1)-B-D+2,

because the J and K multipliers have zero constant. A competitor D is bounded coefficientwise by replacing its finite J_c',K_c' with these series. A competitor S agrees at the witness with the infinite-cycle expression (cycle changes start at c'-2):

J A'B'D'-K A'B'D'+K[B'(A'+D')+A'+D'-2]-V B',

where B' is the middle. Drop the final negative term for an upper bound. By fixed-cycle arm monotonicity, lengths of a more distant competitor can be increased to the balanced total s-1 for FD and DS, or s-2 for FS; one of the two middle choices suffices for S. Thus it suffices to compare the displayed F or D coefficient with these upper bounds at those shorter totals.

Here is a finite arithmetic certificate with an all-order argument. Denote the triple products by P and P', and let j0=d+1 for FD, FS, or q+1 for DS. For q>=5, the coefficient differences are increasing for j>=j0. Indeed for a single balanced shrink of a longest length d, P-P'=x^d U_u U_v with u,v>=q; for two shrinks P-P' contains this polynomial coefficientwise. At index l=j+1, the prefix coefficient [x^l]K(x^d U_u U_v) plus [x^l]P' for one shrink counts every pair in [0,u]x[0,v] with sum <=l, by separating sums <=l-d from sums >l-d. The same lower bound holds with P instead, including the two-shrink case. This count is at least binom(q+2,2).

For FD the increment of the difference from index j to l is

[x^l]K(P-P') + [x^l](P-B'D') - (s-a'),

where a' is the shorter singleton. It is at least binom(q+2,2)-(q+2)-(2q+3)>0. For FS the increment is at least the face-prefix count plus [x^l]P minus s+1, since [x^l](P'-B'(A'+D'))>=0 for l>d (expand B'[(A'-1)(D'-1)-1]); hence at least binom(q+2,2)-3q-3>0. For DS the increment is at least the face-prefix count plus [x^l]P' minus (q+1)-2(q+2), dropping the nonnegative fork-pair contribution. This is at least binom(q+2,2)-3q-5>0. These bounds use [x^l]U_i U_j<=q+2, lengths <=q+1, and l greater than all individual lengths.

It remains to certify positivity at j0. Use the exact identity

[x^j](1-x)^(-h) product_i U_(l_i)
= sum_(T subset of {1,...,k}) (-1)^|T| binom(j-sum_(i in T)(l_i+1)+k+h-1,k+h-1),

where k is the number of factors and the binomial is zero if j-sum_(i in T)(l_i+1)<0. For fixed r and middle choice, q>=5 and j0=q+1 or q+2, every term involving two upper cutoffs vanishes; the other cutoff terms are constant in q, and the uncut quartic triple J terms cancel. Thus each difference at j0 is a polynomial of degree at most 3 in q. Its Newton forward-difference coefficients at q=5 are as follows (a tuple means coefficients in the basis binom(q-5,i), i=0,1,2,3):

| r | FD | FS middle shortest | FS middle longest | DS middle shortest | DS middle longest |
|---|---|---|---|---|---|
| 0 | (2,11,6,1) | (26,29,13,2) | (25,29,13,2) | (22,18,7,1) | (21,18,7,1) |
| 1 | (17,17,7,1) | (61,42,15,2) | (59,42,15,2) | (18,18,7,1) | (18,18,7,1) |
| 2 | (15,17,7,1) | (55,42,15,2) | (55,42,15,2) | (17,18,7,1) | (17,18,7,1) |

All are positive for q>=5, including the base coefficient. For q<=4 the same binomial formula gives a bounded finite certificate: check j0<=j<=s+1 (only shorter totals >=3 are relevant); after s+1 the differences are affine in j with positive slope, checked by the next coefficient. The only pairs (n,c) with a nonpositive upper-bound witness are:
* FD: (8,4),(9,4),(10,4),(12,5),(13,5),(14,5),(16,6),(17,6),(18,6).
* FS: (9,4),(10,4),(13,5),(14,5).
* DS: (8,4),(9,4),(9,5),(11,5),(12,5),(13,5),(16,6),(17,6).

All are at n<=18. For these bounded orders and the small-order edge cases, directly comparing all finite template vectors using the formulas in Sections 2–4 gives precisely the lists in the statement. The finite comparisons, Newton table, and affine slopes are reproducible in [exact certificate](../sims/pareto_max_three_leaf_cutoffs_agent24.py) (standard library only). In addition it checks the exact frontier sets and counts for every n from 6 to 100. Only the finite n<=18 check and finite base arithmetic are used for the proof, not the larger diagnostic range.

Counting the cutoffs, including the one exceptional triangle and excluding the duplicate equal-length S choice, gives the stated four residue-class formulas. Within-type and cross-type comparisons prove all listed values distinct and incomparable. This strengthens the finite candidate reduction to a closed-form frontier.
