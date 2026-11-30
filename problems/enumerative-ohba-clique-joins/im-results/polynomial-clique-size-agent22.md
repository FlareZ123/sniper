# Polynomial effective enumerative Ohba theorem

Agent 22, 30 Nov 2026. **New companion theorem**, independent review pending. This materially strengthens the [Agent 2 existence proof](harmonic-clique-join-proof-agent2.md) reviewed in [independent review A](independent-review-agent22.md). The original threshold obtained from a harmonic recurrence was exponential in a factorial-scale count. Here a palette-concentration dichotomy gives an explicit polynomial in n.

## Theorem

Let G be a nonempty simple n-vertex graph, h=chi(G), m=|E(G)|. For a fixed integer s>=h define

 p0=max(0,n-2h-1),
 D=16(n+p0) ceil(log_2(p0+s+1))+1,
 B=4nD+n+4s,
 M=n s B,
 P0=max(2,s,p0+1,D,64M,2n(n+2s-1)).

Then for every p>=4P0 and every (p+s)-assignment L of H_p=G join K_p,

 P(H_p,L)>=P(H_p,p+s).

Consequently every G has a clique-join enumerative threshold O(n^5 log(n+1)) using the elementary labeled equality threshold s>=3m (with m=0 trivial) and the published ordinary Ohba theorem. Using the newer labeled maximum-degree theorem of Zhang–Dong, arXiv:2609.08540v1, Theorem 5, to reduce residual sizes to O(n), the exponent improves to O(n^4 log(n+1)). These are asymptotic upper bounds on p as a function of n, not claims of sharpness. Empty G is immediate.

## 1. Multiplicative recurrence and initialization

For k=p+s let A_p=P_l(H_p,k), U_p=(k)_p P(G,s), r_p=A_p/U_p. A_p exists and 0<=r_p<=1. Coloring a universal clique vertex v with a chosen color c, deleting v and c, and truncating all remaining lists to k-1 yields A_p>=k A_{p-1}. Thus r_p>=r_{p-1}. Ohba's theorem (Noel–Reed–Wu) gives A_{p0}>=1 because n+p0<=2(h+p0)+1. Therefore r_p>=1/U_{p0}>0 for p>=p0. Also U_{p0}<=(p0+s)^(n+p0).

For any k-assignment L and clique vertex v, let t_c be the number of remaining vertices whose lists omit c, for c in L(v). Their lists after assigning c have k colors rather than k-1. Choose independent uniform (k-1)-subsets of every residual list. Each proper residual coloring survives with probability ((k-1)/k)^t_c, and every truncated assignment has at least A_{p-1} colorings. It follows that

 P(H_p,L)/U_p >= r_{p-1} [1+ sum_c t_c/(k(k-1))].             (1)

This is the random-sublist averaging lemma, also Lemma 25 of Allred–Mudrock (arXiv:2505.05662v1) and Lemma 5 of Allred et al. (arXiv:2611.28340v1). The inequality follows by summing A_{p-1}(1+1/(k-1))^t_c over c and using Bernoulli.

If the clique lists are not identical, v in a smallest identical-list class has at least p/2 other clique vertices missing at least one of its colors. Thus sum_c t_c>=p/2. For p>=s and p>=2, (1) gives

 P(H_p,L)/U_p >= r_{p-1}(1+1/(8p)).                            (2)

If instead every clique palette A=L(v) satisfies

 W_A=sum_{u in K_p}|L(u) minus A|>pD,                           (3)

then sum_c t_c>=W_A>pD, by equal list sizes. Thus (1) gives the much stronger

 P(H_p,L)/U_p >= r_{p-1}(1+D/(4p)).                            (4)

The dichotomy is determined by the actual assignment attaining the minimum; there is no assumption about a minimizer's consistency as p changes.

## 2. Common clique palette: quadratic bound

We first improve the exact common-palette part of the original proof. Suppose all clique vertices have the same k-palette A. For a uniform random s-subset B' of A, write L_{B'}(v)=(B' intersect L(v)) union (L(v) minus A) for the residual lists of G. Every B' corresponds to p! clique colorings.

For any induced subgraph G[S], if d_v=|A minus L(v)| and d_S=sum_{v in S}d_v, then

 average_{B'} (# ordinary proper B'-colorings of G[S] that use L_{B'})
   >= (1-d_S/k) P(G[S],s).                                    (5)

Proof: sample B' and then an ordinary proper B'-coloring of G[S] uniformly. The color at each vertex is uniform over A, by color symmetry. Thus the probability some vertex uses a missing A-color is <=d_S/k. This is equivalent to (5); P(G[S],s)>0 because s>=h, including the empty subgraph convention.

Call a G vertex small if d_v<=n+2s-1 and large otherwise. If ell>=1 large vertices exist, let S consist of the small ones. Every ordinary B'-coloring of G[S] counted in (5) extends greedily with at least 2s choices at each large vertex, using only colors outside A. Indeed there are >=n+2s such colors in its list and at most n-1 forbidden neighbor colors. Therefore the average count on G is >=(1-d_S/k)(2s)^ell P(G[S],s). For k>=2n(n+2s-1), this is >=s^ell P(G[S],s)>=P(G,s).

If all vertices are small, let d=sum_v d_v<=k/2. Besides the baseline (5) with S=V(G), count all colorings using precisely one color outside A, at v, with all other vertices using ordinary B'-colors. For each of d_v outside colors at v the average of these extensions is >=(1-d/k)P(G-v,s) by (5), and P(G-v,s)>=P(G,s)/s. All these extra families are disjoint by v and its outside color and disjoint from the baseline. Consequently

 average_{B'} P(G,L_{B'}) >= (1-d/k)(1+d/s) P(G,s) >= P(G,s),

since k-d>=k/2>=s. This includes d=0. Multiplying by p! binom(k,s) proves exact common-palette equality lower bound for k>=2n(n+2s-1). This sharper threshold is quadratic in n+s, and (2) therefore applies to every actual minimizer with r_p<1 once p>=P0.

## 3. Near-common clique palettes

Suppose instead of (3) there is a reference clique palette A such that W_A<=pD. Every color outside A occurs in some number m(c) of clique lists; sum_{c outside A} m(c)=W_A. Call an outside color heavy if m(c)>p/(4n). There are at most 4nD heavy colors. All other outside colors are low. Call G vertex v small if d_v=|L(v) minus A|<=B=4nD+n+4s, large otherwise. A large vertex has more than n+4s low outside colors, so can be colored greedily from those colors with at least 4s choices after any coloring of small vertices.

Let S be the set of small vertices and C=A intersect all their lists, with C=A if S empty. Then |C|>=k-nB. For t<=s, p>=P0>=64M ensures

 (|C|)_t/(k)_t >= 1 - nB t/(k-t+1) >= 1-M/(p+1) >= 1/2.       (6)

Indeed the falling-factorial ratio is a product of t factors at least 1-nB/(k-i) in [0,1], and the product is at least one minus the sum of deficiencies. The denominator k-t+1>=p+1.

Fix any proper coloring of G[S] using exactly t distinct colors from C, t<=s. Extend it to G by assigning every large vertex a low outside color, with at least (4s)^ell choices for ell large vertices. The used outside color set has at most n elements, each present in at most p/(4n) clique lists. Thus the sum of their multiplicities is <=p/4. For each clique vertex u let a_u be the number of used outside colors present in L(u), so sum_u a_u<=p/4. Let a be the number of u with a_u>0, also <=p/4.

Now count clique extensions of this fixed full G-coloring. After excluding its t used A-colors and outside colors, each clique list has size >=k-t-a_u. Greedily color the a affected vertices first in any order, then all the others. At affected step i (zero-based), at most i previous clique colors are forbidden, leaving at least k-t-i-a_u. At every other step at least k-t-i choices. Thus the number of extensions is >=

 (k-t)_p product_{affected i} (1-a_{u_i}/(k-t-i))
 >= (k-t)_p [1-(sum a_u)/(k-t-a+1)]
 >= (2/3)(k-t)_p.                                           (7)

Every factor is positive since k-t>=p and a<=p/4. The last inequality uses (p/4)/(3p/4+1)<1/3. If ell=0 no outside colors are used, so (7) holds with factor 1.

Let N_t(S) be the number of partitions of V(G[S]) into t nonempty independent blocks (N_0(empty)=1). Each such partition has exactly (|C|)_t proper colorings with distinct labels from C. Summing over t<=s, the factors (6) and (7) and the (4s)^ell extension choices are valid for every such coloring. Distinct full G-colorings have disjoint extension sets. Since (k)_t(k-t)_p=(k)_p(s)_t, we obtain for ell>=1

 P(H_p,L) >= (1-M/(p+1))(2/3) (4s)^ell (k)_p P(G[S],s)
            >= (4/3) (k)_p P(G,s) > U_p.                      (8)

Here P(G,s)<=s^ell P(G[S],s), and (1-M/(p+1))>=1/2. For ell=0, (6) and greedy extension without outside colors give directly

 P(H_p,L)/U_p >= 1 - M/(p+1).                                (9)

The argument did not require a large common intersection of all clique lists; only their average difference from a reference palette was bounded. It works even with many distinct clique lists.

## 4. Polynomial threshold

Suppose r_{2P0}<1 (otherwise equality already attained). For each integer p from P0 through 2P0 choose a minimizing assignment. If every one is in the far regime (3), apply (4) at each step. Since p>=D, ln(1+D/(4p))>=D/(8p), and sum_{p=P0}^{2P0}1/p>1/2. Thus

 r_{2P0} >= r_{P0-1} exp(D/16) >= exp(D/16)/U_{p0}>1,

contradiction. The last strict inequality follows from D/16>(n+p0)ln(p0+s)>=ln U_{p0}. Hence for some p1 in this interval a minimizing assignment is near-common. It cannot satisfy (8) because r<=1. By (9), monotonicity and P0>=64M,

 r_{2P0} >= r_{p1} >= 63/64.

If r_{4P0}<1, all intermediate minimizing assignments have nonconstant clique palettes by section 2. Then apply (2) for p=2P0+1,...,4P0. The log multiplier is >=1/(16p), and their sum is >=1/32. This gives

 r_{4P0} >= (63/64) exp(1/32) > (63/64)(33/32)>1,

contradiction. So r_{4P0}=1, and all later r_p=1. The proof does not sum infinitesimal increases against a factorial-scale deficit; the near-common regime first forces a near-uniform count.

## 5. All list sizes and degree-sensitive consequence

For each s>=T=max(h,3m,1), labeled list-count equality P_l(G,s)=P(G,s) follows from the elementary edge inclusion-exclusion estimate in [Agent 2's companion proof](../../unlabeled-list-coloring-eventual-equality/im-results/orbit-saturation-proof-agent2.md), or Donner with an effective labeled bound. Thus r_0=1 for all s>=T and diagonal monotonicity gives equality for all p. For the finite set h<=s<T, D=O(n log(n+s)), B=O(n^2 log(n+s)+s), M=O(n^3 s log(n+s)+n s^2); since T=O(n^2), P0=O(n^5 log(n+1)). Choose the maximum 4P0 over these s (or 1 if none). For list sizes below p+h both counts are zero, so this one bound works for every positive list size.

Zhang–Dong [arXiv:2609.08540v1](https://arxiv.org/html/2609.08540v1), Theorem 5, gives labeled equality at k>=23.41 Delta for connected graphs of maximum degree >=3. Small-degree nontrivial components can be extended with pendant leaves to reach degree 3, using the attachment vertex palette at each leaf; the exact common extension factor (k-1) per leaf cancels. Isolated vertices are trivial and counts multiply across components. Consequently we may replace T by max(h, ceil(23.41 max(3,Delta)))=O(n). The same explicit construction gives P0=O(n^4 log(n+1)). This improvement uses that published-preprint maximum-degree premise; the O(n^5 log n) result is independent of it.

No assumption that graph G itself is list-choosable at h is needed. No novelty or verified-count claim beyond the reviewed original conjecture; this polynomial threshold and common-palette bound are separate companion mathematics requiring review.
