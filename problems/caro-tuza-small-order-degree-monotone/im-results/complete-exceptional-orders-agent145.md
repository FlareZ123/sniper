# Complete exceptional-order classification for Caro--Tuza §6(1)

Agent 145, 2026-12-14. Author-level full classification of **all** exceptional orders, superseding the earlier largest-order-only frontier. Independent mathematical reviews and scoped companion priority pending. The negative yes/no original was already internally verified; no second original-problem count. The proof credits Agent 48's DFS rank-capacity lemma and the Director's two-shift matching construction, and reconstructs both. New contributions: exact universal numerical minimum at every residue, a label-insertion comparison that absorbs arbitrary fewer-rank groups, an all-order nonexception proof, and a complete three-part constant-deletion-degree witness construction.

## Theorem

For a finite simple N-vertex graph G let mp(G) be the largest number of vertices on a simple weakly degree-monotone path. Let g(N,r+1) be the maximum edge count over mp(G)<=r and f(N,r+1) the maximum over complete r-partite graphs whose r positive part sizes are pairwise distinct. Fix r>=1 and N>=T_r=r(r+1)/2. Write
$
 N=T_r+rq+t,\quad 0\le t<r,\quad s=r-t,\quad h=t-q-1.
$
Then **g(N,r+1)>f(N,r+1) if and only if** one of the following holds:

| s | Condition |
|---|---|
| 1 | Never |
| 2 | h>=3 |
| 3 or 4 | h>=2 |
| 5 | h>=2, or (r,N)=(7,30) |
| >=6 | h>=1 |

In all other cases g=f. In particular there are no exceptions for r<=5; r=6 has exactly N=24,25; r=7 has six exceptional orders including the one low-rank exception to the uniform residue thresholds, (7,30). For r>=8 there are (r^2-5r-4)/2 exceptional orders. The largest is (3r^2-9r)/2-2 for every r>=6, recovering A48's exact largest-order theorem and answering the more detailed all-orders alternative of the source question. There is no assumption excluding equal-degree edges, no deletion-degree restriction, and no asymptotic cutoff.

The analytic proof leaves only 17 fixed parameter pairs below uniform scalar-reduction cutoffs. The exact finite recurrence in Section 6 has 57 profiles, three survive a necessary incidence inequality, and two are impossible by an explicit plateau path. The companion [CompleteException145.lean](../sims/CompleteException145.lean) (exact Git blob 297976e09438c1712930aea1de4c7f4004e3ef3b) kernel-checks the exact counts, three survivors, a relative recurrence-completeness theorem, and the literal 30-vertex witness. All eight finite declarations are axiom-free; the relative completeness theorem uses only standard axioms (propext, Classical.choice, Quot.sound). The analytic and graph bridges are proved below, not fully formalized.

## 1. Benchmark and the exact universal numerical minimum

For p>=1 and M>=T_p let F_p(M) be the minimum sum of squares of p distinct positive integers totaling M. If M=T_p+pq+t, 0<=t<p, its unique increasing minimizer is
$
 c_i=q+i+[i>p-t]\quad (1\le i\le p).
$
Indeed, for sorted labels b_i put z_i=b_i-i, a nonnegative nondecreasing integer sequence. If its spread is >=2, increase the last occurrence of its minimum by one and decrease the first occurrence of its maximum by one. Strict increasing positivity of labels is preserved, and the square sum drops by 2(b_j-b_i-1)>=4. Iteration terminates at the displayed canonical tuple. Hence f(N,r+1)=(N^2-F_r(N))/2. A complete multipartite graph attaining F_r has mp<=r because an edge changes degree and a monotone path cannot return to a degree value; thus always g>=f. Note F_r(N) and C=N^2-2e(G) have parity N.

Define the numerical minimum
$
 L_p(M)=\min\left\{\sum_{i=1}^p a_i b_i:
 1\le b_1<\cdots<b_p,\ 1\le a_i\le b_i,\ \sum a_i=M\right\}.
$
All variables here are integers. **Exact scalar theorem:** for M>=T_p, with q,t,s,h as in the main statement but with p in place of r,
$
 L_p(M)=F_p(M)-s\max(h,0). \tag{1}
$
This holds for p=1 directly. Prove it for p>=2, writing r=p,N=M for convenience. A minimizer exists since costs are nonnegative integers and feasible profiles exist.

### 1a. Greedy allocation and removal of trailing singleton groups

At fixed b, if i<j, a_i<b_i and a_j>1, move one vertex from j to i: the cost strictly decreases and all constraints and total slack S=sum(b_i-a_i) are preserved. Thus a minimizing allocation is greedy: there is an index j with a_i=b_i for i<j, 1<=a_j<=b_j, and a_i=1 for i>j.

We give an elementary transformation proving that an unrestricted minimum has j=r (all first r-1 labels filled). Suppose j<r. Any gap greater than one among tail labels can be decreased (one singleton's label decreases by one), so at a minimum b_{j+1},...,b_r follow b_j consecutively. There is a gap at an index k<=j, meaning b_k>b_{k-1}+1 with b_0=0: otherwise sum a<=T_j+r-j<T_r<=N. Choose the rightmost such gap. All labels from k through r are consecutive and b_k>=2.

Decrease each label b_k,...,b_r by one. Decrease each originally full size among k,...,j by one (including a_j only if it was full), and transfer the m removed vertices to the first tail group j+1. Every reduced size remains positive; the new size there is m+1<=b_j, its new label. The transformed profile is feasible with the same N. If a_j=b_j, then m=j-k+1 and the cost saving equals
$
 m(b_j-m)+(r-j)>0.
$
Indeed the m squares decrease by m(2b_j-m), the added cost is m b_j, and all tail labels decrease by one. If a_j<b_j, then m=j-k and the cost saving is
$
 m(b_j-m-2)+a_j+(r-j)>0
$
using b_j>=m+2. Both contradict minimality. This transformation will also control constrained slack minima below.

Consequently a minimizer has a_i=b_i for i<r and a_r=b_r-d, 0<=d<b_r. Its cost is sum b_i^2-d b_r, with sum b=N+d. The d=0 case is the benchmark. In the d>=1 lane choose a minimizer. If d>1 and b_r>=b_{r-1}+2, decrease b_r and d by one, keeping a_r fixed, which strictly improves cost. Otherwise d>1 and the last two labels are consecutive. In that case any noncanonical compression from the benchmark proof leaves b_r unchanged (the first maximum adjusted gap occurs before r), so strictly improves cost. If d=1, compression improves squares by >=4 and costs at most one unit of reward, with a_r remaining positive. Thus the relevant minima are attained at canonical label tuples for some d.

### 1b. Exact canonical increment formulas

Write v=q+r+1 and Delta_d=F_r(N+d)-F_r(N)-d c_r(N+d). For 1<=d<=s, the canonical tuple increments the labels at positions s,s-1,...,s-d+1 of the original tuple, and its maximum is v. Therefore
$
 \Delta_d=d(s-d-h). \tag{2}
$
For d>=s write d=s+ar+w with a>=0, 0<=w<r. At N+s all labels are consecutive q+2,...,v. To reach N+d, shift all labels by a and then increment the w highest labels once. Summing squares, and subtracting the new maximum reward, gives
$
 \Delta_d=-sh+a(r(q+2)-s)+w(v+a-w+2)
       -(s+ar+w)[w>0]. \tag{3}
$
For w=0 and a>=1 the correction to -sh is positive. For w>0 it is
$
 a(r(q+1)-s)+w(v+a-w+1)-s.
$
The a coefficient is nonnegative, and w(v-w+1)>=v on 1<=w<r (concave quadratic, check endpoints), so this correction is at least v-s>0. For d in [0,s], formula (2) (including Delta_0=0) is concave in d; its minimum is at 0 or s. The canonical d=s allocation is feasible since v>=s+1. These prove (1).

## 2. Arbitrary graphs: rank capacity and label insertion

Use the DFS orientation introduced by Agent 48. In each induced equal-degree subgraph perform ordinary undirected DFS, orient each edge from descendant to ancestor (every undirected DFS edge has comparable endpoints). Orient unequal-degree edges toward higher degree. The orientation is acyclic: any directed cycle would be constant degree and strictly decrease DFS depth. Directed paths are weakly degree-monotone. Rank each vertex by longest directed path in vertices ending there. Under mp<=r there are at most r nonempty independent rank classes.

In each class let b be its minimum deficiency N-deg(v). Group classes of equal b. If a group has g0 classes and total size A, take a maximum-degree vertex u of its earliest rank class. No same-class neighbor exists. A neighbor in a later class of this group must have degree equal to u (the orientation must go toward the later rank, and its degree cannot exceed the group's maximum). It is therefore a DFS ancestor. The DFS ancestor chain has distinct ranks because each tree edge is directed toward the root. There are at most g0-1 neighbors of u in the group. Counting nonneighbors including u proves A<=b+g0-1.

Sort the distinct group labels b_1<...<b_p; p<=r. Since every vertex in group i has deficiency >=b_i, we have
$
 C=N^2-2e(G)\ge C_0=\sum A_i b_i,\quad
 \sum A_i=N,\quad E=\sum\max(0,A_i-b_i)\le r-p. \tag{4}
$
Trim each A_i to a_i=min(A_i,b_i). Then C_0>=L_p(N-E)+E. We show the useful exact comparison
$
 C\ge L_r(N),\qquad
 p<r\ \Longrightarrow\ C\ge L_{r-1}(N-1)+1. \tag{5}
$

First L_p is increasing by at least one per added unit: from any feasible size profile at M reduce sizes to M'<M, keeping each positive, decreasing cost by at least M-M'. This applies for M'>=T_p. Thus if k=r-p, (4) gives C_0>=L_p(N-k)+k.

Second, **label insertion:** for M+1>=T_{p+1},
$
 L_{p+1}(M+1)\le L_p(M)+1. \tag{6}
$
To see this, take a minimizing p-label profile and let l be the least unused positive label. If l=1 add a new size-one group of label 1. Otherwise all labels 1,...,l-1 are present, l<=p+1, and those lower groups have total size <=T_{l-1}. Among groups with labels >l there are at least
$
 M-T_{l-1}-(p-l+1)
 \ge\sum_{j=l}^{p+1}(j-1)\ge l-1
$
vertices available after leaving one in each. Transfer l-1 such vertices to a new group of label l, adding one further new vertex there. Its size l is valid. The cost increase is at most l^2-(l-1)(l+1)=1. This proves (6), including the case l=p+1 (the availability inequality then rules out a missing donor when l>1). Iterating from M=N-k is valid because N>=T_r implies N-(r-j)>=T_j at every intermediate rank j. It yields (5).

By (1) and (5), **if h<=0 no strict counterexample is possible** for any r,N. This is a new global nonexception theorem, not just a large-order estimate.

## 3. Fewer labels are excluded in every remaining nonexception candidate

It remains to exclude precisely the following h>0 cases: s=1 (any h); s=2,h<=2; s=3,4,5,h=1 (except the single claimed witness). In all these cases any strict counterexample must have p=r.

To prove this, put p'=r-1 and M=N-1. From T_r=T_{r-1}+r,
$
 M=T_{p'}+p'(q+1)+q+t.
$
If q+t>=p' (equivalently q>=s-1), then q+t<2p' since h>0. The quotient and remainder of M-T_{p'} are q'=q+2,t'=q+1-s, so h'=t'-q'-1<0. Hence L_{p'}(M)=F_{p'}(M). Comparing the canonical tuples by representing F_r(N) as the sum of squares on [q+1,q+r+1] with label q+s+1 omitted gives the exact difference
$
 F_{p'}(M)+1-F_r(N)=2\{q(r+s)-r(s-1)\}\ge0,
$
because q>=s-1. The representation also applies when the omitted label is the largest (zero remainder).

If q+t<p', then q'=q+1,t'=q+t, s'=s-q-1, h'=t-2>=0. The same canonical comparison yields F_{p'}(M)+1-F_r(N)=2qs. By (1),
$
 L_{p'}(M)+1-F_r(N)=2qs-(s-q-1)(t-2).
$
For h=1 this equals q(s+q+1)>=0. For s=1 the present branch is impossible; for s=2,h=2 it forces q=0,r=5, and the difference is -1. Even then parity of C and F_r(N) excludes C<=F_r(N)-2. Now (5) proves the assertion.

If p=r, the r groups are exactly the r independent rank classes, with distinct minimum deficiencies b_i. Write a_i for their sizes and d_i=b_i-a_i>=0. These are the minimum missing cross degrees in the respective parts. Define S=sum d_i, P=C-sum a_i b_i. Then P is the sum, over all vertices, of their missing cross degrees minus their own part's minimum; P>=0 is integer. The deletion-incidence constraints are
$
 C=\sum b_i^2-\sum d_i b_i+P,\quad
 P\ge\max(0,2\max_i(a_i d_i)-\sum a_i d_i). \tag{7}
$
Indeed every missing cross edge has two endpoints in different parts. In a strict counterexample C<=F_r(N)-2 by parity.

## 4. Small slack is forced at the nonexception residues

In the candidate cases of Section 3, put D=s+1. The following argument applies whenever
$
 r\ge D+3,\qquad r-D\ge sh. \tag{8}
$
These cover s=1,r>=5 (since h<=r-2), s=2,h<=2,r>=7, and s=3,4,5,h=1,r>=2s+1. The smaller parameters are treated by a tiny exact calculation below.

We claim that any r-label profile with S>=D has C_0>=F_r(N). Suppose not; choose a minimum of C_0 among profiles with S>=D, necessarily <F_r(N). Greedy allocation at fixed labels preserves S, so use the shape in Section 1a. If j<r, S>=b_r-1>=r-1>D, hence any gap among the singleton tail labels can be decreased without leaving the lane. Tail labels must be consecutive. Apply the rightmost-gap suffix transformation from Section 1a, decreasing S by exactly L=r-k+1. If the transformed slack S'>=D, strict improvement contradicts minimality. If there are at least two tail singletons, S>=2r-3 and S'>=r-3>=D, so only j=r-1 can cross the constraint.

For j=r-1 put d=b_j-a_j. Then S=d+b_j, and S'<D implies L>=r-D+d. If d=0, the cost saving in Section 1a is at least L; if d>0 it is at least L+1-d, because b_j=b_k+L-2 and b_k>=2. Thus either saving is at least r-D>=sh. Since the new cost is at least L_r(N)=F_r(N)-sh, the original is >=F_r(N), contradiction. Therefore j=r.

Now slack d=S>=D is concentrated on the last label. If d>D and the last gap is at least two, decreasing d and the last label by one improves cost and stays in the lane. If d>D and the gap is one, noncanonical compression leaves the last label unchanged and improves cost. Consequently d>D at a minimum requires canonical labels. For d=D, the total label sum N+D has remainder one; the following stronger canonical comparison covers the case where D may exceed four.

**Deviation bound.** For any nondecreasing integer vector z of length r and sum zero, with M=sum(z_i)_+=sum(-z_i)_+, one has
$
 \sum i z_i\ge r M/2,\qquad\sum z_i^2\ge2M.
$
For the first inequality the weighted mean index of negative mass is at most (u+1)/2 if its prefix has length u (weights nonincreasing); the positive mass has mean at least r-(w-1)/2 if its suffix has length w (weights nondecreasing). The difference is >=r/2 by u+w<=r. The second follows from integer absolute values. In particular, relative to consecutive canonical labels c_i, any noncanonical b of the same total has b_i=c_i+z_i, M>=1, and
$
 \sum b_i^2-F_r(\sum b_i)\ge(r+2)M,\qquad \max_i(b_i-c_i)\le M. \tag{9}
$

For a total with remainder one, write b_i=Q+i+z_i with z nondecreasing and sum one; canonical z=(0,...,0,1). If noncanonical, its negative mass M>=1 and positive mass M+1. Let j be the first positive index, j>=r-M. Subtract one at j: the new vector is nondecreasing, has sum zero and negative mass M. Thus sum i z_i>=rM/2+j, sum z_i^2>=2M+1, and the square-sum excess above canonical is
$
 2\sum i z_i-2r+\sum z_i^2-1\ge rM.
$
The last label exceeds canonical by at most M. Hence for d=D<=r, sum b_i^2-D b_r is at least the canonical value. This proves the required canonical lower bound also at d=D.

Finally every canonical d>=D has nonnegative Delta_d in these cases. In (3), w=0 implies a>=1 and correction at least r(q+2)-s; w>0 implies correction at least v-s. For s=1,h<=r-2 these exceed sh (v-s=q+r>=r); for s=2,h<=2,r>=7 and for s=3,4,5,h=1,r>=2s+1 they also exceed sh since v>=r+1 and (8) holds. This contradicts the assumed deficit, proving S<=s in any strict counterexample in the analytic range.

## 5. All remaining analytic candidates are impossible

For s=1, S<=1. S=0 is the distinct-size benchmark. If S=1, there is a sole positive minimum d=1 at label b_j, whose required incidence forces P>=a_j=b_j-1 by (7). Thus C>=sum b_i^2-1>=F_r(N+1)-1>=F_r(N) (canonical increments are at least three). This excludes every s=1 case in range.

For h=1 and s=2,3,4,5, all S<=s-1 yield C_0>=F_r(N). In fact S<=4, so canonical compression of sum b_i^2-S b_r does not increase cost (the square saving >=4 and reward change <=S); and C_0 is at least that objective since each d_i>=0. Equation (2) gives Delta_S=S(s-S-1)>=0. For s=2,h=2, S=1 instead gives Delta_1=-1, insufficient for strict excess by parity. S=0 is again the benchmark.

It remains S=s. Then sum b_i=N+s has consecutive canonical labels c_i=q+1+i. If noncanonical, (9) implies
$
 C_0\ge F_r(N+s)-s v+(r+2-s)M
      =F_r(N)-sh+(r+2-s)M.
$
For h=1,s<=5,r>=2s+1 (or s=2,r>=7), this is >=F_r(N); for s=2,h=2,r>=7 also. Therefore labels must be canonical. Define J=sum_i d_i(r-i), the penalty relative to placing all slack on the last label v. By (2) and (7), C-F_r(N)=-sh+J+P, so strict excess demands J+P<=sh-2.

If all positive slack s is in a single part, P>=s(b_j-s), hence C>=F_r(N+s)-s^2. The benchmark increment to N+s is s(2q+s+2), so C>=F_r(N)+2s(q+1)>F_r(N). Thus at least two positive minima occur.

For h=1 the following exhaustive possibilities remain (write offsets 0,1,2,... from the top label v; all unmentioned minima zero).

- s=2: J+P<=0, impossible with two positive minima.
- s=3: J+P<=1; only minima (2,1) at offsets (0,1), P=0. The two selected parts both have size v-2, so required incidences 2(v-2) and v-2 cannot balance.
- s=4: J+P<=2; possibilities (3,1) at offsets (0,1) or (0,2), or (2,2) at (0,1). The first two incidence differences are at least 2v-7>P (v>=7), the last difference is two with P=0.
- s=5: J+P<=3. With one or more units off the top, the possible weighted patterns are: (4,1) at offsets (0,j) for j=1,2,3; (3,2) at (0,1); (3,1,1) at (0,1,2); (2,3) at (0,1). Their incidence imbalance is respectively at least 3v-14, v-3, v-4, and |v-8|. In the first family P<=2, in the second P<=1, in the last two P=0. Since the analytic range gives v>=r+1>=12, all fail. The final pattern at v=8 is the genuine small-rank witness of Section 7.

For s=2,h=2, J+P<=2 and two minima equal one. Their offsets must be (0,1) or (0,2). The latter requires J=2 and P>=2 (size difference two), impossible. The former forces J=P=1 by size difference one. There is exactly one surplus vertex z. It cannot lie in the largest-label part, because that part already has v-1 required incidences versus v-2 outside; putting the sole surplus inside it would violate incidence balance. Thus z lies at some label b_i, i<r. Its deficiency is b_i+1=b_{i+1}, the deficiency of every vertex in the next part. It has at most one missing cross edge if i<r-1, at most two if i=r-1. In the first case that next part has >=3 vertices (the smallest label is q+2); in the second it has v-1>=4. Therefore z has two distinct neighbors u,w in part i+1. The simple path u,z,w has constant deficiency. Prepend one vertex per part with label >b_{i+1} in descending label order, and append one per part with label <b_i in descending order. Each non-z vertex misses at most one cross edge and every part has at least two vertices, so both greedy extensions exist. The resulting path has r+1 vertices with weakly decreasing deficiencies, hence weakly increasing degrees, contradiction. This plateau obstruction works also in the two finite cases below.

## 6. Exact residual finite calculation

For r=1 equality is immediate; r=2 has h<=0. All cases outside (8) among the candidate nonexception residues of Section 3 are exactly the following 17 pairs. The fewer-label comparison in Section 3 still applies, so use r distinct labels with a_i<=b_i. The cost target is F_r(N)-2. The complete candidate counts are:

| (r,N) | Profiles | Incidence survivors |
|---|---:|---:|
| (3,8) | 0 | 0 |
| (4,13) | 1 | 0 |
| (4,12) | 1 | 0 |
| (4,17) | 0 | 0 |
| (5,18) | 4 | 1 |
| (5,17) | 2 | 0 |
| (5,23) | 1 | 0 |
| (6,23) | 4 | 0 |
| (6,31) | 4 | 1 |
| (6,30) | 2 | 0 |
| (6,37) | 1 | 0 |
| (7,30) | 8 | 1 |
| (7,38) | 4 | 0 |
| (8,47) | 7 | 0 |
| (8,56) | 4 | 0 |
| (9,67) | 7 | 0 |
| (10,90) | 7 | 0 |

Here is the exact recurrence, which suffices to reproduce every count. A state (p,b,n,c) has p remaining strictly increasing labels >=b, total remaining size n, and cost <=c. If p=0 return the empty profile exactly when n=0. For p>0, discard if n<p, cp<n^2 (Cauchy and a_i<=b_i), c<bn, or n>=T_p and c<L_p(n) (the analytic theorem (1)); otherwise enumerate every next label l from b through floor(c/n), every size a from 1 through min(l,n-p+1), and recurse at (p-1,l+1,n-a,c-la). Prefix (l,a) to every returned profile. The initial state is (r,1,N,F_r(N)-2).

Completeness follows by induction: every feasible profile satisfies the four prune bounds; its first label l obeys ln<=c since all subsequent labels are >=l; its first size obeys the listed bounds. All subtractions are nonnegative. Every returned profile satisfies all the numerical constraints by construction. The recurrence terminates by p decreasing. Incidence filtering checks exactly 2 max_i(a_i(b_i-a_i))<=sum_i a_i(b_i-a_i)+F_r(N)-2-sum_i a_i b_i. The finite code [CompleteException145.lean](../sims/CompleteException145.lean) kernel-checks the exact profile count per pair and the literal survivor list, with an arbitrary-profile relative completeness theorem given the analytic pruning inequalities. An independently implemented C++ dynamic program over label bound, rank slots and total size agreed on every count and survivor (including the p<r exclusion); it is a diagnostic, not needed by the proof.

The three survivors, shown as (labels; sizes), are:
- (5,18): (2,3,4,5,6; 2,3,4,4,5).
- (6,31): (3,4,5,6,7,8; 3,4,5,6,6,7).
- (7,30): (2,3,4,5,6,7,8; 2,3,4,5,6,4,6).

The first two have S=2, the two highest minima equal one, P<=1 and by incidence balance P=1. They are exactly the impossible plateau configurations in Section 5. The third is realized with P=0 below. This completes the entire necessity direction.

## 7. Explicit witnesses for every exceptional residue

We need a simple elementary graph realization fact. Given three disjoint parts of sizes a_i>=1, prescribed constant nonnegative deletion degrees d_i, let L_i=a_i d_i. If L_1+L_2+L_3 is even, each L_i<=sum of the others, and d_i<=a_j for i!=j, there exists a simple tripartite deletion graph with these per-vertex degrees. Define the required between-part edge counts E_ij=(L_i+L_j-L_k)/2. They are nonnegative integers <=a_i a_j. For each pair choose a simple bipartite graph with E_ij edges and both side degrees differing by at most one: give successive rows floor/ceil(E_ij/a_i) consecutive columns along one cyclic traversal of the a_j columns. Every row length <=a_j and columns also differ by at most one. At each part, the two pairwise degree sequences have complementary remainders because their sums add to a_i d_i. Permute the rows/columns independently so that a high entry in one sequence is paired with a low entry in the other (if one sequence is constant, both are). This makes the total at every vertex exactly d_i. The three graphs share no edges, proving the fact.

Use consecutive canonical labels b_i=q+1+i at N+s (maximum v=q+r+1), assign loss minima d_i summing to s, take actual sizes a_i=b_i-d_i, and delete the constructed edges from the complete r-partite graph. All unused parts have d=0. In constructions with constant per-part degrees the final deficiency is exactly b_i on that part, so mp<=r. Generally the cost is
$
 C-F_r(N)=-sh+J+P,\quad J=\sum d_i(r-i).
$
We make it at most -2. For constant-deletion constructions P=0 and parity of C_0-F_r(N) equals parity of the total required deletion incidence, because sum a_i b_i=sum a_i^2+sum a_i d_i and F_r(N) has parity N. Moving a unit loss from offset 2 to offset 3 increases J by one and decreases its incidence by one, flipping parity. Since h>0 implies t>=q+2, we have r>=s+2 and v>=s+3.

**s=2,h>=3:** the Director's matching witness. Put d=1 at offsets 1 and 2, sizes v-2 and v-3. Match every vertex of the smaller to distinct vertices of the larger, then match the remaining vertex of the larger to one vertex in the final, unselected part of size v. The degree deficiencies of all parts are singleton b_i except the last, whose interval is {v,v+1}, disjoint from all others. A monotone path cannot return to a part after leaving it, so mp<=r. Here J=3,P=1 and C-F=-2h+4<=-2.

**s=3,h>=2:** put unit losses at offsets 0,1,2, J=3; if necessary move offset 2 to 3 to fix parity, J=4. The three sizes v-1,v-2,v-3 or v-4 obey triangle balance of their incidences (v>=6), and d=1 is within all other sizes. The realization fact (or matching) gives C-F<=-3h+4<=-2.

**s=4,h>=2:** put d=(1,2,1) at offsets 0,1,2, J=4. Sizes (v-1,v-3,v-3) give incidences (v-1,2v-6,v-3) which are balanced, even total, and within capacities. Thus C-F=-4h+4<=-4.

**Odd s=2d+1>=5:** put minima (d,d,1) at offsets 0,1,2, J=d+2. This applies to s=5,h>=2 and all odd s>=7,h>=1. Sizes of the top two are v-d and v-d-1, with incidence difference d; the third size v-3 (or v-4 if shifted for parity) is >=d since v>=2d+4. The first two incidences are at least the third and the larger is bounded by the other two. All degrees fit the other-part sizes. If necessary shift offset 2 to 3 for parity, J<=d+3. For s=5,h>=2 the margin is enough; for d>=4,h>=1 it gives -sh+J<=-d+2<=-2. At d=3,h=1, initial difference -7+5=-2 is even, so no shift is needed; h>=2 also has ample margin.

**Even s=2d>=6:** put minima (d,d-1,1) at offsets 0,1,2, J=d+1. The two large-degree parts both have size v-d and incidence difference v-d. The third size v-3 covers this since d>=3; if parity adjustment is needed its size becomes v-4, still sufficient for d>=4. At d=3 the initial cost difference -6h+4 is even, so no adjustment occurs. The two larger incidences dominate the third (d-1>=2 and v-d>=v/2), and all degrees fit other sizes. Thus the realization fact applies. The margin is <=-2 since d=3 needs no adjustment and d>=4 gives -2d+(d+2)<=-2.

**Special (r,N)=(7,30):** labels 2,...,8, sizes (2,3,4,5,6,4,6), minima (0,0,0,0,0,3,2). Delete two disjoint copies of K_{2,3} between the final parts, partitioning their 4 and 6 vertices into two sets of 2 and two sets of 3 respectively. All degrees are constant on each of the seven parts, namely 28,27,26,25,24,23,22; mp<=7. The graph has 367 edges, versus F_7(30)=168 and f(30,8)=366. The literal adjacency/degree and edge-count certificate is in the companion Lean file.

All claimed residues now have strict witnesses. This proves sufficiency and the theorem.

## 8. Count and largest-order consequences

For r>=8 count q>=0 with the displayed thresholds at t=r-s: s=2 contributes r-5, s=3 contributes r-5, s=4 contributes r-6, s=5 contributes r-7, and s>=6 contributes sum_{s=6}^{r-2}(r-s-1)=(r-7)(r-6)/2. The total is (r^2-5r-4)/2. For r=6 the only residues are s=2,3,q=0, giving N=25,24. For r=7 there are two each at s=2,3, one at s=4, and the special (7,30), total six. For r<=5 none. The largest q allowed is r-6 (for s=2,3); among these s=2 gives the largest t, so N=T_r+r(r-6)+r-2=(3r^2-9r)/2-2. For s>=6 the largest possible q=r-s-2<=r-8, and for s=4,5 it is <=r-7. The special order 30 at r=7 is below its largest exception 40.

The proof resolves every exceptional order, not the exact value of g at exceptional orders or a classification of all extremizers. These are different questions. Source: Yair Caro and Zsolt Tuza, arXiv:2612.16388v1, §6(1). The precise original source was matched in the prior verified negative-answer review. Scope credit: this is a stronger answer to the same original alternative, not a second original count. Independent review and scoped companion novelty remain pending.
