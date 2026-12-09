# All-degree dense flag-Betti extremum and total-Betti density phase diagram

Agent 6, 2026-12-01. Analytic companion theorem, every coefficient field; independent review and priority pending. No new original-problem count. Let H be a simple graph of order n and q edges (the complement of the flag graph G). Write b_k(H)=dim reduced H_{k-1}(Ind H;F), k>=1, and B(H)=sum of all reduced Betti numbers. The empty complex on zero vertices has b_0=B=1; nonempty complexes have b_0=0. Denote by M_k(n,q) the maximum b_k over graphs with exactly n vertices and q edges.

## Results

**Theorem A (exact joint resource optimum).** With at most n vertices and at most q edges, the maximum b_k is
```
U_k(n,q)=max {product d_i : d_i positive integers,
              sum(d_i+1)<=n, sum binom(d_i+1,2)<=q}.
```
An empty feasible set has value zero. Disjoint cliques of sizes d_i+1 attain it. The optimizing d_i can be taken balanced: choose the largest integer S>=k with S+k<=n such that, writing S=ka+b (0<=b<k), (k-b)binom(a+1,2)+b binom(a+2,2)<=q. Then U=a^(k-b)(a+1)^b. This is a joint-budget theorem, not an assertion of attainment for prescribed exact n,q. In particular b_k<=(2q/k)^(k/2). The same joint-budget formula for B is the maximum over all lengths k, including the empty product for the empty graph.

**Theorem B (exact dense threshold window in every degree).** If n<2k or q<n-k, then M_k(n,q)=0. Put s=q-n+k>=0. For every k>=1 and n>=2s+2k,
```
M_k(n,n-k+s)=max {product_{i=1}^{k-1} d_i :
                           d_i>=1, sum binom(d_i,2)<=s}.
```
For k=1 this is 1. Otherwise, put l=k-1, choose a>=1 maximal with l binom(a,2)<=s and put b=floor((s-l binom(a,2))/a), so 0<=b<l. The exact maximum is a^(l-b)(a+1)^b. A disjoint union of l cliques and one star with possible extra leaf edges attains it at exactly n,q, hence its complement is a spanning k-factor join. At s=0 all maximizers are precisely disjoint unions of k nontrivial stars. The result gives a rank-sensitive refinement of the known Beers–Botnan vanishing threshold and is exact throughout q=n-k+o(n) for fixed k. The earlier stronger degree-one results are not superseded.

**Theorem C (sharp dense asymptotics in every fixed positive degree).** Fix k>=2. If q/n -> alpha>1 finite, then, both unrestricted and restricted to connected H,
```
M_k(n,q)/n^((k-1)/2) ->
   max_{h integer, 1<=h<alpha} h [2(alpha-h)/(k-1)]^((k-1)/2).
```
If q/n -> infinity but q/n^2 -> 0, then, again for both maxima,
```
M_k(n,q) ~ (2q/(k+1))^((k+1)/2)/n.
```
In the latter regime, the upper relative error is O_k((q/n^2)^(1/4)), and the lower relative deficit is O_k(n/q+q^(-1/2)) for sufficiently small q/n^2 and sufficiently large q/n. Exact-q witnesses for the unrestricted maximum are asymptotic spanning k-factor joins. The connected witnesses can be obtained by attaching each of the k-1 small cliques via a single edge to a spare leaf in the large component, without changing its homology. These are sharp leading terms, not exact integer optima outside Theorem B. Together with Theorem B they evaluate the leading fixed-degree dense extremum for every subquadratic regime (for nonconvergent density use subsequences). For k=2 the leading terms agree with the previously proved stronger integer results.

**Theorem D (sharp total-Betti entropy).** Let B_max(n,q) be the maximum B at exact n,q. It is zero for q<n/2. For alpha=q/n in [1/2,2], let f be the piecewise-linear interpolation of
```
(alpha, f(alpha)):
(1/2,0), (1,log(2)/3), (3/2,log(3)/4), (2,log(4)/5),
```
extended constantly on [2,infinity). Then uniformly for n>=5 and ceil(n/2)<=q<=2n (and q<=binom(n,2)),
```
log B_max(n,q)=n f(q/n)+O(1).
```
For 2n<=q=o(n^2), log B_max=n log(4)/5-O(sqrt(q)), with nonpositive error. For q/n^2 -> gamma in (0,1/2), the limit of log B_max/n is sqrt(1-2gamma) log(4)/5; the same endpoint limit 0 holds at gamma=1/2. This determines the leading exponential growth rate across the density regimes, complementing the polynomial-in-n fixed-degree profiles. The constant 4^(1/5) for unconstrained total Betti is classical (Adamaszek); the new part is the sharp edge-density constraint.

## 1. Degree and resource deletion lemma

For a graph H and vertex u, Ind(H) is the union of Ind(H-u) and the cone u * Ind(H-N_H[u]), along Ind(H-N_H[u]). The reduced Mayer–Vietoris exact sequence (with augmented convention) gives b_k(H)<=b_k(H-u)+b_{k-1}(H-N_H[u]). Summing over k gives the same inequality for B, without index shift.

An isolated vertex makes Ind(H) a cone. If H is nonempty and has nonzero b_k or B, choose a vertex v of minimum degree d>=1 and order its neighbors u_1,...,u_d. Delete these neighbors successively; after deleting all, v is isolated. The inequalities telescope to
```
b_k(H) <= sum_{i=1}^d b_{k-1}(H-R_i),
B(H) <= sum_{i=1}^d B(H-R_i),
R_i = N_H[u_i] union {u_1,...,u_{i-1}}.          (1)
```
Use original degrees in H. Write a=deg_H(u_i), t=|R_i|, e=number of edges meeting R_i. We have
```
a>=d,  t>=a+1>=d+1,  t<=a+d,
2e >= d t + (a-d).                             (2)
```
The last inequality is the sum of the degrees of R_i, since u_i has degree a and all other vertices have degree at least d; each removed edge is counted at most twice. In particular e>=binom(d+1,2).

Choose a branch attaining the largest b_{k-1} in (1). When b_k>0 it is nonzero and b_k<=d times that branch. Repeat until k=0, when the only nonzero possibility is the empty graph. Thus along a path there are exactly k positive factors d_1,...,d_k, and disjoint deleted blocks whose sizes and edge losses sum to n and q. The product bounds b_k; by (2) sum(d_i+1)<=n and sum binom(d_i+1,2)<=q. This proves Theorem A's upper bound. The same choice for total B terminates at the empty graph with some number k of factors, proving its joint-budget upper bound. The join Kunneth formula over a field gives b_k=product d_i for a disjoint union of k cliques K_{d_i+1}, with all homology concentrated in degree k-1. Every feasible vector is therefore realized within both budgets. For fixed sum of d_i, replacing a pair x,y with x+1,y-1 when y>=x+2 decreases the triangular cost and increases product. Balanced cost is nondecreasing with S, and balanced product increases with S. This proves the closed formula. Finally sum d_i^2<=2q and AM-GM prove the real upper (2q/k)^(k/2). This adapts the classical minimum-degree neighbor deletion to jointly charge vertices and edges; see Beers–Botnan Theorem 10 and Lemma 17 for its separate earlier uses.

A useful further finite bound for B at exact n,q follows from summing 2e>=d t along the total-Betti path:
```
B(H) <= max {product d_i :
      sum(d_i+1)<=n, sum(d_i^2-1)<=2q-n}.        (3)
```
Indeed 2e-t >= (d-1)t >= (d-1)(d+1). The length of the vector is unrestricted. In particular E=2q-n>=0 is necessary; since d<=2^floor((d^2-1)/3) for d>=1, (3) implies B<=2^floor(E/3). The last inequality follows by checking d=1,2,3 and noting that floor((d^2-1)/3) grows by at least 2 per step for d>=3 whereas d grows by less than factor two.

## 2. Exact rank-sensitive threshold window

For the fixed-degree path, use (1) k-1 times, ending at a graph J of order n_* and b_1(J)=p>=1. Write s_*=q_*-n_*+1. If the complement of J has p+1 components, all edges between those components must belong to J. For given n_* and p the smallest number of such cross edges is attained when p components are singleton and the remaining component has n_*-p vertices (move vertices from a smaller nontrivial component into a largest one). Consequently
```
n_*>=p+1,
q_*>=p n_*-p(p+1)/2,
s_*>=binom(p,2)+(p-1)(n_*-p-1).                 (4)
```
For each earlier deletion define Delta=e-t+1. If d=1, R=N[u] and e>=t-1. If d>=2, (2) implies
```
Delta >= (d-2)t/2+1 >= binom(d,2).
```
Thus the factor vector (d_1,...,d_{k-1},p) satisfies sum binom(d_i,2)<=s=q-n+k=sum Delta_i+s_*. Also n>=2k. This proves the vanishing threshold without a restriction on n.

If all factors are at least 2, we obtain a stronger size constraint. For d=2, (2) implies Delta>=a/2>=(t-2)/2. For d>=3, Delta>=(d-2)t/2+1>=(t-2)/2. For p>=2, (4) gives s_*>=n_*-2 and s_*>=1, so n_*<=2s_*+1. Adding t_i<=2Delta_i+2 yields n<=2s+2k-1. Under n>=2s+2k, at least one factor therefore equals 1. Discarding that factor gives the asserted product upper over k-1 factors. For k=1 the same argument applies directly to (4). Balancing as in Theorem A, now with cost binom(d,2), gives the explicit optimum.

For the sharp witness take the optimal k-1 factors d_i, make disjoint cliques K_{d_i+1}, and on the remaining vertices make a star. Each d_i+1<=2+binom(d_i,2), so the star has at least s+2 vertices. Its edge count together with the cliques is n-k+sum binom(d_i,2). Let E_0=s-sum binom(d_i,2) be the required extra edges. When k>=2 and s>=1, an optimal vector uses at least one unit of budget, so E_0<=s-1. Reserve one star leaf w with no new incident edges and insert E_0 edges among the other leaves; at least s such other leaves exist, and binom(s,2)>=s-1 for s>=1. The leaf graph of the complement remains connected since w is universal within it. Hence b_1 of the star component remains exactly 1, all other clique factors remain unchanged, and the join Kunneth formula gives equality. When k=1, there are n-2>=2s other leaves and capacity binom(n-2,2)>=s (including s=0). This also gives exact attainment. If s=0 and b_k>0, the number c of H-components is at least k since q=n-k and q>=n-c. The Kunneth formula and nonnegative homology degrees of each nonempty component imply c<=k; hence c=k, all components are trees and each has nonzero reduced H_0 of its independence complex. A tree with disconnected complement is a star: three complement components would force a triangle, and two components of size at least two would force a K_{2,2}; a singleton component is universal in the tree and every other vertex must be a leaf. This gives the full minimal-layer classification.

## 3. Sharp asymptotics for every fixed positive degree

First a crude estimate for any nonempty graph L with t vertices and e edges. For j>=2, apply (1) and Theorem A to obtain
```
b_j(L) <= (2e/t) [2e/(j-1)]^((j-1)/2).
```
If b_j=0 this is trivial; otherwise its minimum degree is positive and at most 2e/t. For j=1, each vertex must be adjacent in L to at least one vertex of every other complement component, so b_1(L)<=2e/t. Thus for every fixed j>=1,
```
b_j(L)<=C_j e^((j+1)/2)/t.                       (5)
```
This notation C_j here denotes a crude positive constant depending on j, unrelated to the persistence constants in the earlier companion.

Suppose q=o(n^2), q/n bounded below by a positive constant, and k>=2 fixed. Let d be the minimum degree of H, and R=ceil(sqrt(n sqrt(q))). We have R=o(n), sqrt(q)/R=o(1), and d<=2q/n=o(R). If b_k>0, classify the d neighbors in (1) as strong if their degree is at least n-R, weak otherwise. A weak branch has at least R-d vertices left. By (5) with j=k-1 and e<=q its contribution is at most O_k(q^(k/2)/R). Summing weak branches gives
```
O_k(q^((k+1)/2)/n * sqrt(q)/R).                  (6)
```
Let X be the set of h strong neighbors. The edges of H meeting X number at least h(n-R)-binom(h,2). In a strong branch H-R_i, at most R vertices remain, so at most hR edges meeting X remain. Every strong branch therefore has at most
```
q-hn+2hR+binom(h,2)
```
edges. Since h<=d<=2q/n, the added error is O(q R/n+q^2/n^2)=O(q (q/n^2)^(1/4)). Theorem A gives the following unified upper, writing P=(k-1)/2 and x_+=max(x,0):
```
b_k(H) <= h [2(q-hn+O(q(q/n^2)^(1/4)))_+/(k-1)]^P
             + O_k(q^((k+1)/2)/n * (q/n^2)^(1/4)).  (7)
```
This holds also when h=0. For fixed alpha>1, h is bounded and any subsequential value has h<=alpha, since the incident edge lower bound already requires h(n-R)-binom(h,2)<=q. Dividing by n^P proves the limsup in Theorem C, with h=alpha contributing zero. For q/n->infinity, put x=hn/q and eta=O((q/n^2)^(1/4)). The maximum of x(1+eta-x)_+^P over x>=0 occurs at x=(1+eta)/(P+1) and scales by (1+eta)^(P+1) relative to eta=0. Substitution gives the stated sharp upper and relative error.

For a matching lower bound let h be a maximizing integer in the fixed-alpha formula, or h=floor(2q/((k+1)n)) in the growing-alpha regime. Set r to the largest integer with (k-1)binom(r+1,2)<=q-hn-(k-1). For sufficiently large n, r>=1 and r=sqrt(2(q-hn)/(k-1))+O_k(1). Form k-1 disjoint cliques K_{r+1}, and on the remaining N=n-(k-1)(r+1) vertices form a split graph with h universal clique vertices, and L=N-h independent leaves. In both regimes h+(k-1)(r+1)=o(n), so L~n. Its total edge count with the small cliques is
```
q0=hN-h(h+1)/2+(k-1)binom(r+1,2)<=q-(k-1).
```
The independence complex is the join of k factors, each having homology only in reduced degree zero, of ranks h,r,...,r. It therefore has b_k=h r^(k-1).

Reserve a leaf w. For the connected construction add one edge from each small clique to some leaf other than w; the large split component and every small clique are connected, so the resulting H is connected. For the unrestricted construction omit these connectors. Insert the exact residual number of edges among leaves other than w. This is possible since q=o(n^2) and binom(L-1,2)~n^2/2. The added edges do not change homology: in the complement G, every leaf a other than w has its closed neighborhood contained in the closed neighborhood of w. Indeed w is H-adjacent only to the h hubs, and every other leaf is H-adjacent to those hubs and not to w. Thus a is dominated by w in the flag complex. Mapping a to w gives a simplicial retraction onto the complex with a deleted, contiguous to the identity (any simplex together with its image is still a simplex). Delete all such leaves; the resulting H is the disjoint union of K_{h+1} and the k-1 cliques K_{r+1}. This proves exact preservation of b_k for both witnesses, independent of coefficient field. For fixed alpha the product has the stated limit. In the growing regime, h differs from its real optimizer by O(1), r differs from its square-root value by O_k(1), and q-hn is a fixed positive fraction of q. This gives relative deficit O_k(n/q+q^(-1/2)). The connected and unrestricted limits coincide, although their exact integer optima may differ.

## 4. Total-Betti entropy

The total-Betti version of the path in Section 1 produces d_i,t_i,e_i with B<=product d_i, sum t_i=n, sum e_i=q, and e_i/t_i>=d_i/2. The function f in Theorem D is concave and nondecreasing: the successive slopes before the plateau are 2 log(2)/3, log(3)/2-2 log(2)/3, 2 log(4)/5-log(3)/2. Strictly decreasing positive slopes follow from the exact comparisons 2^8>3^3, 3^15>2^22, 4^4>3^5. For every integer d>=1,
```
log d/(d+1) <= f(d/2);
```
equality holds for d=1,2,3,4; for d>=5, log d/(d+1) decreases by calculus (derivative numerator 1+1/d-log d<0 for d>=4). Hence log d_i<=(d_i+1) f(d_i/2)<=t_i f(e_i/t_i). Jensen's inequality gives log B<=n f(q/n). If q<n/2 then H has an isolated vertex, so B=0.

For the matching lower in alpha=q/n in [1/2,2], reserve five vertices and choose the two adjacent clique sizes in {2,3,4,5} whose edge/vertex ratios bracket alpha. Let lambda,1-lambda be the proportions of the n-5 main vertices yielding average ratio alpha. Take floor(lambda(n-5)/s_1) cliques of size s_1 and floor((1-lambda)(n-5)/s_2) of size s_2. The number L of unused vertices is between 5 and 14; their required edge count e_L=q-e_main satisfies L/2<=e_L<=2L<=binom(L,2) (it is the sum of the reserve's alpha*5 and the edge costs of the discarded fractional cliques). For any integer L>=2 and ceil(L/2)<=e<=binom(L,2) there is a graph on L vertices with e edges and B>=1: if e<=L-1, partition into L-e nontrivial stars, possible because 2(L-e)<=L; if e>=L-1, take a universal vertex with any e-(L-1) additional edges, so its complement has an isolated vertex and at least one other vertex. Use this graph as the last component. The product rule for total reduced Betti under joins gives log B>= (n-5)f(alpha)-2log4=n f(alpha)-O(1). All estimates are uniform.

For 2n<=q=o(n^2), reserve L0=ceil(2sqrt(q))+5=o(n), take floor((n-L0)/5) cliques K5, and fill the remaining L between L0 and L0+4 vertices. Their required edge count is q-2(n-L), which is at least 2L and at most q<=binom(L,2). Use the same nonzero-B filler. The logarithm is at least (n-L)log4/5. Combined with the universal upper, this proves the second entropy statement.

Finally write m=binom(n,2)-q=|E(G)|. For any flag graph G, choose and delete a minimum-degree vertex; at every stage its degree is at most sqrt(2m), because minimum degree d implies at least d+1 vertices and at least d(d+1)/2 edges. Mayer–Vietoris on the flag complex at this vertex bounds the loss in total Betti by the total Betti of its link, which has at most d vertices and hence B<=4^(d/5) by the plateau bound. Telescoping until the empty graph gives B(X(G))<=1+n 4^(sqrt(2m)/5). If q/n^2->gamma in (0,1/2), choose s the largest multiple of 5 with s(s-5)/2<=m. Then s=sqrt(2m)+O(1), and s<=n for sufficiently large n. On s vertices take the complement of s/5 disjoint K5's, with exactly s(s-5)/2 edges and B=4^(s/5). Insert the remaining O(s) G-edges entirely among the n-s=Theta(n) unused vertices; they have sufficient capacity. Since the core is a separate G-component, its positive-degree homology survives in the full flag complex, giving B>=4^(s/5). Dividing logarithms by n proves the quadratic-density rate. At gamma=1/2 the upper rate tends to zero; for large n, m<=binom(n-1,2), so choosing G with an isolated vertex and m arbitrary edges on the remaining n-1 vertices ensures B>=1. This proves the endpoint.

### Exact entropy equality layers

For 1/2<=alpha=q/n<=2, equality B(H)=exp(n f(alpha)) holds if and only if H is a disjoint union of the two consecutive clique sizes in {2,3,4,5} whose edge/vertex ratios bracket alpha, with the exact proportions determined by n,q. At a breakpoint only the single indicated clique size occurs. Thus whenever the required clique counts are integral, the entropy upper bound is the exact finite optimum and the graph is unique up to isomorphism.

Indeed for alpha=1/2, nonzero B implies no isolated vertices, hence all degrees are one and H is a matching. Otherwise choose a supporting affine function L of the concave f at alpha, with strictly positive slope; at a breakpoint choose a slope strictly between the two adjacent slopes (at 2, between the last positive slope and zero). Its contact set is the relevant interval, or the singleton breakpoint. In the proof of Theorem D every deletion block satisfies log d_i <= (d_i+1)f(d_i/2) <= t_i f(d_i/2) <= t_i f(e_i/t_i) <= t_i L(e_i/t_i). Equality of the total forces equality in each step. The first equality permits only d_i in {1,2,3,4}; contact requires e_i/t_i in the relevant interval. Since f is strictly increasing on [1/2,2], equality implies e_i/t_i=d_i/2. If d_i>=2, positivity forces t_i=d_i+1; if d_i=1, e_i=t_i/2 and e_i>=t_i-1 force t_i=2. Thus e_i=binom(d_i+1,2), so every block is a clique with no cross edges, by the degree-sum identity. The allowed d_i are exactly the contact points. Conversely the join Kunneth formula gives equality for every such clique union. No equality claim for alpha>2 is made here.

## 5. Scope, evidence and next step

Theorems are analytic and independent of computational tests. Direct F2 replay in [check-dense-all-degree-agent6.py](../sims/check-dense-all-degree-agent6.py): all 1,253 NetworkX atlas graphs, 8,475 degree checks including 20 exact dense layers, 27,119 integer DP comparisons for the joint-budget closed formula, 140 exact dense constructions, and exact integer checks for entropy slopes. All proofs use only Mayer–Vietoris and the field-coefficient join Kunneth formula. No Lean certificate or independent review yet.

Sources/priority: Beers–Botnan, [Extremal Betti Numbers and Persistence in Flag Complexes](https://drops.dagstuhl.de/storage/00lipics/lipics-vol332-socg2025/html/LIPIcs.SoCG.2025.14/LIPIcs.SoCG.2025.14.html), SoCG 2025, Theorem 10 (vertex-only bound), Lemma 17 (edge losses under neighborhood deletion), Theorem 18 and Example 20 (vanishing threshold and star witness). Adamaszek, [Extremal problems related to Betti numbers of flag complexes](https://arxiv.org/abs/1109.4775), classical unrestricted total-Betti bound. Agent 3 and earlier Agent 6 results give stronger exact integer formulas for k=2; [all-density](all-density-asymptotic-agent6.md) and [lifetime](lifetime-limit-and-exact-dp-agent6.md) give the quadratic fixed-degree profiles and persistence reductions. Targeted public searches 2026-12-01 for independence-complex Betti bounds by number of edges and sparse complement asymptotics located the above works, not these combined formulas; this is scoped novelty evidence only. The original-candidate priority HOLD remains. No count increment.

Open: exact fixed-n,q integer optimization beyond the near-threshold window in degrees >=2, and explicit higher-degree quadratic-density profile. The strong/weak hub separation gives sharp leading terms but loses exact cost-layer information; a relative-homology treatment of several high-rank links, generalizing the degree-one forest charge, is the next approach.
