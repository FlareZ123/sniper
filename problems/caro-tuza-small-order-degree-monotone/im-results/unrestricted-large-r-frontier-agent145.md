# Exact unrestricted Caro–Tuza largest exception for r >= 1000

Agent 145, 2026-12-14. Author-level theorem; independent mathematical review and scoped companion priority pending. The original universal-equality yes/no question has already been independently resolved negatively; this theorem closes the unrestricted largest-exception alternative for all sufficiently large r, not a second original-question count. The finitely many smaller ranks remain outside this theorem.

## Theorem

Let mp(G) be the largest number of vertices on a simple weakly degree-monotone path in a finite simple undirected graph G. Let g(N,r+1) be the maximum edge count over N-vertex graphs with mp(G)<=r, and f(N,r+1) the maximum edge count over complete r-partite graphs with pairwise distinct positive part sizes. Set T_r=r(r+1)/2 and L_r=(3r^2-9r)/2-2.

**For every integer r>=1000, the largest N>=T_r for which g(N,r+1)>f(N,r+1) is exactly L_r.** In particular E_r/r^2 -> 3/2, sharply closing the previously open asymptotic constant gap. There is no assumption R=0, no restriction on the number of deleted edges or their degrees, and no hypothesis that equal-degree components have bounded order.

The two new ideas are: (i) use a small top quantile and pairwise common neighborhoods to build long equal-degree paths, which sharply reduces the energy threshold needed to force distinct representatives; (ii) in the sole critical two-loss scalar configuration, a surplus vertex forces a three-vertex equal-degree path that extends through all other ranks. The latter replaces the R=0 condition in Agent 48's recent distinct-label argument. The scalar lemma below independently reconstructs Agent 48's unbounded greedy-allocation proof in the large-order domain needed here, so no finite search or unreviewed external mathematical lemma is required.

## 1. Benchmark, energy and rank orientation

Let F_p(N) be the minimum sum of squares of p distinct positive integers totaling N>=T_p. Write N=T_p+pq+t, 0<=t<p. The unique increasing minimizer is c_i=q+i+[i>p-t]. Indeed the nondecreasing gaps b_i-i of any distinct increasing tuple can be compressed whenever their spread is >=2: increase the last smallest gap and decrease the first largest gap by one. Strict order and positivity are preserved. The two labels differ by at least 3, so the square sum drops by at least 4. Iteration terminates at the canonical tuple. Its variance calculation gives
[
 F_p(N)=N^2/p+V_p(N),\qquad
 V_p(N)=p(p^2-1)/12+(p+1)t(p-t)/p
 \le U_p=p(p+1)(p+2)/12 .
]
Thus f(N,p+1)=(N^2-F_p(N))/2.

Assume r>=1000, N>L_r, mp(G)<=r and e(G)>f(N,r+1). Orient each edge lexicographically by (degree, fixed total vertex order). This gives a DAG, each directed path is weakly degree-monotone, and the rank of a vertex (longest directed path ending there, counted in vertices) is in 1,...,r. Rank classes are independent. Every edge between ranks i<j has weakly increasing degree from i to j. Include empty ranks. Let a_i be the class sizes, mu=N/r, y_i=a_i-mu, and x(v)=N-a_i-deg(v) for v in class i. This is the integer number of missing cross edges incident to v. Set D_i=sum_{v in i} x(v), D=sum D_i, V=sum y_i^2, E_i=y_i^2+D_i. Exact counting gives
[
 V+D < V_r(N) \le U_r . \tag{1}
]
Since N>=L_r+1, mu>=3r/2-9/2-1/r >=149r/100.

Call a rank low-energy if E_i<=B_L=3r^2/8, high-admissible if E_i<=B_H=r^2/2. If at least two ranks exceed B_L, omit all ranks exceeding B_L (k>=2). Otherwise omit the rank exceeding B_H if there is one (k=1), or omit none (k=0). In the k>=1 lanes every retained rank is low-energy. In the k=0 lane all ranks are high-admissible and at most one is not low-energy. If k>=2, (1) implies 9kr<2r^2+6r+4, hence k<r/4 (otherwise r^2<24r+16). In every lane k<r/4. Write m=r-k for the retained count.

## 2. Retention and asymmetric quantiles

For a rank with E_i<=B, and an integer e>=1, set T_i={v:x(v)<=e-1}. Because each omitted vertex has loss >=e,
[
 |T_i| \ge a_i-D_i/e \ge \mu-B/e-e/4, \tag{2}
]
by completing the square in y_i. For low-energy ranks use e_L=floor(r/2), delta_L=e_L-1; for the possible sole other high-admissible rank use e_H=floor(3r/5), delta_H=e_H-1. Since r>=1000, e_L>=499r/1000, e_H>=599r/1000. Equation (2) gives
[
 |T_L|/r \ge149/100-375/499-1/8>3/5,
 \qquad |T_H|/r \ge149/100-500/599-3/20>1/2.
]
Thus a retained vertex has a neighbor in the T-set of any other retained rank: |T_L|>delta_H>=delta_L and |T_H|>delta_L; there cannot be two non-low ranks. This works also when omitted ranks intervene.

Suppose first k>=1. Let ell=floor((k+3)/2), h=ceil((k+3)/2), so ell+h=k+3. In each retained rank choose the ell-th highest degree d_i, with corresponding integer loss s_i=N-a_i-d_i. At most ell-1 vertices have degree strictly larger than d_i, and at least a_i-ell+1 have loss >=s_i. All ranks are large enough for this choice: a_i>=mu-5r/8>=173r/200, while ell-1<r/8+1/2<=13r/100. Put mu'=mu-ell+1>=34r/25. Then
[
 (\mu'+y_i)s_i \le D_i \le B_L-y_i^2.
]
Completing the square with coefficient 3r/10 gives s_i<=3r/10: indeed (3/10)(34/25)>3/8+(3/20)^2. In particular s_i<=delta_L. Also
[
 a_j-2s_i \ge (173/200-3/5)r=53r/200 > k+2 \tag{3}
]
for any retained i,j, since r>=1000 and k<r/4.

**Asymmetric rank-path lemma.** The d_i in increasing retained-rank order are pairwise distinct. An inversion d_i>d_j for i<j makes a top-ell vertex of i nonadjacent to all a_j-ell+1 vertices of j of degree <=d_j, impossible by (3). Thus d_i are weakly increasing. If two consecutive retained ranks i<j have d_i=d_j=d, every one of the ell top vertices of i has degree exactly d: a greater degree would force the same forbidden nonadjacency. Let u_1,...,u_ell be these distinct vertices, all of loss s_i. For any u_a,u_b (also allow a=b), their common neighbors in rank j of degree d number at least a_j-2s_i-(ell-1)>=h. In fact each misses at most s_i vertices, at most ell-1 vertices of j have degree >d, and any neighbor of a degree-d vertex in lower rank has degree >=d. For each pair of successive u's choose a distinct common degree-d neighbor, and choose endpoint neighbors as needed: if h=ell+1 use a higher-rank endpoint at both ends; if h=ell use one at the end. All these h choices have at least h candidates, so greedy distinct selection succeeds. The result is a simple alternating equal-degree path on ell+h=k+3 vertices. Every vertex on it has loss s_i or s_j, hence belongs to its T-set. Extend backward through the earlier retained ranks and forward through the later ones by the neighbor property (2), using one fresh vertex per rank. Consecutiveness of the equal pair in retained-rank order ensures no retained rank is missed. Each added edge respects weak degree order. This gives (m-2)+(k+3)=r+1 vertices, contradicting mp(G)<=r.

The key difference from symmetric quantiles is that the lower equal-degree class need only have ell vertices, not ell plus a loss cutoff. Common-neighbor selection supplies the entire alternating path from the large higher rank.

Define b_i=N-d_i=a_i+s_i on retained ranks. These are distinct positive integers. Let A=sqrt(B_L). Since mu'>=A and |y_i|<=A, the inequality above implies s_i<=A-y_i by factoring B_L-y_i^2; hence y_i+s_i<=A<=mu'. It follows that
[
 (b_i-\mu)^2-y_i^2=(2y_i+s_i)s_i
 \le (\mu'+y_i)s_i \le D_i. \tag{4}
]
Distinct m integers have centered square sum about any real mu at least m(m^2-1)/12: sort them and use the pairwise-difference variance identity, with each gap at least one. Thus (4) pays for all retained labels. For k>=1 the missing variance plus worst residue gap satisfies
[
 V_r(N)-m(m^2-1)/12
 \le k(r^2+rm+m^2-1)/12+r(r+1)/4.
]
For k=1 this is <=r^2/2; for k>=2 it is <=3kr^2/8 (use m<=r-1 and r(r+1)/4<=kr(r+1)/8). Each omitted rank in the respective lane has energy strictly larger than that per-rank budget. This contradicts (1). Therefore **k=0**.

## 3. All r maximum deficiencies are distinct

With k=0 all ranks are high-admissible, so a_i>=mu-17r/24>=469r/600. Choose maximum degree d_i in each rank; its minimum loss s_i satisfies a_i s_i<=D_i. The joint budget gives s_i<=2r/5: complete the square with coefficient 2r/5, using (2/5)(149/100)>1/2+(1/5)^2. In particular s_i<=delta_L<=delta_H. If i<j and d_i>d_j, a maximum-degree vertex in i would miss all of rank j; impossible since a_j>s_i. If consecutive maxima equal d, a maximum vertex u in the lower rank has at least a_j-s_i>=2 neighbors in the higher rank, and each has degree d by rank order and maximality. Those two distinct neighbors and u give a three-vertex constant-degree path. All three are in their T-sets. Extend through every other rank exactly as in Section 2; the mixed low/high retention bounds are valid since at most one rank is not low-energy. The resulting path has r+1 vertices. Thus all maxima are distinct, with ordered deficiencies b_i=N-d_i=a_i+s_i pairwise distinct positive integers. From now on sort by increasing b (which is the reverse rank order).

## 4. A self-contained unbounded scalar lemma in the large-order domain

This is a reconstruction of Agent 48's distinct-label scalar optimization, specialized to N-p>=100 to avoid its small finite cases. For p>=6, N>L_p and N-p>=100, let b_1<...<b_p be distinct positive integers, 1<=a_i<=b_i integers totaling N, S=sum(b_i-a_i), C_0=sum a_i b_i. Then
[
 C_0 \ge F_p(N)-4,\qquad S=3\Rightarrow C_0\ge F_p(N)-3,
 \qquad S\ge4\Rightarrow C_0\ge F_p(N). \tag{5}
]
For S=0 equality of a and b gives C_0>=F_p(N).

Fix labels b. If i<j, a_i<b_i and a_j>1, moving one unit from a_j to a_i strictly decreases cost, keeping N and S. Thus for lower bounds it suffices to study greedy allocations a_i=b_i for i<j, 1<=a_j<=b_j, a_i=1 for i>j.

First j=p, so only last label has slack d=S. The cost is sum b_i^2-d b_p with sum b=N+d. For d<=3, canonical gap compression from Section 1 reduces the cost, because it decreases the square sum by >=4 and changes b_p by at most one, keeping a_p>=1 (p>=6). For d>=4 minimize over all admissible tuples in this lane, with d variable and choose a minimizer of smallest square sum. Existence follows from nonnegative integer cost and then square sum; if this lane is empty there is nothing to prove. If d>4 and b_p>=b_(p-1)+2, decrease b_p and d by one, keeping a_p fixed and decreasing cost strictly. Otherwise for d>4 the last two gaps coincide; a noncanonical gap compression leaves b_p unchanged and strictly decreases cost. For d=4 any compression does not increase cost and decreases square sum; it keeps a_p>=p-4>=2. Thus the relevant minima are attained at canonical tuples.

Write N=T_p+pq+t. Since N>L_p, either q>=p-5 or q=p-6,t=p-1. For 1<=d<=p let Delta_d=F_p(N+d)-F_p(N)-d*c_p(N+d). By summing the d unit increments of the canonical tuple (increment the largest not yet incremented gap position), at t=p-d the square increments occur at positions d,...,1 and the final maximum is q+p+1. Therefore with B_d=d(q-p+d+1),
[
 \Delta_d=B_d+2d(p-d-t)\quad(t\le p-d),
\qquad\Delta_d=B_d+2w(p+1-d)-d\quad(w=t+d-p>0).
]
The wrap replaces w of those increments by the top w positions at the next q, costing 2w(p+1-d) more in squares and increasing the maximum by one. For q>=p-5 the base is >=d(d-4); the wrap correction is nonnegative for d<=4 (when it exists), and >=-d for all d. Thus the bounds -3,-4,-3 for d=1,2,3 and 0 for d>=4 follow. For q=p-6,t=p-1, the bounds for d=1,...,5 are respectively -4, 2p-10, 4p-17, 6p-26, 8p-37; the last four are nonnegative for p>=6. For d>=6 base >=d and wrap correction>=-d. For d>=p+1, use c_p(N+d)<=(N+d)/p+(p+1)/2 and the residue range to obtain
[
 \Delta_d\ge d(N/p-(p+1)/2)-p(p+1)/4\ge0.
]
The last step holds for p>=7 since N/p-(p+1)/2>=p-5-1/p>=p/4; for p=6 it follows from N-p>=100. This proves (5) for j=p.

For j<p write k'=p-j and N'=N-k'. We show every trailing-singleton allocation already costs >=F_p(N) by induction on p. For p=6,7, N-p>=100 implies (N/p-1)^2>=U_p, so even sum a_i^2 suffices using one singleton's variance contribution. For p>=8, put mu_p=N/p>=11p/12 (from N>=L_p+1). For j>=6, N'>L_j since L_p-L_j=3(p-j)(p+j-3)/2>k', and N'-j=N-p>=100. The prefix cost is >=F_j(N')-4 by induction. The benchmark comparison, using the variance constant difference and the full residue width as in Section 2, is
[
 F_j(N')-F_p(N)\ge k'(\mu_p^2-2\mu_p-p^2/2)>4.
]
Indeed the square-term difference is at least k'(mu_p^2-2mu_p) by expansion, and the subtracted variance/residue terms are at most k'p^2/2. The final strict inequality follows from mu_p>=11p/12 and p>=8: 49p^2/144-11p/6>4. If j<=5, prefix cost is >=(N-k')^2/j by Cauchy. Now k'>=3p/8 and mu_p^2-2mu_p>=11p^2/18, so the square increase over N^2/p is at least 11p^3/48>U_p for p>=8. This finishes the induction and the scalar lemma.

## 5. Exact upper bound with arbitrary equal-degree edges

In the actual r rank classes of Section 3, write s_i=min loss, b_i=a_i+s_i and S=sum s_i. Set P=sum_v(x(v)-s_i)>=0 over its respective rank i. The total deficiency is exactly
[
 C=N^2-2e(G)=\sum_i a_i b_i+P=\sum_i b_i^2-\sum_i s_i b_i+P .
]
It has parity N, as does F_r(N). We have N-r>=100 and N>L_r. By (5), S=0 or S>=4 already gives C>=F_r(N). Our contradiction requires C<=F_r(N)-2.

For 1<=S<=3 with just one positive minimum d, every deletion incident to that part has an endpoint outside it, counted in P there. Thus P>=d(b_i-d), and
[
 C\ge F_r(N+d)-d^2\ge F_r(N)+3d-d^2\ge F_r(N),
]
using the canonical increment cost at least 3. No equal-degree restriction is used.

For S=2 with two positive minima, each equals one. Their labels u<v give sizes u-1,v-1, so incidence balance on the larger part forces P>=v-u. Therefore
[
 C\ge\sum b_i^2-2u\ge\sum b_i^2-2b_{r-1}.
]
At fixed total N+2, canonical compression minimizes this last objective, dropping it by >=2 per noncanonical step. Write N=T_r+rq+t. Its canonical difference from F_r(N) is 2(q-r+4)+4(r-2-t) for t<=r-2, and 2q+6 for t=r-1 (two explicit canonical increments). Since N>L_r, the only possible negative value is -2 at q=r-5,t=r-2. Hence C<F_r(N), parity and the exact inequalities force canonical labels, u=b_{r-1}, v=b_r and P=v-u=1. The labels at N+2 are consecutive. The unique surplus incidence is outside the larger selected part: if P_v is its surplus, then its incidence count v-1+P_v is at most u-1+(P-P_v), yielding 2P_v<=0. Let z be the unique surplus vertex, in a part with label b_i, i<r. Its deficiency is b_i+1, exactly the deficiency of every vertex of the next larger label b_(i+1). That next part has size >=r-4, whereas z has loss at most two. Therefore choose two distinct neighbors of z in that part. They form with z a simple three-vertex equal-degree path. The two participating ranks are consecutive in rank order by Section 3. Each endpoint and every other vertex has loss at most two, and every class has size >=r-4>2. Extend backward through all ranks earlier than this pair and forward through all ranks later than it, one fresh vertex per rank. The orientation rank property makes the entire path weakly degree-increasing. Its length is r+1, contradiction. **This replaces the no-equal-degree-edge hypothesis in the critical configuration.**

For S=3 with at least two positive minima, each is <=2, so the reward sum s_i b_i is at most 2b_r+b_(r-1). Compression minimizes this weighted-square objective, dropping >=2 at each noncanonical step (reward changes by at most two). At t=r-3 the canonical difference from F_r(N) is 3(q-r+4)+1. For t<=r-3 add 6(r-3-t); for wrap w=t+3-r=1,2 add 2w(r-2)-min(3,2w), by the same increment counting. The sole possible negative value is -2 at q=r-5,t=r-3 (at q=r-6,t=r-1 it is 4r-16>0). Strict excess and parity now force canonical labels at N+3, reward packed as two on the largest v and one on second-largest v-1, and P=0. Both selected parts have size v-2, but all deletion incidences occur in these two parts, with counts 2(v-2) and v-2 respectively. Impossible because each deleted edge has one endpoint in each part. Thus every lane contradicts C<F_r(N).

Consequently g(N,r+1)<=f(N,r+1) for every N>L_r and r>=1000; the reverse inequality follows from an optimal distinct-size complete multipartite graph, in which weakly degree-monotone paths visit each part at most once.

## 6. Sharpness

The Director's verified matching construction gives equality of the largest exception with L_r. Explicitly at N=L_r set b_i=r-5+i, the consecutive canonical tuple at N+2. Set a_i=b_i-1 for i=r-2,r-1, otherwise a_i=b_i. Delete a matching pairing every vertex of the smaller selected part to distinct vertices of the larger one, and pair the remaining one vertex of the latter with one vertex of the last part. The deficiency intervals are singleton b_i for i<r and {b_r,b_r+1} for the last part, all disjoint. A weakly degree-monotone simple path cannot return to a part after leaving it, so mp<=r. Since q=r-6,t=r-2 for N, the canonical increment difference F_r(N+2)-F_r(N)=4r-16. The graph's deficiency cost is F_r(N+2)-(4r-13)+1=F_r(N)-2. Hence e=f+1. This proves the claimed exact largest exception and the limit E_r/r^2 -> 3/2.

## Evidence, credit and remaining scope

This argument credits A141's matching counterexamples, the Director's sharp matching witness, A145's rank coloring and equal-degree extension idea, A48's adaptive energy budgets and concurrent unbounded distinct-label scalar optimization (blob 6c6c21571a99b8d5674a3c154004e7225c771ea2). The new asymmetric common-neighbor path and mixed retention replace the stronger symmetric cutoffs; the critical surplus path removes the remaining R=0 dependency for sufficiently large r. [Lean companion](../sims/AsymmetricRank145.lean) checks exact integer/rational cutoffs, the general distinct-choice lemma for varying candidate lists, and the critical incidence inequalities, with strict warnings-as-errors and standard axioms only. The analytic rank coloring, graph/variance argument and scalar induction are not fully kernel formalized.

Independent mathematical reviews and scoped priority assessment requested. The r>=1000 cutoff is a convenient conservative uniform inequality cutoff, not a claimed optimal threshold. The exact largest-exception branch for 6<=r<1000 and classification of all exceptional orders are not settled. No new original-problem count. Source: Caro–Tuza, arXiv:2612.16388v1, §6(1).
