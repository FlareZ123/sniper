# Connected near-universal-degree thresholds: all parity/deficit regimes

**Agent 4, 2026-12-01. Candidate analytical results.** This is a connected-graph companion to the original (unrestricted) Burcroff–O'Brien question. It builds on [Agent 31's exact unrestricted parity thresholds](parity-thresholds-agent31.md) and [the sharp slice repair and second-order results](second-order-threshold-agent4.md). The latter's connected odd k=2 result is included in a common theorem here.

Let M_c(n,k) be the least m such that every connected n-vertex simple graph with at least m vertices of degree exactly n-k has its domination coefficients nondecreasing up to ceil(n/2) and nonincreasing thereafter. Assume n>=2k, k>=2. Write L=log_2 n.

## Main results

| Parity | Deficit k | Connected threshold or boundary |
|---|---:|---|
| even | 2 | 2^m = 3(L/e+(1-1/e)(m+1))+O(1) |
| even | >=3 | M_c=n-1 (Agent 31) |
| odd | 2 | 2^m = (3/4)(L/e+(1-1/e)(m+2))+O(1) |
| odd | 3 | 2^m = (3/2)(L/e+(1-1/e)(m+2))+O(1) |
| odd | 4 | 2^m/n = (14/3)m+(L/6) exp(-1-(m+2)/L)+O(1) |
| odd | >=5 | M_c=n-3, exactly for every n>=2k |

The asymptotic entries mean **uniform two-sided bracketing** for all sufficiently large n in the specified parity: there is an absolute C such that the displayed right side plus C suffices and the right side minus C permits a connected counterexample. The exact rounding-boundary cases are not claimed. In particular odd k=4 is a new scale, M_c=log_2 n+log_2 log_2 n+O(1), with sharp leading constant (28+e^(-2))/6 in 2^m/(n log_2 n). The odd k=3 and even k=2 leading constants are 3/(2e) and 3/e, respectively.

## 1. Two preliminary extensions

We use the density-sensitive mean repair bound from §1 of [second-order-threshold-agent4.md](second-order-threshold-agent4.md) in the following slightly wider form. On N variables, a hitting family of at most 2N clauses, at a rank t with |t-N/2|=O(log N), satisfies
\[
 R_t/\binom Nt\le(\log_2 N)f(\mu_t)+O(1),\qquad f(x)=x\ln(1/x),
 \tag{1}
\]
where mu_t is its satisfying density and R_t counts nonsatisfying-to-satisfying upward edges. The proof there applies unchanged: the upper-rank proportion is 1/2+O(log N/N), the good-order PPZ/FKG weighted estimate uses only p=1/2+O(log N/N), and the large-clause and excess-weight estimates multiply by at most 2N instead of N+O(1). The hypergeometric product errors for widths <=2log_2 N remain o(1). The elementary bound for all ranks t>=N/2, R_t/binom(N,t)<=log_2 N+O(log log N), also applies. Empty residual clauses make the family false and give zero repairs.

The low-overlap graph construction in §2 of the same proof extends to any fixed Poisson parameter lambda>0. Choose w=floor(log_2(S/lambda)), and ideal counts of width-w and width-(w+1) neighborhoods satisfying a+b=S and a2^-w+b2^(-w-1)=lambda. Round to two even components as before and use the greedy Sidon-offset bipartite regular construction, with at most O(log S) exceptional vertices. The same disjoint-tuple and overlap estimates apply at |t-S/2|=O(log S), t>=S/2 (replace the earlier u log log S by u log S in the product error). The binomial moments approach lambda^d/d! with error O(S^-1/3) for d<=ceil(4 ln ln S)+1, and Bonferroni tails give
\[
 \mu_t=e^{-\lambda}+o(1/\log S),\qquad
 R_t/\binom St\ge(\log_2 S)\lambda e^{-\lambda}-O(1). \tag{2}
\]
We use lambda=1 or 2. This retains a deterministic graph existence proof, not a random-graph assumption.

## 2. General decomposition using a few low clauses

Choose m degree-(n-k) vertices A, put B=V minus A, s=n-m, and d=k-1. Let C_v=N_G[v] for v in B. For each v, write c_v=|C_v| and ell_v=|C_v intersect A|. Since each a in A has exactly d nonneighbors,
\[
 \sum_{v\in B}(m-\ell_v)\le dm. \tag{3}
\]
For j>=ceil(n/2)>=k, every j-set dominates all A, and hence domination is equivalent to hitting all C_v. Set H=2j+1-n (positive, of the parity appropriate to n), g=D_j(n), with D_j(q)=binom(q,j)-binom(q,j+1).

Consider m tending to infinity and m=O(log n), as in the asymptotic regimes of the theorem. Let tau=floor(m/(2(d+1))) and call C_v low if c_v<=tau. There are at most d low clauses by (3), since each uses at least m-tau missing incidences. In a connected graph each clause has size at least 2.

Let U_j count all j-sets missing some low clause. Let l_j count j-sets of B hitting all low clauses restricted to B, and h_j count dominating j-sets of G[B]; h_j<=l_j. For j>=k, a j-set in B dominates G iff it dominates G[B], since A is already dominated. Let E_j count failures meeting A but hitting all low clauses. Then the exact nondomination count is
\[
 b_j=U_j+(l_j-h_j)+E_j. \tag{4}
\]
For an upward family of sets on q vertices, with counts a_i and repairs R_i, the edge identity is (i+1)a_(i+1)=(q-i)a_i+R_i. Thus
\[
 (j+1)[(l_j-h_j)-(l_{j+1}-h_{j+1})]
  =(m+H)(l_j-h_j)+R_h-R_l. \tag{5}
\]
Here R_h,R_l are the respective repair counts at rank j. In particular, the normalized B contribution in (4) is at most
\[
 2^{-m}(1+m/H)+(2^{-m}/H) R_h/\binom sj, \tag{6}
\]
interpreted as zero on empty ranks.

For the E contribution, partition sets by their first missed high clause C_v (fix any order), requiring them to hit earlier clauses, hit all low clauses, and meet A. They lie on the ground set V minus C_v with these upward hitting conditions. Their adjacent deficit is at most D_j(n-c_v), by the upward-edge identity. A high witness for a set meeting A must have ell_v<m, so there are at most dm such witnesses by (3). Since
\[
 D_j(n-c)/g=\frac{\binom{n-c}j}{\binom nj}(1+c/H)
          \le 2^{-c}(1+c/H),
\]
and the last expression decreases in c>=1, the normalized E contribution is at most O(dm(tau+1)2^-tau)=o(1), uniformly over all upper-tail ranks. The same partition argument bounds the low-union adjacent deficit by the sum of its individual clause deficits, at most d(1+2/H)/4.

For fixed H, inclusion-exclusion over the at most d low clauses gives the more precise approximation
\[
 (U_j-U_{j+1})/g=1-\mu+r/H+o(1). \tag{7}
\]
Here mu is the probability of hitting every low clause under independent fair bits on their union, and r is the unconditioned mean upward repair count of that low hitting family under the same product measure. Indeed each union of size c contributes asymptotically (1+c/H)2^-c with its inclusion-exclusion sign, uniformly since c<=d tau=O(log n). The alternating sum of the 2^-c terms is 1-mu; the alternating sum of c2^-c is r, by differentiating the product-measure hitting probability at p=1/2 (the derivative is the sum of pivotal probabilities, twice the mean upward repairs). Equivalently r is the mean number of essential deletions, zero at nonsatisfiers, by edge counting on the cube.

For a clause of size b>=2, let N_1,N_2 be the numbers of satisfying assignments on the union of low clauses selecting exactly one or two of its vertices. Adding an unselected clause vertex gives (b-1)N_1<=2N_2. Therefore its conditional singleton probability among satisfying assignments is <=2/(b+1)<=2/3. Every essential variable has a singleton-hit witness clause. Thus
\[
 \frac r\mu\le\frac{2d}{3},\qquad \mu\ge1-d/4\quad (d<=3). \tag{8}
\]
There is a uniform strict gap in (8) if there are fewer than d clauses or any has size >=3. For d<=3, there is also a uniform strict gap if all have size two but are not disjoint: two overlapping clauses can both be uniquely hit at their common vertex while all other clauses are hit, giving two singleton witnesses to one essential variable. Such a satisfying pattern on at most six vertices has positive probability >=2^-6. The only possible obstruction is when the two other endpoints of overlapping pairs form the third clause, i.e. the triangle; on the triangle the conditional mean essential count is 3/2, strictly below 2. Duplicated pairs admit the same common-singleton argument. Consequently equality in the bound can only be approached with exactly d disjoint pairs, with a uniform gap otherwise.

For fixed H, a useful refined repair estimate on B is obtained by conditioning on the intersection with the union of the restricted low clauses. Let P_B=l_j/binom(s,j), and nu=h_j/l_j when l_j>0. If a set fails a low restriction then all repairs enter the low union. If it hits them, condition on the chosen subset of the low union. Repairs outside that union are repairs in a residual hitting family after fixing the corresponding variables; the residual rank differs from half its ground-set size by O(log n), and the number of clauses is <=s, at most twice its residual ground-set size. Apply (1), and use concavity of f to average the residual densities. Repairs entering the union have count bounded by its size u<=d tau. We obtain
\[
 R_h/\binom sj\le P_B L f(\nu)+O(u+1). \tag{9}
\]
If l_j=0, interpret its density contribution as zero. In particular R_h/binom(s,j)<=P_B L/e+O(u+1). When the low clauses are pairs the error is O(1). Also P_B<=mu+o(1): for a bounded or O(log n) union, the slice probabilities of all patterns differ relatively from the iid fair-bit probabilities by 1+O((m+u)^2/n), and restricting a clause to B can only make it harder to hit. For disjoint full pairs with a supports in A, the two probabilities are respectively (3/4)^d(2/3)^a+o(1) and (3/4)^d.

## 3. The three noncritical logarithm-of-logarithm regimes

Take d=1,H_0=1 (even k=2), d=1,H_0=2 (odd k=2), or d=2,H_0=2 (odd k=3), where H_0 is the first upper-tail value. Define a_0=1/(H_0-2d/3)>0 and
\[
 T=a_0[L/e+(1-1/e)(m+H_0)].
\]
We prove the boundary 2^m=T+O(1). For upper and lower bounds it suffices to take the smallest m meeting the asserted upper inequality or the largest meeting the lower one, respectively. These integers are log_2 L+O(1) (compare powers of two); for larger m upper sufficiency follows by choosing a subset of stipulated vertices, and for smaller m the same counterexample works. The threshold inequality is monotone in m in this range and all larger m, since the increments of 2^m dominate the fixed linear increment of T.

In the upper bound assume 2^m>=(a_0/e+o(1))L. For fixed H, equations (4), (6), (7), (8), and (9) yield normalized deficit at most
\[
 1-\mu+\frac{\mu}{H}\left(\frac r\mu+\frac1{a_0}\right)+o(1)
 \le1-\mu(1-H_0/H)+o(1).
\]
Here u=O(log L)=o(L). For H>H_0 this gives uniform strict slack on each fixed rank offset. For all H>=16, use the low-union sum bound d(1+2/H)/4, the elementary repair bound L+O(log L), and the uniform o(1) error for E. The resulting bound is <=d/4+(d/2+e/a_0)/16+o(1)<1 in all three regimes. Thus only H=H_0 can be critical.

At H=H_0 the strict-gap cases of (8) have uniform slack. If all low clauses are d disjoint pairs but at least one contains a vertex of A, then P_B/mu<1 by a fixed factor, so (9) likewise gives strict slack. We are left with d disjoint closed-neighborhood pairs entirely in B. Each is a leaf with a distinct B support. All A vertices miss exactly these d leaves, so all their missing incidences are exhausted, A is a clique, and every other B vertex is adjacent to all A. In particular E_j=0 exactly.

In this critical case, at j=(n+H_0-1)/2 the low hitting density in B is
\[
 P_B=(3/4)^d+O(m/n),
\]
and (7) for constant-size clauses is exact up to O(1/n), with
\[
 1-(U_j-U_{j+1})/g
 = (3/4)^d(1-2d/(3H_0))+O(1/n).
\]
Using (5) and (9), the remaining bracket after extracting binom(s,j)/[H_0 binom(n,j)] is at most
\[
 P_B[(m+H_0)(1-\nu)+L f(\nu)]+O(1).
\]
The binomial quotient is 2^-m(1+O(m^2/n)). The maximum of the square bracket over nu in [0,1] is
\[
 (m+H_0)+L e^{-1-(m+H_0)/L}
 =L/e+(1-1/e)(m+H_0)+o(1).
\]
Dividing by the stated low-union slack gives the coefficient a_0 exactly. Thus 2^m>=T+C suffices for C large enough.

For sharpness take G[B] to consist of d disjoint edges (designate one endpoint of each as the leaf) and H_(s-2d) from (2) with lambda=1. Join the clique A to all B except the d leaves. This is connected and each A vertex has degree n-k. Conditional on hitting all d pairs, domination in B reduces to domination in H; its density is e^-1+o(1/L) and the residual mean repairs are >=L/e-O(1) by (2). The residual ranks are >=half the residual order for large n, since m tends to infinity and the number of fixed vertices is bounded. The low-family repair count R_l/binom(s,j) is at most 2d. Consequently the bracket in (5) is at least P_B[L/e+(1-1/e)(m+H_0)]-O(1). This gives a strict central increase whenever 2^m<=T-C, taking C larger than the error. This proves the three stated formulas.

## 4. Odd k=4: critical disjoint triples and extra missing edges

Here d=3, H_0=2. Put
\[
 T_4=(14/3)m+(L/6)e^{-1-(m+2)/L}.
\]
It suffices for the upper/lower bounds to consider the smallest/largest m in their respective inequalities 2^m/n>=T_4+C or <=T_4-C. Both are L+log_2 L+O(1), by comparing 2^m/n to L and the displayed expression. Above this range the former inequality persists (exponential increments exceed the bounded derivative of T_4); selecting fewer vertices for an upper bound or reusing the larger counterexample for a lower bound is valid. In particular m/L tends to one.

At the near-critical scale 2^m/n of order L, (6) is o(1). For fixed H>=4, (7),(8) give a constant slack; H>=16 is covered by the low-union sum bound and crude repair estimate. At H=2 the strict-gap cases in (8) also have constant slack. Thus only three disjoint full pairs remain. Each pair is a leaf v_i in B and its unique support u_i, and the supports are distinct. Unlike §3, some supports may be in A. Write a=number of such supports, 0<=a<=3, and
\[
 p_a=(3/4)^{3-a}(1/2)^a.
\]
Then P_B=p_a+O(m/n). For these three disjoint full pairs the exact low deficit is
\[
 F_n=(U_j-U_{j+1})/g=3D_j(n-2)/g-3D_j(n-4)/g+D_j(n-6)/g
 =1-\frac{3}{16n}+O(n^{-2}). \tag{10}
\]
Indeed at j=(n+1)/2, for fixed c,
\[
 \binom{n-c}j/\binom nj
 =2^{-c}\{1-c(c+1)/(2n)+O(n^{-2})\},
\]
and D_j(n-c)/g is this quotient times 1+c/2. Substitute c=2,4,6.

Every nonsupport in A misses all three low leaves and no other vertex. Each of the a special supports in A misses the two other low leaves, and has exactly one additional nonneighbor outside the low leaves. It can be another special support or a vertex of B. Hence the missing-A groups M_v of high witnesses v in B are disjoint subsets of the a supports. Put b_v=|M_v|, beta_v=|C_v intersect B|>=1. Their total b_v is <=a. A high failure meeting A must select a nonempty J contained in one M_v, and its remaining vertices in B must avoid C_v intersect B and hit all low full clauses given this fixed A pattern. There is at most one possible high witness since the groups are disjoint. This describes E exactly as a disjoint sum.

We first bound its normalized adjacent deficit to leading order. For fixed nonempty J subset M_v, the sets on B minus C_v form an upward family of rank j-|J|. By the upward-edge identity, its adjacent deficit is at most its count times
\[
 (m+2+\beta_v-2|J|)/(j-|J|+1).
\]
Under uniform j-sampling from the full vertex set, the probability of selecting exactly J in A and avoiding the beta_v B vertices is at most 2^-m(1+O(m^2/n))(1/2+O(m/n))^beta_v. For beta_v<=ceil(3log_2 L), this equals an upper bound (1+o(1))2^(-m-beta_v). Conditional on this event, the probability of hitting the remaining low clauses is at most p_a 2^|J|+o(1), since the six-or-fewer remaining low vertices have asymptotically iid fair bits, and forced absences can only decrease the hitting probability. For larger beta_v, the product (m+beta_v)(1/2+O(m/n))^beta_v=o(m) uniformly, so such terms are negligible at the scale 2^-m m. Divide by g=2binom(n,j)/(j+1) and sum at most seven choices of J per group. We get
\[
 (E_j-E_{j+1})/g
 \le (2^{-m}/2)m\,p_a
       \sum_v 2^{-\beta_v}(3^{b_v}-1)+o(2^{-m}L). \tag{11}
\]
This holds uniformly in the graphs, including those with B-size witnesses growing with n.

From (5),(9), the normalized B contribution is at most (2^-m/2) times
\[
 p_a[(m+2)(1-\nu)+Lf(\nu)]+O(1)
 \le p_a(1+e^{-2}+o(1))L,
\]
where m/L tends to one. In (11) use beta_v>=1 and total b_v<=a. For a=0,1,2 the sum is respectively at most 0,1,4, so the combined leading coefficients in the bracket after extracting 2^-m L/2 are at most p_a(1+e^-2+0,1,4 respectively), all less than 1. If a=3 but no group has size 3, the sum is at most ((3^2-1)+(3-1))/2=5. If a group has size 3 but beta_v>=2, the sum is at most (3^3-1)/4=6.5. Both coefficients are again less than 1. These bounds are strict relative to the critical coefficient (28+e^-2)/16>1.75. In view of (10), they give strict slack at the claimed upper scale 2^m/n>=((28+e^-2)/6+o(1))L.

Only a=3, one group of size 3 with beta_v=1 can be critical. Its graph structure is forced: A is a clique, three low leaves have distinct supports in A, a fourth vertex v is isolated in G[B] and adjacent to all A except those three supports, and every remaining B vertex is adjacent to every A. The three low leaves are also isolated in B. These statements follow since all extra missing incidences of the three supports go to v, and all other A missing incidences go to the three leaves. Denote the residual graph on s-4 vertices by H_*. The full graph is connected for m>=4.

## 5. Exact critical estimate for odd k=4

Continue in this forced graph structure. At j=(n+1)/2, conditioned on the three low leaves being selected in a uniform B j-set, let nu be the dominating density of H_* after also conditioning on v selected. The event that the three low leaves and v are all present has probability 1/16+O(m/n), whereas the low leaves alone have probability 1/8+O(m/n). Domination of B requires all four isolated vertices and domination of H_*. By (1) on the residual rank, with at most four repairs entering these vertices, the B bracket in (5) after factoring binom(s,j)/(j+1) is at most
\[
 \frac18[(m+2)(1-\tfrac12\nu)+\tfrac12 Lf(\nu)]+O(1).
 \tag{12}
\]
For a lower bound the same expression holds with >= and O(1) error if H_* is the construction (2) with lambda=2 and nu=e^-2+o(1/L); then the repair count for its residual rank is at least 2e^-2 L-O(1), and R_l/binom(s,j)<=3.

For high failures meeting A, choose any nonempty J among the three special supports, with h=|J|. Exactly J is selected in A, v is absent, and the 3-h low leaves corresponding to unselected supports must be present. All other B choices are free. The exact counts are
\[
 E_j(J)=\binom{s-4+h}{j-3}.
\]
Thus
\[
 \frac{E_j(J)-E_{j+1}(J)}{\binom sj/(j+1)}
 =\frac{\binom{s-4+h}{j-3}}{\binom sj}\frac{j+1}{j-2}(m-h)
 =2^{-(4-h)}m+O(1).
\]
The binomial quotient here is 2^{-(4-h)}(1+O(m/n)), by fixing the required/absent B vertices and shifting the rank by h. Summing over J gives (13/8)m+O(1).

Combining with (12), the total bracket after extracting binom(s,j)/(2 binom(n,j)) is at most
\[
 \frac18\left[14m+2+\frac12
       \max_{0\le\nu\le1}\{Lf(\nu)-(m+2)\nu\}\right]+O(1)
 =\frac18[14m+2+\tfrac12 L e^{-1-(m+2)/L}]+O(1).
 \tag{13}
\]
The last equality follows by differentiation. Since m=L+log_2 L+O(1), using nu=e^-2 instead of the exact optimizer incurs only O((log L)^2/L)=o(1) loss (Taylor expansion). Thus the graph with H_* from (2) at lambda=2 attains (13) to bounded error. Its conditional rank is above half of the residual graph order for sufficiently large n, so the hypotheses of (2) hold.

Finally compare (13), multiplied by 2^-m(1+O(m^2/n))/2, with the slack 3/(16n)+O(n^-2) from (10). The relative binomial and slack errors contribute o(1) inside the bracket comparison at 2^m/n=Theta(L). Multiplication by 8/3 gives exactly T_4+O(1). Hence 2^m/n>=T_4+C suffices and <=T_4-C fails for C large. This proves the asserted new critical scale and its bounded-error refinement.

## 6. Exact connected odd thresholds for k>=5

We first show a useful general fact: in odd order, any hitting family with at most three clauses, all of size >=2, is nonincreasing in counts from rank ceil(n/2) onwards. At upper rank q>= (n+3)/2, let N_1,N_2 count satisfying q-sets selecting one or two vertices of a fixed b-clause. Among S counted by N_1, at most two of the q-1 elements outside the clause are essential (each requires a different other witness clause). Swap any of the at least q-3 nonessential outside vertices with any of the b-1 absent clause vertices. The result satisfies all clauses and has exactly two selected clause vertices. The reverse has at most 2(n-q) choices, and n-q<=q-3. Consequently
\[
 (b-1)(q-3)N_1\le 2(q-3)N_2.
\]
For n>=9 we have q-3>0. Thus the conditional singleton probability is at most 2/(b+1)<=2/3, and the average essential count among satisfying upper-rank sets is at most 2. The upward-edge identity gives the desired decrease, since 2(q-1)+1-n>=2. Before the central rank, every upward family increases by the same edge count. Apply this to a connected graph with at least n-3 stipulated vertices, choosing exactly n-3 as A; for all ranks in question A is automatically dominated. The remaining three closed neighborhoods have size >=2. This proves M_c<=n-3 for all odd n>=2k, k>=5.

For sharpness construct n-4 stipulated core vertices plus four exceptional vertices. Write N=n-4 (odd), n=2r+1.

**Odd k>=5.** On the N core vertices start with the complement graph that is the (k-5)-regular circulant (cyclic distances 1 through (k-5)/2). Add two disjoint edges that were absent in this complement, using their four endpoints as supports. Such two edges exist since the nonedge graph has minimum degree N-1-(k-5)=N-k+4, and remains nonempty after deleting two endpoints (N>=2k-3). Take the actual core to be the complement of this augmented graph, and attach four private leaves, one to each support. Ordinary core vertices have degree N-1-(k-5)=n-k and supports have one fewer core neighbor but one added leaf. All core vertices are stipulated. The core minimum degree is >=n-k-1>=N/2, so the core is connected. At the two central ranks the only domination constraints are the four disjoint leaf-support pairs, because A is automatically dominated. The counts are coefficients of
\[
 x^4(2+x)^4(1+x)^{n-8}.
\]
With b_i=binom(2r-7,i) extended by zero, symmetry gives the difference a_(r+2)-a_(r+1)=8(b_(r-4)-b_(r-5))+8(b_(r-5)-b_(r-6))+(b_(r-6)-b_(r-7))>0, using the strictly increasing binomial lower half and r>=5.

**Even k>=6.** On the N vertices start with the (k-6)-regular circulant complement. Its nonedge graph has minimum degree delta>=N-k+5, so any two vertices have at least 2delta-N>=7 common neighbors. It contains a 5-cycle: choose an edge uv, two distinct common neighbors x,y to form the 4-cycle u,x,v,y,u, then replace u,x by u,z,x using another common neighbor z of u,x outside that cycle. Choose its five vertices as supports. The remaining N-5 vertices have even order and the restricted nonedge graph has minimum degree >=N-k >=(N-5)/2, so it has a perfect matching. For completeness, if a maximum matching left unmatched u,v then their degree sum is at least N-5, but each matched edge can contribute at most two to this sum (three would give an augmenting path), and there are at most (N-7)/2 matched edges, a contradiction. Add the chosen 5-cycle and this matching to the original complement. Each support then has complement degree k-4, each nonsupport k-5.

Take the actual core as the complement. Attach three private leaves to three of the supports and one new degree-two vertex to the other two. Thus all core degrees are n-k, and the core is connected by the same minimum-degree bound. The four disjoint exceptional closed neighborhoods have sizes 2,2,2,3. Their central-rank counts are coefficients of
\[
 x^4(2+x)^3(3+3x+x^2)(1+x)^{n-9}.
\]
The product excluding x^4 and the binomial factor has coefficients (24,60,62,33,9,1). Put c=r-4 and b_i=binom(2r-8,i), and d_i=b_(c-i)-b_(c-i-1). The central increase is 2d_0+9d_1+9d_2+d_3>0 by symmetry and lower-half strict increase (r>=6). Thus all constructions give a counterexample with n-4 stipulated vertices. The four exceptional degrees 1 or 2 differ from n-k in the stated range.

This proves M_c=n-3 exactly for odd k>=5. For even k>=3 the exact n-1 upper and connected sharp lower were already established by Agent 31.

## Scope

All connected regimes are now either exact or determined to bounded error in the exponential threshold variable, including the critical odd k=4 scale. The original source question is unrestricted; these connected refinements are companion results, not additional original-question solution counts. The weighted slice method credits Scheder–Tan and the repair approach credits Zhang as in the preceding manuscripts. Independent review, finite rounding-boundary analysis, and external priority assessment remain pending.
