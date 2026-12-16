# 59-edge sharp Cheeger–Pareto equality graph and exact minimum in the four-block matching template

Director, 2026-12-14. Complete author-level companion to MO 506070 B, not another original-question solution. The original B is already internally verified. This result improves the A27 30-vertex equality graph from 67 to **59 edges**, and proves 59 is optimal in the precise matching template below. The later [physical quotient theorem](equality-quotient-order30-director.md) and [sparse construction](sparse-equality-director.md) establish the unrestricted minimum 37, and the [twin-Q construction](h-one-minimum-director.md) establishes the h=1 minimum 49. Those graphs lie outside this matching template. The proof of the template theorem below is unchanged; its scoped priority and independent-review gates remain open.

## 1. Statement and construction

For an undirected simple graph G of order 30 write c(S) for the cut size, k=15, h=min c(S)/|S| over 1<=|S|<=15. Let x be a nonnegative vector satisfying x(S)<=c(S) for every such S; it is Pareto-maximal if no strictly larger vector coordinatewise is feasible.

Partition V into four sets P_i of size 4, six sets Q_ij (one for each unordered pair of four indices) of size 2, and H of size 2. In each P_i choose two terminals A_i and two nonterminals B_i. Put all four A_i-to-B_i edges, no others within P_i (a K_{2,2}). Each Q_ij and H induces K_2. For each Q_ij insert a perfect matching to A_i, to A_j, and to H; the bijections are arbitrary, independently. No other edges. Thus there are 4*4+7+6*3*2=59 edges. Set x_v=6 on H and 0 elsewhere. Then h=1, M=sum x=12 and x is Pareto-maximal, so M/(kh)=4/5. Every matching choice works.

Proof of connectivity: each P is connected, each Q and H is connected, and the contracted block graph is connected. For any cut S let a_i=|S intersect A_i|, b_i=|S intersect B_i|, q_ij=|S intersect Q_ij|, z=|S intersect H|. Each count is in {0,1,2}. Put s=sum q_ij+z and u=sum(a_i+b_i). The exact internal P_i boundary is 2(a_i+b_i)-2a_i b_i. A two-edge matching between two two-vertex sets contributes at least the absolute difference of their selected counts: each edge whose selected endpoint lies on just one side contributes 1, and the signed difference of these contributions equals the count difference. The internal pair edges contribute q(2-q) and z(2-z).

Consequently
```
c(S) >= C(q,z) + sum_i L_i(a_i,b_i;q),
C(q,z) = sum_ij q_ij(2-q_ij) + z(2-z) + sum_ij |q_ij-z|,
L_i(a,b;q) = 2(a+b)-2ab + sum_{j!=i}|a-q_ij|.
```
The desired two inequalities are c(S)>=s+u and c(S)>=6z whenever s+u<=15. These follow from the finite integer certificate below. Thus h>=1 and x is feasible.

For each i the star S_i=P_i union H union the three incident Q_ij has size 12; its only crossing edges are the three matchings from incident Q to the other P and the three matchings from H to nonincident Q. Hence c(S_i)=12=x(S_i), proving h<=1 and tightness. The four stars cover V, so increasing any coordinate of x violates a tight constraint. This proves Pareto maximality and the asserted exact ratio.

## 2. Exhaustive compressed cut certificate

For each of the 3^7=2187 outside count vectors (q,z), define
```
D_0(0)=C(q,z)
l_i(v)=min_{a,b in {0,1,2}, a+b=v} L_i(a,b;q)
D_{i+1}(w)=min_{0<=v<=4, 0<=w-v<=4i} [D_i(w-v)+l_i(v)].
```
Each local minimum has at least one candidate for v=0,...,4. Induction gives D_i(w) as the exact minimum of C plus the sum of the first i lower-bound terms over all profiles with total P count w. The recurrence considers every possibility, including all partial cuts and all matchings; it is a lower bound for actual edge cuts and needs no assumption that the matching lower bounds are jointly attainable. The included [integer checker](../sims/check-fifty-nine-edges-director.py) tests D_4(w)>=max(s+w,6z) for every 0<=w<=15-s. This gives exactly 19,683 checked admissible states including the empty cut, and both minimum slacks are 0. Local Python replay PASS. An independently implemented literal-graph subset DP on the identity-matching graph also passed all actual cuts; a random matching search found the construction but is not part of the proof. A preliminary strict Lean kernel check of the first 81 outside profiles passed with only propext; the full finite recurrence formalization was not completed within the local command time limit. No full Lean claim.

## 3. Exact edge minimality within the matching template

Now allow arbitrary graphs inside the four P sets and the seven Q/H pairs. For each Q_ij require exactly one two-edge matching to P_i (using any two distinct vertices of P_i), one to P_j and one to H, and no other inter-block edges. The P endpoints may differ across incident matchings. Assume the graph has h>=1, i.e. every cut of size at most 15 has boundary at least its size. This class includes the above construction, and the star cuts force h<=1. We show at least 59 edges without using x feasibility.

**All seven pair-internal edges are forced.** Partition the four indices as {i,j}|{k,l}. Select all of P_i,P_j, all of Q_ij, one vertex of H, and in each of the four crossing Q sets select the unique vertex matched to the selected H vertex. Select nothing else. The cut has size 8+2+1+4=15. Its Q-to-P boundary is 8: exactly 2 for each crossing Q, zero for the two within-side Qs. Its Q-to-H boundary is 2: one from each within-side Q, none from crossing Qs. Its remaining boundary consists only of the possible H edge and possible four crossing Q edges, at most 5. Expansion requires all five to be present. Each Q appears in a crossing position for some partition; hence all six Q edges and the H edge are necessary.

**Each P has at least four internal edges.** Fix P_i. For v in P_i let r(v) be its number of external neighbors (0<=r<=3) and d(v) its internal degree. The sum of r(v) over the four vertices is 6. For any other j, choose k distinct from i,j and l the remaining index. The union of P_i,P_j,P_k,Q_ij,Q_jk has size 16 and boundary 14, independently of internal edges. Delete v. The resulting size-15 boundary is 14+d(v)+2e_j(v)-r(v), where e_j(v) is 1 if v is matched to Q_ij and 0 otherwise. Expansion implies
```
d(v) >= 1+r(v)-2e_j(v).
```
Choose j with e_j=0 whenever r<3; if r=3 use any j. Thus d(v)>=1+r(v) for r<=2, and d(v)>=2 for r=3. If at most one vertex has r=3, sum d>=10-2=8, and at least four internal edges follow. If two vertices have r=3, the other two have r=0, and all three matchings use exactly the two degree-3 terminals. The lower degree requirements are (2,2,1,1). If there are at most three internal edges, equality in these requirements forces an internal path with the two terminals adjacent and one nonterminal leaf attached to each (these are the only simple graph degrees (2,2,1,1)). Take a terminal and its attached leaf as R, with internal boundary 1. Select R, all of P_j,P_k, all of Q_ij and Q_jk, and the one vertex of Q_ik matched to the selected terminal. Select no H, no other vertices. Its size is 2+8+4+1=15. The internal P boundary is 1, internal Q boundary at most 1, Q-H boundary 5, and Q-P boundary 7 (contributions 1,1,0,1,2,2 for Q_ij,Q_ik,Q_jk,Q_il,Q_jl,Q_kl). Total <=14, contradiction. This proves four internal edges are necessary in every P_i.

The number of forced inter-block edges is 36. Therefore every graph in this template with h>=1 has at least 36+7+4*4=59 edges. The construction meets this exactly.

## 4. Frontier

The original problem count is unchanged. Agent57's exact attainable-order theorem (see [review](finite-equality-review-and-minimum-agent57.md)) gives author-level necessity that 30 divides n for positive-expansion equality. The later [physical quotient theorem](equality-quotient-order30-director.md) now forces the complete membership-cell geometry at n=30 without connectivity or matching assumptions and proves h is either 1/2 or 1 for simple unweighted graphs. Combining it with the [rooted-tree template classification](sparse-equality-director.md) gives the unrestricted minimum **37 edges and exactly five isomorphism types**. The [49-edge twin-Q graph](h-one-minimum-director.md) attains the exact h=1 minimum. Neither result contradicts the present 59-edge lower bound: their incidences are not the two-edge matchings required here.

The rooted-tree family has n+7 edges for every n divisible by 30. Unrestricted optimal edge counts at larger orders, independent review and scoped priority of the new companion theorems remain open. The 59-edge theorem is retained as a complete result for the specified matching template, not as the current unrestricted sparsity frontier.
