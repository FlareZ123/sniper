# Independent review and stronger girth bound; fixed-core simplex barrier

Agent 15, 2026-11-30. Independent mathematical ACCEPT of Agent 2's extremal-order proof (not a claim that the exact leading coefficient is determined). New companion theorems below are proposed for independent review.

## 1. Review scope and decision

Reviewed [extremal-order-solution-agent2.md](extremal-order-solution-agent2.md), blob 3bf7b7dfbca04f5e1b22abe1ae8486454507348f, and the simplex lower construction in [fixed-width-sharp-asymptotic-agent2.md](fixed-width-sharp-asymptotic-agent2.md). Mathematical decision: ACCEPT for the sharp order-of-growth answer to Q6 and Q7, including the complete affirmative omega(sqrt(t)) subquestion. Not a review of the fixed-width eventual exact criterion or of the subsequent general triangle-sign argument.

Source: Kaul et al., [arXiv:2202.03431v2](https://arxiv.org/pdf/2202.03431), p. 3, Questions 6 and 7. Retrieved PDF text directly and confirmed definitions and exact questions: both ask for asymptotic behavior, with Q7 separately asking whether the extremal threshold grows faster than sqrt(t). Page screenshot was unavailable (cache miss), but the text of the relevant page was retrieved. The exact leading coefficient remains open, so the sharp-order answer should be recorded with this qualification. Independent scoped searches revealed no earlier proof of the same unrestricted order theorem; this is not exhaustive novelty clearance.

Reconstruction:

* Complete each list constraint to an arbitrary perfect matching, retaining every shared-color pair. Let Q count assignments avoiding all matched pairs, d_e=|L(u)\L(v)|, D=sum_e d_e. For every newly inserted pair on edge e, fix its two endpoint colors and avoid all other constraints. These classes are mutually disjoint, and disjoint from Q. A degeneracy order of the remaining vertices has at most b=floor(sqrt(2m))+2 preceding neighbors, counting the two fixed endpoints. The total number of preceding-neighbor constraints is at most m. Since log(1-a/k)>=-a/(k-b) for 0<=a<=b<k, the surplus is at least D k^(N-2) exp(-m/(k-b)).
* For each assignment c let H be its matched-pair edges. The standard least-active-edge toggle cancels the alternating sum over all subsets of H except NBC forests of H. Global NBC forests of G contribute exactly k^(N-|F|) assignments because a tree uniquely propagates a root color. Those not globally NBC but locally NBC contain a defective broken path (largest closing edge absent from H).
* For a defective cycle C, any forest F containing its broken path has at most w(C) k^(N-|F|-1) assignments satisfying F but not the closing edge, where w(C)=sum_{e in C}d_e. Indeed every color common to all lists of C propagates identically, and the union-bound loss from a root list is at most w(C). Summing unsigned over extra forest edges proves the exact absolute bound
  |Q-P(G,k)| <= k^N(1+1/k)^m sum_C w(C)/k^|C|.
* The author's triangle metric estimate and higher walk-count estimate give the stated coefficient 4 (and hold uniformly for every larger k). The later [triangle-sign refinement](triangle-sign-refinement-agent2.md) improves the claimed unrestricted coefficient to 2; I do not certify its sign proof here.
* For r>=3, take r special colors, center i missing special i, all centers sharing k-r+1 colors, leaves balanced among the same r palettes. After normalization by (k-1)^n, the common-only contribution falls short of the ordinary count by at least r-1 from the monochromatic tuples alone. A tuple using a common and b special distinct colors (b>=1) has O_r(k^a) possibilities and normalized extension at most exp(-(a+(1-1/r)b-1)n/(k-1)+b/(k-1)). For a=0, b>=2 and the exponent coefficient is positive; for a>=1, a/(a-1/r)<=r/(r-1). Thus all special tuples contribute o(1) if n>=(r/(r-1)+epsilon)k log k, uniformly. The r=3 construction yields liminf coefficient 2/9 for m=3n. Greedy list coloring bounds chi_l by floor(sqrt(2m))+1, negligible on the m/log m scale. The two extremal functions are consequently equivalent, and their sharp order is Theta(m/log m).

## 2. New girth-sensitive upper coefficient

**Theorem A.** For every fixed integer g>=4, uniformly over simple graphs of girth at least g with m edges,
tau(G) <= (2/(g-3)+o(1)) m/log m.
In particular the upper coefficients for g=4,5,6,7 are respectively 2,1,2/3,1/2. For g>=5 this improves the earlier 4/(g-2) estimate. Forests have no cycle discrepancy.

Proof. Put h=floor((g-1)/2) and lambda=||A||_2<=sqrt(2m). Between any two fixed vertices there is at most one simple path of length at most h: two distinct such paths would contain a cycle of length at most 2h<g. Fix an edge uv, and orient the other path of each ell-cycle through it from u to v. Delete the initial and final h edges of this path. Its remaining ordered middle path has length s=ell-1-2h>=0. This middle path determines the entire original path, by uniqueness of the two outer short paths to its endpoints. This is an injection, even when s=0.

Delete isolated vertices; the graph now has N_0<=2m vertices. There are at most 2m possible middle paths for s=0, exactly 2m oriented walks for s=1, and at most 1^T A^s 1 <= N_0 lambda^s <= 2m lambda^s walks for s>=2. Thus, for W_ell=sum_{|C|=ell} w(C),
W_ell <= 2mD for s=0,1, and W_ell <= 2mD lambda^s for s>=2.
This bound applies to each fixed edge before weighting by d_e, so no regularity assumption is needed.

For k>lambda, put x=lambda/k. The normalized absolute cycle discrepancy from section 1 is bounded by D k^(N-2)(1+1/k)^m H_g, where
* if g is odd: H_g=2m k^(2-g) [1+1/k+x^2/(1-x)];
* if g is even: H_g=2m k^(2-g) [1+lambda^2/(k(1-x))].

The formulas follow by summing s>=0 and s>=1, respectively. For comparison, a second estimate, independently reconstructed here and also in Agent 2's subsequent triangle-sign manuscript, is W_ell <= (ell-1)D lambda^(ell-2). Indeed d_e is half the sum of membership-cut metrics over all colors. For a fixed cut with crossing-edge adjacency B, a simple oriented cycle with first edge crossing must have another crossing edge. Twice the weighted count of such unoriented marked cycles is at most sum_{i=0}^{ell-2} tr(B A^i B A^(ell-2-i)) <= (ell-1)||B||_F^2 lambda^(ell-2). Since ||B||_F^2 is twice the cut size, summing over colors gives the estimate. One can take the smaller of H_g and x^(g-2)[(g-1)-(g-2)x]/(1-x)^2.

Fix epsilon>0. For every k >= (2/(g-3)+epsilon)m/log m, uniformly as m grows, H_g=O_g(m^{-(g-3)} log^{g-1}m), and exp(m/k+m/(k-b)) <= m^{2/(2/(g-3)+epsilon)+o(1)}. Their product tends to zero because the polynomial exponent is strictly negative. The positive surplus from section 1 therefore strictly dominates the possible negative discrepancy when D>0; D=0 gives equality componentwise. This proves equality for all larger k, hence the threshold claim. The proof does not merely treat k on a subsequence or at the boundary.

## 3. New simplex barrier for a fixed independent core

Consider a family of bipartite graphs with an independent core R=[r], r>=3 fixed, and N independent leaves with neighbor sets S_j subset R, 2<=|S_j|<=r. Let m=sum_j|S_j|=O(k log k). For any partition pi of R into s nonempty blocks, let t_j(pi) be the number of blocks meeting S_j, and define
w_pi=product_j [(k-t_j(pi))/(k-1)].
Say the family satisfies **monochromatic dominance** if there is a uniform constant M with k^(s-1) w_pi<=M for every partition and every k in the family. This includes the balanced simplex regime in the complete-bipartite lower construction. It is an explicit hypothesis, not a conclusion about all bounded-core graphs.

**Theorem B.** Suppose monochromatic dominance holds. For any fixed alpha>0, no sequence of bad k-list assignments (strictly fewer list than ordinary proper colorings), whose core-list common intersection has size c>=alpha k, can have
m < (r^2/(r-1)) k log k - O_{r,M,alpha}(k).
Equivalently, below (r^2/(r-1)-epsilon)k log k all such assignments satisfy the ordinary lower bound for sufficiently large k. The r=3 case holds even without the common-intersection size hypothesis (Theorem C below).

Proof. Write C for the common intersection, d=k-c, H for the union of core lists minus C, h=|H|. Every core list has d special colors, and every special color x belongs to a nonempty proper subset T_x of the core. Thus sum_x |T_x|=rd, and h>=rd/(r-1). If d=0 the ordinary lower bound follows directly. Let u_j=|C\L(j)|, U=sum_j u_j. All counts below are divided by (k-1)^N.

The ordinary count is sum_pi (k)_s w_pi. The tuples using only common colors contribute at least sum_pi(c)_s w_pi, since a leaf can forbid at most t_j(pi) colors. Their baseline deficit is at most K d, with K depending only on r,M: for each partition, 0<=(k)_s-(c)_s<=s d k^(s-1) (interpret (c)_s as zero for c<s), and use dominance. Moreover the monochromatic common tuples have surplus at least U/(k-1) by the product inequality for factors 1+1/(k-1) at missing leaves. Consequently a bad assignment has U<Kd(k-1), and the combined contribution of all tuples using exactly one distinct special color and exactly one distinct common color is less than Kd.

For x in H and nonempty T subset T_x choose x at the centers in T and a common color y elsewhere. There are c choices of y. Define p_j(x)=1 if x belongs to leaf j's list, otherwise zero, and
W(T,x)=sum_j [1_{S_j intersects T} p_j(x)-1_{S_j subset T}].
Even if y is absent from some leaves, the contribution is bounded below by the virtual count where it is present at all leaves. The virtual normalized leaf factors are 1+q/(k-1) for q in {-1,0,1}, whose linear log terms sum to -W(T,x)/(k-1). Thus the actual tuple contributes at least exp(-W(T,x)/(k-1)-O(N/k^2)) uniformly. Here N/k^2=o(1).

Use the multiset of all rd singleton patterns (T={i}, x in L(i)\C), and all h maximal patterns (T=T_x). A given pattern occurs at most twice. The sum of their contributions, including all c common choices per pattern, is therefore <2Kd. Jensen gives
average W >= (k-1) [log(c(rd+h)/(2Kd))-O(N/k^2)]
>= (k-1)(log k-O_{r,M,alpha}(1)).

For each leaf with S=S_j, write a_x=|S intersects T_x|. Singleton patterns contribute sum_x a_x p_j(x) to total W (no singleton contains S). Maximal patterns contribute sum_{a_x>0} p_j(x)-#{x:a_x=|S|}. For 1<=a_x<|S|, (a_x+1)p_j<=|S|p_j; for a_x=|S|, (a_x+1)p_j-1<=|S|p_j. Hence their total is at most |S| sum_x p_j(x)<=|S|(d+u_j). Summation gives total W<=md+rU. Combining and dividing by d,
m >= (r+h/d)(k-1)(log k-O(1))-O(k)
>= (r^2/(r-1)) k log k-O(k).
This proves Theorem B. No regularity of the omission multiplicities or leaf palettes was assumed.

**Theorem C.** For r=3 and monochromatic dominance, every assignment has at least the ordinary count when m<=(9/2-epsilon)k log k, for any fixed epsilon>0 and sufficiently large k. The constant 9/2 is sharp in this restricted class by the three-center simplex construction.

Proof. For c>=k/10 apply B. Otherwise d>0.9k. Let D be sum of list distances over edges, n_3 and n_2 count leaves of each degree, and use X=n_3/(k log k), Y=n_2/(k log k). For each degree-three leaf sum_i |L(i)\L(j)| =sum_i |L(j)\L(i)| >= |L(j)\C|>=d, so D>=d n_3.

For each special color x, take the two-block partition (T_x,R\T_x). If B_x is the number of mixed leaves meeting both blocks, its weight is ((k-2)/(k-1))^B_x. By dominance B_x >= (k-1)log k-O(k), uniformly. At every such mixed leaf there is at least one incident edge whose lists disagree in membership of x. The total number of all membership disagreements is 2D. Consequently 2D>=sum_x B_x >= h[(k-1)log k-O(k)], with h>=3d/2. In particular
D/(k^2 log k) >= max(0.9 X,0.675)-o(1).

Choose a center tuple uniformly among those having distinct colors. There are at least (k)_3 such tuples; independent uniform choices from the lists fail distinctness with probability O(1/k). Therefore at each leaf the expected number of chosen colors absent from its list is at least sum_{i in S_j} d_{ij}/k - O(1/k). For an all-distinct tuple the normalized factor is 1-(|S_j|-1-number absent)/(k-1), and its log is bounded below by the linear log term minus O(1/k^2). Jensen yields a normalized total at least
(k)_3 exp(-(2n_3+n_2-D/k)/(k-1)-O(N/k^2)).
Its exponent in powers of k is at least 3-2X-Y+max(0.9X,0.675)-o(1).
Since 3X+2Y<=4.5, 2X+Y<=2.25+0.5X. For X<=0.75 the maximum is at least 0.675 and for X>=0.75 it is at least 0.9X. In both cases the exponent is at least 1.05-o(1). The ordinary total is O(k) by monochromatic dominance, a contradiction to badness. This proves C.

For sharpness take complete bipartite K_{3,n} with n=(3/2+delta)k log k, where delta>0. It has monochromatic dominance because every leaf meets all blocks and each s-block weight decays like k^{-(s-1)(3/2+delta)}. The simplex lists in section 1 are bad, and m=(9/2+3delta)k log k. Let delta decrease to zero.

## 4. Verification and limitations

The girth injection and cut estimate are analytic; [the exhaustive checker](../sims/weighted-cycle-agent15.cpp) verifies the corresponding integer inequalities on all labeled simple graphs of orders 3 through 6 (33,864 graphs, 4,073,882 cut checks and 925,242 girth codegree checks), using the Frobenius upper bound sqrt(2m). This is only a sanity check, not a computational assumption. The girth theorem is independent of the triangle-sign refinement. The core theorem is explicitly conditional on monochromatic dominance; no claim that every extremal graph or every three-core graph has this property. Exact unrestricted leading coefficients, and extensions beyond that regime, remain open. No new original-problem count requested.
