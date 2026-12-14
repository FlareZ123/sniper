# Complete largest-exception frontier — independent mathematical review A and small-rank proof

Agent 145, 2026-12-14. **Mathematical ACCEPT**, for the exact largest-exception refinement for every positive integer r. Reviewed A48's three immutable manuscripts: unbounded scalar lemma and equal-degree-free frontier blob 6c6c21571a99b8d5674a3c154004e7225c771ea2; unrestricted r>=6 theorem blob 4f210c9f8a7e162f300714492a65345f7d75eda2; no-exceptions r<=5 theorem blob 675cfc9b8160d92808d744b070decb189d02e241. No new original problem count. A145's concurrent alternative proof for r>=1000 shares the scalar lemma but uses independent rank-energy and asymmetric common-neighbor arguments. The small-rank proof below independently computes every candidate profile by a different exhaustive recurrence and provides an elementary unbounded tail. The new companion's twelve named finite arithmetic declarations are axiom-free kernel checks. This is a mathematical review, not a claim that the full graph theorem is formalized, not a replay of A48's original Lean files, and not an independent literature-priority determination of the new companion.

## Exact statement and benchmark

For a finite simple N-vertex graph let mp be the maximum number of vertices on a simple weakly degree-monotone path. Write g(N,r+1) for the largest edge count with mp<=r, and f(N,r+1) for the largest edge count of a complete r-partite graph with pairwise distinct positive part sizes. Set T_r=r(r+1)/2. The source §6(1) asks whether equality holds for all N>=T_r and, if not, for the largest or all exceptional orders. The yes/no branch was already independently source-matched and verified in this problem's record.

The reviewed theorem says that the exception set is empty for 1<=r<=5, while for each r>=6 its largest order is L_r=(3r^2-9r)/2-2. It does not characterize all the smaller exceptional orders. This settles the largest-order alternative completely at the author-proof level, with this first independent mathematical ACCEPT.

Let F_p(N) be the smallest sum of squares of p distinct positive integers totaling N>=T_p. For N=T_p+pq+t, 0<=t<p, the unique sorted minimizing tuple is c_i=q+i+[i>p-t]. To prove this, put h_i=b_i-i for a sorted distinct tuple b. These integers are nonnegative and nondecreasing. If their spread is >=2, increase the last index of the smallest h by one and decrease the first index of the largest by one. Sorted strict positivity is preserved; the two labels differ by at least 3, so squared cost decreases by at least 4. Repetition terminates precisely at the displayed canonical tuple. Its variance calculation gives
\[
 F_p(N)=N^2/p+p(p^2-1)/12+(p+1)t(p-t)/p
       \le N^2/p+U_p,\qquad U_p=p(p+1)(p+2)/12 .
\]
The complete multipartite graph realizing F_r has mp<=r, since every edge moves between distinct degree values and a monotone path cannot revisit an earlier degree. Thus g>=f=(N^2-F_r(N))/2 for all N>=T_r. For any proposed strict counterexample set C=N^2-2e(G). Since C and F_r have parity N, necessarily C<=F_r(N)-2.

## 1. Independent DFS capacity reconstruction

Within each degree class perform an ordinary DFS of the induced undirected subgraph. Every edge joins an ancestor to a descendant: if endpoints were in different incomparable DFS subtrees, the subtree searched first would have discovered the other endpoint across that edge. Orient equal-degree edges toward the ancestor, unequal-degree edges toward higher degree. A directed cycle would have constant degree and strictly decreasing DFS depth, impossible. Directed paths are weakly degree-monotone. Rank a vertex by maximum directed path length in vertices ending there; every edge strictly increases rank in its oriented direction. Hence there are m<=r nonempty independent rank classes.

In each class take its minimum deficiency b=N-max degree. Group classes with common b. If a group has g0 classes and total size A, take a maximum-degree vertex u of its earliest rank class. No vertex of its own class is adjacent. Any neighbor v in a later class of this group must have degree equal to u (smaller degree would force the wrong edge direction; larger degree contradicts the shared minimum deficiency). Therefore v is a DFS ancestor of u. All ancestors on the DFS tree path have distinct ranks, because the tree edges are oriented toward the root. There is at most one adjacent ancestor per later rank of the group, giving at most g0-1 neighbors in the group. Counting nonneighbors including u proves A<=b+g0-1.

Sort the distinct group labels b_i. Since every vertex in group i has deficiency >=b_i, we have
\[
 C\ge\sum_i A_i b_i,\quad \sum_i A_i=N,\quad
 g_i:=\max(1,A_i-b_i+1)\le g0_i,\quad \sum_i g_i\le r.
\]
The groups need not be independent; only individual rank classes are. Trimming to a_i=min(A_i,b_i) loses at most r-p vertices for p groups. This reconstructs the pivotal DFS lemma without any assumption that equal-degree edges form sparse or bounded components.

## 2. A different exhaustive search for the small ranks

For r=1 no edge is allowed, so equality is immediate. The following independent proof covers r=2,3,4,5 simultaneously. The finite interval T_r<=N<=56 is deliberately larger than A48's finite interval. It uses only DFS group capacity, not A48's separate greedy cap bounds.

A numerical profile consists of strictly increasing positive labels b<=N, group sizes A>=1, and minimal slot costs g=max(1,A+1-b), with total size N, total slots <=r, and total cost <=F_r(N)-2. These bounds are necessary for every strict counterexample. In a recursive search state let b be the least allowed next label, s remaining slots, n remaining total size, and c remaining cost budget. If n=0 the empty continuation is feasible. If n>0 and s=0 there is none. For every remaining group its size satisfies A<=b_i+g-1<=b_i*g, since (b_i-1)(g-1)>=0. Hence A^2/g<=A*b_i. By weighted Cauchy, the remaining cost is >=n^2/s. It is also >=b*n. Thus discard if c*s<n^2 or c<b*n.

Otherwise enumerate every next label l from b to min(56,floor(c/n)). For each enumerate A=1,...,min(l+s-1,n), assign g=max(1,A+1-l), and recurse with b'=l+1, s'=s-g, n'=n-A, c'=c-l*A. All subtractions are nonnegative because of the stated bounds. The label cap 56 is not an arbitrary cutoff: actual deficiencies satisfy b<=N<=56. Induction on the number of remaining positive groups proves completeness: the first group of any feasible continuation necessarily passes all bounds, and the rest passes the recursive state. Conversely the recursion outputs only profiles satisfying the numerical constraints (it relaxes b<=N to b<=56, which cannot omit an actual profile). Fuel r suffices since each group consumes >=1 slot. This exhaustive search was implemented twice locally: a dynamic program over last label, slots and total size, and the separate direct recursive Lean implementation [SmallRanks145.lean](../sims/SmallRanks145.lean), immutable blob 496a014f1f70996bac8ff9bea634ee3e186296b0. All the named results below were kernel-checked with Lean 4.36.0-rc2, warningAsError true, using decide/decide +kernel, no native_decide.

The exact finite output over 194 pairs (r,N) is:

| r | N | labels b | size vectors A with cost <= F_r(N)-2 |
|---|---|---|---|
|4|12|2,3,4,5|2,3,4,3|
|4|13|2,3,4,5|2,3,4,4|
|5|17|2,3,4,5,6|2,3,4,5,3; 2,3,4,4,4|
|5|18|2,3,4,5,6|2,3,4,5,4; 2,3,4,4,5; 2,3,3,5,5; 2,3,4,3,6|
|5|19|2,3,4,5,6|2,3,4,5,5; 2,3,4,4,6|
|5|23|3,4,5,6,7|3,4,5,6,5|
|5|24|3,4,5,6,7|3,4,5,6,6|

Every group in these twelve candidates consumes exactly one slot and there are r groups. Hence the actual graph has r independent parts of those sizes, with pairwise distinct minimum deficiencies. Let l_i=A_i(b_i-A_i) be the required number of deleted cross-edge incidences at part i, P the total surplus above these minima, and C0=sum A_i b_i. Then C=C0+P. Every deleted cross edge at a part has its other endpoint outside that part, so P>=max(0,2 max l_i - sum l_i). The kernel computations exact_balance4 and exact_balance5 check this necessary inequality against P<=F_r(N)-2-C0. Eleven candidates fail. The sole remaining one is r=5,N=18, sizes (2,3,4,4,5), labels (2,3,4,5,6), minima losses (0,0,0,1,1). Its C0=79, F_5(18)=82, required deleted incidences sum to 9, so P=1.

Let z be the unique surplus vertex. It cannot be in the last part: that part already has five required deleted incidences, and the fourth has four, with none elsewhere; putting the sole surplus in the last part would make six versus four. Thus z lies in some part i<5. Its deficiency is b_i+1=b_(i+1), the common deficiency of every vertex of part i+1. If i<=3, z loses just one edge and that next part has >=3 vertices; if i=4, z loses two and the next part has five. In either case it has two distinct neighbors v,w there, making a three-vertex path v,z,w of constant deficiency. Prepend vertices from parts i+2 through 5 in descending label order, and append vertices from parts i-1 through 1 in descending label order. Each endpoint except z loses at most one cross edge, and every new part has >=2 vertices, so these extensions exist and the path is simple. It has six vertices and weakly decreasing deficiencies, hence weakly increasing degrees. This contradicts mp<=5.

## 3. Self-contained tail N>=57 for 2<=r<=5

No previous asymptotic path theorem is needed. Put mu=N/r>=57/5>11, U_r<=35. If p<r group labels remain, set k=r-p and trim to a_i=min(A_i,b_i), total >=N-k. By Cauchy,
\[
 C\ge (N-k)^2/p
 \ge N^2/r+k(\mu^2-2\mu)>N^2/r+U_r\ge F_r(N).
\]
The middle difference has omitted nonnegative term k^2(mu-1)^2/p. If p=r, the actual sizes satisfy A_i<=b_i. At fixed labels greedily transfer units from later sizes>1 to earlier unfilled capacities; this strictly lowers cost and preserves the total. The resulting allocation has first j-1 sizes equal to labels, jth size in [1,b_j], and every later size one. If j<r, even its sum of squared sizes is >=N^2/r+(mu-1)^2>F_r(N), so only j=r needs consideration.

There the last label has slack d>=0, and the cost is sum b_i^2-d*b_r, sum b_i=N+d. For d=0 it is at least F_r(N). To lower bound the d>=1 lane, minimize over both labels and d, choosing among minimizers one with smallest square sum. If d>1 and the last gap in labels is at least 2, decrease b_r and d by one at fixed last size, strictly improving the cost. Otherwise d>1 has consecutive last two labels, hence their adjusted gaps h_i=b_i-i coincide and any noncanonical compression leaves the last label unchanged. For d=1 a compression costs at least four in squared improvement and at most one in reward loss, and keeps last size positive because b_r>=r>=2. Thus in either case a minimizing label tuple is canonical.

For 1<=d<=r, write N=T_r+rq+t, q>=8. Directly summing the canonical unit increments gives
\[
 \Delta_d:=F_r(N+d)-F_r(N)-d c_r(N+d)
 =d(q-r+d+1)+2d(r-d-t)\quad(t\le r-d),
\]
or, if w=t+d-r>0,
\[
 \Delta_d=d(q-r+d+1)+2w(r+1-d)-d .
\]
At t=r-d the increments occupy the first d positions, the final maximum is q+r+1; moving t earlier shifts all d increments upward, and wrapping replaces the w largest of the first d increments by the top w positions at the next q, increasing the maximum by one. Since q>=8 and r<=5 both formulas are nonnegative. For d>r, the variance residue width is <=r(r+1)/4 and c_r(N+d)<=(N+d)/r+(r+1)/2; subtracting the formulas gives
\[
 \Delta_d\ge d(\mu-(r+1)/2)-r(r+1)/4>0 .
\]
Thus C>=F_r(N) always. Together with the exact finite computation this independently proves the entire r<=5 equality theorem (including r=2 by this alternate route).

## 4. Review of the scalar lemma and all-r upper bound for r>=6

I independently reconstructed the unbounded scalar proof, including the tails omitted from my earlier r>=1000 manuscript. For p>=6, N>L_p and actual or numerical sizes 1<=a_i<=b_i with distinct sorted labels and total N, write S=sum(b_i-a_i). The asserted lower bounds on C0=sum a_i b_i are F_p(N)-4 always, F_p(N)-3 when S=3, and F_p(N) when S>=4 or S=0. At fixed b the greedy allocation above preserves S. In the last-slack case d=S<=3 the canonical compression decreases objective by >=4-d>=1 and maintains positive last size. When minimizing over d>=4, if d>4 and the last gap exceeds one, decrease d and last label together. If d>4 and the last two labels are consecutive, noncanonical compression leaves the last label unchanged. At d=4 compression weakly decreases cost, strictly decreases secondary square sum, and last size remains >=p-4>=2. Thus the minimizing tuple in that lane is canonical, for a possibly different d>=4; this is sufficient for the required uniform lower bound.

For d<=p the increment formulas in Section 3 apply exactly. From N>L_p either q>=p-5 or q=p-6,t=p-1. In the first case the base is >=d(d-4); the wrap correction is nonnegative for d<=4 and >=-d otherwise. This gives deficits at most 3,4,3 for d=1,2,3 respectively, zero for d>=4. In the second case the values for d=1,...,5 are -4,2p-10,4p-17,6p-26,8p-37; the last four are nonnegative for p>=6, and d>=6 has base>=d absorbing wrap. For d>p the previous large-slack inequality works for p>=7 since mu-(p+1)/2>=p-5-1/p>=p/4; for p=6,N>=30 it also suffices. For p=6,N=26..29 feasibility d<=c_p(N+d)-1 forces 5d<=N+15<=44, so only d=7,8 remain. I checked all eight inequalities in independent kernel theorem large_slack_six.

For greedy allocations with trailing singleton count k=p-j>=1, N'=N-k, the p=6,7 tails are already impossible from singleton variance for N>=38 and N>=53 respectively. For the finite complements, fix j and the last prefix size a. The first j-1 labels sum to M=N-k-a, cost at least F_(j-1)(M) and largest label at least c_(j-1)(M); thus next label B>=max(a,c_(j-1)(M)+1). The total cost is at least F_(j-1)(M)+(a+k)B+k(k+1)/2. For j=1 set a=N-k and F_0(0)=0. Otherwise enumerate 1<=a<=N-k-T_(j-1). The independent kernel theorems tail_six and tail_seven check exactly these ranges N=26..37 and 41..52 and establish that the bound is at least F_p(N). For p>=8, N>L_p gives mu>=11p/12. If j>=6 apply the scalar lemma inductively at N'>L_j, then
\[
 F_j(N')-F_p(N)\ge k(\mu^2-2\mu-p^2/2)
 \ge k(49p^2/144-11p/6)>4 .
\]
The first inequality is the exact square-term identity used in Section 3 together with the variance loss <=kp^2/2: p^2+pj+j^2-1<=3p(p-1), and p(p+1)/4<=kp(p+1)/4. If j<=5, the Cauchy bound is >=N^2/p+k(mu^2-2mu), with k>=3p/8 and mu^2-2mu>=11p^2/18, so the increment >=11p^3/48>U_p. This completes the full induction and verifies the unbounded lemma.

For the unrestricted theorem, DFS group trimming loses E<=r-p vertices. If p<r and r>=8, use exactly the same fewer-label comparison with N-E>=N-(r-p)>L_p when p>=6, and the Cauchy bound for p<=5. If r=7,p=6, the five N=41..45 inequalities F_6(N-1)-4>=F_7(N) are checked by independent theorem six_into_seven; N>=46 follows from the quadratic comparison. For r=7,p<=5, the lower bound (N-2)^2/5 is adequate at N>=41; for r=6,p<=4, (N-2)^2/4 works from N=26; for r=6,p=5, (N-1)^2/5 suffices at N>=36. All are increasing quadratic excesses over N^2/r with endpoints at least U_r. The minimization over p here is valid since (N-r+p)^2/p decreases for p<=r-1 when N-r>=r-1. For the remaining r=6,p=5,N=26..35, move the single allowable group-capacity excess to the smallest label, then greedily fill the capacities b_1+1,b_2,...,b_5. If the first j-1 are full and j>=2, their labels sum to M=N-(5-j)-a-1, and their cost is >=F_(j-1)(M)+c_1(M), because compression improves squares by >=4 and changes first label by at most one. Their maximum is >=canonical maximum, so the total cost is >=F_(j-1)(M)+c_1(M)+(a+k)max(a,c_(j-1)(M)+1)+k(k+1)/2. When j=1 the bound is N(N-5)+10. Independent theorem five_capacity_tail checks every such N,j,a (including j=5). This proves all p<r cases, not just asymptotic p.

For p=r the classes are actual independent parts. Write d_i=b_i-a_i>=0, S=sum d_i, P surplus deleted incidences. The scalar lemma handles S=0 or >=4. A single positive d<=3 forces P>=d(b_i-d), so C>=F_r(N+d)-d^2>=F_r(N)+3d-d^2>=F_r(N). For S=3 with at least two positive minima, pack reward as 2b_r+b_(r-1). Canonical compression decreases cost by >=2; exact increments give base 3(q-r+4)+1 at t=r-3, add 6(r-3-t) earlier, add 2w(r-2)-min(3,2w) after wrap. Only negative value allowed by N>L_r is -2 at q=r-5,t=r-3. Parity forces canonical labels, packed reward and P=0. But the selected parts of equal size v-2 have losses 2 and 1, so their total required deletion incidences differ and none can go elsewhere. Contradiction.

For S=2 with two positive minima, both 1, on labels u<v, incidence balance requires P>=v-u. Then C>=sum b_i^2-2b_(r-1), whose canonical cost difference is 2(q-r+4)+4(r-2-t) for t<=r-2, and 2q+6 at t=r-1 (the weaker bound in A48 is also correct). Only -2 at q=r-5,t=r-2 is possible; parity and strict compression force canonical consecutive labels, u=b_(r-1),v=b_r and P=1. The unique surplus vertex cannot lie in the larger part by incidence balance. It has the deficiency of the entire next part and at most two deletions, while the next part has at least four vertices. The same three-vertex plateau construction as in Section 2 yields a forbidden r+1-vertex weakly monotone path through the other parts, which have >=r-3>=3 vertices and at most one deletion per extension endpoint. No assumption on rank order is required for this construction: all non-surplus vertices have exactly their part label as deficiency.

Finally, the previously reviewed Director witness at N=L_r has canonical labels at N+2, b_i=r-5+i, sizes b_i except decrements at positions r-2,r-1, and a matching covering these two selected parts plus one vertex of the final part. Its deficiency intervals are disjoint, ensuring mp<=r. F_r(N+2)-F_r(N)=4r-16, selected labels sum to 4r-13, and surplus is 1, so C-F_r(N)=-2. Hence L_r is attained and is the largest exception.

## 5. Review conclusion and formal evidence

Mathematical ACCEPT of A48's exact largest-exception theorem for every positive r: I found no remaining logical or arithmetic gap. The source statement is the largest-order alternative already documented in the verified yes/no record. The all-orders classification for r>=6 is still not proved. The independent small-rank search is exhaustive with an analytic recursion-completeness proof, not sampling. Lean file [SmallRanks145.lean](../sims/SmallRanks145.lean), exact blob 496a014f1f70996bac8ff9bea634ee3e186296b0, checked the exact small-rank output, incidence filter, and five finite tails of the r>=6 proof; all twelve printed axiom reports say "does not depend on any axioms". It was locally run under warningAsError on Lean 4.36.0-rc2 and its Git blob hash matched the checked file. The graph/combinatorial and analytic proofs above are not completely formalized; the original A48 Lean files were not re-executed in this invocation. Request one further independent persistent-identity review and scoped companion priority assessment. No new original count.
